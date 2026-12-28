###### Class org.anddev.andengine.input.touch.detector.HoldDetector (org.anddev.andengine.input.touch.detector.HoldDetector)
.class public Lorg/anddev/andengine/input/touch/detector/HoldDetector;
.super Lorg/anddev/andengine/input/touch/detector/BaseDetector;
.source "HoldDetector.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/IUpdateHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;
    }
.end annotation


# static fields
.field private static final TIME_BETWEEN_UPDATES_DEFAULT:F = 0.1f

.field private static final TRIGGER_HOLD_MAXIMUM_DISTANCE_DEFAULT:F = 10.0f

.field private static final TRIGGER_HOLD_MINIMUM_MILLISECONDS_DEFAULT:J = 0xc8L


# instance fields
.field private mDownTimeMilliseconds:J

.field private mDownX:F

.field private mDownY:F

.field private final mHoldDetectorListener:Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;

.field private mHoldX:F

.field private mHoldY:F

.field private mMaximumDistanceExceeded:Z

.field private final mTimerHandler:Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

.field private mTriggerHoldMaximumDistance:F

.field private mTriggerHoldMinimumMilliseconds:J

.field private mTriggerOnHold:Z

.field private mTriggerOnHoldFinished:Z


# direct methods
.method public constructor <init>(JFFLorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;)V
    .registers 9
    .param p1, "pTriggerHoldMinimumMilliseconds"    # J
    .param p3, "pTriggerHoldMaximumDistance"    # F
    .param p4, "pTimeBetweenUpdates"    # F
    .param p5, "pClickDetectorListener"    # Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;

    .prologue
    const/4 v2, 0x0

    .line 62
    invoke-direct {p0}, Lorg/anddev/andengine/input/touch/detector/BaseDetector;-><init>()V

    .line 39
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownTimeMilliseconds:J

    .line 47
    iput-boolean v2, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    .line 49
    iput-boolean v2, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    .line 50
    iput-boolean v2, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHoldFinished:Z

    .line 63
    iput-wide p1, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMinimumMilliseconds:J

    .line 64
    iput p3, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMaximumDistance:F

    .line 65
    iput-object p5, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldDetectorListener:Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;

    .line 67
    new-instance v0, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/4 v1, 0x1

    new-instance v2, Lorg/anddev/andengine/input/touch/detector/HoldDetector$1;

    invoke-direct {v2, p0}, Lorg/anddev/andengine/input/touch/detector/HoldDetector$1;-><init>(Lorg/anddev/andengine/input/touch/detector/HoldDetector;)V

    invoke-direct {v0, p4, v1, v2}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    iput-object v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTimerHandler:Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .line 73
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;)V
    .registers 8
    .param p1, "pClickDetectorListener"    # Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;

    .prologue
    .line 59
    const-wide/16 v1, 0xc8

    const/high16 v3, 0x41200000    # 10.0f

    const v4, 0x3dcccccd    # 0.1f

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/input/touch/detector/HoldDetector;-><init>(JFFLorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;)V

    .line 60
    return-void
.end method


# virtual methods
.method protected fireListener()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 166
    iget-boolean v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHoldFinished:Z

    if-eqz v0, :cond_1c

    .line 167
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldDetectorListener:Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownTimeMilliseconds:J

    sub-long v2, v1, v3

    iget v4, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldX:F

    iget v5, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldY:F

    move-object v1, p0

    invoke-interface/range {v0 .. v5}, Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;->onHoldFinished(Lorg/anddev/andengine/input/touch/detector/HoldDetector;JFF)V

    .line 168
    iput-boolean v6, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHoldFinished:Z

    .line 169
    iput-boolean v6, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    .line 173
    :cond_1b
    :goto_1b
    return-void

    .line 170
    :cond_1c
    iget-boolean v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    if-eqz v0, :cond_1b

    .line 171
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldDetectorListener:Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownTimeMilliseconds:J

    sub-long v2, v1, v3

    iget v4, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldX:F

    iget v5, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldY:F

    move-object v1, p0

    invoke-interface/range {v0 .. v5}, Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;->onHold(Lorg/anddev/andengine/input/touch/detector/HoldDetector;JFF)V

    goto :goto_1b
.end method

.method public getTriggerHoldMaximumDistance()F
    .registers 2

    .prologue
    .line 88
    iget v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMaximumDistance:F

    return v0
.end method

.method public getTriggerHoldMinimumMilliseconds()J
    .registers 3

    .prologue
    .line 80
    iget-wide v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMinimumMilliseconds:J

    return-wide v0
.end method

.method public isHolding()Z
    .registers 2

    .prologue
    .line 96
    iget-boolean v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    return v0
.end method

