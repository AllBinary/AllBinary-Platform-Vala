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
// package org.allbinary.animation.vector
// import javax.microedition.lcdui.Graphics
// import org.allbinary.animation.Animation
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.ColorCompositeInterface

public class RectangleAdjustedAnimation : Animation, ColorCompositeInterface, BasicColorCompositeSetterInterface {
    private int32 width;
    private int32 height;
    private int32 offsetX;
    private int32 offsetY;

    // Java field initializers run after the base constructor
    private void initFieldsRectangleAdjustedAnimation() {
    
    
    
    
    }
    

    public RectangleAdjustedAnimation(int32 width, int32 height, int32 offsetX, int32 offsetY, BasicColor basicColor) {
        base();
        this.initFieldsRectangleAdjustedAnimation();
        this.width = width;
        this.height = height;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.setBasicColorP(basicColor);
    }

    public RectangleAdjustedAnimation.with5(int32 width, int32 height, int32 offsetX, int32 offsetY, BasicColor basicColor) {
        this(width, height, offsetX, offsetY, basicColor);
    }
    

    public override void nextFrame() {
    }
    

    public override void paintXY(Graphics graphics, int32 x, int32 y) {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.drawRect(x + this.offsetX, y + this.offsetY, this.width, this.height);
    }
    

    public virtual void setWidth(int32 width) {
        this.width = width;
    }
    

    public virtual void setHeight(int32 height) {
        this.height = height;
    }
    

    public virtual void setOffsetX(int32 offsetX) {
        this.offsetX = offsetX;
    }
    

    public virtual void setOffsetY(int32 offsetY) {
        this.offsetY = offsetY;
    }
    

    public override BasicColor getBasicColorP() {
        return base.getBasicColorP();
    }
    

    public override void setBasicColorP(BasicColor basicColor) {
        base.setBasicColorP(basicColor);
    }
}

