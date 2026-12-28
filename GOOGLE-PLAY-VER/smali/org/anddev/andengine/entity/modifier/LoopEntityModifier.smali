###### Class org.anddev.andengine.entity.modifier.LoopEntityModifier (org.anddev.andengine.entity.modifier.LoopEntityModifier)
.class public Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;
.super Lorg/anddev/andengine/util/modifier/LoopModifier;
.source "LoopEntityModifier.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/entity/modifier/LoopEntityModifier$ILoopEntityModifierListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/anddev/andengine/util/modifier/LoopModifier",
        "<",
        "Lorg/anddev/andengine/entity/IEntity;",
        ">;",
        "Lorg/anddev/andengine/entity/modifier/IEntityModifier;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;ILorg/anddev/andengine/entity/modifier/LoopEntityModifier$ILoopEntityModifierListener;Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V
    .registers 5
    .param p1, "pEntityModifierListener"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;
    .param p2, "pLoopCount"    # I
    .param p3, "pLoopModifierListener"    # Lorg/anddev/andengine/entity/modifier/LoopEntityModifier$ILoopEntityModifierListener;
    .param p4, "pEntityModifier"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    .prologue
    .line 43
    invoke-direct {p0, p4, p2, p3, p1}, Lorg/anddev/andengine/util/modifier/LoopModifier;-><init>(Lorg/anddev/andengine/util/modifier/IModifier;ILorg/anddev/andengine/util/modifier/LoopModifier$ILoopModifierListener;Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;)V

    .line 44
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V
    .registers 2
    .param p1, "pEntityModifier"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lorg/anddev/andengine/util/modifier/LoopModifier;-><init>(Lorg/anddev/andengine/util/modifier/IModifier;)V

    .line 28
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;I)V
    .registers 3
    .param p1, "pEntityModifier"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier;
    .param p2, "pLoopCount"    # I

    .prologue
    .line 31
    invoke-direct {p0, p1, p2}, Lorg/anddev/andengine/util/modifier/LoopModifier;-><init>(Lorg/anddev/andengine/util/modifier/IModifier;I)V

    .line 32
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;ILorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;)V
    .registers 4
    .param p1, "pEntityModifier"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier;
    .param p2, "pLoopCount"    # I
    .param p3, "pEntityModifierListener"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;

    .prologue
    .line 39
    invoke-direct {p0, p1, p2, p3}, Lorg/anddev/andengine/util/modifier/LoopModifier;-><init>(Lorg/anddev/andengine/util/modifier/IModifier;ILorg/anddev/andengine/util/modifier/IModifier$IModifierListener;)V

    .line 40
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;ILorg/anddev/andengine/entity/modifier/LoopEntityModifier$ILoopEntityModifierListener;)V
    .registers 4
    .param p1, "pEntityModifier"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier;
    .param p2, "pLoopCount"    # I
    .param p3, "pLoopModifierListener"    # Lorg/anddev/andengine/entity/modifier/LoopEntityModifier$ILoopEntityModifierListener;

    .prologue
    .line 35
    invoke-direct {p0, p1, p2, p3}, Lorg/anddev/andengine/util/modifier/LoopModifier;-><init>(Lorg/anddev/andengine/util/modifier/IModifier;ILorg/anddev/andengine/util/modifier/LoopModifier$ILoopModifierListener;)V

    .line 36
    return-void
.end method

.method protected constructor <init>(Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;)V
    .registers 2
    .param p1, "pLoopEntityModifier"    # Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 47
    invoke-direct {p0, p1}, Lorg/anddev/andengine/util/modifier/LoopModifier;-><init>(Lorg/anddev/andengine/util/modifier/LoopModifier;)V

    .line 48
    return-void
.end method


# virtual methods
.method public bridge synthetic deepCopy()Lorg/anddev/andengine/entity/modifier/IEntityModifier;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;->deepCopy()Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    move-result-object v0

    return-object v0
.end method

.method public deepCopy()Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 52
    new-instance v0, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    invoke-direct {v0, p0}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;)V

    return-object v0
.end method

.method public bridge synthetic deepCopy()Lorg/anddev/andengine/util/modifier/IModifier;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;->deepCopy()Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic deepCopy()Lorg/anddev/andengine/util/modifier/LoopModifier;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;->deepCopy()Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    move-result-object v0

    return-object v0
.end method

###### Class org.anddev.andengine.entity.modifier.LoopEntityModifier.ILoopEntityModifierListener (org.anddev.andengine.entity.modifier.LoopEntityModifier$ILoopEntityModifierListener)
.class public interface abstract Lorg/anddev/andengine/entity/modifier/LoopEntityModifier$ILoopEntityModifierListener;
.super Ljava/lang/Object;
.source "LoopEntityModifier.java"

# interfaces
.implements Lorg/anddev/andengine/util/modifier/LoopModifier$ILoopModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ILoopEntityModifierListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/modifier/LoopModifier$ILoopModifierListener",
        "<",
        "Lorg/anddev/andengine/entity/IEntity;",
        ">;"
    }
.end annotation
