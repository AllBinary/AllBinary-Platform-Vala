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
// package org.allbinary.content
// import javax.microedition.lcdui.Command

public class NotificationUtil : JObject {
    private static NotificationUtil? SINGLETON;
    private static bool staticSet_SINGLETON = false;
    private static NotificationUtil staticGet_SINGLETON() {
        if (!NotificationUtil.staticSet_SINGLETON) {
            NotificationUtil.staticSet_SINGLETON = true;
            NotificationUtil.SINGLETON = new NotificationUtil();
        }
        return NotificationUtil.SINGLETON;
    }

    public NotificationUtil() {
        base();
    }
    

    public static NotificationUtil getInstance() {
        return NotificationUtil.staticGet_SINGLETON();
    }
    

    public new virtual void notify(Command command, string resource, string message) {
    }
}

