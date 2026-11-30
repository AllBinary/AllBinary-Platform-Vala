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
// package org.allbinary.game.layer.special
// import org.allbinary.game.input.GameInputProcessor

public class SpecialGameInputInterfaceProcessor : GameInputProcessor {
    public SpecialGameInputInterface specialGameInputInterface;

    // Java field initializers run after the base constructor
    private void initFieldsSpecialGameInputInterfaceProcessor() {
    
    }
    

    public SpecialGameInputInterfaceProcessor(SpecialGameInputInterface collidableDestroyableDamageableLayer) {
        base();
        this.initFieldsSpecialGameInputInterfaceProcessor();
        this.specialGameInputInterface = collidableDestroyableDamageableLayer;
    }

    public SpecialGameInputInterfaceProcessor.with1(SpecialGameInputInterface collidableDestroyableDamageableLayer) {
        this(collidableDestroyableDamageableLayer);
    }
}

