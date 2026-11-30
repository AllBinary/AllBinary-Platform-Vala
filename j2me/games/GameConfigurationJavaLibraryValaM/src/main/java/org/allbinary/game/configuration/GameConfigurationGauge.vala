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
// package org.allbinary.game.configuration
// import javax.microedition.lcdui.Gauge

public class GameConfigurationGauge : Gauge {
    

    public GameConfigurationGauge(GameConfiguration gameConfiguration) {
        base(gameConfiguration.getName(), ((bool) gameConfiguration.isModifiable()), ((int32) gameConfiguration.getMaxValue()) - ((int32) gameConfiguration.getMinValue()), ((int32) gameConfiguration.getValue()) - ((int32) gameConfiguration.getMinValue()));
    }

    public GameConfigurationGauge.with1(GameConfiguration gameConfiguration) {
        this(gameConfiguration);
    }
}

