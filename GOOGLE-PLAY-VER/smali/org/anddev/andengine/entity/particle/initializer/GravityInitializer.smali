###### Class org.anddev.andengine.entity.particle.initializer.GravityInitializer (org.anddev.andengine.entity.particle.initializer.GravityInitializer)
.class public Lorg/anddev/andengine/entity/particle/initializer/GravityInitializer;
.super Lorg/anddev/andengine/entity/particle/initializer/AccelerationInitializer;
.source "GravityInitializer.java"


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 26
    const/4 v0, 0x0

    const v1, 0x411ce80a

    invoke-direct {p0, v0, v1}, Lorg/anddev/andengine/entity/particle/initializer/AccelerationInitializer;-><init>(FF)V

    .line 27
    return-void
.end method
