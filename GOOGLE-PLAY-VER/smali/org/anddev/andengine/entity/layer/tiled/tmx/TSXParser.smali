###### Class org.anddev.andengine.entity.layer.tiled.tmx.TSXParser (org.anddev.andengine.entity.layer.tiled.tmx.TSXParser)
.class public Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "TSXParser.java"

# interfaces
.implements Lorg/anddev/andengine/entity/layer/tiled/tmx/util/constants/TMXConstants;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFirstGlobalTileID:I

.field private mInImage:Z

.field private mInProperties:Z

.field private mInProperty:Z

.field private mInTile:Z

.field private mInTileset:Z

.field private mLastTileSetTileID:I

.field private mTMXTileSet:Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;

.field private final mTextureManager:Lorg/anddev/andengine/opengl/texture/TextureManager;

.field private final mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/anddev/andengine/opengl/texture/TextureManager;Lorg/anddev/andengine/opengl/texture/TextureOptions;I)V
    .registers 5
    .param p1, "pContext"    # Landroid/content/Context;
    .param p2, "pTextureManager"    # Lorg/anddev/andengine/opengl/texture/TextureManager;
    .param p3, "pTextureOptions"    # Lorg/anddev/andengine/opengl/texture/TextureOptions;
    .param p4, "pFirstGlobalTileID"    # I

    .prologue
    .line 54
    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    .line 55
    iput-object p1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mContext:Landroid/content/Context;

    .line 56
    iput-object p2, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTextureManager:Lorg/anddev/andengine/opengl/texture/TextureManager;

    .line 57
    iput-object p3, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    .line 58
    iput p4, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mFirstGlobalTileID:I

    .line 59
    return-void
.end method


# virtual methods
.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "pUri"    # Ljava/lang/String;
    .param p2, "pLocalName"    # Ljava/lang/String;
    .param p3, "pQualifiedName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 96
    const-string v0, "tileset"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 97
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInTileset:Z

    .line 109
    :goto_b
    return-void

    .line 98
    :cond_c
    const-string v0, "image"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 99
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInImage:Z

    goto :goto_b

    .line 100
    :cond_17
    const-string v0, "tile"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 101
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInTile:Z

    goto :goto_b

    .line 102
    :cond_22
    const-string v0, "properties"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 103
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInProperties:Z

    goto :goto_b

    .line 104
    :cond_2d
    const-string v0, "property"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 105
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInProperty:Z

    goto :goto_b

    .line 107
    :cond_38
    new-instance v0, Lorg/anddev/andengine/entity/layer/tiled/tmx/util/exception/TMXParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected end tag: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/anddev/andengine/entity/layer/tiled/tmx/util/exception/TMXParseException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getTMXTileSet()Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;
    .registers 2

    .prologue
    .line 66
    iget-object v0, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTMXTileSet:Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;

    return-object v0
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 8
    .param p1, "pUri"    # Ljava/lang/String;
    .param p2, "pLocalName"    # Ljava/lang/String;
    .param p3, "pQualifiedName"    # Ljava/lang/String;
    .param p4, "pAttributes"    # Lorg/xml/sax/Attributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 75
    const-string v0, "tileset"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 76
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInTileset:Z

    .line 77
    new-instance v0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;

    iget v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mFirstGlobalTileID:I

    iget-object v2, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v1, p4, v2}, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;-><init>(ILorg/xml/sax/Attributes;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTMXTileSet:Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;

    .line 92
    :goto_16
    return-void

    .line 78
    :cond_17
    const-string v0, "image"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 79
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInImage:Z

    .line 80
    iget-object v0, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTMXTileSet:Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;

    iget-object v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTextureManager:Lorg/anddev/andengine/opengl/texture/TextureManager;

    invoke-virtual {v0, v1, v2, p4}, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;->setImageSource(Landroid/content/Context;Lorg/anddev/andengine/opengl/texture/TextureManager;Lorg/xml/sax/Attributes;)V

    goto :goto_16

    .line 81
    :cond_2b
    const-string v0, "tile"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 82
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInTile:Z

    .line 83
    const-string v0, "id"

    invoke-static {p4, v0}, Lorg/anddev/andengine/util/SAXUtils;->getIntAttributeOrThrow(Lorg/xml/sax/Attributes;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mLastTileSetTileID:I

    goto :goto_16

    .line 84
    :cond_3e
    const-string v0, "properties"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 85
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInProperties:Z

    goto :goto_16

    .line 86
    :cond_49
    const-string v0, "property"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 87
    iput-boolean v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mInProperty:Z

    .line 88
    iget-object v0, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mTMXTileSet:Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;

    iget v1, p0, Lorg/anddev/andengine/entity/layer/tiled/tmx/TSXParser;->mLastTileSetTileID:I

    new-instance v2, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileProperty;

    invoke-direct {v2, p4}, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileProperty;-><init>(Lorg/xml/sax/Attributes;)V

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileSet;->addTMXTileProperty(ILorg/anddev/andengine/entity/layer/tiled/tmx/TMXTileProperty;)V

    goto :goto_16

    .line 90
    :cond_60
    new-instance v0, Lorg/anddev/andengine/entity/layer/tiled/tmx/util/exception/TMXParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected start tag: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/anddev/andengine/entity/layer/tiled/tmx/util/exception/TMXParseException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
