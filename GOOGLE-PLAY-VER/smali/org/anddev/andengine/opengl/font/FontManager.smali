###### Class org.anddev.andengine.opengl.font.FontManager (org.anddev.andengine.opengl.font.FontManager)
.class public Lorg/anddev/andengine/opengl/font/FontManager;
.super Ljava/lang/Object;
.source "FontManager.java"


# instance fields
.field private final mFontsManaged:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/font/Font;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/FontManager;->mFontsManaged:Ljava/util/ArrayList;

    .line 15
    return-void
.end method


# virtual methods
.method public declared-synchronized clear()V
    .registers 2

    .prologue
    .line 43
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/FontManager;->mFontsManaged:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 44
    monitor-exit p0

    return-void

    .line 43
    :catchall_8
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized loadFont(Lorg/anddev/andengine/opengl/font/Font;)V
    .registers 4
    .param p1, "pFont"    # Lorg/anddev/andengine/opengl/font/Font;

    .prologue
    .line 47
    monitor-enter p0

    if-nez p1, :cond_e

    .line 48
    :try_start_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "pFont must not be null!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_b

    .line 47
    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0

    .line 50
    :cond_e
    :try_start_e
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/FontManager;->mFontsManaged:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_b

    .line 51
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized loadFonts(Lorg/anddev/andengine/opengl/font/FontLibrary;)V
    .registers 3
    .param p1, "pFontLibrary"    # Lorg/anddev/andengine/opengl/font/FontLibrary;

    .prologue
    .line 54
    monitor-enter p0

    :try_start_1
    invoke-virtual {p1, p0}, Lorg/anddev/andengine/opengl/font/FontLibrary;->loadFonts(Lorg/anddev/andengine/opengl/font/FontManager;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 55
    monitor-exit p0

    return-void

    .line 54
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public varargs loadFonts([Lorg/anddev/andengine/opengl/font/Font;)V
    .registers 4
    .param p1, "pFonts"    # [Lorg/anddev/andengine/opengl/font/Font;

    .prologue
    .line 58
    array-length v1, p1

    add-int/lit8 v0, v1, -0x1

    .local v0, "i":I
    :goto_3
    if-gez v0, :cond_6

    .line 61
    return-void

    .line 59
    :cond_6
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Lorg/anddev/andengine/opengl/font/FontManager;->loadFont(Lorg/anddev/andengine/opengl/font/Font;)V

    .line 58
    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method public declared-synchronized reloadFonts()V
    .registers 4

    .prologue
    .line 74
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lorg/anddev/andengine/opengl/font/FontManager;->mFontsManaged:Ljava/util/ArrayList;

    .line 75
    .local v1, "managedFonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Font;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_19

    move-result v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_9
    if-gez v0, :cond_d

    .line 78
    monitor-exit p0

    return-void

    .line 76
    :cond_d
    :try_start_d
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/opengl/font/Font;

    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/font/Font;->reload()V
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_19

    .line 75
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    .line 74
    .end local v0    # "i":I
    .end local v1    # "managedFonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Font;>;"
    :catchall_19
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public declared-synchronized updateFonts(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 6
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 64
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lorg/anddev/andengine/opengl/font/FontManager;->mFontsManaged:Ljava/util/ArrayList;

    .line 65
    .local v1, "fonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Font;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1b

    move-result v0

    .line 66
    .local v0, "fontCount":I
    if-lez v0, :cond_d

    .line 67
    add-int/lit8 v2, v0, -0x1

    .local v2, "i":I
    :goto_b
    if-gez v2, :cond_f

    .line 71
    .end local v2    # "i":I
    :cond_d
    monitor-exit p0

    return-void

    .line 68
    .restart local v2    # "i":I
    :cond_f
    :try_start_f
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/opengl/font/Font;

    invoke-virtual {v3, p1}, Lorg/anddev/andengine/opengl/font/Font;->update(Ljavax/microedition/khronos/opengles/GL10;)V
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_1b

    .line 67
    add-int/lit8 v2, v2, -0x1

    goto :goto_b

    .line 64
    .end local v0    # "fontCount":I
    .end local v1    # "fonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Font;>;"
    .end local v2    # "i":I
    :catchall_1b
    move-exception v3

    monitor-exit p0

    throw v3
.end method
