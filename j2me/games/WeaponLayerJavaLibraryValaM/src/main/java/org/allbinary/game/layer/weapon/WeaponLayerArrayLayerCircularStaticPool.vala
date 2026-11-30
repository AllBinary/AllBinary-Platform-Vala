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
// package org.allbinary.game.layer.weapon
// import org.allbinary.util.CircularIndexUtil

public class WeaponLayerArrayLayerCircularStaticPool : JObject {
    private static WeaponLayerArrayLayerCircularStaticPool? instance;
    private static bool staticSet_instance = false;
    private static WeaponLayerArrayLayerCircularStaticPool staticGet_instance() {
        if (!WeaponLayerArrayLayerCircularStaticPool.staticSet_instance) {
            WeaponLayerArrayLayerCircularStaticPool.staticSet_instance = true;
            WeaponLayerArrayLayerCircularStaticPool.instance = new WeaponLayerArrayLayerCircularStaticPool();
        }
        return WeaponLayerArrayLayerCircularStaticPool.instance;
    }
    private int32 MAX_;
    private CircularIndexUtil circularIndexUtil;
    private WeaponLayer[,] WEAPONLAYER_ARRAY;
    private WeaponLayer[,] TWO_WEAPONLAYER_ARRAY;
    private WeaponLayer[,] THREE_WEAPONLAYER_ARRAY;

    // Java field initializers run after the base constructor
    private void initFieldsWeaponLayerArrayLayerCircularStaticPool() {
    this.MAX_ = 5;
    this.circularIndexUtil = CircularIndexUtil.createInstance(this.MAX_);
    this.WEAPONLAYER_ARRAY = new WeaponLayer[this.MAX_ * 2, 0];
    this.TWO_WEAPONLAYER_ARRAY = new WeaponLayer[this.MAX_, 0];
    this.THREE_WEAPONLAYER_ARRAY = new WeaponLayer[this.MAX_, 0];
    }

    public WeaponLayerArrayLayerCircularStaticPool() {
        base();
        this.initFieldsWeaponLayerArrayLayerCircularStaticPool();
    }
    

    public static WeaponLayerArrayLayerCircularStaticPool getInstance() {
        return WeaponLayerArrayLayerCircularStaticPool.staticGet_instance();
    }
    

    public virtual void init() {
        for (int32 index = 0; index < this.MAX_; index++) {
            this.WEAPONLAYER_ARRAY = (WeaponLayer[,]) JArrays.withRowObjects((JObject?[,]) this.WEAPONLAYER_ARRAY, index, 1);
            this.TWO_WEAPONLAYER_ARRAY = (WeaponLayer[,]) JArrays.withRowObjects((JObject?[,]) this.TWO_WEAPONLAYER_ARRAY, index, 2);
            this.THREE_WEAPONLAYER_ARRAY = (WeaponLayer[,]) JArrays.withRowObjects((JObject?[,]) this.THREE_WEAPONLAYER_ARRAY, index, 3);
        }
        /* Java assigns this.WEAPONLAYER_ARRAY to itself */;
        /* Java assigns this.TWO_WEAPONLAYER_ARRAY to itself */;
        /* Java assigns this.THREE_WEAPONLAYER_ARRAY to itself */;
    }
    

    private WeaponLayer[,] getWeaponLayerArrays(int32 size) {
        if (size == 1) {
            return this.WEAPONLAYER_ARRAY;
        } else if (size == 2) {
            return this.TWO_WEAPONLAYER_ARRAY;
        } else if (size == 3) {
            return this.THREE_WEAPONLAYER_ARRAY;
        }
        JSystem.fatal(new JException("RuntimeException", ""));
    }
    

    public virtual WeaponLayer[] getInstanceArray(int32 size) {
        WeaponLayer[] weaponLayerArray = ((WeaponLayer[]) JArrays.rowObjects((JObject?[,]) this.getWeaponLayerArrays(size), this.circularIndexUtil.getIndex()));
        this.circularIndexUtil.next();
        return weaponLayerArray;
    }
}

