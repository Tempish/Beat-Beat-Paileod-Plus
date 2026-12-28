###### Class org.anddev.andengine.entity.scene.menu.item.AnimatedSpriteMenuItem (org.anddev.andengine.entity.scene.menu.item.AnimatedSpriteMenuItem)
.class public Lorg/anddev/andengine/entity/scene/menu/item/AnimatedSpriteMenuItem;
.super Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
.source "AnimatedSpriteMenuItem.java"

# interfaces
.implements Lorg/anddev/andengine/entity/scene/menu/item/IMenuItem;


# instance fields
.field private final mID:I


# direct methods
.method public constructor <init>(ILorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V
    .registers 4
    .param p1, "pID"    # I
    .param p2, "pTiledTextureRegion"    # Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .prologue
    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, v0, v0, p2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 30
    iput p1, p0, Lorg/anddev/andengine/entity/scene/menu/item/AnimatedSpriteMenuItem;->mID:I

    .line 31
    return-void
.end method


# virtual methods
.method public getID()I
    .registers 2

    .prologue
    .line 39
    iget v0, p0, Lorg/anddev/andengine/entity/scene/menu/item/AnimatedSpriteMenuItem;->mID:I

    return v0
.end method

.method public onSelected()V
    .registers 1

    .prologue
    .line 53
    return-void
.end method

.method public onUnselected()V
    .registers 1

    .prologue
    .line 58
    return-void
.end method
