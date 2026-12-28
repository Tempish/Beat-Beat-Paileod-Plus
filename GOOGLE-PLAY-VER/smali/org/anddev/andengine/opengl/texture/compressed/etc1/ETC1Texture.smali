###### Class org.anddev.andengine.opengl.texture.compressed.etc1.ETC1Texture (org.anddev.andengine.opengl.texture.compressed.etc1.ETC1Texture)
.class public abstract Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;
.super Lorg/anddev/andengine/opengl/texture/Texture;
.source "ETC1Texture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;
    }
.end annotation


# instance fields
.field private mETC1TextureHeader:Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;


# direct methods
.method public constructor <init>()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 42
    sget-object v0, Lorg/anddev/andengine/opengl/texture/TextureOptions;->DEFAULT:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;-><init>(Lorg/anddev/andengine/opengl/texture/TextureOptions;Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V

    .line 43
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V
    .registers 3
    .param p1, "pTextureStateListener"    # Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 46
    sget-object v0, Lorg/anddev/andengine/opengl/texture/TextureOptions;->DEFAULT:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {p0, v0, p1}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;-><init>(Lorg/anddev/andengine/opengl/texture/TextureOptions;Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V

    .line 47
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/opengl/texture/TextureOptions;)V
    .registers 3
    .param p1, "pTextureOptions"    # Lorg/anddev/andengine/opengl/texture/TextureOptions;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 50
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;-><init>(Lorg/anddev/andengine/opengl/texture/TextureOptions;Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V

    .line 51
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/opengl/texture/TextureOptions;Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V
    .registers 6
    .param p1, "pTextureOptions"    # Lorg/anddev/andengine/opengl/texture/TextureOptions;
    .param p2, "pTextureStateListener"    # Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 54
    sget-object v1, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGB_565:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    invoke-direct {p0, v1, p1, p2}, Lorg/anddev/andengine/opengl/texture/Texture;-><init>(Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V

    .line 56
    const/4 v0, 0x0

    .line 58
    .local v0, "inputStream":Ljava/io/InputStream;
    :try_start_6
    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 60
    new-instance v1, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lorg/anddev/andengine/util/StreamUtils;->streamToBytes(Ljava/io/InputStream;I)[B

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;-><init>([B)V

    iput-object v1, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->mETC1TextureHeader:Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_1b

    .line 62
    invoke-static {v0}, Lorg/anddev/andengine/util/StreamUtils;->close(Ljava/io/Closeable;)V

    .line 64
    return-void

    .line 61
    :catchall_1b
    move-exception v1

    .line 62
    invoke-static {v0}, Lorg/anddev/andengine/util/StreamUtils;->close(Ljava/io/Closeable;)V

    .line 63
    throw v1
.end method


# virtual methods
.method public getHeight()I
    .registers 2

    .prologue
    .line 77
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->mETC1TextureHeader:Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->getHeight()I

    move-result v0

    return v0
.end method

.method protected abstract getInputStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getWidth()I
    .registers 2

    .prologue
    .line 72
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->mETC1TextureHeader:Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->getWidth()I

    move-result v0

    return v0
.end method

.method protected writeTextureToHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 8
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 88
    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 89
    .local v5, "inputStream":Ljava/io/InputStream;
    const/16 v0, 0xde1

    iget-object v2, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->mPixelFormat:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->getGLFormat()I

    move-result v3

    iget-object v2, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;->mPixelFormat:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->getGLType()I

    move-result v4

    move v2, v1

    invoke-static/range {v0 .. v5}, Landroid/opengl/ETC1Util;->loadTexture(IIIIILjava/io/InputStream;)V

    .line 90
    return-void
.end method

###### Class org.anddev.andengine.opengl.texture.compressed.etc1.ETC1Texture.ETC1TextureHeader (org.anddev.andengine.opengl.texture.compressed.etc1.ETC1Texture$ETC1TextureHeader)
.class public Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;
.super Ljava/lang/Object;
.source "ETC1Texture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ETC1TextureHeader"
.end annotation


# instance fields
.field private final mDataByteBuffer:Ljava/nio/ByteBuffer;

.field private final mHeight:I

.field private final mWidth:I


# direct methods
.method public constructor <init>([B)V
    .registers 6
    .param p1, "pData"    # [B

    .prologue
    const/4 v3, 0x0

    const/16 v2, 0x10

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    array-length v0, p1

    if-eq v0, v2, :cond_2c

    .line 120
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_2c
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mDataByteBuffer:Ljava/nio/ByteBuffer;

    .line 124
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mDataByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, v3, v2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 125
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mDataByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 127
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mDataByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/opengl/ETC1;->isValid(Ljava/nio/Buffer;)Z

    move-result v0

    if-nez v0, :cond_6f

    .line 128
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_6f
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mDataByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/opengl/ETC1;->getWidth(Ljava/nio/Buffer;)I

    move-result v0

    iput v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mWidth:I

    .line 132
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mDataByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/opengl/ETC1;->getHeight(Ljava/nio/Buffer;)I

    move-result v0

    iput v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mHeight:I

    .line 133
    return-void
.end method


# virtual methods
.method public getHeight()I
    .registers 2

    .prologue
    .line 144
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mHeight:I

    return v0
.end method

.method public getWidth()I
    .registers 2

    .prologue
    .line 140
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/compressed/etc1/ETC1Texture$ETC1TextureHeader;->mWidth:I

    return v0
.end method
