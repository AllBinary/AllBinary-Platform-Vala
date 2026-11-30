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
// package org.allbinary.game.displayable.canvas
// import org.allbinary.canvas.Processor

public class EndLevelIntermissionProcessor : Processor {
    private AllBinaryGameCanvas gameCanvas;

    // Java field initializers run after the base constructor
    private void initFieldsEndLevelIntermissionProcessor() {
    
    }
    

    public EndLevelIntermissionProcessor(AllBinaryGameCanvas gameCanvas) {
        base();
        this.initFieldsEndLevelIntermissionProcessor();
        this.gameCanvas = gameCanvas;
    }

    public EndLevelIntermissionProcessor.with1(AllBinaryGameCanvas gameCanvas) {
        this(gameCanvas);
    }
    

    public override void process() {
        this.gameCanvas.processEndLevelIntermissionGameState();
    }
}

