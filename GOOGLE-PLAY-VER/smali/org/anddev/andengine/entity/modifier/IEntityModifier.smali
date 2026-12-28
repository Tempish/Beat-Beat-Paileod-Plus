###### Class org.anddev.andengine.entity.modifier.IEntityModifier (org.anddev.andengine.entity.modifier.IEntityModifier)
.class public interface abstract Lorg/anddev/andengine/entity/modifier/IEntityModifier;
.super Ljava/lang/Object;
.source "IEntityModifier.java"

# interfaces
.implements Lorg/anddev/andengine/util/modifier/IModifier;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;,
        Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierMatcher;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/modifier/IModifier",
        "<",
        "Lorg/anddev/andengine/entity/IEntity;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract deepCopy()Lorg/anddev/andengine/entity/modifier/IEntityModifier;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation
.end method

###### Class org.anddev.andengine.entity.modifier.IEntityModifier.IEntityModifierListener (org.anddev.andengine.entity.modifier.IEntityModifier$IEntityModifierListener)
.class public interface abstract Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;
.super Ljava/lang/Object;
.source "IEntityModifier.java"

# interfaces
.implements Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/entity/modifier/IEntityModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IEntityModifierListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener",
        "<",
        "Lorg/anddev/andengine/entity/IEntity;",
        ">;"
    }
.end annotation

###### Class org.anddev.andengine.entity.modifier.IEntityModifier.IEntityModifierMatcher (org.anddev.andengine.entity.modifier.IEntityModifier$IEntityModifierMatcher)
.class public interface abstract Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierMatcher;
.super Ljava/lang/Object;
.source "IEntityModifier.java"

# interfaces
.implements Lorg/anddev/andengine/util/IMatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/entity/modifier/IEntityModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IEntityModifierMatcher"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/IMatcher",
        "<",
        "Lorg/anddev/andengine/util/modifier/IModifier",
        "<",
        "Lorg/anddev/andengine/entity/IEntity;",
        ">;>;"
    }
.end annotation
