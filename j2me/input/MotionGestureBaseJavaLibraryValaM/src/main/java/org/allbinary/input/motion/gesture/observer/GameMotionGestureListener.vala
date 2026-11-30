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
// package org.allbinary.input.motion.gesture.observer
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.logic.communication.log.ForcedLogUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.string.CommonStrings
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

public class GameMotionGestureListener : JObject, MotionGestureEventListener, BaseMotionGestureEventListener, EventListenerInterface {
    public LogUtil logUtil;
    private CommonStrings commonStrings;
    private BasicArrayList motionGestureCollection;
    private BasicArrayList touchGestureCollection;
    private CompleteMotionGestureListenerInterface signed_;

    // Java field initializers run after the base constructor
    private void initFieldsGameMotionGestureListener() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.motionGestureCollection = new BasicArrayListD();
    this.touchGestureCollection = new BasicArrayListD();
    
    }
    

    public GameMotionGestureListener(CompleteMotionGestureListenerInterface signed_) {
        base();
        this.initFieldsGameMotionGestureListener();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.signed_ = signed_;
    }

    public GameMotionGestureListener.with1(CompleteMotionGestureListenerInterface signed_) {
        this(signed_);
    }
    

    public virtual void onEvent(AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    public virtual void onUpMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onDownMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onLeftMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onRightMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent ev) {
        this.onMotionGestureEvent(ev);
    }
    

    public virtual void onPressedMotionGestureEvent(MotionGestureEvent ev) {
        this.touchGestureCollection.add(JBox.of(ev.getMotionGesture()));
    }
    

    public virtual void released(MotionGestureEvent ev) {
        {
            this.touchGestureCollection.add(JBox.of(ev.getMotionGesture()));
            this.signed_.onMotionGestureCompleted(this.touchGestureCollection);
            this.touchGestureCollection.clear();
        } /* catch (Exception e): a thrown Java exception stops the program */
    }
    

    public virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent) {
    }
    

    public virtual void onMotionGestureEvent(MotionGestureEvent ev) {
        {
            MotionGestureInput motionGestureInput = ev.getMotionGesture();
            if (motionGestureInput == TouchMotionGestureFactory.getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev);
            } else if (motionGestureInput == TouchMotionGestureFactory.getInstance().RELEASED) {
                this.released(ev);
            } else {
                this.motionGestureCollection.add(motionGestureInput);
                this.signed_.onMotionGestureCompleted(this.motionGestureCollection);
                this.motionGestureCollection.clear();
                this.touchGestureCollection.clear();
            }
        } /* catch (Exception e): a thrown Java exception stops the program */
    }
}

