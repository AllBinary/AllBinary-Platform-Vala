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
// package org.allbinary.graphics.opengles
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

public class OpenGLOptions : JObject {

    public OpenGLOptions() {
        base();
    }
    

    public virtual void init() {
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (Features.getInstance().isFeature(openGLFeatureFactory.OPENGL_OPTIONS)) {
            BasicArrayList openGLMultipleList = new BasicArrayListD();
            openGLMultipleList.add(JBox.of(openGLFeatureFactory.OPENGL));
            GameFeatureChoiceGroups.getMultipleInstance().add("OpenGL (Complete Restart)", openGLMultipleList);
            BasicArrayList openGLVersionSelectorMultipleList = new BasicArrayListD();
            openGLVersionSelectorMultipleList.add(JBox.of(openGLFeatureFactory.OPENGL_AUTO_SELECT));
            openGLVersionSelectorMultipleList.add(JBox.of(openGLFeatureFactory.OPENGL_MINIMUM));
            GameFeatureChoiceGroups.getExclusiveInstance().add("OpenGL Version Selector", openGLVersionSelectorMultipleList);
            BasicArrayList openGLImageColorMultipleList = new BasicArrayListD();
            openGLImageColorMultipleList.add(JBox.of(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444));
            openGLImageColorMultipleList.add(JBox.of(openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888));
            GameFeatureChoiceGroups.getExclusiveInstance().add("OpenGL Image Color RGBA", openGLImageColorMultipleList);
        }
    }
}

