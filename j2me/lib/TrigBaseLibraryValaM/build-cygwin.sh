#!/usr/bin/env bash

# Compiles the Vala sources the Vala converter generated as a Vala library with Cygwin valac and gcc.
# The hand written runtime (allbinary_java.vala) is compiled first as J2SEForValaLibrary. The .vapi and header of each
# dependency come from META-INF/vala of its jar. This project's .vapi, header, and lib<artifactId>.a are written to
# <output>/vapi, <output>/include, and <output>/lib. valac needs paths relative to the working folder so the sources are
# compiled in a copy in object_dir.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$6"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Vala sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/vapi" "$output_dir/include" "$output_dir/lib" "$object_dir/runtime" "$object_dir/src"

fail() {
    echo "Vala build failed: $1" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
}

# valac -c runs one cc with all the C files, which compiles them one after the other. valac runs this wrapper instead
# (--cc): one cc per C file, up to VALA_COMPILE_JOBS at once (default the processor count up to 8; 1 = the single cc as
# before). The objects are the same (each <file>.o in the working folder), each file's messages are printed in the file
# order, and it fails when a file fails. Files with the same object name (or an -o) go to the single cc.
cc_wrapper="$object_dir/jcc.sh"
cat > "$cc_wrapper" << 'WRAPPER'
#!/usr/bin/env bash
jobs="${VALA_COMPILE_JOBS:-$(nproc 2> /dev/null || echo 1)}"
[ "$jobs" -gt 8 ] 2> /dev/null && jobs=8
[ "$jobs" -ge 1 ] 2> /dev/null || jobs=1
sources=()
before=()
after=()
declare -A objects
single=false
for argument in "$@"; do
    [ "$argument" = "-o" ] && single=true
    case "$argument" in
        *.c)
            if [ -f "$argument" ]; then
                object="${argument##*/}"
                [ -n "${objects[$object]:-}" ] && single=true
                objects[$object]=1
                sources+=("$argument")
                continue
            fi
            ;;
    esac
    if [ "${#sources[@]}" -eq 0 ]; then
        before+=("$argument")
    else
        after+=("$argument")
    fi
done
if [ "$jobs" -eq 1 ] || [ "${#sources[@]}" -lt 2 ] || [ "$single" = "true" ]; then
    exec ${CC:-cc} "$@"
fi
results="$(dirname "$0")/jcc-results"
rm -rf "$results"
mkdir -p "$results"
running=0
for index in "${!sources[@]}"; do
    (${CC:-cc} "${before[@]}" "${sources[$index]}" "${after[@]}" > "$results/$index.out" 2>&1; echo $? > "$results/$index.status") &
    running=$((running + 1))
    if [ "$running" -ge "$jobs" ]; then
        wait -n 2> /dev/null || wait
        running=$((running - 1))
    fi
done
wait
status=0
for index in "${!sources[@]}"; do
    cat "$results/$index.out" >&2
    result="$(cat "$results/$index.status" 2> /dev/null || echo 1)"
    [ "$result" != "0" ] && [ "$status" = "0" ] && status="$result"
done
exit "$status"
WRAPPER
chmod +x "$cc_wrapper"

# The runtime library
# The runtime and its java/... classes (one class per file) are compiled together
find "$runtime_dir" -name "*.vala" -exec cp -t "$object_dir/runtime/" {} +
cd "$object_dir/runtime" || exit 1
# The runtime is the same for every project: a compiled one (its .vapi, header and objects) is kept in
# /tmp/vala-runtime-cache under a hash of the runtime sources, the compiler, its flags and the C compiler and glib
# versions, so the next project copies it instead of compiling it again (VALA_RUNTIME_CACHE=false compiles it always).
# A runtime that does not compile is never kept, so it fails the same way each time.
runtime_cache=""
if [ "${VALA_RUNTIME_CACHE:-true}" != "false" ]; then
    runtime_key="$( { printf '%s\n' "$compiler" "${compiler_flags[@]}"; "$compiler" --version; ${CC:-cc} --version | head -1; pkg-config --modversion glib-2.0; ls; cat ./*.vala; } 2>&1 | md5sum | cut -d' ' -f1)"
    runtime_cache="/tmp/vala-runtime-cache/$runtime_key"
fi
if [ -n "$runtime_cache" ] && [ -f "$runtime_cache/complete" ]; then
    find "$runtime_cache" -maxdepth 1 -type f ! -name complete -exec cp -t . {} +