.method public onManagedTouchEvent(Lorg/anddev/andengine/input/touch/TouchEvent;)Z
    .registers 14
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;

    .prologue
    const/4 v8, 0x0

    const/4 v9, 0x1

    .line 115
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v4

    .line 117
    .local v4, "motionEvent":Landroid/view/MotionEvent;
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v10

    iput v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldX:F

    .line 118
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v10

    iput v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mHoldY:F

    .line 120
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v10

    packed-switch v10, :pswitch_data_b4

    move v9, v8

    .line 157
    :cond_1a
    :goto_1a
    return v9

    .line 122
    :pswitch_1b
    invoke-virtual {v4}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v10

    iput-wide v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownTimeMilliseconds:J

    .line 123
    invoke-virtual {v4}, Landroid/view/MotionEvent;->getX()F

    move-result v10

    iput v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownX:F

    .line 124
    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v10

    iput v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownY:F

    .line 125
    iput-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    goto :goto_1a

    .line 129
    :pswitch_30
    invoke-virtual {v4}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    .line 131
    .local v0, "currentTimeMilliseconds":J
    iget v5, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMaximumDistance:F

    .line 132
    .local v5, "triggerHoldMaximumDistance":F
    iget-boolean v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    if-nez v10, :cond_6f

    iget v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownX:F

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getX()F

    move-result v11

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v5

    if-gtz v10, :cond_6f

    iget v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownY:F

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v11

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v5

    if-gtz v10, :cond_6f

    :goto_58
    iput-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    .line 133
    iget-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    if-nez v8, :cond_62

    iget-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    if-nez v8, :cond_1a

    .line 134
    :cond_62
    iget-wide v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownTimeMilliseconds:J

    sub-long v2, v0, v10

    .line 135
    .local v2, "holdTimeMilliseconds":J
    iget-wide v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMinimumMilliseconds:J

    cmp-long v8, v2, v10

    if-ltz v8, :cond_1a

    .line 136
    iput-boolean v9, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    goto :goto_1a

    .end local v2    # "holdTimeMilliseconds":J
    :cond_6f
    move v8, v9

    .line 132
    goto :goto_58

    .line 144
    .end local v0    # "currentTimeMilliseconds":J
    .end local v5    # "triggerHoldMaximumDistance":F
    :pswitch_71
    invoke-virtual {v4}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v6

    .line 146
    .local v6, "upTimeMilliseconds":J
    iget v5, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMaximumDistance:F

    .line 147
    .restart local v5    # "triggerHoldMaximumDistance":F
    iget-boolean v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    if-nez v10, :cond_b1

    iget v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownX:F

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getX()F

    move-result v11

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v5

    if-gtz v10, :cond_b1

    iget v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownY:F

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v11

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v5

    if-gtz v10, :cond_b1

    :goto_99
    iput-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    .line 148
    iget-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHold:Z

    if-nez v8, :cond_a3

    iget-boolean v8, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mMaximumDistanceExceeded:Z

    if-nez v8, :cond_1a

    .line 149
    :cond_a3
    iget-wide v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mDownTimeMilliseconds:J

    sub-long v2, v6, v10

    .line 150
    .restart local v2    # "holdTimeMilliseconds":J
    iget-wide v10, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMinimumMilliseconds:J

    cmp-long v8, v2, v10

    if-ltz v8, :cond_1a

    .line 151
    iput-boolean v9, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerOnHoldFinished:Z

    goto/16 :goto_1a

    .end local v2    # "holdTimeMilliseconds":J
    :cond_b1
    move v8, v9

    .line 147
    goto :goto_99

    .line 120
    nop

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_71
        :pswitch_30
        :pswitch_71
    .end packed-switch
.end method

.method public onUpdate(F)V
    .registers 3
    .param p1, "pSecondsElapsed"    # F

    .prologue
    .line 105
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTimerHandler:Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    invoke-virtual {v0, p1}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;->onUpdate(F)V

    .line 106
    return-void
.end method

.method public reset()V
    .registers 2

    .prologue
    .line 110
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTimerHandler:Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;->reset()V

    .line 111
    return-void
.end method

.method public setTriggerHoldMaximumDistance(F)V
    .registers 2
    .param p1, "pTriggerHoldMaximumDistance"    # F

    .prologue
    .line 92
    iput p1, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMaximumDistance:F

    .line 93
    return-void
.end method

.method public setTriggerHoldMinimumMilliseconds(J)V
    .registers 3
    .param p1, "pTriggerHoldMinimumMilliseconds"    # J

    .prologue
    .line 84
    iput-wide p1, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->mTriggerHoldMinimumMilliseconds:J

    .line 85
    return-void
.end method

###### Class org.anddev.andengine.input.touch.detector.HoldDetector.AnonymousClass1 (org.anddev.andengine.input.touch.detector.HoldDetector$1)
.class Lorg/anddev/andengine/input/touch/detector/HoldDetector$1;
.super Ljava/lang/Object;
.source "HoldDetector.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/input/touch/detector/HoldDetector;-><init>(JFFLorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/anddev/andengine/input/touch/detector/HoldDetector;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/input/touch/detector/HoldDetector;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector$1;->this$0:Lorg/anddev/andengine/input/touch/detector/HoldDetector;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 3
    .param p1, "pTimerHandler"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 70
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/HoldDetector$1;->this$0:Lorg/anddev/andengine/input/touch/detector/HoldDetector;

    invoke-virtual {v0}, Lorg/anddev/andengine/input/touch/detector/HoldDetector;->fireListener()V

    .line 71
    return-void
.end method

###### Class org.anddev.andengine.input.touch.detector.HoldDetector.IHoldDetectorListener (org.anddev.andengine.input.touch.detector.HoldDetector$IHoldDetectorListener)
.class public interface abstract Lorg/anddev/andengine/input/touch/detector/HoldDetector$IHoldDetectorListener;
.super Ljava/lang/Object;
.source "HoldDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/input/touch/detector/HoldDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IHoldDetectorListener"
.end annotation


# virtual methods
.method public abstract onHold(Lorg/anddev/andengine/input/touch/detector/HoldDetector;JFF)V
.end method

.method public abstract onHoldFinished(Lorg/anddev/andengine/input/touch/detector/HoldDetector;JFF)V
.end method
