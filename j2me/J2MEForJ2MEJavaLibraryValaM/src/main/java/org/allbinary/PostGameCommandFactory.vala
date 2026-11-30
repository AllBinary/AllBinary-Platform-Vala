/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary
// import org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory
// import org.allbinary.graphics.displayable.MyCanvas

public class PostGameCommandFactory : JObject {
    private static PostGameCommandFactory? instance;
    private static bool staticSet_instance = false;
    private static PostGameCommandFactory staticGet_instance() {
        if (!PostGameCommandFactory.staticSet_instance) {
            PostGameCommandFactory.staticSet_instance = true;
            PostGameCommandFactory.instance = new PostGameCommandFactory();
        }
        return PostGameCommandFactory.instance;
    }

    public PostGameCommandFactory() {
        base();
    }
    

    public static PostGameCommandFactory getInstance() {
        return PostGameCommandFactory.staticGet_instance();
    }
    

    public virtual void addCommands(MyCanvas canvas) {
        MultiPlayerGameFeatureFactory.getInstance().addCommands(canvas);
    }

    public void addCommands_1_MyCanvas(MyCanvas canvas) {
        this.addCommands(canvas);
    }
}

