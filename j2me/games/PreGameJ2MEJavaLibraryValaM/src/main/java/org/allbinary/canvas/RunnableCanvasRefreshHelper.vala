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
// package org.allbinary.canvas
// import org.allbinary.graphics.displayable.MyCanvas

public class RunnableCanvasRefreshHelper : Processor {
    private MyCanvas runnableCanvas;

    // Java field initializers run after the base constructor
    private void initFieldsRunnableCanvasRefreshHelper() {
    
    }
    

    public RunnableCanvasRefreshHelper(MyCanvas runnableCanvas) {
        base();
        this.initFieldsRunnableCanvasRefreshHelper();
        this.runnableCanvas = runnableCanvas;
    }

    public RunnableCanvasRefreshHelper.with1(MyCanvas runnableCanvas) {
        this(runnableCanvas);
    }
    

    public override void process() {
        this.runnableCanvas.repaint();
    }
}

