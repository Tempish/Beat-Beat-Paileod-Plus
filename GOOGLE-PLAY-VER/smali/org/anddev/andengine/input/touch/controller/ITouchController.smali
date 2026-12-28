###### Class org.anddev.andengine.input.touch.controller.ITouchController (org.anddev.andengine.input.touch.controller.ITouchController)
.class public interface abstract Lorg/anddev/andengine/input/touch/controller/ITouchController;
.super Ljava/lang/Object;
.source "ITouchController.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/IUpdateHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/input/touch/controller/ITouchController$ITouchEventCallback;
    }
.end annotation


# virtual methods
.method public abstract applyTouchOptions(Lorg/anddev/andengine/engine/options/TouchOptions;)V
.end method

.method public abstract onHandleMotionEvent(Landroid/view/MotionEvent;)Z
.end method

.method public abstract setTouchEventCallback(Lorg/anddev/andengine/input/touch/controller/ITouchController$ITouchEventCallback;)V
.end method

###### Class org.anddev.andengine.input.touch.controller.ITouchController.ITouchEventCallback (org.anddev.andengine.input.touch.controller.ITouchController$ITouchEventCallback)
.class public interface abstract Lorg/anddev/andengine/input/touch/controller/ITouchController$ITouchEventCallback;
.super Ljava/lang/Object;
.source "ITouchController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/input/touch/controller/ITouchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ITouchEventCallback"
.end annotation


# virtual methods
.method public abstract onTouchEvent(Lorg/anddev/andengine/input/touch/TouchEvent;)Z
.end method
