###### Class com.kestrel.BBVP.TransparentBitmapTextureAtlasSource (com.kestrel.BBVP.TransparentBitmapTextureAtlasSource)
.class public Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;
.super Lorg/anddev/andengine/opengl/texture/source/BaseTextureAtlasSource;
.source "TransparentBitmapTextureAtlasSource.java"

# interfaces
.implements Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;


# instance fields
.field private final mHeight:I

.field private final mWidth:I


# direct methods
.method public constructor <init>(II)V
    .registers 4
    .param p1, "pWidth"    # I
    .param p2, "pHeight"    # I

    .prologue
    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, v0, v0, p1, p2}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(IIII)V

    .line 28
    return-void
.end method

.method public constructor <init>(IIII)V
    .registers 5
    .param p1, "pTexturePositionX"    # I
    .param p2, "pTexturePositionY"    # I
    .param p3, "pWidth"    # I
    .param p4, "pHeight"    # I

    .prologue
    .line 31
    invoke-direct {p0, p1, p2}, Lorg/anddev/andengine/opengl/texture/source/BaseTextureAtlasSource;-><init>(II)V

    .line 32
    iput p3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    .line 33
    iput p4, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    .line 34
    return-void
.end method


# virtual methods
.method public deepCopy()Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;
    .registers 6

    .prologue
    .line 38
    new-instance v0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    iget v1, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mTexturePositionX:I

    iget v2, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mTexturePositionY:I

    iget v3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    iget v4, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(IIII)V

    return-object v0
.end method

.method public bridge synthetic deepCopy()Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    .registers 2

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->deepCopy()Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic deepCopy()Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/modifier/IModifier$DeepCopyNotSupportedException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->deepCopy()Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    return v0
.end method

.method public getWidth()I
    .registers 2

    .prologue
    .line 51
    iget v0, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    return v0
.end method

.method public onLoadBitmap(Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .registers 7
    .param p1, "pBitmapConfig"    # Landroid/graphics/Bitmap$Config;

    .prologue
    .line 61
    iget v3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    iget v4, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    mul-int/2addr v3, v4

    new-array v0, v3, [I

    .line 62
    .local v0, "colors":[I
    const/4 v2, 0x0

    .local v2, "y":I
    :goto_8
    iget v3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    if-lt v2, v3, :cond_15

    .line 67
    iget v3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    iget v4, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    invoke-static {v0, v3, v4, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    return-object v3

    .line 63
    :cond_15
    const/4 v1, 0x0

    .local v1, "x":I
    :goto_16
    iget v3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    if-lt v1, v3, :cond_1d

    .line 62
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 64
    :cond_1d
    iget v3, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    mul-int/2addr v3, v2

    add-int/2addr v3, v1

    const/4 v4, 0x0

    aput v4, v0, v3

    .line 63
    add-int/lit8 v1, v1, 0x1

    goto :goto_16
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .prologue
    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;->mHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
