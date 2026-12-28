###### Class org.anddev.andengine.entity.layer.tiled.tmx.TMXTileProperty (org.anddev.andengine.entity.layer.tiled.tmx.TMXTileProperty)
.class public Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileProperty;
.super Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXProperty;
.source "TMXTileProperty.java"


# direct methods
.method public constructor <init>(Lorg/xml/sax/Attributes;)V
    .registers 2
    .param p1, "pAttributes"    # Lorg/xml/sax/Attributes;

    .prologue
    .line 26
    invoke-direct {p0, p1}, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXProperty;-><init>(Lorg/xml/sax/Attributes;)V

    .line 27
    return-void
.end method
