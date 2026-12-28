###### Class org.anddev.andengine.extension.input.touch.controller.MultiTouchController (org.anddev.andengine.extension.input.touch.controller.MultiTouchController)
.class public Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;
.super Lorg/anddev/andengine/input/touch/controller/BaseTouchController;
.source "MultiTouchController.java"


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;
        }
    .end annotation

    .prologue
    .line 28
    invoke-direct {p0}, Lorg/anddev/andengine/input/touch/controller/BaseTouchController;-><init>()V

    .line 29
    invoke-static {}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupportedByAndroidVersion()Z

    move-result v0

    if-nez v0, :cond_f

    .line 30
    new-instance v0, Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;

    invoke-direct {v0}, Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;-><init>()V

    throw v0

    .line 32
    :cond_f
    return-void
.end method

.method private getPointerIndex(Landroid/view/MotionEvent;)I
    .registers 4
    .param p1, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    .line 84
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0xff00

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x8

    return v0
.end method

.method private onHandleTouchAction(ILandroid/view/MotionEvent;)Z
    .registers 10
    .param p1, "pAction"    # I
    .param p2, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    .line 78
    invoke-direct {p0, p2}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->getPointerIndex(Landroid/view/MotionEvent;)I

    move-result v6

    .line 79
    .local v6, "pointerIndex":I
    invoke-virtual {p2, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    .line 80
    .local v4, "pointerID":I
    invoke-virtual {p2, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p2, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    move-object v0, p0

    move v3, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->fireTouchEvent(FFIILandroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method private onHandleTouchMove(Landroid/view/MotionEvent;)Z
    .registers 12
    .param p1, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    .line 67
    const/4 v6, 0x0

    .line 68
    .local v6, "handled":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    add-int/lit8 v8, v0, -0x1

    .local v8, "i":I
    :goto_7
    if-gez v8, :cond_a

    .line 74
    return v6

    .line 69
    :cond_a
    move v9, v8

    .line 70
    .local v9, "pointerIndex":I
    invoke-virtual {p1, v9}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    .line 71
    .local v4, "pointerID":I
    invoke-virtual {p1, v9}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v9}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    const/4 v3, 0x2

    move-object v0, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->fireTouchEvent(FFIILandroid/view/MotionEvent;)Z

    move-result v7

    .line 72
    .local v7, "handledInner":Z
    if-nez v6, :cond_26

    if-nez v7, :cond_26

    const/4 v6, 0x0

    .line 68
    :goto_23
    add-int/lit8 v8, v8, -0x1

    goto :goto_7

    .line 72
    :cond_26
    const/4 v6, 0x1

    goto :goto_23
.end method


# virtual methods
.method public onHandleMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 6
    .param p1, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    .line 44
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v0, v1, 0xff

    .line 45
    .local v0, "action":I
    packed-switch v0, :pswitch_data_34

    .line 58
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid Action detected: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 48
    :pswitch_1e
    const/4 v1, 0x0

    invoke-direct {p0, v1, p1}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->onHandleTouchAction(ILandroid/view/MotionEvent;)Z

    move-result v1

    .line 56
    :goto_23
    return v1

    .line 51
    :pswitch_24
    const/4 v1, 0x1

    invoke-direct {p0, v1, p1}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->onHandleTouchAction(ILandroid/view/MotionEvent;)Z

    move-result v1

    goto :goto_23

    .line 54
    :pswitch_2a
    invoke-direct {p0, v0, p1}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->onHandleTouchAction(ILandroid/view/MotionEvent;)Z

    move-result v1

    goto :goto_23

    .line 56
    :pswitch_2f
    invoke-direct {p0, p1}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;->onHandleTouchMove(Landroid/view/MotionEvent;)Z

    move-result v1

    goto :goto_23

    .line 45
    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_24
        :pswitch_2f
        :pswitch_2a
        :pswitch_2a
        :pswitch_1e
        :pswitch_24
    .end packed-switch
.end method
