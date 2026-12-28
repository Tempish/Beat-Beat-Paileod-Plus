###### Class org.anddev.andengine.engine.handler.IUpdateHandler (org.anddev.andengine.engine.handler.IUpdateHandler)
.class public interface abstract Lorg/anddev/andengine/engine/handler/IUpdateHandler;
.super Ljava/lang/Object;
.source "IUpdateHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/engine/handler/IUpdateHandler$IUpdateHandlerMatcher;
    }
.end annotation


# virtual methods
.method public abstract onUpdate(F)V
.end method

.method public abstract reset()V
.end method

###### Class org.anddev.andengine.engine.handler.IUpdateHandler.IUpdateHandlerMatcher (org.anddev.andengine.engine.handler.IUpdateHandler$IUpdateHandlerMatcher)
.class public interface abstract Lorg/anddev/andengine/engine/handler/IUpdateHandler$IUpdateHandlerMatcher;
.super Ljava/lang/Object;
.source "IUpdateHandler.java"

# interfaces
.implements Lorg/anddev/andengine/util/IMatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/engine/handler/IUpdateHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IUpdateHandlerMatcher"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/IMatcher",
        "<",
        "Lorg/anddev/andengine/engine/handler/IUpdateHandler;",
        ">;"
    }
.end annotation
