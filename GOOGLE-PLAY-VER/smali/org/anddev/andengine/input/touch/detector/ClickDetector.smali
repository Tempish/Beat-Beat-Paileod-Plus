###### Class org.anddev.andengine.input.touch.detector.ClickDetector (org.anddev.andengine.input.touch.detector.ClickDetector)
.class public Lorg/anddev/andengine/input/touch/detector/ClickDetector;
.super Lorg/anddev/andengine/input/touch/detector/BaseDetector;
.source "ClickDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;
    }
.end annotation


# static fields
.field private static final TRIGGER_CLICK_MAXIMUM_MILLISECONDS_DEFAULT:J = 0xc8L


# instance fields
.field private final mClickDetectorListener:Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;

.field private mDownTimeMilliseconds:J

.field private mTriggerClickMaximumMilliseconds:J


# direct methods
.method public constructor <init>(JLorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;)V
    .registers 6
    .param p1, "pTriggerClickMaximumMilliseconds"    # J
    .param p3, "pClickDetectorListener"    # Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;

    .prologue
    .line 38
    invoke-direct {p0}, Lorg/anddev/andengine/input/touch/detector/BaseDetector;-><init>()V

    .line 28
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mDownTimeMilliseconds:J

    .line 39
    iput-wide p1, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mTriggerClickMaximumMilliseconds:J

    .line 40
    iput-object p3, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mClickDetectorListener:Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;

    .line 41
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;)V
    .registers 4
    .param p1, "pClickDetectorListener"    # Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;

    .prologue
    .line 35
    const-wide/16 v0, 0xc8

    invoke-direct {p0, v0, v1, p1}, Lorg/anddev/andengine/input/touch/detector/ClickDetector;-><init>(JLorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;)V

    .line 36
    return-void
.end method


# virtual methods
.method public getTriggerClickMaximumMilliseconds()J
    .registers 3

    .prologue
    .line 48
    iget-wide v0, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mTriggerClickMaximumMilliseconds:J

    return-wide v0
.end method

.method public onManagedTouchEvent(Lorg/anddev/andengine/input/touch/TouchEvent;)Z
    .registers 9
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;

    .prologue
    const/4 v2, 0x1

    .line 61
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v3

    packed-switch v3, :pswitch_data_32

    .line 75
    :pswitch_8
    const/4 v2, 0x0

    :cond_9
    :goto_9
    return v2

    .line 63
    :pswitch_a
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mDownTimeMilliseconds:J

    goto :goto_9

    .line 67
    :pswitch_15
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    .line 69
    .local v0, "upTimeMilliseconds":J
    iget-wide v3, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mDownTimeMilliseconds:J

    sub-long v3, v0, v3

    iget-wide v5, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mTriggerClickMaximumMilliseconds:J

    cmp-long v3, v3, v5

    if-gtz v3, :cond_9

    .line 70
    const-wide/high16 v3, -0x8000000000000000L

    iput-wide v3, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mDownTimeMilliseconds:J

    .line 71
    iget-object v3, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mClickDetectorListener:Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;

    invoke-interface {v3, p0, p1}, Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;->onClick(Lorg/anddev/andengine/input/touch/detector/ClickDetector;Lorg/anddev/andengine/input/touch/TouchEvent;)V

    goto :goto_9

    .line 61
    nop

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_a
        :pswitch_15
        :pswitch_8
        :pswitch_15
    .end packed-switch
.end method

.method public setTriggerClickMaximumMilliseconds(J)V
    .registers 3
    .param p1, "pClickMaximumMilliseconds"    # J

    .prologue
    .line 52
    iput-wide p1, p0, Lorg/anddev/andengine/input/touch/detector/ClickDetector;->mTriggerClickMaximumMilliseconds:J

    .line 53
    return-void
.end method

###### Class org.anddev.andengine.input.touch.detector.ClickDetector.IClickDetectorListener (org.anddev.andengine.input.touch.detector.ClickDetector$IClickDetectorListener)
.class public interface abstract Lorg/anddev/andengine/input/touch/detector/ClickDetector$IClickDetectorListener;
.super Ljava/lang/Object;
.source "ClickDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/input/touch/detector/ClickDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IClickDetectorListener"
.end annotation


# virtual methods
.method public abstract onClick(Lorg/anddev/andengine/input/touch/detector/ClickDetector;Lorg/anddev/andengine/input/touch/TouchEvent;)V
.end method
