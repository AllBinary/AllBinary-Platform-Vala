/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.form

public class FormType : JObject {
    public string name;

    // Java field initializers run after the base constructor
    private void initFieldsFormType() {
    
    }
    

    public FormType(string name) {
        base();
        this.initFieldsFormType();
        this.name = name;
    }

    public FormType.with1(string name) {
        this(name);
    }
    

    public override string toString() {
        return this.name;
    }
}

