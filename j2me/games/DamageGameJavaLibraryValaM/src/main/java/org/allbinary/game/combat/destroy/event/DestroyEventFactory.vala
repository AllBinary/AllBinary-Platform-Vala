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
// package org.allbinary.game.combat.destroy.event
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface

public class DestroyEventFactory : JObject, AllBinaryEventObjectFactoryInterface {
    private AllBinaryGameCanvas combatGameCanvas;

    // Java field initializers run after the base constructor
    private void initFieldsDestroyEventFactory() {
    
    }
    

    public DestroyEventFactory(AllBinaryGameCanvas combatGameCanvas) {
        base();
        this.initFieldsDestroyEventFactory();
        this.combatGameCanvas = combatGameCanvas;
    }

    public DestroyEventFactory.with1(AllBinaryGameCanvas combatGameCanvas) {
        this(combatGameCanvas);
    }
    

    public virtual AllBinaryEventObject getInstance() {
        return new DestroyedEvent(this.combatGameCanvas);
    }
}

