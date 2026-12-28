###### Class org.anddev.andengine.util.modifier.IModifier (org.anddev.andengine.util.modifier.IModifier)
.class public interface abstract Lorg/anddev/andengine/util/modifier/IModifier;
.super Ljava/lang/Object;
.source "IModifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;,
        Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final MODIFIER_COMPARATOR_DURATION_DESCENDING:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator",
            "<",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<*>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 18
    new-instance v0, Lorg/anddev/andengine/util/modifier/IModifier$1;

    invoke-direct {v0}, Lorg/anddev/andengine/util/modifier/IModifier$1;-><init>()V

    sput-object v0, Lorg/anddev/andengine/util/modifier/IModifier;->MODIFIER_COMPARATOR_DURATION_DESCENDING:Ljava/util/Comparator;

    .line 13
    return-void
.end method


# virtual methods
.method public abstract addModifierListener(Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener",
            "<TT;>;)V"
        }
    .end annotation
.end method

.method public abstract deepCopy()Lorg/anddev/andengine/util/modifier/IModifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation
.end method

.method public abstract getDuration()F
.end method

.method public abstract getSecondsElapsed()F
.end method

.method public abstract isFinished()Z
.end method

.method public abstract isRemoveWhenFinished()Z
.end method

.method public abstract onUpdate(FLjava/lang/Object;)F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FTT;)F"
        }
    .end annotation
.end method

.method public abstract removeModifierListener(Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener",
            "<TT;>;)Z"
        }
    .end annotation
.end method

.method public abstract reset()V
.end method

.method public abstract setRemoveWhenFinished(Z)V
.end method

###### Class org.anddev.andengine.util.modifier.IModifier.AnonymousClass1 (org.anddev.andengine.util.modifier.IModifier$1)
.class Lorg/anddev/andengine/util/modifier/IModifier$1;
.super Ljava/lang/Object;
.source "IModifier.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/modifier/IModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lorg/anddev/andengine/util/modifier/IModifier",
        "<*>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/util/modifier/IModifier;

    invoke-virtual {p0, p1, p2}, Lorg/anddev/andengine/util/modifier/IModifier$1;->compare(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/util/modifier/IModifier;)I

    move-result v0

    return v0
.end method

.method public compare(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/util/modifier/IModifier;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<*>;",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<*>;)I"
        }
    .end annotation

    .prologue
    .line 21
    .local p1, "pModifierA":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<*>;"
    .local p2, "pModifierB":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<*>;"
    invoke-interface {p1}, Lorg/anddev/andengine/util/modifier/IModifier;->getDuration()F

    move-result v0

    .line 22
    .local v0, "durationA":F
    invoke-interface {p2}, Lorg/anddev/andengine/util/modifier/IModifier;->getDuration()F

    move-result v1

    .line 24
    .local v1, "durationB":F
    cmpg-float v2, v0, v1

    if-gez v2, :cond_e

    .line 25
    const/4 v2, 0x1

    .line 29
    :goto_d
    return v2

    .line 26
    :cond_e
    cmpl-float v2, v0, v1

    if-lez v2, :cond_14

    .line 27
    const/4 v2, -0x1

    goto :goto_d

    .line 29
    :cond_14
    const/4 v2, 0x0

    goto :goto_d
.end method

###### Class org.anddev.andengine.util.modifier.IModifier.DeepCopyNotSupportedException (org.anddev.andengine.util.modifier.IModifier$DeepCopyNotSupportedException)
.class public Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
.super Ljava/lang/RuntimeException;
.source "IModifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/modifier/IModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DeepCopyNotSupportedException"
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x5104de4bc5de1eb8L


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 71
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method

###### Class org.anddev.andengine.util.modifier.IModifier.IModifierListener (org.anddev.andengine.util.modifier.IModifier$IModifierListener)
.class public interface abstract Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;
.super Ljava/lang/Object;
.source "IModifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/modifier/IModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IModifierListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<TT;>;TT;)V"
        }
    .end annotation
.end method

.method public abstract onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<TT;>;TT;)V"
        }
    .end annotation
.end method
