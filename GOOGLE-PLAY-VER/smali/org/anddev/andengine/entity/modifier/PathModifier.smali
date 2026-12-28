###### Class org.anddev.andengine.entity.modifier.PathModifier (org.anddev.andengine.entity.modifier.PathModifier)
.class public Lorg/anddev/andengine/entity/modifier/PathModifier;
.super Lorg/anddev/andengine/entity/modifier/EntityModifier;
.source "PathModifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;,
        Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    }
.end annotation


# instance fields
.field private final mPath:Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

.field private mPathModifierListener:Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

.field private final mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/anddev/andengine/util/modifier/SequenceModifier",
            "<",
            "Lorg/anddev/andengine/entity/IEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;)V
    .registers 9
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    .prologue
    const/4 v3, 0x0

    .line 38
    sget-object v5, Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;->DEFAULT:Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, v3

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 39
    return-void
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;)V
    .registers 10
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pEntityModiferListener"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;

    .prologue
    .line 46
    const/4 v4, 0x0

    sget-object v5, Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;->DEFAULT:Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 47
    return-void
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;)V
    .registers 11
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pEntityModiferListener"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;
    .param p4, "pPathModifierListener"    # Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .prologue
    .line 62
    sget-object v5, Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;->DEFAULT:Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 63
    return-void
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V
    .registers 23
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pEntityModiferListener"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;
    .param p4, "pPathModifierListener"    # Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;
    .param p5, "pEaseFunction"    # Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .prologue
    .line 66
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct {v0, v1}, Lorg/anddev/andengine/entity/modifier/EntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;)V

    .line 67
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getSize()I

    move-result v15

    .line 69
    .local v15, "pathSize":I
    const/4 v2, 0x2

    if-ge v15, v2, :cond_16

    .line 70
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Path needs at least 2 waypoints!"

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 73
    :cond_16
    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPath:Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    .line 74
    move-object/from16 v0, p4

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPathModifierListener:Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    .line 76
    add-int/lit8 v2, v15, -0x1

    new-array v14, v2, [Lorg/anddev/andengine/entity/modifier/MoveModifier;

    .line 78
    .local v14, "moveModifiers":[Lorg/anddev/andengine/entity/modifier/MoveModifier;
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getCoordinatesX()[F

    move-result-object v10

    .line 79
    .local v10, "coordinatesX":[F
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getCoordinatesY()[F

    move-result-object v11

    .line 81
    .local v11, "coordinatesY":[F
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getLength()F

    move-result v2

    div-float v16, v2, p1

    .line 83
    .local v16, "velocity":F
    array-length v13, v14

    .line 84
    .local v13, "modifierCount":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_36
    if-lt v12, v13, :cond_50

    .line 91
    new-instance v2, Lorg/anddev/andengine/util/modifier/SequenceModifier;

    .line 92
    new-instance v4, Lorg/anddev/andengine/entity/modifier/PathModifier$1;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Lorg/anddev/andengine/entity/modifier/PathModifier$1;-><init>(Lorg/anddev/andengine/entity/modifier/PathModifier;)V

    .line 107
    new-instance v5, Lorg/anddev/andengine/entity/modifier/PathModifier$2;

    move-object/from16 v0, p0

    invoke-direct {v5, v0}, Lorg/anddev/andengine/entity/modifier/PathModifier$2;-><init>(Lorg/anddev/andengine/entity/modifier/PathModifier;)V

    .line 124
    invoke-direct {v2, v4, v5, v14}, Lorg/anddev/andengine/util/modifier/SequenceModifier;-><init>(Lorg/anddev/andengine/util/modifier/SequenceModifier$ISubSequenceModifierListener;Lorg/anddev/andengine/util/modifier/IModifier$IModifierListener;[Lorg/anddev/andengine/util/modifier/IModifier;)V

    .line 91
    move-object/from16 v0, p0

    iput-object v2, v0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    .line 126
    return-void

    .line 85
    :cond_50
    move-object/from16 v0, p2

    invoke-virtual {v0, v12}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getSegmentLength(I)F

    move-result v2

    div-float v3, v2, v16

    .line 86
    .local v3, "duration":F
    new-instance v2, Lorg/anddev/andengine/entity/modifier/MoveModifier;

    aget v4, v10, v12

    add-int/lit8 v5, v12, 0x1

    aget v5, v10, v5

    aget v6, v11, v12

    add-int/lit8 v7, v12, 0x1

    aget v7, v11, v7

    const/4 v8, 0x0

    move-object/from16 v9, p5

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/MoveModifier;-><init>(FFFFFLorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v2, v14, v12

    .line 84
    add-int/lit8 v12, v12, 0x1

    goto :goto_36
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V
    .registers 11
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pEntityModiferListener"    # Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;
    .param p4, "pEaseFunction"    # Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    .prologue
    .line 58
    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 59
    return-void
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;)V
    .registers 10
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pPathModifierListener"    # Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    .prologue
    .line 50
    const/4 v3, 0x0

    sget-object v5, Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;->DEFAULT:Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 51
    return-void
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V
    .registers 11
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pPathModifierListener"    # Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;
    .param p4, "pEaseFunction"    # Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    .prologue
    .line 54
    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 55
    return-void
.end method

.method public constructor <init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V
    .registers 10
    .param p1, "pDuration"    # F
    .param p2, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .param p3, "pEaseFunction"    # Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;

    .prologue
    const/4 v3, 0x0

    .line 42
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, v3

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 43
    return-void
.end method

.method protected constructor <init>(Lorg/anddev/andengine/entity/modifier/PathModifier;)V
    .registers 3
    .param p1, "pPathModifier"    # Lorg/anddev/andengine/entity/modifier/PathModifier;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 128
    invoke-direct {p0}, Lorg/anddev/andengine/entity/modifier/EntityModifier;-><init>()V

    .line 129
    iget-object v0, p1, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPath:Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->deepCopy()Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    move-result-object v0

    iput-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPath:Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    .line 130
    iget-object v0, p1, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    invoke-virtual {v0}, Lorg/anddev/andengine/util/modifier/SequenceModifier;->deepCopy()Lorg/anddev/andengine/util/modifier/SequenceModifier;

    move-result-object v0

    iput-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    .line 131
    return-void
.end method

.method static synthetic access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPathModifierListener:Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    return-object v0
.end method

.method static synthetic access$4(Lorg/anddev/andengine/entity/modifier/PathModifier;Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/entity/modifier/PathModifier;->onModifierStarted(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$5(Lorg/anddev/andengine/entity/modifier/PathModifier;Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/entity/modifier/PathModifier;->onModifierFinished(Ljava/lang/Object;)V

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
    invoke-virtual {p0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->deepCopy()Lorg/anddev/andengine/entity/modifier/PathModifier;

    move-result-object v0

    return-object v0
.end method

.method public deepCopy()Lorg/anddev/andengine/entity/modifier/PathModifier;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 135
    new-instance v0, Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-direct {v0, p0}, Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(Lorg/anddev/andengine/entity/modifier/PathModifier;)V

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
    invoke-virtual {p0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->deepCopy()Lorg/anddev/andengine/entity/modifier/PathModifier;

    move-result-object v0

    return-object v0
.end method

.method public getDuration()F
    .registers 2

    .prologue
    .line 162
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    invoke-virtual {v0}, Lorg/anddev/andengine/util/modifier/SequenceModifier;->getDuration()F

    move-result v0

    return v0
.end method

.method public getPath()Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .registers 2

    .prologue
    .line 143
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPath:Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    return-object v0
.end method

.method public getPathModifierListener()Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;
    .registers 2

    .prologue
    .line 166
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPathModifierListener:Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    return-object v0
.end method

.method public getSecondsElapsed()F
    .registers 2

    .prologue
    .line 157
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    invoke-virtual {v0}, Lorg/anddev/andengine/util/modifier/SequenceModifier;->getSecondsElapsed()F

    move-result v0

    return v0
.end method

.method public isFinished()Z
    .registers 2

    .prologue
    .line 152
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    invoke-virtual {v0}, Lorg/anddev/andengine/util/modifier/SequenceModifier;->isFinished()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic onUpdate(FLjava/lang/Object;)F
    .registers 4

    .prologue
    .line 1
    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier;->onUpdate(FLorg/anddev/andengine/entity/IEntity;)F

    move-result v0

    return v0
.end method

.method public onUpdate(FLorg/anddev/andengine/entity/IEntity;)F
    .registers 4
    .param p1, "pSecondsElapsed"    # F
    .param p2, "pEntity"    # Lorg/anddev/andengine/entity/IEntity;

    .prologue
    .line 180
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    invoke-virtual {v0, p1, p2}, Lorg/anddev/andengine/util/modifier/SequenceModifier;->onUpdate(FLjava/lang/Object;)F

    move-result v0

    return v0
.end method

.method public reset()V
    .registers 2

    .prologue
    .line 175
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mSequenceModifier:Lorg/anddev/andengine/util/modifier/SequenceModifier;

    invoke-virtual {v0}, Lorg/anddev/andengine/util/modifier/SequenceModifier;->reset()V

    .line 176
    return-void
.end method

.method public setPathModifierListener(Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;)V
    .registers 2
    .param p1, "pPathModifierListener"    # Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    .prologue
    .line 170
    iput-object p1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier;->mPathModifierListener:Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    .line 171
    return-void
.end method

###### Class org.anddev.andengine.entity.modifier.PathModifier.AnonymousClass1 (org.anddev.andengine.entity.modifier.PathModifier$1)
.class Lorg/anddev/andengine/entity/modifier/PathModifier$1;
.super Ljava/lang/Object;
.source "PathModifier.java"

# interfaces
.implements Lorg/anddev/andengine/util/modifier/SequenceModifier$ISubSequenceModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/modifier/SequenceModifier$ISubSequenceModifierListener",
        "<",
        "Lorg/anddev/andengine/entity/IEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/entity/modifier/PathModifier;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onSubSequenceFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;I)V
    .registers 4

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2, p3}, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->onSubSequenceFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;I)V

    return-void
.end method

.method public onSubSequenceFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;I)V
    .registers 6
    .param p2, "pEntity"    # Lorg/anddev/andengine/entity/IEntity;
    .param p3, "pIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<",
            "Lorg/anddev/andengine/entity/IEntity;",
            ">;",
            "Lorg/anddev/andengine/entity/IEntity;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 102
    .local p1, "pEntityModifier":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 103
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    iget-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-interface {v0, v1, p2, p3}, Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;->onPathWaypointFinished(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;I)V

    .line 105
    :cond_13
    return-void
.end method

.method public bridge synthetic onSubSequenceStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;I)V
    .registers 4

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2, p3}, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->onSubSequenceStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;I)V

    return-void
.end method

.method public onSubSequenceStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;I)V
    .registers 6
    .param p2, "pEntity"    # Lorg/anddev/andengine/entity/IEntity;
    .param p3, "pIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<",
            "Lorg/anddev/andengine/entity/IEntity;",
            ">;",
            "Lorg/anddev/andengine/entity/IEntity;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 95
    .local p1, "pModifier":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 96
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    iget-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$1;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-interface {v0, v1, p2, p3}, Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;->onPathWaypointStarted(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;I)V

    .line 98
    :cond_13
    return-void
.end method

###### Class org.anddev.andengine.entity.modifier.PathModifier.AnonymousClass2 (org.anddev.andengine.entity.modifier.PathModifier$2)
.class Lorg/anddev/andengine/entity/modifier/PathModifier$2;
.super Ljava/lang/Object;
.source "PathModifier.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/entity/modifier/PathModifier;-><init>(FLorg/anddev/andengine/entity/modifier/PathModifier$Path;Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;Lorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/entity/modifier/PathModifier;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 5
    .param p2, "pEntity"    # Lorg/anddev/andengine/entity/IEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<",
            "Lorg/anddev/andengine/entity/IEntity;",
            ">;",
            "Lorg/anddev/andengine/entity/IEntity;",
            ")V"
        }
    .end annotation

    .prologue
    .line 118
    .local p1, "pEntityModifier":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$5(Lorg/anddev/andengine/entity/modifier/PathModifier;Ljava/lang/Object;)V

    .line 119
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 120
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    iget-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-interface {v0, v1, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;->onPathFinished(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;)V

    .line 122
    :cond_18
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 5
    .param p2, "pEntity"    # Lorg/anddev/andengine/entity/IEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/util/modifier/IModifier",
            "<",
            "Lorg/anddev/andengine/entity/IEntity;",
            ">;",
            "Lorg/anddev/andengine/entity/IEntity;",
            ")V"
        }
    .end annotation

    .prologue
    .line 110
    .local p1, "pModifier":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$4(Lorg/anddev/andengine/entity/modifier/PathModifier;Ljava/lang/Object;)V

    .line 111
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 112
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-static {v0}, Lorg/anddev/andengine/entity/modifier/PathModifier;->access$3(Lorg/anddev/andengine/entity/modifier/PathModifier;)Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;

    move-result-object v0

    iget-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$2;->this$0:Lorg/anddev/andengine/entity/modifier/PathModifier;

    invoke-interface {v0, v1, p2}, Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;->onPathStarted(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;)V

    .line 114
    :cond_18
    return-void
.end method

###### Class org.anddev.andengine.entity.modifier.PathModifier.IPathModifierListener (org.anddev.andengine.entity.modifier.PathModifier$IPathModifierListener)
.class public interface abstract Lorg/anddev/andengine/entity/modifier/PathModifier$IPathModifierListener;
.super Ljava/lang/Object;
.source "PathModifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/entity/modifier/PathModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IPathModifierListener"
.end annotation


# virtual methods
.method public abstract onPathFinished(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end method

.method public abstract onPathStarted(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end method

.method public abstract onPathWaypointFinished(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;I)V
.end method

.method public abstract onPathWaypointStarted(Lorg/anddev/andengine/entity/modifier/PathModifier;Lorg/anddev/andengine/entity/IEntity;I)V
.end method

###### Class org.anddev.andengine.entity.modifier.PathModifier.Path (org.anddev.andengine.entity.modifier.PathModifier$Path)
.class public Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
.super Ljava/lang/Object;
.source "PathModifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/entity/modifier/PathModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Path"
.end annotation


# instance fields
.field private final mCoordinatesX:[F

.field private final mCoordinatesY:[F

.field private mIndex:I

.field private mLength:F

.field private mLengthChanged:Z


# direct methods
.method public constructor <init>(I)V
    .registers 4
    .param p1, "pLength"    # I

    .prologue
    const/4 v1, 0x0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 227
    new-array v0, p1, [F

    iput-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    .line 228
    new-array v0, p1, [F

    iput-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    .line 230
    iput v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    .line 231
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 232
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/entity/modifier/PathModifier$Path;)V
    .registers 6
    .param p1, "pPath"    # Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    .prologue
    const/4 v3, 0x0

    .line 246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput-boolean v3, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 247
    invoke-virtual {p1}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getSize()I

    move-result v0

    .line 248
    .local v0, "size":I
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    .line 249
    new-array v1, v0, [F

    iput-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    .line 251
    iget-object v1, p1, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    iget-object v2, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 252
    iget-object v1, p1, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    iget-object v2, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 254
    iget v1, p1, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    iput v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    .line 255
    iget-boolean v1, p1, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    iput-boolean v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 256
    iget v1, p1, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLength:F

    iput v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLength:F

    .line 257
    return-void
.end method

.method public constructor <init>([F[F)V
    .registers 5
    .param p1, "pCoordinatesX"    # [F
    .param p2, "pCoordinatesY"    # [F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .prologue
    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 235
    array-length v0, p1

    array-length v1, p2

    if-eq v0, v1, :cond_12

    .line 236
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Coordinate-Arrays must have the same length."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 239
    :cond_12
    iput-object p1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    .line 240
    iput-object p2, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    .line 242
    array-length v0, p1

    iput v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    .line 243
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 244
    return-void
.end method

.method private updateLength()V
    .registers 4

    .prologue
    .line 318
    const/4 v1, 0x0

    .line 320
    .local v1, "length":F
    iget v2, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    add-int/lit8 v0, v2, -0x2

    .local v0, "i":I
    :goto_5
    if-gez v0, :cond_a

    .line 323
    iput v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLength:F

    .line 324
    return-void

    .line 321
    :cond_a
    invoke-virtual {p0, v0}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->getSegmentLength(I)F

    move-result v2

    add-float/2addr v1, v2

    .line 320
    add-int/lit8 v0, v0, -0x1

    goto :goto_5
.end method


# virtual methods
.method public deepCopy()Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .registers 2

    .prologue
    .line 260
    new-instance v0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;

    invoke-direct {v0, p0}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;-><init>(Lorg/anddev/andengine/entity/modifier/PathModifier$Path;)V

    return-object v0
.end method

.method public getCoordinatesX()[F
    .registers 2

    .prologue
    .line 279
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    return-object v0
.end method

.method public getCoordinatesY()[F
    .registers 2

    .prologue
    .line 283
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    return-object v0
.end method

.method public getLength()F
    .registers 2

    .prologue
    .line 291
    iget-boolean v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    if-eqz v0, :cond_7

    .line 292
    invoke-direct {p0}, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->updateLength()V

    .line 294
    :cond_7
    iget v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLength:F

    return v0
.end method

.method public getSegmentLength(I)F
    .registers 9
    .param p1, "pSegmentIndex"    # I

    .prologue
    .line 298
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    .line 299
    .local v0, "coordinatesX":[F
    iget-object v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    .line 301
    .local v1, "coordinatesY":[F
    add-int/lit8 v4, p1, 0x1

    .line 303
    .local v4, "nextSegmentIndex":I
    aget v5, v0, p1

    aget v6, v0, v4

    sub-float v2, v5, v6

    .line 304
    .local v2, "dx":F
    aget v5, v1, p1

    aget v6, v1, v4

    sub-float v3, v5, v6

    .line 306
    .local v3, "dy":F
    mul-float v5, v2, v2

    mul-float v6, v3, v3

    add-float/2addr v5, v6

    invoke-static {v5}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v5

    return v5
.end method

.method public getSize()I
    .registers 2

    .prologue
    .line 287
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    array-length v0, v0

    return v0
.end method

.method public to(FF)Lorg/anddev/andengine/entity/modifier/PathModifier$Path;
    .registers 5
    .param p1, "pX"    # F
    .param p2, "pY"    # F

    .prologue
    .line 268
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesX:[F

    iget v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    aput p1, v0, v1

    .line 269
    iget-object v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mCoordinatesY:[F

    iget v1, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    aput p2, v0, v1

    .line 271
    iget v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mIndex:I

    .line 273
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/anddev/andengine/entity/modifier/PathModifier$Path;->mLengthChanged:Z

    .line 275
    return-object p0
.end method