else
    # The runtime uses POSIX calls (java.io.File) from the posix vapi that comes with valac
    "$compiler" --cc="$cc_wrapper" --library=J2SEForValaLibrary --vapi=J2SEForValaLibrary.vapi -H J2SEForValaLibrary.h -c --pkg posix ./*.vala "${compiler_flags[@]}" || fail "runtime"
    if [ -n "$runtime_cache" ]; then
        mkdir -p "$runtime_cache.$$"
        cp ./*.o J2SEForValaLibrary.vapi J2SEForValaLibrary.h "$runtime_cache.$$/" && touch "$runtime_cache.$$/complete"
        # Another build can have kept the same runtime first
        [ -f "$runtime_cache.$$/complete" ] && mv -T "$runtime_cache.$$" "$runtime_cache" 2> /dev/null || rm -rf "$runtime_cache.$$"
    fi
fi

# This project with the runtime and the .vapi files of the dependencies
cp -R "$source_dir/." "$object_dir/src/"
cd "$object_dir/src" || exit 1
cp ../runtime/J2SEForValaLibrary.vapi ../runtime/J2SEForValaLibrary.h .
vapis=(J2SEForValaLibrary.vapi)
if [ -d "$dependency_dir/vapi" ]; then
    for vapi in "$dependency_dir"/vapi/*.vapi; do
        [ -e "$vapi" ] || continue
        cp "$vapi" .
        vapis+=("$(basename "$vapi")")
    done
    cp "$dependency_dir"/include/*.h . 2>/dev/null
fi
files=()
while IFS= read -r -d '' file; do files+=("${file#./}"); done < <(find . -type f -name '*.vala' -print0 | sort -z)
echo "Vala sources: ${#files[@]}"
# Like Java, the optional dependencies of a dependency are not here. A dependency .vapi member that uses one of their
# types is removed and a header of one is an empty stand in, then valac runs again.
# A C type of such a class in a dependency header is an opaque typedef in jmissing.h, which every C file includes first.
: > jmissing.h
# A class of this project replaces a dependency class with the same name like the Java class path: it is removed from
# the dependency .vapi files before the first valac run (a class in both can make valac fail with an internal
# "Redefinition of x_finalize" before it reports the duplicate)
# The C names of a class a dependency .vapi no longer has are renamed JDep_ in its header, so the header matches the .vapi
# and does not clash with the class kept from another .vapi (or this project's): the struct and type names (also
# xClass/xPrivate/xIface), the x_ functions and the TYPE_X/X_ macros. A longer class of the header whose C prefix starts
# with this one (TouchScreenFactoryInterface: touch_screen_factory_interface_) keeps its names.
renameHeaderClass() {
    local header="$1" type="$2"
    [ -e "$header" ] || return 0
    grep -q -E "\b_?${type}(Class|Private|Iface)?\b" "$header" || return 0
    local snake upper longer
    snake="$(echo "$type" | sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' | tr 'A-Z' 'a-z')"
    upper="$(echo "$snake" | tr 'a-z' 'A-Z')"
    # The rests of the C prefixes of the longer classes of the header (interface_ for touch_screen_factory_interface_)
    longer="$(sed -n -E "s/^struct _(${type}[A-Za-z0-9_]+) \{.*/\1/p" "$header" | grep -v -E "^${type}(Class|Private|Iface)$" | sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' | tr 'A-Z' 'a-z' | sed "s/^${snake}_//" | paste -sd '|' -)"
    TYPE="$type" SNAKE="$snake" UPPER="$upper" LONGER="$longer" perl -pi -e '
        my ($t, $s, $u, $l) = ($ENV{TYPE}, $ENV{SNAKE}, $ENV{UPPER}, $ENV{LONGER});
        s/\b(_?)\Q$t\E(Class|Private|Iface)?\b/$1JDep_$t$2/g;
        s/\b\Q$u\E(?=\()/JDEP_$u/g;
        if ($l ne "") {
            s/\b\Q$s\E_(?!(?:$l)_)/jdep_${s}_/g;
            my $lu = uc($l);
            s/\bTYPE_\Q$u\E\b/JDEP_TYPE_$u/g;
            s/\b\Q$u\E_(?!(?:$lu)(?:_|\b))/JDEP_${u}_/g;
        } else {
            s/\b\Q$s\E_/jdep_${s}_/g;
            s/\bTYPE_\Q$u\E\b/JDEP_TYPE_$u/g;
            s/\b\Q$u\E_/JDEP_${u}_/g;
        }' "$header"
}

