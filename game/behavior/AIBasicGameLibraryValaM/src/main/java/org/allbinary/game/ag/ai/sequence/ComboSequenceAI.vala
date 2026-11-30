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
// package org.allbinary.game.ag.ai.sequence
// import org.allbinary.ai.ArtificialIntelligenceInterface
// import org.allbinary.game.input.GameInput
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.AllBinaryLayerManager

public class ComboSequenceAI : SequenceAI {
    

    public ComboSequenceAI(ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput) {
        base(artificialIntelligenceInterface, ownerLayerInterface, gameInput);
    }

    public ComboSequenceAI.with3(ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput) {
        this(artificialIntelligenceInterface, ownerLayerInterface, gameInput);
    }
    

    public override void processAI(AllBinaryLayerManager allBinaryLayerManager) {
        ArtificialIntelligenceInterface[] artificialIntelligenceInterfaceArray = this.getArtificialIntelligenceInterface();
        int32 size = artificialIntelligenceInterfaceArray.length;
        for (int32 index = 0; index < size; index++) {
            this.setIndex(index);
            base.processAI(allBinaryLayerManager);
        }
    }
}

