###### Class org.anddev.andengine.input.touch.detector.SurfaceGestureDetector (org.anddev.andengine.input.touch.detector.SurfaceGestureDetector)
.class public abstract Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;
.super Lorg/anddev/andengine/input/touch/detector/BaseDetector;
.source "SurfaceGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;,
        Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$SurfaceGestureDetectorAdapter;
    }
.end annotation


# static fields
.field private static final SWIPE_MIN_DISTANCE_DEFAULT:F = 120.0f


# instance fields
.field private final mGestureDetector:Landroid/view/GestureDetector;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 35
    const/high16 v0, 0x42f00000    # 120.0f

    invoke-direct {p0, v0}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;-><init>(F)V

    .line 36
    return-void
.end method

.method public constructor <init>(F)V
    .registers 4
    .param p1, "pSwipeMinDistance"    # F

    .prologue
    .line 38
    invoke-direct {p0}, Lorg/anddev/andengine/input/touch/detector/BaseDetector;-><init>()V

    .line 39
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;

    invoke-direct {v1, p0, p1}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;-><init>(Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;F)V

    invoke-direct {v0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->mGestureDetector:Landroid/view/GestureDetector;

    .line 40
    return-void
.end method


# virtual methods
.method protected abstract onDoubleTap()Z
.end method

.method public onManagedTouchEvent(Lorg/anddev/andengine/input/touch/TouchEvent;)Z
    .registers 4
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;

    .prologue
    .line 59
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method protected abstract onSingleTap()Z
.end method

.method protected abstract onSwipeDown()Z
.end method

.method protected abstract onSwipeLeft()Z
.end method

.method protected abstract onSwipeRight()Z
.end method

.method protected abstract onSwipeUp()Z
.end method

###### Class org.anddev.andengine.input.touch.detector.SurfaceGestureDetector.InnerOnGestureDetectorListener (org.anddev.andengine.input.touch.detector.SurfaceGestureDetector$InnerOnGestureDetectorListener)
.class Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SurfaceGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InnerOnGestureDetectorListener"
.end annotation


# instance fields
.field private final mSwipeMinDistance:F

.field final synthetic this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;F)V
    .registers 3
    .param p2, "pSwipeMinDistance"    # F

    .prologue
    .line 85
    iput-object p1, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 86
    iput p2, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->mSwipeMinDistance:F

    .line 87
    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    .line 104
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-virtual {v0}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->onDoubleTap()Z

    move-result v0

    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 10
    .param p1, "pMotionEventStart"    # Landroid/view/MotionEvent;
    .param p2, "pMotionEventEnd"    # Landroid/view/MotionEvent;
    .param p3, "pVelocityX"    # F
    .param p4, "pVelocityY"    # F

    .prologue
    const/4 v2, 0x0

    .line 109
    iget v1, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->mSwipeMinDistance:F

    .line 111
    .local v1, "swipeMinDistance":F
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_26

    const/4 v0, 0x1

    .line 113
    .local v0, "isHorizontalFling":Z
    :goto_10
    if-eqz v0, :cond_3c

    .line 114
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v3, v4

    cmpl-float v3, v3, v1

    if-lez v3, :cond_28

    .line 115
    iget-object v2, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-virtual {v2}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->onSwipeLeft()Z

    move-result v2

    .line 127
    :cond_25
    :goto_25
    return v2

    .end local v0    # "isHorizontalFling":Z
    :cond_26
    move v0, v2

    .line 111
    goto :goto_10

    .line 116
    .restart local v0    # "isHorizontalFling":Z
    :cond_28
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v3, v4

    cmpl-float v3, v3, v1

    if-lez v3, :cond_25

    .line 117
    iget-object v2, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-virtual {v2}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->onSwipeRight()Z

    move-result v2

    goto :goto_25

    .line 120
    :cond_3c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    cmpl-float v3, v3, v1

    if-lez v3, :cond_50

    .line 121
    iget-object v2, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-virtual {v2}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->onSwipeUp()Z

    move-result v2

    goto :goto_25

    .line 122
    :cond_50
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    cmpl-float v3, v3, v1

    if-lez v3, :cond_25

    .line 123
    iget-object v2, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-virtual {v2}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->onSwipeDown()Z

    move-result v2

    goto :goto_25
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "pMotionEvent"    # Landroid/view/MotionEvent;

    .prologue
    .line 99
    iget-object v0, p0, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$InnerOnGestureDetectorListener;->this$0:Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;

    invoke-virtual {v0}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;->onSingleTap()Z

    move-result v0

    return v0
.end method

###### Class org.anddev.andengine.input.touch.detector.SurfaceGestureDetector.SurfaceGestureDetectorAdapter (org.anddev.andengine.input.touch.detector.SurfaceGestureDetector$SurfaceGestureDetectorAdapter)
.class public Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector$SurfaceGestureDetectorAdapter;
.super Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;
.source "SurfaceGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SurfaceGestureDetectorAdapter"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 139
    invoke-direct {p0}, Lorg/anddev/andengine/input/touch/detector/SurfaceGestureDetector;-><init>()V

    return-void
.end method


# virtual methods
.method protected onDoubleTap()Z
    .registers 2

    .prologue
    .line 162
    const/4 v0, 0x0

    return v0
.end method

.method protected onSingleTap()Z
    .registers 2

    .prologue
    .line 167
    const/4 v0, 0x0

    return v0
.end method

.method protected onSwipeDown()Z
    .registers 2

    .prologue
    .line 172
    const/4 v0, 0x0

    return v0
.end method

.method protected onSwipeLeft()Z
    .registers 2

    .prologue
    .line 177
    const/4 v0, 0x0

    return v0
.end method

.method protected onSwipeRight()Z
    .registers 2

    .prologue
    .line 182
    const/4 v0, 0x0

    return v0
.end method

.method protected onSwipeUp()Z
    .registers 2

    .prologue
    .line 187
    const/4 v0, 0x0

    return v0
.end method
