###### Class org.anddev.andengine.extension.input.touch.detector.PinchZoomDetector (org.anddev.andengine.extension.input.touch.detector.PinchZoomDetector)
.class public Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;
.super Lorg/anddev/andengine/input/touch/detector/BaseDetector;
.source "PinchZoomDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;
    }
.end annotation


# static fields
.field private static final TRIGGER_PINCHZOOM_MINIMUM_DISTANCE_DEFAULT:F = 10.0f


# instance fields
.field private mCurrentDistance:F

.field private mInitialDistance:F

.field private final mPinchZoomDetectorListener:Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;

.field private mPinchZooming:Z


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;)V
    .registers 3
    .param p1, "pPinchZoomDetectorListener"    # Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;
        }
    .end annotation

    .prologue
    .line 40
    invoke-direct {p0}, Lorg/anddev/andengine/input/touch/detector/BaseDetector;-><init>()V

    .line 41
    invoke-static {}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupportedByAndroidVersion()Z

    move-result v0

    if-nez v0, :cond_f

    .line 42
    new-instance v0, Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;

    invoke-direct {v0}, Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;-><init>()V

    throw v0

    .line 44
    :cond_f
    iput-object p1, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZoomDetectorListener:Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;

    .line 45
    return-void
.end method

.method private static calculatePointerDistance(Landroid/view/MotionEvent;)F
    .registers 7
    .param p0, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 106
    invoke-virtual {p0, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p0, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float v0, v2, v3

    .line 107
    .local v0, "x":F
    invoke-virtual {p0, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p0, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    sub-float v1, v2, v3

    .line 108
    .local v1, "y":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    invoke-static {v2}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v2

    return v2
.end method

.method private getZoomFactor()F
    .registers 3

    .prologue
    .line 95
    iget v0, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mCurrentDistance:F

    iget v1, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mInitialDistance:F

    div-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method public isZooming()Z
    .registers 2

    .prologue
    .line 52
    iget-boolean v0, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZooming:Z

    return v0
.end method

.method public onManagedTouchEvent(Lorg/anddev/andengine/input/touch/TouchEvent;)Z
    .registers 7
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;

    .prologue
    const/4 v4, 0x1

    const/high16 v3, 0x41200000    # 10.0f

    .line 61
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v1

    .line 63
    .local v1, "motionEvent":Landroid/view/MotionEvent;
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    and-int/lit16 v0, v2, 0xff

    .line 65
    .local v0, "action":I
    packed-switch v0, :pswitch_data_54

    .line 91
    :cond_10
    :goto_10
    :pswitch_10
    return v4

    .line 67
    :pswitch_11
    iget-boolean v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZooming:Z

    if-nez v2, :cond_10

    .line 68
    invoke-static {v1}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->calculatePointerDistance(Landroid/view/MotionEvent;)F

    move-result v2

    iput v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mInitialDistance:F

    .line 69
    iget v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mInitialDistance:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_10

    .line 70
    iput-boolean v4, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZooming:Z

    .line 71
    iget-object v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZoomDetectorListener:Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;

    invoke-interface {v2, p0, p1}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;->onPinchZoomStarted(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;Lorg/anddev/andengine/input/touch/TouchEvent;)V

    goto :goto_10

    .line 77
    :pswitch_29
    iget-boolean v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZooming:Z

    if-eqz v2, :cond_10

    .line 78
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZooming:Z

    .line 79
    iget-object v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZoomDetectorListener:Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;

    invoke-direct {p0}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->getZoomFactor()F

    move-result v3

    invoke-interface {v2, p0, p1, v3}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;->onPinchZoomFinished(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;Lorg/anddev/andengine/input/touch/TouchEvent;F)V

    goto :goto_10

    .line 83
    :pswitch_3a
    iget-boolean v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZooming:Z

    if-eqz v2, :cond_10

    .line 84
    invoke-static {v1}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->calculatePointerDistance(Landroid/view/MotionEvent;)F

    move-result v2

    iput v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mCurrentDistance:F

    .line 85
    iget v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mCurrentDistance:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_10

    .line 86
    iget-object v2, p0, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->mPinchZoomDetectorListener:Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;

    invoke-direct {p0}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;->getZoomFactor()F

    move-result v3

    invoke-interface {v2, p0, p1, v3}, Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;->onPinchZoom(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;Lorg/anddev/andengine/input/touch/TouchEvent;F)V

    goto :goto_10

    .line 65
    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_29
        :pswitch_3a
        :pswitch_10
        :pswitch_10
        :pswitch_11
        :pswitch_29
    .end packed-switch
.end method

###### Class org.anddev.andengine.extension.input.touch.detector.PinchZoomDetector.IPinchZoomDetectorListener (org.anddev.andengine.extension.input.touch.detector.PinchZoomDetector$IPinchZoomDetectorListener)
.class public interface abstract Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector$IPinchZoomDetectorListener;
.super Ljava/lang/Object;
.source "PinchZoomDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IPinchZoomDetectorListener"
.end annotation


# virtual methods
.method public abstract onPinchZoom(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;Lorg/anddev/andengine/input/touch/TouchEvent;F)V
.end method

.method public abstract onPinchZoomFinished(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;Lorg/anddev/andengine/input/touch/TouchEvent;F)V
.end method

.method public abstract onPinchZoomStarted(Lorg/anddev/andengine/extension/input/touch/detector/PinchZoomDetector;Lorg/anddev/andengine/input/touch/TouchEvent;)V
.end method
