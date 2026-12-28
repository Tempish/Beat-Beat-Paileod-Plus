###### Class org.anddev.andengine.opengl.texture.Texture (org.anddev.andengine.opengl.texture.Texture)
.class public abstract Lorg/anddev/andengine/opengl/texture/Texture;
.super Ljava/lang/Object;
.source "Texture.java"

# interfaces
.implements Lorg/anddev/andengine/opengl/texture/ITexture;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;
    }
.end annotation


# static fields
.field private static final HARDWARETEXTUREID_FETCHER:[I


# instance fields
.field protected mHardwareTextureID:I

.field protected mLoadedToHardware:Z

.field protected final mPixelFormat:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field protected final mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;

.field protected final mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

.field protected mUpdateOnHardwareNeeded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 22
    const/4 v0, 0x1

    new-array v0, v0, [I

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture;->HARDWARETEXTUREID_FETCHER:[I

    .line 17
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;)V
    .registers 5
    .param p1, "pPixelFormat"    # Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;
    .param p2, "pTextureOptions"    # Lorg/anddev/andengine/opengl/texture/TextureOptions;
    .param p3, "pTextureStateListener"    # Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, -0x1

    iput v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mUpdateOnHardwareNeeded:Z

    .line 47
    iput-object p1, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mPixelFormat:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 48
    iput-object p2, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    .line 49
    iput-object p3, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    .line 50
    return-void
.end method


# virtual methods
.method protected applyTextureOptions(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 157
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-virtual {v0, p1}, Lorg/anddev/andengine/opengl/texture/TextureOptions;->apply(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 158
    return-void
.end method

.method public bind(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 149
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    invoke-static {p1, v0}, Lorg/anddev/andengine/opengl/util/GLHelper;->bindTexture(Ljavax/microedition/khronos/opengles/GL10;I)V

    .line 150
    return-void
.end method

.method protected bindTextureOnHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 161
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    invoke-static {p1, v0}, Lorg/anddev/andengine/opengl/util/GLHelper;->forceBindTexture(Ljavax/microedition/khronos/opengles/GL10;I)V

    .line 162
    return-void
.end method

.method protected deleteTextureOnHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 165
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    invoke-static {p1, v0}, Lorg/anddev/andengine/opengl/util/GLHelper;->deleteTexture(Ljavax/microedition/khronos/opengles/GL10;I)V

    .line 166
    return-void
.end method

.method protected generateHardwareTextureID(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 5
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    const/4 v2, 0x0

    .line 169
    const/4 v0, 0x1

    sget-object v1, Lorg/anddev/andengine/opengl/texture/Texture;->HARDWARETEXTUREID_FETCHER:[I

    invoke-interface {p1, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glGenTextures(I[II)V

    .line 171
    sget-object v0, Lorg/anddev/andengine/opengl/texture/Texture;->HARDWARETEXTUREID_FETCHER:[I

    aget v0, v0, v2

    iput v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    .line 172
    return-void
.end method

.method public getHardwareTextureID()I
    .registers 2

    .prologue
    .line 58
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    return v0
.end method

.method public getPixelFormat()Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;
    .registers 2

    .prologue
    .line 82
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mPixelFormat:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    return-object v0
.end method

.method public getTextureOptions()Lorg/anddev/andengine/opengl/texture/TextureOptions;
    .registers 2

    .prologue
    .line 87
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureOptions:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    return-object v0
.end method

.method public getTextureStateListener()Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
    .registers 2

    .prologue
    .line 92
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    return-object v0
.end method

.method public hasTextureStateListener()Z
    .registers 2

    .prologue
    .line 97
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public isLoadedToHardware()Z
    .registers 2

    .prologue
    .line 63
    iget-boolean v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mLoadedToHardware:Z

    return v0
.end method

.method public isUpdateOnHardwareNeeded()Z
    .registers 2

    .prologue
    .line 73
    iget-boolean v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mUpdateOnHardwareNeeded:Z

    return v0
.end method

.method public loadToHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 108
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableTextures(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 110
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->generateHardwareTextureID(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 112
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->bindTextureOnHardware(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 114
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->applyTextureOptions(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 116
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->writeTextureToHardware(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 118
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mUpdateOnHardwareNeeded:Z

    .line 119
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mLoadedToHardware:Z

    .line 121
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    if-eqz v0, :cond_1e

    .line 122
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    invoke-interface {v0, p0}, Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;->onLoadedToHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V

    .line 124
    :cond_1e
    return-void
.end method

.method public reloadToHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 2
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 143
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->unloadFromHardware(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 144
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->loadToHardware(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 145
    return-void
.end method

.method public setLoadedToHardware(Z)V
    .registers 2
    .param p1, "pLoadedToHardware"    # Z

    .prologue
    .line 68
    iput-boolean p1, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mLoadedToHardware:Z

    .line 69
    return-void
.end method

.method public setUpdateOnHardwareNeeded(Z)V
    .registers 2
    .param p1, "pUpdateOnHardwareNeeded"    # Z

    .prologue
    .line 78
    iput-boolean p1, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mUpdateOnHardwareNeeded:Z

    .line 79
    return-void
.end method

.method public unloadFromHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 3
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 128
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableTextures(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 130
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/texture/Texture;->deleteTextureOnHardware(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 132
    const/4 v0, -0x1

    iput v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mHardwareTextureID:I

    .line 134
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mLoadedToHardware:Z

    .line 136
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    if-eqz v0, :cond_15

    .line 137
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/Texture;->mTextureStateListener:Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;

    invoke-interface {v0, p0}, Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;->onUnloadedFromHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V

    .line 139
    :cond_15
    return-void
.end method

.method protected abstract writeTextureToHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.anddev.andengine.opengl.texture.Texture.PixelFormat (org.anddev.andengine.opengl.texture.Texture$PixelFormat)
.class public final enum Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;
.super Ljava/lang/Enum;
.source "Texture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/Texture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PixelFormat"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AI_88:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum A_8:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field private static final synthetic ENUM$VALUES:[Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum I_8:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum RGBA_4444:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum RGBA_5551:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum RGBA_8888:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum RGB_565:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

.field public static final enum UNDEFINED:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;


# instance fields
.field private final mBitsPerPixel:I

.field private final mGLFormat:I

.field private final mGLType:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/16 v9, 0x1908

    const/16 v8, 0x8

    const/4 v3, -0x1

    const/16 v7, 0x1401

    const/16 v6, 0x10

    .line 179
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    move v4, v3

    move v5, v3

    .line 183
    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->UNDEFINED:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 184
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "RGBA_4444"

    const/4 v2, 0x1

    const v4, 0x8033

    move v3, v9

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 185
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "RGBA_5551"

    const/4 v2, 0x2

    const v4, 0x8034

    move v3, v9

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGBA_5551:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 186
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "RGBA_8888"

    const/4 v2, 0x3

    const/16 v5, 0x20

    move v3, v9

    move v4, v7

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGBA_8888:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 187
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "RGB_565"

    const/4 v2, 0x4

    const/16 v3, 0x1907

    const v4, 0x8363

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGB_565:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 188
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "A_8"

    const/4 v2, 0x5

    const/16 v3, 0x1906

    move v4, v7

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->A_8:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 189
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "I_8"

    const/4 v2, 0x6

    const/16 v3, 0x1909

    move v4, v7

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->I_8:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 190
    new-instance v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const-string v1, "AI_88"

    const/4 v2, 0x7

    const/16 v3, 0x190a

    move v4, v7

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->AI_88:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    .line 178
    new-array v0, v8, [Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    const/4 v1, 0x0

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->UNDEFINED:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGBA_5551:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGBA_8888:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->RGB_565:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->A_8:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->I_8:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->AI_88:Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    aput-object v2, v0, v1

    sput-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->ENUM$VALUES:[Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIII)V
    .registers 6
    .param p3, "pGLFormat"    # I
    .param p4, "pGLType"    # I
    .param p5, "pBitsPerPixel"    # I

    .prologue
    .line 208
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 209
    iput p3, p0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->mGLFormat:I

    .line 210
    iput p4, p0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->mGLType:I

    .line 211
    iput p5, p0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->mBitsPerPixel:I

    .line 212
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;
    .registers 2

    .prologue
    .line 1
    const-class v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    return-object v0
.end method

.method public static values()[Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->ENUM$VALUES:[Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    array-length v1, v0

    new-array v2, v1, [Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getBitsPerPixel()I
    .registers 2

    .prologue
    .line 227
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->mBitsPerPixel:I

    return v0
.end method

.method public getGLFormat()I
    .registers 2

    .prologue
    .line 219
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->mGLFormat:I

    return v0
.end method

.method public getGLType()I
    .registers 2

    .prologue
    .line 223
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/Texture$PixelFormat;->mGLType:I

    return v0
.end method
