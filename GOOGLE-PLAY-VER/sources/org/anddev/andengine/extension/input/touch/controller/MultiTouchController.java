package org.anddev.andengine.extension.input.touch.controller;

import android.support.v4.view.MotionEventCompat;
import android.view.MotionEvent;
import org.anddev.andengine.extension.input.touch.exception.MultiTouchException;
import org.anddev.andengine.input.touch.controller.BaseTouchController;

/* JADX INFO: loaded from: classes.dex */
public class MultiTouchController extends BaseTouchController {
    public MultiTouchController() throws MultiTouchException {
        if (!MultiTouch.isSupportedByAndroidVersion()) {
            throw new MultiTouchException();
        }
    }

    @Override // org.anddev.andengine.input.touch.controller.ITouchController
    public boolean onHandleMotionEvent(MotionEvent pMotionEvent) {
        int action = pMotionEvent.getAction() & MotionEventCompat.ACTION_MASK;
        switch (action) {
            case 0:
            case 5:
                return onHandleTouchAction(0, pMotionEvent);
            case 1:
            case 6:
                return onHandleTouchAction(1, pMotionEvent);
            case 2:
                return onHandleTouchMove(pMotionEvent);
            case 3:
            case 4:
                return onHandleTouchAction(action, pMotionEvent);
            default:
                throw new IllegalArgumentException("Invalid Action detected: " + action);
        }
    }

    private boolean onHandleTouchMove(MotionEvent pMotionEvent) {
        boolean handled = false;
        for (int i = pMotionEvent.getPointerCount() - 1; i >= 0; i--) {
            int pointerIndex = i;
            int pointerID = pMotionEvent.getPointerId(pointerIndex);
            boolean handledInner = fireTouchEvent(pMotionEvent.getX(pointerIndex), pMotionEvent.getY(pointerIndex), 2, pointerID, pMotionEvent);
            handled = handled || handledInner;
        }
        return handled;
    }

    private boolean onHandleTouchAction(int pAction, MotionEvent pMotionEvent) {
        int pointerIndex = getPointerIndex(pMotionEvent);
        int pointerID = pMotionEvent.getPointerId(pointerIndex);
        return fireTouchEvent(pMotionEvent.getX(pointerIndex), pMotionEvent.getY(pointerIndex), pAction, pointerID, pMotionEvent);
    }

    private int getPointerIndex(MotionEvent pMotionEvent) {
        return (pMotionEvent.getAction() & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8;
    }
}