removeVapiClass() {
    renameHeaderClass "${2%.vapi}.h" "$1"
    awk -v type="$1" '
        BEGIN { skipping = 0; held = "" }
        {
            if (skipping) { if ($0 ~ /^}/) { skipping = 0 } next }
            if ($0 ~ ("^public (abstract )?(class|interface) " type "[ :{]")) { skipping = 1; held = ""; next }
            if (held != "") { print held; held = "" }
            if ($0 ~ /^\[CCode/) { held = $0; next }
            print
        }
        END { if (held != "") print held }' "$2" > "$2.tmp" && mv "$2.tmp" "$2"
}
# The classes each dependency .vapi declares are read once (one sed per .vapi instead of one grep per class and .vapi)
declare -A vapi_declares
for vapi in "${vapis[@]}"; do
    [ "$vapi" = "J2SEForValaLibrary.vapi" ] && continue
    while IFS= read -r declared; do
        vapi_declares["$vapi|$declared"]=1
    done < <(sed -n -E 's/^public (abstract )?(class|interface) ([A-Za-z0-9_]+)[ :{].*/\3/p' "$vapi")
done
while IFS= read -r type; do
    for vapi in "${vapis[@]}"; do
        [ "$vapi" = "J2SEForValaLibrary.vapi" ] && continue
        if [ -n "${vapi_declares["$vapi|$type"]:-}" ]; then
            echo "Vala project class $type replaces the one of $vapi"
            removeVapiClass "$type" "$vapi"
        fi
    done
done < <(sed -n -E 's/^\s*public (abstract )?(class|interface) ([A-Za-z0-9_]+).*/\3/p' "${files[@]}" | sort -u)
# The headers of the optional dependencies of a dependency (GameJ2MELibraryVala.h includes many) are not here: each is an
# empty stand in before the first run (cc stops at the first missing header, one per attempt otherwise). One sed reads
# the includes of all the headers in order.
stubs=0
while IFS= read -r included; do
    if [ ! -e "$included" ]; then
        : > "$included"
        stubs=$((stubs + 1))
    fi
