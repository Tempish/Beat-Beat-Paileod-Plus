###### Class org.anddev.andengine.entity.scene.background.ParallaxBackground (org.anddev.andengine.entity.scene.background.ParallaxBackground)
.class public Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;
.super Lorg/anddev/andengine/entity/scene/background/ColorBackground;
.source "ParallaxBackground.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;
    }
.end annotation


# instance fields
.field private final mParallaxEntities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;",
            ">;"
        }
    .end annotation
.end field

.field private mParallaxEntityCount:I

.field protected mParallaxValue:F


# direct methods
.method public constructor <init>(FFF)V
    .registers 5
    .param p1, "pRed"    # F
    .param p2, "pGreen"    # F
    .param p3, "pBlue"    # F

    .prologue
    .line 36
    invoke-direct {p0, p1, p2, p3}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;-><init>(FFF)V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntities:Ljava/util/ArrayList;

    .line 37
    return-void
.end method


# virtual methods
.method public attachParallaxEntity(Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;)V
    .registers 3
    .param p1, "pParallaxEntity"    # Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;

    .prologue
    .line 68
    iget-object v0, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntities:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    iget v0, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    .line 70
    return-void
.end method

.method public detachParallaxEntity(Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;)Z
    .registers 4
    .param p1, "pParallaxEntity"    # Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;

    .prologue
    .line 73
    iget v1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    .line 74
    iget-object v1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntities:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 75
    .local v0, "success":Z
    if-nez v0, :cond_14

    .line 76
    iget v1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    .line 78
    :cond_14
    return v0
.end method

.method public onDraw(Ljavax/microedition/khronos/opengles/GL10;Lorg/anddev/andengine/engine/camera/Camera;)V
    .registers 7
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "pCamera"    # Lorg/anddev/andengine/engine/camera/Camera;

    .prologue
    .line 53
    invoke-super {p0, p1, p2}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;->onDraw(Ljavax/microedition/khronos/opengles/GL10;Lorg/anddev/andengine/engine/camera/Camera;)V

    .line 55
    iget v2, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxValue:F

    .line 56
    .local v2, "parallaxValue":F
    iget-object v1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntities:Ljava/util/ArrayList;

    .line 58
    .local v1, "parallaxEntities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_8
    iget v3, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxEntityCount:I

    if-lt v0, v3, :cond_d

    .line 61
    return-void

    .line 59
    :cond_d
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;

    invoke-virtual {v3, p1, v2, p2}, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;->onDraw(Ljavax/microedition/khronos/opengles/GL10;FLorg/anddev/andengine/engine/camera/Camera;)V

    .line 58
    add-int/lit8 v0, v0, 0x1

    goto :goto_8
.end method

.method public setParallaxValue(F)V
    .registers 2
    .param p1, "pParallaxValue"    # F

    .prologue
    .line 44
    iput p1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;->mParallaxValue:F

    .line 45
    return-void
.end method

###### Class org.anddev.andengine.entity.scene.background.ParallaxBackground.ParallaxEntity (org.anddev.andengine.entity.scene.background.ParallaxBackground$ParallaxEntity)
.class public Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;
.super Ljava/lang/Object;
.source "ParallaxBackground.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/entity/scene/background/ParallaxBackground;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParallaxEntity"
.end annotation


# instance fields
.field final mParallaxFactor:F

.field final mShape:Lorg/anddev/andengine/entity/shape/Shape;


# direct methods
.method public constructor <init>(FLorg/anddev/andengine/entity/shape/Shape;)V
    .registers 3
    .param p1, "pParallaxFactor"    # F
    .param p2, "pShape"    # Lorg/anddev/andengine/entity/shape/Shape;

    .prologue
    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput p1, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;->mParallaxFactor:F

    .line 103
    iput-object p2, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;->mShape:Lorg/anddev/andengine/entity/shape/Shape;

    .line 104
    return-void
.end method


# virtual methods
.method public onDraw(Ljavax/microedition/khronos/opengles/GL10;FLorg/anddev/andengine/engine/camera/Camera;)V
    .registers 10
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "pParallaxValue"    # F
    .param p3, "pCamera"    # Lorg/anddev/andengine/engine/camera/Camera;

    .prologue
    const/4 v5, 0x0

    .line 119
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glPushMatrix()V

    .line 121
    invoke-virtual {p3}, Lorg/anddev/andengine/engine/camera/Camera;->getWidth()F

    move-result v1

    .line 122
    .local v1, "cameraWidth":F
    iget-object v4, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;->mShape:Lorg/anddev/andengine/entity/shape/Shape;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/shape/Shape;->getWidthScaled()F

    move-result v3

    .line 123
    .local v3, "shapeWidthScaled":F
    iget v4, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;->mParallaxFactor:F

    mul-float/2addr v4, p2

    rem-float v0, v4, v3

    .line 125
    .local v0, "baseOffset":F
    :goto_13
    cmpl-float v4, v0, v5

    if-gtz v4, :cond_2c

    .line 128
    invoke-interface {p1, v0, v5, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTranslatef(FFF)V

    .line 130
    move v2, v0

    .line 133
    .local v2, "currentMaxX":F
    :cond_1b
    iget-object v4, p0, Lorg/anddev/andengine/entity/scene/background/ParallaxBackground$ParallaxEntity;->mShape:Lorg/anddev/andengine/entity/shape/Shape;

    invoke-virtual {v4, p1, p3}, Lorg/anddev/andengine/entity/shape/Shape;->onDraw(Ljavax/microedition/khronos/opengles/GL10;Lorg/anddev/andengine/engine/camera/Camera;)V

    .line 134
    invoke-interface {p1, v3, v5, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTranslatef(FFF)V

    .line 135
    add-float/2addr v2, v3

    .line 136
    cmpg-float v4, v2, v1

    if-ltz v4, :cond_1b

    .line 138
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glPopMatrix()V

    .line 139
    return-void

    .line 126
    .end local v2    # "currentMaxX":F
    :cond_2c
    sub-float/2addr v0, v3

    goto :goto_13
.end method
