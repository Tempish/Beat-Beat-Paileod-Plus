###### Class org.anddev.andengine.opengl.texture.ITexture (org.anddev.andengine.opengl.texture.ITexture)
.class public interface abstract Lorg/anddev/andengine/opengl/texture/ITexture;
.super Ljava/lang/Object;
.source "ITexture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
    }
.end annotation


# virtual methods
.method public abstract bind(Ljavax/microedition/khronos/opengles/GL10;)V
.end method

.method public abstract getHardwareTextureID()I
.end method

.method public abstract getHeight()I
.end method

.method public abstract getTextureOptions()Lorg/anddev/andengine/opengl/texture/TextureOptions;
.end method

.method public abstract getTextureStateListener()Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
.end method

.method public abstract getWidth()I
.end method

.method public abstract hasTextureStateListener()Z
.end method

.method public abstract isLoadedToHardware()Z
.end method

.method public abstract isUpdateOnHardwareNeeded()Z
.end method

.method public abstract loadToHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract reloadToHardware(Ljavax/microedition/khronos/opengles/GL10;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract setLoadedToHardware(Z)V
.end method

.method public abstract setUpdateOnHardwareNeeded(Z)V
.end method

.method public abstract unloadFromHardware(Ljavax/microedition/khronos/opengles/GL10;)V
.end method

###### Class org.anddev.andengine.opengl.texture.ITexture.ITextureStateListener (org.anddev.andengine.opengl.texture.ITexture$ITextureStateListener)
.class public interface abstract Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
.super Ljava/lang/Object;
.source "ITexture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/ITexture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ITextureStateListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener;,
        Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter;
    }
.end annotation


# virtual methods
.method public abstract onLoadedToHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V
.end method

.method public abstract onUnloadedFromHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V
.end method

###### Class org.anddev.andengine.opengl.texture.ITexture.ITextureStateListener.DebugTextureStateListener (org.anddev.andengine.opengl.texture.ITexture$ITextureStateListener$DebugTextureStateListener)
.class public Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener;
.super Ljava/lang/Object;
.source "ITexture.java"

# interfaces
.implements Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DebugTextureStateListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 76
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener;, "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadedToHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V
    .registers 4
    .param p1, "pTexture"    # Lorg/anddev/andengine/opengl/texture/ITexture;

    .prologue
    .line 79
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener;, "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener<TT;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Texture loaded: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->d(Ljava/lang/String;)V

    .line 80
    return-void
.end method

.method public onUnloadedFromHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V
    .registers 4
    .param p1, "pTexture"    # Lorg/anddev/andengine/opengl/texture/ITexture;

    .prologue
    .line 84
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener;, "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$DebugTextureStateListener<TT;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Texture unloaded: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->d(Ljava/lang/String;)V

    .line 85
    return-void
.end method

###### Class org.anddev.andengine.opengl.texture.ITexture.ITextureStateListener.TextureStateAdapter (org.anddev.andengine.opengl.texture.ITexture$ITextureStateListener$TextureStateAdapter)
.class public Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter;
.super Ljava/lang/Object;
.source "ITexture.java"

# interfaces
.implements Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextureStateAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 68
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter;, "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadedToHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V
    .registers 2
    .param p1, "pTexture"    # Lorg/anddev/andengine/opengl/texture/ITexture;

    .prologue
    .line 70
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter;, "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter<TT;>;"
    return-void
.end method

.method public onUnloadedFromHardware(Lorg/anddev/andengine/opengl/texture/ITexture;)V
    .registers 2
    .param p1, "pTexture"    # Lorg/anddev/andengine/opengl/texture/ITexture;

    .prologue
    .line 73
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter;, "Lorg/anddev/andengine/opengl/texture/ITexture$ITextureStateListener$TextureStateAdapter<TT;>;"
    return-void
.end method