done < <(sed -n 's/^#include "\([A-Za-z0-9_.-]*\.h\)"$/\1/p' ./*.h)
[ "$stubs" -gt 0 ] && echo "Vala empty stand in headers: $stubs"
compiled=false
# A missing optional dependency header stops cc at the first one, so each attempt stubs one more
for attempt in $(seq 1 20); do
    output="$("$compiler" --cc="$cc_wrapper" --library="$artifact" --vapi="$artifact.vapi" -H "$artifact.h" -c --pkg posix "${vapis[@]}" "${files[@]}" "${compiler_flags[@]}" -X -I. -X -include -X jmissing.h 2>&1)"
    status=$?
    if [ "$status" = "0" ]; then
        echo "$output"
        compiled=true
        break
    fi
    changed=false
    while IFS='|' read -r vapi type; do
        case " ${vapis[*]} " in *" $vapi "*) ;; *) continue ;; esac
        if [ "$vapi" != "J2SEForValaLibrary.vapi" ] && grep -q "\b$type\b" "$vapi"; then
            # (ValaPomOptionalDependencyAdder adds the module of the class, so a class of the dependency that extends it,
            # PaintableForm : ABCustomForm, stays for this project)
            echo "Vala missing class: $type (used by $vapi)"
            before="$(cksum < "$vapi")"
            sed -i "/\b$type\b.*;\s*\$/d" "$vapi"
            # A class that extends or implements the missing type (MusicThreadPool : ThreadPool) is removed with its block
            awk -v type="$type" '
                BEGIN { skipping = 0; held = "" }
                {
                    if (skipping) { if ($0 ~ /^}/) { skipping = 0 } next }
                    if ($0 ~ ("^public (abstract )?(class|interface) [A-Za-z0-9_]+ : (.*[ ,])?" type "[ ,{]")) { skipping = 1; held = ""; next }
                    if (held != "") { print held; held = "" }
                    if ($0 ~ /^\[CCode/) { held = $0; next }
                    print
                }
                END { if (held != "") print held }' "$vapi" > "$vapi.tmp" && mv "$vapi.tmp" "$vapi"
            if [ "$before" != "$(cksum < "$vapi")" ]; then
                changed=true
            fi
        fi
    done < <(echo "$output" | sed -n "s/^\([^:]*\.vapi\):.*error: The type name \`\([A-Za-z0-9_]*\)' could not be found.*/\1|\2/p" | sort -u)
    while IFS= read -r header; do
        if [ ! -e "$header" ]; then
            : > "$header"
            changed=true
        fi
    # (microemu-midp-for-polyglotVala.h has - in its name)
    done < <(echo "$output" | sed -n 's/.*fatal error: \([A-Za-z0-9_.-]*\.h\): No such file or directory.*/\1/p' | sort -u)
    # A class of this project replaces a dependency class with the same name like the Java class path. A class two
    # dependencies have (a variant or stub module: NoX/NullX/NoneX next to the real one) is kept in one .vapi: the first
    # that is not a No/Null/None module, else the first; it is removed from the others.
    while IFS= read -r type; do
        keep=""
        holders=0
        if ! grep -q -r -E "^\s*public (abstract )?(class|interface) $type[ :{]" "${files[@]}" 2>/dev/null; then
            for vapi in "${vapis[@]}"; do
                [ "$vapi" = "J2SEForValaLibrary.vapi" ] && continue
                grep -q -E "^public (abstract )?(class|interface) $type[ :{]" "$vapi" || continue
                holders=$((holders + 1))
                if [ -z "$keep" ]; then
                    keep="$vapi"
                elif echo "$keep" | grep -q -E '(No[A-Z]|Null|None)' && ! echo "$vapi" | grep -q -E '(No[A-Z]|Null|None)'; then
                    keep="$vapi"
                fi
            done
            # One dependency .vapi only: the duplicate is the runtime's class, which stays
            [ "$holders" -lt 2 ] && keep=""
            [ -n "$keep" ] && echo "Vala duplicate class $type: using $keep"
        fi
        for vapi in "${vapis[@]}"; do
            [ "$vapi" = "J2SEForValaLibrary.vapi" ] && continue
            [ "$vapi" = "$keep" ] && continue
            if grep -q -E "^public (abstract )?(class|interface) $type[ :{]" "$vapi"; then
                removeVapiClass "$type" "$vapi"
                changed=true
            fi
        done
    done < <(echo "$output" | sed -n "s/.*error: The root namespace already contains a definition for \`\([A-Za-z0-9_]*\)'.*/\1/p" | sort -u)
    # The C header of a dependency still has the class the project replaces (struct _PositionStrings in
    # BaseMathLibraryVala.h and in this project's header): the dependency header's names of it are renamed JDep_...
    while IFS='|' read -r header type; do
        # When the redefinition is reported in this project's header the dependency header defined it first
        headers=("$header")
        if [ "$header" = "$artifact.h" ]; then
            headers=()
            for other in ./*.h; do
                other="${other#./}"
                [ "$other" = "$artifact.h" ] && continue
                grep -q "struct _$type {" "$other" && headers+=("$other")
            done
        fi
        type="${type%Class}"
        type="${type%Private}"
        type="${type%Iface}"
        for header in "${headers[@]}"; do
            [ -e "$header" ] || continue
            before="$(cksum < "$header")"
            renameHeaderClass "$header" "$type"
            [ "$before" != "$(cksum < "$header")" ] && changed=true
        done
    done < <(echo "$output" | sed -n "s/^\.\/\([A-Za-z0-9_.-]*\.h\):[0-9]*:[0-9]*: error: redefinition of 'struct _\([A-Za-z0-9_]*\)'.*/\1|\2/p" | sort -u)
    # A dependency header class whose superclass is an optional dependency's (MusicThreadPool : ThreadPool) was left out of
    # the .vapi above: its C structs are removed from the header too
    while IFS='|' read -r header line; do
        [ "$header" = "$artifact.h" ] && continue
        [ -e "$header" ] || continue
        start="$(head -n "$line" "$header" | grep -n '^struct _' | tail -1 | cut -d: -f1)"
        [ -n "$start" ] || continue
        end="$(tail -n +"$start" "$header" | grep -n '^};' | head -1 | cut -d: -f1)"
        [ -n "$end" ] || continue
        sed -i "${start},$((start + end - 1))d" "$header"
        changed=true
    done < <(echo "$output" | sed -n "s/^\.\/\([A-Za-z0-9_.-]*\.h\):\([0-9]*\):[0-9]*: error: field 'parent_\(instance\|class\)' has incomplete type.*/\1|\2/p" | sort -t'|' -k1,1 -k2,2nr -u)
    while IFS= read -r type; do
        if ! grep -q "typedef struct _$type $type;" jmissing.h; then
            echo "typedef struct _$type $type;" >> jmissing.h
            changed=true
        fi
    done < <(echo "$output" | sed -n "s/.*error: unknown type name '\([A-Za-z0-9_]*\)'.*/\1/p" | sort -u)
    if [ "$changed" != "true" ]; then
        echo "$output"
        break
    fi
done
# Every attempt changed something: the last output is the one to read
if [ "$compiled" != "true" ] && [ "$changed" = "true" ]; then
    echo "Vala build: no attempts left (attempt $attempt)"
    echo "$output" | head -40
fi
[ "$compiled" = "true" ] || fail "$artifact"

cp "$artifact.vapi" "$output_dir/vapi/"
cp "$artifact.h" "$output_dir/include/"
objects=(./*.o)
if [ -e "${objects[0]}" ]; then
    ar rcs "$output_dir/lib/lib$artifact.a" "${objects[@]}"
fi
echo "Vala library: $artifact (${#objects[@]} objects)"
exit 0
