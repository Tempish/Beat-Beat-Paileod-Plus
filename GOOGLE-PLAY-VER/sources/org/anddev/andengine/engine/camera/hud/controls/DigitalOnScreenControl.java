package org.anddev.andengine.engine.camera.hud.controls;

import org.anddev.andengine.engine.camera.Camera;
import org.anddev.andengine.opengl.texture.region.TextureRegion;
import org.anddev.andengine.util.MathUtils;

/* JADX INFO: loaded from: classes.dex */
public class DigitalOnScreenControl extends BaseOnScreenControl {
    private static final float ANGLE_DELTA = 22.5f;
    private static final float EXTENT_DIAGONAL = 0.354f;
    private static final float EXTENT_SIDE = 0.5f;
    private boolean mAllowDiagonal;

    public DigitalOnScreenControl(float pX, float pY, Camera pCamera, TextureRegion pControlBaseTextureRegion, TextureRegion pControlKnobTextureRegion, float pTimeBetweenUpdates, BaseOnScreenControl.IOnScreenControlListener pOnScreenControlListener) {
        this(pX, pY, pCamera, pControlBaseTextureRegion, pControlKnobTextureRegion, pTimeBetweenUpdates, false, pOnScreenControlListener);
    }

    public DigitalOnScreenControl(float pX, float pY, Camera pCamera, TextureRegion pControlBaseTextureRegion, TextureRegion pControlKnobTextureRegion, float pTimeBetweenUpdates, boolean pAllowDiagonal, BaseOnScreenControl.IOnScreenControlListener pOnScreenControlListener) {
        super(pX, pY, pCamera, pControlBaseTextureRegion, pControlKnobTextureRegion, pTimeBetweenUpdates, pOnScreenControlListener);
        this.mAllowDiagonal = pAllowDiagonal;
    }

    public boolean isAllowDiagonal() {
        return this.mAllowDiagonal;
    }

    public void setAllowDiagonal(boolean pAllowDiagonal) {
        this.mAllowDiagonal = pAllowDiagonal;
    }

    @Override // org.anddev.andengine.engine.camera.hud.controls.BaseOnScreenControl
    protected void onUpdateControlKnob(float pRelativeX, float pRelativeY) {
        if (pRelativeX == 0.0f && pRelativeY == 0.0f) {
            super.onUpdateControlKnob(0.0f, 0.0f);
            return;
        }
        if (!this.mAllowDiagonal) {
            if (Math.abs(pRelativeX) > Math.abs(pRelativeY)) {
                if (pRelativeX > 0.0f) {
                    super.onUpdateControlKnob(EXTENT_SIDE, 0.0f);
                    return;
                } else if (pRelativeX < 0.0f) {
                    super.onUpdateControlKnob(-0.5f, 0.0f);
                    return;
                } else {
                    if (pRelativeX == 0.0f) {
                        super.onUpdateControlKnob(0.0f, 0.0f);
                        return;
                    }
                    return;
                }
            }
            if (pRelativeY > 0.0f) {
                super.onUpdateControlKnob(0.0f, EXTENT_SIDE);
                return;
            } else if (pRelativeY < 0.0f) {
                super.onUpdateControlKnob(0.0f, -0.5f);
                return;
            } else {
                if (pRelativeY == 0.0f) {
                    super.onUpdateControlKnob(0.0f, 0.0f);
                    return;
                }
                return;
            }
        }
        float angle = MathUtils.radToDeg(MathUtils.atan2(pRelativeY, pRelativeX)) + 180.0f;
        if (testDiagonalAngle(0.0f, angle) || testDiagonalAngle(360.0f, angle)) {
            super.onUpdateControlKnob(-0.5f, 0.0f);
            return;
        }
        if (testDiagonalAngle(45.0f, angle)) {
            super.onUpdateControlKnob(-0.354f, -0.354f);
            return;
        }
        if (testDiagonalAngle(90.0f, angle)) {
            super.onUpdateControlKnob(0.0f, -0.5f);
            return;
        }
        if (testDiagonalAngle(135.0f, angle)) {
            super.onUpdateControlKnob(EXTENT_DIAGONAL, -0.354f);
            return;
        }
        if (testDiagonalAngle(180.0f, angle)) {
            super.onUpdateControlKnob(EXTENT_SIDE, 0.0f);
            return;
        }
        if (testDiagonalAngle(225.0f, angle)) {
            super.onUpdateControlKnob(EXTENT_DIAGONAL, EXTENT_DIAGONAL);
            return;
        }
        if (testDiagonalAngle(270.0f, angle)) {
            super.onUpdateControlKnob(0.0f, EXTENT_SIDE);
        } else if (testDiagonalAngle(315.0f, angle)) {
            super.onUpdateControlKnob(-0.354f, EXTENT_DIAGONAL);
        } else {
            super.onUpdateControlKnob(0.0f, 0.0f);
        }
    }

    private boolean testDiagonalAngle(float pTestAngle, float pActualAngle) {
        return pActualAngle > pTestAngle - ANGLE_DELTA && pActualAngle < pTestAngle + ANGLE_DELTA;
    }
}
