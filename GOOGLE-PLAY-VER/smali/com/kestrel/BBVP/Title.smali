###### Class com.kestrel.BBVP.Title (com.kestrel.BBVP.Title)
.class public Lcom/kestrel/BBVP/Title;
.super Lorg/anddev/andengine/ui/activity/BaseGameActivity;
.source "Title.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "HandlerLeak"
    }
.end annotation


# static fields
.field private static final CAMERA_HEIGHT:I = 0x1e0

.field private static final CAMERA_WIDTH:I = 0x320


# instance fields
.field private HTP0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP2TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP3TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP4TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP5TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP6TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTP7TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private HTPA:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/entity/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private _scene:Lorg/anddev/andengine/entity/scene/Scene;

.field private background:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private backgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private black:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private blackTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private button:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private canback:Z

.field private checkTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private cubeTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private downloadbarTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private downloadbarbackgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private downloadbarfloat:F

.field private downloadnum:I

.field private downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

.field private entity:Lorg/anddev/andengine/entity/Entity;

.field private folder:I

.field private handler:Landroid/os/Handler;

.field private host:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hostnumber:I

.field private hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

.field private is:Ljava/io/InputStream;

.field private isplaying:Z

.field private mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

.field private mDFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mMP:Landroid/media/MediaPlayer;

.field private mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mcheck:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mdownloadFont:Lorg/anddev/andengine/opengl/font/Font;

.field private miku:Lorg/anddev/andengine/entity/Entity;

.field private mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private mikubodyTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private mikumouthTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private random:Ljava/util/Random;

.field private stop:Z

.field private titleTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private titlebuttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private version:I

.field private versionurl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 80
    invoke-direct {p0}, Lorg/anddev/andengine/ui/activity/BaseGameActivity;-><init>()V

    .line 87
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    .line 88
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    .line 93
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->random:Ljava/util/Random;

    .line 96
    iput v1, p0, Lcom/kestrel/BBVP/Title;->version:I

    .line 97
    iput v1, p0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    .line 99
    iput v1, p0, Lcom/kestrel/BBVP/Title;->folder:I

    .line 100
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/Title;->downloadbarfloat:F

    .line 102
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->versionurl:Ljava/lang/String;

    .line 104
    new-instance v0, Lcom/kestrel/BBVP/Title$1;

    invoke-direct {v0, p0}, Lcom/kestrel/BBVP/Title$1;-><init>(Lcom/kestrel/BBVP/Title;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->handler:Landroid/os/Handler;

    .line 175
    iput-boolean v1, p0, Lcom/kestrel/BBVP/Title;->isplaying:Z

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    .line 184
    iput v1, p0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    .line 185
    iput-boolean v1, p0, Lcom/kestrel/BBVP/Title;->canback:Z

    .line 189
    iput-boolean v1, p0, Lcom/kestrel/BBVP/Title;->stop:Z

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    .line 80
    return-void
.end method

.method private HTPupdate()V
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    .line 543
    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 546
    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 547
    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v3, 0x41200000    # 10.0f

    new-instance v4, Lcom/kestrel/BBVP/Title$9;

    invoke-direct {v4, p0}, Lcom/kestrel/BBVP/Title$9;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v2, v3, v5, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 565
    return-void

    .line 543
    :cond_2b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 544
    .local v0, "htp":Lorg/anddev/andengine/entity/sprite/Sprite;
    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    goto :goto_8
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/Title;)V
    .registers 1

    .prologue
    .line 1172
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->reset()V

    return-void
.end method

.method static synthetic access$1(Lcom/kestrel/BBVP/Title;)I
    .registers 2

    .prologue
    .line 184
    iget v0, p0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    return v0
.end method

.method static synthetic access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;
    .registers 2

    .prologue
    .line 93
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->random:Ljava/util/Random;

    return-object v0
.end method

.method static synthetic access$11(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .registers 2

    .prologue
    .line 176
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    return-object v0
.end method

.method static synthetic access$12(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/primitive/Rectangle;
    .registers 2

    .prologue
    .line 177
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    return-object v0
.end method

.method static synthetic access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 88
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$14(Lcom/kestrel/BBVP/Title;Z)V
    .registers 2

    .prologue
    .line 189
    iput-boolean p1, p0, Lcom/kestrel/BBVP/Title;->stop:Z

    return-void
.end method

.method static synthetic access$15(Lcom/kestrel/BBVP/Title;)V
    .registers 1

    .prologue
    .line 610
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->checkdata()V

    return-void
.end method

.method static synthetic access$16(Lcom/kestrel/BBVP/Title;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 102
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->versionurl:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$17(Lcom/kestrel/BBVP/Title;Ljava/lang/String;)Ljava/util/Map;
    .registers 3

    .prologue
    .line 766
    invoke-direct {p0, p1}, Lcom/kestrel/BBVP/Title;->getVersionMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$18(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/engine/camera/hud/HUD;
    .registers 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    return-object v0
.end method

.method static synthetic access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 183
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$20(Lcom/kestrel/BBVP/Title;)V
    .registers 1

    .prologue
    .line 542
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->HTPupdate()V

    return-void
.end method

.method static synthetic access$21(Lcom/kestrel/BBVP/Title;Z)V
    .registers 2

    .prologue
    .line 185
    iput-boolean p1, p0, Lcom/kestrel/BBVP/Title;->canback:Z

    return-void
.end method

.method static synthetic access$22(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 197
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$23(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;
    .registers 2

    .prologue
    .line 92
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->cubeTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    return-object v0
.end method

.method static synthetic access$24(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/engine/Engine;
    .registers 2

    .prologue
    .line 80
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mEngine:Lorg/anddev/andengine/engine/Engine;

    return-object v0
.end method

.method static synthetic access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;
    .registers 2

    .prologue
    .line 85
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v0
.end method

.method static synthetic access$26(Lcom/kestrel/BBVP/Title;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 863
    invoke-direct {p0, p1, p2, p3}, Lcom/kestrel/BBVP/Title;->down_detail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$27(Lcom/kestrel/BBVP/Title;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 934
    invoke-direct {p0, p1, p2, p3}, Lcom/kestrel/BBVP/Title;->down_file(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$28(Lcom/kestrel/BBVP/Title;)Landroid/media/MediaPlayer;
    .registers 2

    .prologue
    .line 98
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$29(Lcom/kestrel/BBVP/Title;Z)V
    .registers 2

    .prologue
    .line 175
    iput-boolean p1, p0, Lcom/kestrel/BBVP/Title;->isplaying:Z

    return-void
.end method

.method static synthetic access$3(Lcom/kestrel/BBVP/Title;I)V
    .registers 2

    .prologue
    .line 184
    iput p1, p0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    return-void
.end method

.method static synthetic access$4(Lcom/kestrel/BBVP/Title;)I
    .registers 2

    .prologue
    .line 97
    iget v0, p0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    return v0
.end method

.method static synthetic access$5(Lcom/kestrel/BBVP/Title;I)V
    .registers 2

    .prologue
    .line 793
    invoke-direct {p0, p1}, Lcom/kestrel/BBVP/Title;->downloaddata(I)V

    return-void
.end method

.method static synthetic access$6(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 180
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$7(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 181
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$8(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/text/ChangeableText;
    .registers 2

    .prologue
    .line 188
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    return-object v0
.end method

.method static synthetic access$9(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 172
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method private backgroundupdate()V
    .registers 6

    .prologue
    .line 568
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v2, 0x3ca3d70a    # 0.02f

    const/4 v3, 0x1

    new-instance v4, Lcom/kestrel/BBVP/Title$10;

    invoke-direct {v4, p0}, Lcom/kestrel/BBVP/Title$10;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 608
    return-void
.end method

.method private checkNetWorkStatus()Z
    .registers 4

    .prologue
    .line 1162
    const/4 v1, 0x0

    .line 1164
    .local v1, "netSataus":Z
    const-string v2, "connectivity"

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/Title;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 1165
    .local v0, "cwjManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 1166
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    if-eqz v2, :cond_1a

    .line 1167
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    .line 1169
    :cond_1a
    return v1
.end method

.method private checkdata()V
    .registers 26

    .prologue
    .line 611
    sget v3, Lcom/kestrel/BBVP/PublicData;->version:I

    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/Title;->version:I

    if-le v3, v4, :cond_539

    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/Title;->checkNetWorkStatus()Z

    move-result v3

    if-eqz v3, :cond_539

    .line 612
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_200

    .line 613
    const-string v3, ""

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Lcom/kestrel/BBVP/Title;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v22

    .line 614
    .local v22, "score":Landroid/content/SharedPreferences;
    invoke-interface/range {v22 .. v22}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    .line 616
    .local v12, "editor":Landroid/content/SharedPreferences$Editor;
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    .line 617
    const/16 v16, 0x0

    .local v16, "i":I
    :goto_2a
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v0, v16

    if-lt v0, v3, :cond_21d

    .line 626
    sget v3, Lcom/kestrel/BBVP/PublicData;->version:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_200

    .line 627
    const/16 v16, 0x18

    :goto_3b
    if-gtz v16, :cond_275

    .line 654
    new-instance v11, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/easy.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v11, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 655
    .local v11, "easy":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_68

    .line 656
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 658
    :cond_68
    new-instance v21, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/normal.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v21

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 659
    .local v21, "normal":Ljava/io/File;
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_95

    .line 660
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->delete()Z

    .line 662
    :cond_95
    new-instance v15, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/hard.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v15, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 663
    .local v15, "hard":Ljava/io/File;
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_c0

    .line 664
    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 666
    :cond_c0
    new-instance v17, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/icon.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v17

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 667
    .local v17, "icon":Ljava/io/File;
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_111

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv0/icon.kg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 668
    :cond_111
    new-instance v8, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/background.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 669
    .local v8, "background":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_15e

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv0/background.kg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 670
    :cond_15e
    new-instance v19, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/sample.mp3"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v19

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 671
    .local v19, "mp3":Ljava/io/File;
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1af

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv0/sample.ks"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 672
    :cond_1af
    new-instance v20, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv0/mv.mp4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v20

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 673
    .local v20, "mv":Ljava/io/File;
    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_200

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv0/mv.km"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 676
    .end local v8    # "background":Ljava/io/File;
    .end local v11    # "easy":Ljava/io/File;
    .end local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v15    # "hard":Ljava/io/File;
    .end local v16    # "i":I
    .end local v17    # "icon":Ljava/io/File;
    .end local v19    # "mp3":Ljava/io/File;
    .end local v20    # "mv":Ljava/io/File;
    .end local v21    # "normal":Ljava/io/File;
    .end local v22    # "score":Landroid/content/SharedPreferences;
    :cond_200
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    .line 677
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/Title;->HTPupdate()V

    .line 678
    new-instance v3, Lcom/kestrel/BBVP/Title$11;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lcom/kestrel/BBVP/Title$11;-><init>(Lcom/kestrel/BBVP/Title;)V

    .line 686
    invoke-virtual {v3}, Lcom/kestrel/BBVP/Title$11;->start()V

    .line 687
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget v4, Lcom/kestrel/BBVP/PublicData;->version:I

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(I)V

    .line 763
    :goto_21c
    return-void

    .line 618
    .restart local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v16    # "i":I
    .restart local v22    # "score":Landroid/content/SharedPreferences;
    :cond_21d
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v0, v16

    if-ge v0, v3, :cond_263

    .line 619
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move/from16 v0, v16

    invoke-virtual {v4, v0, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 623
    :goto_23c
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "host"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v12, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 624
    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 617
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_2a

    .line 621
    :cond_263
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23c

    .line 628
    :cond_275
    new-instance v13, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 629
    .local v13, "file":Ljava/io/File;
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2d8

    add-int/lit8 v3, v16, -0x8

    if-lez v3, :cond_2d8

    .line 630
    new-instance v14, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v16, -0x8

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v14, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 631
    .local v14, "file2":Ljava/io/File;
    invoke-virtual {v14, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 633
    .end local v14    # "file2":Ljava/io/File;
    :cond_2d8
    new-instance v11, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/easy.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v11, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 634
    .restart local v11    # "easy":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_311

    .line 635
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 637
    :cond_311
    new-instance v21, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/normal.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v21

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 638
    .restart local v21    # "normal":Ljava/io/File;
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_34c

    .line 639
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->delete()Z

    .line 641
    :cond_34c
    new-instance v15, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/hard.xml"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v15, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 642
    .restart local v15    # "hard":Ljava/io/File;
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_385

    .line 643
    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 645
    :cond_385
    new-instance v17, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/icon.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v17

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 646
    .restart local v17    # "icon":Ljava/io/File;
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3f2

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/icon.kg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 647
    :cond_3f2
    new-instance v8, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/background.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 648
    .restart local v8    # "background":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_45b

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/background.kg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 649
    :cond_45b
    new-instance v19, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/sample.mp3"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v19

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 650
    .restart local v19    # "mp3":Ljava/io/File;
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4c8

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/sample.ks"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 651
    :cond_4c8
    new-instance v20, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/mv.mp4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v20

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 652
    .restart local v20    # "mv":Ljava/io/File;
    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_535

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "KGS/BBVP/mv"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/mv.km"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 627
    :cond_535
    add-int/lit8 v16, v16, -0x1

    goto/16 :goto_3b

    .line 688
    .end local v8    # "background":Ljava/io/File;
    .end local v11    # "easy":Ljava/io/File;
    .end local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v13    # "file":Ljava/io/File;
    .end local v15    # "hard":Ljava/io/File;
    .end local v16    # "i":I
    .end local v17    # "icon":Ljava/io/File;
    .end local v19    # "mp3":Ljava/io/File;
    .end local v20    # "mv":Ljava/io/File;
    .end local v21    # "normal":Ljava/io/File;
    .end local v22    # "score":Landroid/content/SharedPreferences;
    :cond_539
    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/Title;->version:I

    if-nez v3, :cond_555

    .line 690
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/Title;->checkNetWorkStatus()Z

    move-result v3

    if-eqz v3, :cond_54d

    .line 691
    const/4 v3, 0x4

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto/16 :goto_21c

    .line 693
    :cond_54d
    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto/16 :goto_21c

    .line 697
    :cond_555
    :try_start_555
    new-instance v24, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/KGS/BBVP/detail.json"

    move-object/from16 v0, v24

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    .local v24, "yourFile":Ljava/io/File;
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_652

    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x7d0

    cmp-long v3, v3, v5

    if-lez v3, :cond_652

    .line 699
    new-instance v23, Ljava/io/FileInputStream;

    invoke-direct/range {v23 .. v24}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_57b
    .catch Ljava/lang/Exception; {:try_start_555 .. :try_end_57b} :catch_5f0

    .line 700
    .local v23, "stream":Ljava/io/FileInputStream;
    const/16 v18, 0x0

    .line 702
    .local v18, "jsonStr":Ljava/lang/String;
    :try_start_57d
    invoke-virtual/range {v23 .. v23}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    .line 703
    .local v2, "fc":Ljava/nio/channels/FileChannel;
    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v4, 0x0

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v9

    .line 705
    .local v9, "bb":Ljava/nio/MappedByteBuffer;
    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/nio/charset/Charset;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    .line 708
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/Title;->getMap(Ljava/lang/String;)Ljava/util/Map;

    .line 709
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 710
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 711
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setVisible(Z)V

    .line 712
    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/kestrel/BBVP/Title;->downloaddata(I)V

    .line 713
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_5e4

    .line 714
    const-string v3, ""

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Lcom/kestrel/BBVP/Title;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v22

    .line 715
    .restart local v22    # "score":Landroid/content/SharedPreferences;
    invoke-interface/range {v22 .. v22}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    .line 716
    .restart local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    const/16 v16, 0x0

    .restart local v16    # "i":I
    :goto_5da
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v0, v16

    if-lt v0, v3, :cond_5f6

    .line 726
    .end local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v16    # "i":I
    .end local v22    # "score":Landroid/content/SharedPreferences;
    :cond_5e4
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "\u6ca1\u6709\u66f4\u65b0"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_5eb
    .catchall {:try_start_57d .. :try_end_5eb} :catchall_64d

    .line 729
    :try_start_5eb
    invoke-virtual/range {v23 .. v23}, Ljava/io/FileInputStream;->close()V
    :try_end_5ee
    .catch Ljava/lang/Exception; {:try_start_5eb .. :try_end_5ee} :catch_5f0

    goto/16 :goto_21c

    .line 759
    .end local v2    # "fc":Ljava/nio/channels/FileChannel;
    .end local v9    # "bb":Ljava/nio/MappedByteBuffer;
    .end local v18    # "jsonStr":Ljava/lang/String;
    .end local v23    # "stream":Ljava/io/FileInputStream;
    .end local v24    # "yourFile":Ljava/io/File;
    :catch_5f0
    move-exception v10

    .line 760
    .local v10, "e":Ljava/lang/Exception;
    invoke-virtual {v10}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_21c

    .line 717
    .end local v10    # "e":Ljava/lang/Exception;
    .restart local v2    # "fc":Ljava/nio/channels/FileChannel;
    .restart local v9    # "bb":Ljava/nio/MappedByteBuffer;
    .restart local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v16    # "i":I
    .restart local v18    # "jsonStr":Ljava/lang/String;
    .restart local v22    # "score":Landroid/content/SharedPreferences;
    .restart local v23    # "stream":Ljava/io/FileInputStream;
    .restart local v24    # "yourFile":Ljava/io/File;
    :cond_5f6
    :try_start_5f6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v0, v16

    if-ge v0, v3, :cond_63b

    .line 718
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move/from16 v0, v16

    invoke-virtual {v4, v0, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 722
    :goto_615
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "host"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v12, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 723
    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 716
    add-int/lit8 v16, v16, 0x1

    goto :goto_5da

    .line 720
    :cond_63b
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_64c
    .catchall {:try_start_5f6 .. :try_end_64c} :catchall_64d

    goto :goto_615

    .line 728
    .end local v2    # "fc":Ljava/nio/channels/FileChannel;
    .end local v9    # "bb":Ljava/nio/MappedByteBuffer;
    .end local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v16    # "i":I
    .end local v22    # "score":Landroid/content/SharedPreferences;
    :catchall_64d
    move-exception v3

    .line 729
    :try_start_64e
    invoke-virtual/range {v23 .. v23}, Ljava/io/FileInputStream;->close()V

    .line 730
    throw v3

    .line 732
    .end local v18    # "jsonStr":Ljava/lang/String;
    .end local v23    # "stream":Ljava/io/FileInputStream;
    :cond_652
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/Title;->checkNetWorkStatus()Z

    move-result v3

    if-eqz v3, :cond_6dc

    .line 733
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_679

    .line 734
    const-string v3, ""

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Lcom/kestrel/BBVP/Title;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v22

    .line 735
    .restart local v22    # "score":Landroid/content/SharedPreferences;
    invoke-interface/range {v22 .. v22}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    .line 736
    .restart local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    const/16 v16, 0x0

    .restart local v16    # "i":I
    :goto_66f
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v0, v16

    if-lt v0, v3, :cond_685

    .line 746
    .end local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v16    # "i":I
    .end local v22    # "score":Landroid/content/SharedPreferences;
    :cond_679
    new-instance v3, Lcom/kestrel/BBVP/Title$12;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lcom/kestrel/BBVP/Title$12;-><init>(Lcom/kestrel/BBVP/Title;)V

    .line 754
    invoke-virtual {v3}, Lcom/kestrel/BBVP/Title$12;->start()V

    goto/16 :goto_21c

    .line 737
    .restart local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v16    # "i":I
    .restart local v22    # "score":Landroid/content/SharedPreferences;
    :cond_685
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v0, v16

    if-ge v0, v3, :cond_6ca

    .line 738
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move/from16 v0, v16

    invoke-virtual {v4, v0, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 742
    :goto_6a4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "host"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v12, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 743
    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 736
    add-int/lit8 v16, v16, 0x1

    goto :goto_66f

    .line 740
    :cond_6ca
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6a4

    .line 756
    .end local v12    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v16    # "i":I
    .end local v22    # "score":Landroid/content/SharedPreferences;
    :cond_6dc
    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V
    :try_end_6e2
    .catch Ljava/lang/Exception; {:try_start_64e .. :try_end_6e2} :catch_5f0

    goto/16 :goto_21c
.end method

.method private down_detail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "filename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v11, 0x4

    .line 865
    :try_start_1
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v8

    .line 866
    const-string v9, "mounted"

    .line 865
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 866
    if-nez v8, :cond_12

    .line 868
    const/4 v8, 0x5

    invoke-direct {p0, v8}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    .line 931
    :cond_11
    :goto_11
    return-void

    .line 871
    :cond_12
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v8, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_d2

    .line 876
    :goto_17
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->checkNetWorkStatus()Z

    move-result v8

    if-eqz v8, :cond_c3

    .line 878
    :try_start_1d
    const-string v8, "/"

    invoke-virtual {p1, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 880
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 881
    .local v6, "myURL":Ljava/net/URL;
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 882
    .local v1, "conn":Ljava/net/URLConnection;
    invoke-virtual {v1}, Ljava/net/URLConnection;->connect()V

    .line 883
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    iput-object v8, p0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    .line 884
    invoke-virtual {v1}, Ljava/net/URLConnection;->getContentLength()I
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_3e} :catch_57

    move-result v4

    .line 885
    .local v4, "fileSize":I
    const/16 v8, 0x7d0

    if-le v4, v8, :cond_a9

    .line 887
    :try_start_43
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_4b} :catch_cf

    .line 892
    :goto_4b
    :try_start_4b
    iget-object v8, p0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    if-nez v8, :cond_5c

    new-instance v8, Ljava/lang/RuntimeException;

    const-string v9, "stream is null"

    invoke-direct {v8, v9}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v8
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_57} :catch_57

    .line 923
    .end local v1    # "conn":Ljava/net/URLConnection;
    .end local v4    # "fileSize":I
    .end local v6    # "myURL":Ljava/net/URL;
    :catch_57
    move-exception v2

    .line 926
    .local v2, "e":Ljava/lang/Exception;
    invoke-direct {p0, v11}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto :goto_11

    .line 894
    .end local v2    # "e":Ljava/lang/Exception;
    .restart local v1    # "conn":Ljava/net/URLConnection;
    .restart local v4    # "fileSize":I
    .restart local v6    # "myURL":Ljava/net/URL;
    :cond_5c
    :try_start_5c
    new-instance v5, Ljava/io/FileOutputStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 896
    .local v5, "fos":Ljava/io/FileOutputStream;
    const/16 v8, 0x400

    new-array v0, v8, [B

    .line 901
    .local v0, "buf":[B
    :goto_76
    iget-object v8, p0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    invoke-virtual {v8, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    .line 902
    .local v7, "numread":I
    const/4 v8, -0x1

    if-ne v7, v8, :cond_a4

    .line 910
    const/4 v8, 0x5

    invoke-direct {p0, v8}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_83} :catch_57

    .line 913
    :try_start_83
    iget-object v8, p0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_88} :catch_89

    goto :goto_11

    .line 914
    :catch_89
    move-exception v3

    .line 917
    .local v3, "ex":Ljava/lang/Exception;
    :try_start_8a
    const-string v8, "tag"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "error: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_11

    .line 907
    .end local v3    # "ex":Ljava/lang/Exception;
    :cond_a4
    const/4 v8, 0x0

    invoke-virtual {v5, v0, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_76

    .line 920
    .end local v0    # "buf":[B
    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .end local v7    # "numread":I
    :cond_a9
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u5927\u5c0f\u95ee\u9898:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 921
    const/4 v8, 0x4

    invoke-direct {p0, v8}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_c1} :catch_57

    goto/16 :goto_11

    .line 928
    .end local v1    # "conn":Ljava/net/URLConnection;
    .end local v4    # "fileSize":I
    .end local v6    # "myURL":Ljava/net/URL;
    :cond_c3
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->checkNetWorkStatus()Z

    move-result v8

    if-nez v8, :cond_11

    .line 929
    const/4 v8, 0x2

    invoke-direct {p0, v8}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto/16 :goto_11

    .line 888
    .restart local v1    # "conn":Ljava/net/URLConnection;
    .restart local v4    # "fileSize":I
    .restart local v6    # "myURL":Ljava/net/URL;
    :catch_cf
    move-exception v8

    goto/16 :goto_4b

    .line 872
    .end local v1    # "conn":Ljava/net/URLConnection;
    .end local v4    # "fileSize":I
    .end local v6    # "myURL":Ljava/net/URL;
    :catch_d2
    move-exception v8

    goto/16 :goto_17
.end method

.method private down_file(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 21
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "filename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 936
    const-string v13, "http.keepAlive"

    const-string v14, "false"

    invoke-static {v13, v14}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 937
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v13

    const-string v14, "mounted"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1a

    .line 939
    const/4 v13, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    .line 1052
    :cond_19
    :goto_19
    return-void

    .line 942
    :cond_1a
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v0, p1

    invoke-virtual {v13, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 943
    new-instance v6, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p3

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v6, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 944
    .local v6, "f":Ljava/io/File;
    const/4 v10, 0x0

    .line 946
    .local v10, "md5":Ljava/lang/String;
    :try_start_3a
    invoke-static {v6}, Lcom/kestrel/BBVP/MD5Util;->getFileMD5String(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_41} :catch_71

    move-result-object v10

    .line 951
    :goto_42
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_76

    sget-object v13, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget v14, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_76

    .line 952
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    .line 953
    move-object/from16 v0, p0

    iget v13, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    iput v13, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    .line 954
    move-object/from16 v0, p0

    iget v13, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/kestrel/BBVP/Title;->downloaddata(I)V

    goto :goto_19

    .line 947
    :catch_71
    move-exception v4

    .line 949
    .local v4, "e1":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_42

    .line 958
    .end local v4    # "e1":Ljava/io/IOException;
    :cond_76
    :try_start_76
    const-string v13, "/"

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v13

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 960
    new-instance v11, Ljava/net/URL;

    move-object/from16 v0, p1

    invoke-direct {v11, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 961
    .local v11, "myURL":Ljava/net/URL;
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    .line 962
    .local v2, "conn":Ljava/net/URLConnection;
    move-object v0, v2

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v9, v0

    .line 963
    .local v9, "httpUrlConnection":Ljava/net/HttpURLConnection;
    const-string v13, "Content-type"

    const-string v14, "application/x-java-serialized-object"

    invoke-virtual {v9, v13, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 964
    const/16 v13, 0x2710

    invoke-virtual {v9, v13}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 965
    const/16 v13, 0x2710

    invoke-virtual {v9, v13}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 966
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V

    .line 967
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    .line 968
    invoke-virtual {v2}, Ljava/net/URLConnection;->getContentLength()I

    move-result v7

    .line 978
    .local v7, "fileSize":I
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v15, "\u6587\u4ef6MD5:"

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, " | "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, "\u56fa\u5b9aMD5\uff1a"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    sget-object v13, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget v0, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    move/from16 v16, v0

    move/from16 v0, v16

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_e9
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_e9} :catch_105

    .line 979
    const/16 v13, 0x7d0

    if-le v7, v13, :cond_209

    .line 981
    :try_start_ed
    new-instance v13, Ljava/io/File;

    move-object/from16 v0, p2

    invoke-direct {v13, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_ed .. :try_end_f7} :catch_13d

    .line 985
    :goto_f7
    :try_start_f7
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    if-nez v13, :cond_142

    new-instance v13, Ljava/lang/RuntimeException;

    const-string v14, "stream is null"

    invoke-direct {v13, v14}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v13
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_105} :catch_105

    .line 1043
    .end local v2    # "conn":Ljava/net/URLConnection;
    .end local v7    # "fileSize":I
    .end local v9    # "httpUrlConnection":Ljava/net/HttpURLConnection;
    .end local v11    # "myURL":Ljava/net/URL;
    :catch_105
    move-exception v3

    .line 1044
    .local v3, "e":Ljava/lang/Exception;
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u62a5\u9519\u95ee\u9898:"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1045
    sget-object v13, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-eqz v13, :cond_19

    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/kestrel/BBVP/Title;->stop:Z

    if-nez v13, :cond_19

    .line 1046
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_135

    .line 1047
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 1049
    :cond_135
    const/4 v13, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto/16 :goto_19

    .line 982
    .end local v3    # "e":Ljava/lang/Exception;
    .restart local v2    # "conn":Ljava/net/URLConnection;
    .restart local v7    # "fileSize":I
    .restart local v9    # "httpUrlConnection":Ljava/net/HttpURLConnection;
    .restart local v11    # "myURL":Ljava/net/URL;
    :catch_13d
    move-exception v3

    .line 983
    .restart local v3    # "e":Ljava/lang/Exception;
    :try_start_13e
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_f7

    .line 987
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_142
    new-instance v8, Ljava/io/FileOutputStream;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p3

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v8, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 989
    .local v8, "fos":Ljava/io/FileOutputStream;
    const/16 v13, 0x1000

    new-array v1, v13, [B

    .line 991
    .local v1, "buf":[B
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u5f00\u59cb\u4e0b\u8f7d:"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 995
    :goto_172
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    invoke-virtual {v13, v1}, Ljava/io/InputStream;->read([B)I
    :try_end_179
    .catch Ljava/lang/Exception; {:try_start_13e .. :try_end_179} :catch_105

    move-result v12

    .line 996
    .local v12, "numread":I
    const/4 v13, -0x1

    if-ne v12, v13, :cond_1be

    .line 1019
    :cond_17d
    :goto_17d
    :try_start_17d
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_184
    .catch Ljava/lang/Exception; {:try_start_17d .. :try_end_184} :catch_1e1

    .line 1025
    :goto_184
    :try_start_184
    invoke-static {v6}, Lcom/kestrel/BBVP/MD5Util;->getFileMD5String(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    .line 1026
    if-eqz v10, :cond_1fb

    sget-object v13, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget v14, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1fb

    .line 1027
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    .line 1028
    move-object/from16 v0, p0

    iget v13, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    iput v13, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    .line 1029
    move-object/from16 v0, p0

    iget v13, v0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/kestrel/BBVP/Title;->downloaddata(I)V
    :try_end_1b6
    .catch Ljava/io/IOException; {:try_start_184 .. :try_end_1b6} :catch_1b8
    .catch Ljava/lang/Exception; {:try_start_184 .. :try_end_1b6} :catch_105

    goto/16 :goto_19

    .line 1034
    :catch_1b8
    move-exception v3

    .line 1035
    .local v3, "e":Ljava/io/IOException;
    :try_start_1b9
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_19

    .line 1001
    .end local v3    # "e":Ljava/io/IOException;
    :cond_1be
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/kestrel/BBVP/Title;->stop:Z

    if-eqz v13, :cond_1dc

    .line 1002
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;
    :try_end_1c8
    .catch Ljava/lang/Exception; {:try_start_1b9 .. :try_end_1c8} :catch_105

    if-eqz v13, :cond_17d

    .line 1004
    :try_start_1ca
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    .line 1005
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/kestrel/BBVP/Title;->is:Ljava/io/InputStream;
    :try_end_1d6
    .catch Ljava/io/IOException; {:try_start_1ca .. :try_end_1d6} :catch_1d7
    .catch Ljava/lang/Exception; {:try_start_1ca .. :try_end_1d6} :catch_105

    goto :goto_17d

    .line 1006
    :catch_1d7
    move-exception v3

    .line 1007
    .restart local v3    # "e":Ljava/io/IOException;
    :try_start_1d8
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_17d

    .line 1012
    .end local v3    # "e":Ljava/io/IOException;
    :cond_1dc
    const/4 v13, 0x0

    invoke-virtual {v8, v1, v13, v12}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_172

    .line 1020
    :catch_1e1
    move-exception v5

    .line 1022
    .local v5, "ex":Ljava/lang/Exception;
    const-string v13, "tag"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u81ea\u5df1\u6253\u5370\u7684error: "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1fa
    .catch Ljava/lang/Exception; {:try_start_1d8 .. :try_end_1fa} :catch_105

    goto :goto_184

    .line 1031
    .end local v5    # "ex":Ljava/lang/Exception;
    :cond_1fb
    :try_start_1fb
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/kestrel/BBVP/Title;->stop:Z

    if-nez v13, :cond_19

    const/4 v13, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V
    :try_end_207
    .catch Ljava/io/IOException; {:try_start_1fb .. :try_end_207} :catch_1b8
    .catch Ljava/lang/Exception; {:try_start_1fb .. :try_end_207} :catch_105

    goto/16 :goto_19

    .line 1038
    .end local v1    # "buf":[B
    .end local v8    # "fos":Ljava/io/FileOutputStream;
    .end local v12    # "numread":I
    :cond_209
    :try_start_209
    sget-object v13, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-eqz v13, :cond_19

    .line 1039
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u5927\u5c0f\u95ee\u9898:"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1040
    const/4 v13, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V
    :try_end_22b
    .catch Ljava/lang/Exception; {:try_start_209 .. :try_end_22b} :catch_105

    goto/16 :goto_19
.end method

.method private downloaddata(I)V
    .registers 10
    .param p1, "pint"    # I

    .prologue
    const/high16 v7, 0x40000000    # 2.0f

    .line 794
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_99

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-gt p1, v3, :cond_99

    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_99

    .line 795
    int-to-float v3, p1

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    iput v3, p0, Lcom/kestrel/BBVP/Title;->downloadbarfloat:F

    .line 796
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v4, p0, Lcom/kestrel/BBVP/Title;->downloadbarfloat:F

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 797
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    new-instance v4, Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/kestrel/BBVP/Title;->downloadbarfloat:F

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    float-to-int v5, v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "%"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setText(Ljava/lang/String;)V

    .line 798
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    iget-object v4, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    div-float/2addr v5, v7

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v5

    div-float/2addr v5, v7

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    iget-object v6, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/text/ChangeableText;->getHeight()F

    move-result v6

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 799
    iget v3, p0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    iget-object v4, p0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_94

    .line 800
    new-instance v3, Lcom/kestrel/BBVP/Title$13;

    invoke-direct {v3, p0}, Lcom/kestrel/BBVP/Title$13;-><init>(Lcom/kestrel/BBVP/Title;)V

    .line 808
    invoke-virtual {v3}, Lcom/kestrel/BBVP/Title$13;->start()V

    .line 860
    :cond_93
    :goto_93
    return-void

    .line 810
    :cond_94
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto :goto_93

    .line 812
    :cond_99
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt p1, v3, :cond_158

    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_158

    .line 813
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->musicname:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->musicinformation:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->mv_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->easy_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->normal_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->hard_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_158

    .line 814
    sget v3, Lcom/kestrel/BBVP/PublicData;->version:I

    iput v3, p0, Lcom/kestrel/BBVP/Title;->version:I

    .line 815
    const-string v3, ""

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Lcom/kestrel/BBVP/Title;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 816
    .local v2, "score":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 817
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v3, "version"

    iget v4, p0, Lcom/kestrel/BBVP/Title;->version:I

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 818
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 820
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 821
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const-string v4, "100%"

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setText(Ljava/lang/String;)V

    .line 822
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    iget-object v4, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    div-float/2addr v5, v7

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v5

    div-float/2addr v5, v7

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    iget-object v6, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/text/ChangeableText;->getHeight()F

    move-result v6

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 823
    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v4, Lcom/kestrel/BBVP/Title$14;

    invoke-direct {v4, p0}, Lcom/kestrel/BBVP/Title$14;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 849
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 850
    .local v1, "intent":Landroid/content/Intent;
    const-class v3, Lcom/kestrel/BBVP/SelectRoom;

    invoke-virtual {v1, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 851
    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/Title;->startActivity(Landroid/content/Intent;)V

    .line 852
    invoke-virtual {p0}, Lcom/kestrel/BBVP/Title;->finish()V

    .line 853
    invoke-static {}, Ljava/lang/System;->gc()V

    goto/16 :goto_93

    .line 855
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "score":Landroid/content/SharedPreferences;
    :cond_158
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt p1, v3, :cond_93

    iget-object v3, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_93

    .line 856
    sget-object v3, Lcom/kestrel/BBVP/PublicData;->musicname:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_198

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->musicinformation:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_198

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->mv_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_198

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->easy_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_198

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->normal_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_198

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->hard_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_93

    .line 858
    :cond_198
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto/16 :goto_93
.end method

.method private getVersionMap(Ljava/lang/String;)Ljava/util/Map;
    .registers 8
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 768
    if-eqz p1, :cond_50

    .line 770
    :try_start_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "data"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 771
    .local v3, "jsonObject":Lorg/json/JSONObject;
    const-string v4, "version"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    sput v4, Lcom/kestrel/BBVP/PublicData;->version:I

    .line 772
    const-string v4, "detail"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/kestrel/BBVP/PublicData;->gamedetail:Ljava/lang/String;

    .line 773
    const-string v4, "host"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 774
    .local v1, "hostarray":Lorg/json/JSONArray;
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_36

    .line 775
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_30
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lt v2, v4, :cond_38

    .line 790
    .end local v1    # "hostarray":Lorg/json/JSONArray;
    .end local v2    # "i":I
    .end local v3    # "jsonObject":Lorg/json/JSONObject;
    :cond_36
    :goto_36
    const/4 v4, 0x0

    return-object v4

    .line 776
    .restart local v1    # "hostarray":Lorg/json/JSONArray;
    .restart local v2    # "i":I
    .restart local v3    # "jsonObject":Lorg/json/JSONObject;
    :cond_38
    sget-object v4, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 777
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v5, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V
    :try_end_48
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_48} :catch_4b

    .line 775
    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    .line 780
    .end local v1    # "hostarray":Lorg/json/JSONArray;
    .end local v2    # "i":I
    .end local v3    # "jsonObject":Lorg/json/JSONObject;
    :catch_4b
    move-exception v0

    .line 781
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_36

    .line 784
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_50
    iget v4, p0, Lcom/kestrel/BBVP/Title;->version:I

    if-eqz v4, :cond_58

    .line 785
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->checkdata()V

    goto :goto_36

    .line 787
    :cond_58
    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lcom/kestrel/BBVP/Title;->sendMsg(I)V

    goto :goto_36
.end method

.method private reset()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 1173
    invoke-static {}, Lcom/kestrel/BBVP/PublicData;->redownload()V

    .line 1174
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    .line 1175
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 1176
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1177
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1178
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/ChangeableText;->setVisible(Z)V

    .line 1181
    iput v1, p0, Lcom/kestrel/BBVP/Title;->folder:I

    .line 1182
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/Title;->downloadbarfloat:F

    .line 1183
    iput v1, p0, Lcom/kestrel/BBVP/Title;->hostnumber:I

    .line 1184
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->button:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/camera/hud/HUD;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 1185
    return-void
.end method

.method private sendMsg(I)V
    .registers 4
    .param p1, "flag"    # I

    .prologue
    .line 1055
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 1056
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->what:I

    .line 1057
    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1058
    return-void
.end method


# virtual methods
.method public getMap(Ljava/lang/String;)Ljava/util/Map;
    .registers 11
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1065
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "data"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1066
    .local v2, "jsonObject":Lorg/json/JSONObject;
    const-string v5, "season"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 1067
    .local v4, "seasonarray":Lorg/json/JSONArray;
    if-eqz v4, :cond_20

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_20

    .line 1068
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1a
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lt v1, v5, :cond_22

    .line 1106
    .end local v1    # "i":I
    .end local v2    # "jsonObject":Lorg/json/JSONObject;
    .end local v4    # "seasonarray":Lorg/json/JSONArray;
    :cond_20
    :goto_20
    const/4 v5, 0x0

    return-object v5

    .line 1069
    .restart local v1    # "i":I
    .restart local v2    # "jsonObject":Lorg/json/JSONObject;
    .restart local v4    # "seasonarray":Lorg/json/JSONArray;
    :cond_22
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1071
    const/4 v3, 0x0

    .local v3, "p":I
    :goto_2c
    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "music"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lt v3, v5, :cond_3f

    .line 1068
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 1074
    :cond_3f
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1075
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->musicname:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1076
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->musicinformation:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "information"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1077
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->easy:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "easy"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1078
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->normal:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "normal"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1079
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->hard:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "hard"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1080
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "music"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/kestrel/BBVP/Title;->folder:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "easy"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "music"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "easy_id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "music"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/kestrel/BBVP/Title;->folder:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "normal"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "music"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "normal_id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1082
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "music"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/kestrel/BBVP/Title;->folder:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "hard"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "music"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "hard_id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1083
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->easy_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "easy_xml_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1084
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->normal_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "normal_xml_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1085
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->hard_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "hard_xml_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1086
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->mv_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "mv_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1087
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    const-string v6, "icon.kg"

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1088
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mv"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/kestrel/BBVP/Title;->folder:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1089
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "icon_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1090
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    const-string v6, "background.kg"

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1091
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mv"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/kestrel/BBVP/Title;->folder:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1092
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "background_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1093
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    const-string v6, "sample.ks"

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1094
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mv"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/kestrel/BBVP/Title;->folder:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1095
    sget-object v5, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "music"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "sample_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1099
    iget v5, p0, Lcom/kestrel/BBVP/Title;->folder:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/kestrel/BBVP/Title;->folder:I
    :try_end_2a3
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_2a3} :catch_2a7

    .line 1071
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2c

    .line 1103
    .end local v1    # "i":I
    .end local v2    # "jsonObject":Lorg/json/JSONObject;
    .end local v3    # "p":I
    .end local v4    # "seasonarray":Lorg/json/JSONArray;
    :catch_2a7
    move-exception v0

    .line 1104
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto/16 :goto_20
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 7
    .param p1, "arg0"    # Landroid/media/MediaPlayer;

    .prologue
    const/4 v1, 0x0

    .line 1140
    iput-boolean v1, p0, Lcom/kestrel/BBVP/Title;->isplaying:Z

    .line 1142
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setVisible(Z)V

    .line 1143
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/high16 v4, 0x43f00000    # 480.0f

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1144
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v2, 0x40a00000    # 5.0f

    new-instance v3, Lcom/kestrel/BBVP/Title$16;

    invoke-direct {v3, p0}, Lcom/kestrel/BBVP/Title$16;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/camera/hud/HUD;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1159
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v2, 0x1

    .line 1188
    const/4 v1, 0x4

    if-ne p1, v1, :cond_88

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_88

    .line 1189
    iget-boolean v1, p0, Lcom/kestrel/BBVP/Title;->canback:Z

    if-eqz v1, :cond_7e

    .line 1190
    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/Entity;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_80

    .line 1191
    iput-boolean v2, p0, Lcom/kestrel/BBVP/Title;->stop:Z

    .line 1192
    iget-object v1, p0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_7b

    .line 1193
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "KGS/BBVP/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/Title;->downloadnum:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1194
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_7b

    .line 1195
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5220\u9664\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1196
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1199
    .end local v0    # "f":Ljava/io/File;
    :cond_7b
    invoke-direct {p0}, Lcom/kestrel/BBVP/Title;->reset()V

    :cond_7e
    :goto_7e
    move v1, v2

    .line 1206
    :goto_7f
    return v1

    .line 1201
    :cond_80
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    goto :goto_7e

    .line 1206
    :cond_88
    invoke-super {p0, p1, p2}, Lorg/anddev/andengine/ui/activity/BaseGameActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v1

    goto :goto_7f
.end method

.method public onLoadComplete()V
    .registers 1

    .prologue
    .line 204
    return-void
.end method

.method public onLoadEngine()Lorg/anddev/andengine/engine/Engine;
    .registers 9

    .prologue
    const/high16 v7, 0x44480000    # 800.0f

    const/high16 v5, 0x43f00000    # 480.0f

    const/4 v3, 0x0

    const/4 v6, 0x1

    .line 208
    new-instance v2, Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v3, v3, v7, v5}, Lorg/anddev/andengine/engine/camera/Camera;-><init>(FFFF)V

    iput-object v2, p0, Lcom/kestrel/BBVP/Title;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    .line 210
    new-instance v1, Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lorg/anddev/andengine/engine/options/EngineOptions;

    sget-object v3, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    new-instance v4, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;

    invoke-direct {v4, v7, v5}, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;-><init>(FF)V

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v6, v3, v4, v5}, Lorg/anddev/andengine/engine/options/EngineOptions;-><init>(ZLorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;Lorg/anddev/andengine/engine/camera/Camera;)V

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsMusic(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsSound(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/anddev/andengine/engine/Engine;-><init>(Lorg/anddev/andengine/engine/options/EngineOptions;)V

    .line 212
    .local v1, "engine":Lorg/anddev/andengine/engine/Engine;
    :try_start_28
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 213
    new-instance v2, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;

    invoke-direct {v2}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;-><init>()V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->setTouchController(Lorg/anddev/andengine/input/touch/controller/ITouchController;)V

    .line 214
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupportedDistinct(Landroid/content/Context;)Z

    .line 223
    :goto_39
    return-object v1

    .line 218
    :cond_3a
    const-string v2, "Sorry your device does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_44
    .catch Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException; {:try_start_28 .. :try_end_44} :catch_45

    goto :goto_39

    .line 220
    :catch_45
    move-exception v0

    .line 221
    .local v0, "e":Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;
    const-string v2, "Sorry your Android Version does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    invoke-static {p0, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_39
.end method

.method public onLoadResources()V
    .registers 12

    .prologue
    .line 228
    const-string v0, "gfx/"

    invoke-static {v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 229
    const-string v0, "mfx/"

    invoke-static {v0}, Lorg/anddev/andengine/audio/music/MusicFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 230
    const-string v0, "mfx/"

    invoke-static {v0}, Lorg/anddev/andengine/audio/sound/SoundFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 232
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v2, 0x800

    const/16 v4, 0x400

    sget-object v5, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 233
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "titlebackground.png"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->backgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 234
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "background.png"

    const/16 v4, 0x322

    const/4 v5, 0x0

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->blackTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 235
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "cube.png"

    const/16 v4, 0x644

    const/4 v5, 0x0

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->cubeTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 236
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "title.png"

    const/4 v4, 0x0

    const/16 v5, 0x262

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->titleTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 237
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "startbutton.png"

    const/16 v4, 0x322

    const/16 v5, 0x262

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->titlebuttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 238
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "downloadbarbackground.png"

    const/4 v4, 0x0

    const/16 v5, 0x2f0

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadbarbackgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 239
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "downloadbar.png"

    const/16 v4, 0x78

    const/16 v5, 0x2f0

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->downloadbarTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 241
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v2, 0x400

    const/16 v4, 0x800

    sget-object v5, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 242
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP0.png"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 243
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP1.png"

    const/4 v4, 0x0

    const/16 v5, 0xaa

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 244
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP2.png"

    const/4 v4, 0x0

    const/16 v5, 0x154

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP2TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 245
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP3.png"

    const/4 v4, 0x0

    const/16 v5, 0x1fe

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP3TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 246
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP4.png"

    const/4 v4, 0x0

    const/16 v5, 0x2a8

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP4TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 247
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP5.png"

    const/4 v4, 0x0

    const/16 v5, 0x352

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP5TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 248
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP6.png"

    const/4 v4, 0x0

    const/16 v5, 0x3fc

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP6TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 249
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v2, "HTP7.png"

    const/4 v4, 0x0

    const/16 v5, 0x4a6

    invoke-static {v0, p0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->HTP7TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 251
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v2, 0x800

    const/16 v4, 0x200

    sget-object v5, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v6, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v2, v4, v5, v6}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 252
    new-instance v1, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v0, "gfx/mikubody.png"

    invoke-direct {v1, p0, v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 253
    .local v1, "onmikubody":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    new-instance v10, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v0, "gfx/mikumouth.png"

    invoke-direct {v10, p0, v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 254
    .local v10, "onmikumouth":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v2, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v4, 0x800

    const/16 v5, 0x200

    invoke-direct {v2, v4, v5}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 255
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mikubodyTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 256
    iget-object v2, p0, Lcom/kestrel/BBVP/Title;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x5d2

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x1

    move-object v3, v10

    invoke-static/range {v2 .. v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mikumouthTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 258
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v2, 0x400

    const/16 v4, 0x100

    sget-object v5, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v6, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v2, v4, v5, v6}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mcheck:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 259
    new-instance v3, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v0, "gfx/check.png"

    invoke-direct {v3, p0, v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 260
    .local v3, "onbutton":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mcheck:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v2, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v4, 0x400

    const/16 v5, 0x100

    invoke-direct {v2, v4, v5}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 261
    iget-object v2, p0, Lcom/kestrel/BBVP/Title;->mcheck:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    invoke-static/range {v2 .. v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->checkTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 263
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v2, 0x100

    const/16 v4, 0x100

    sget-object v5, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Title;->mDFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 264
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mDFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v2, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v4, 0x100

    const/16 v5, 0x100

    invoke-direct {v2, v4, v5}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v2, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 265
    new-instance v4, Lorg/anddev/andengine/opengl/font/Font;

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mDFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    const/high16 v7, 0x41300000    # 11.0f

    const/4 v8, 0x1

    const/4 v9, -0x1

    invoke-direct/range {v4 .. v9}, Lorg/anddev/andengine/opengl/font/Font;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZI)V

    iput-object v4, p0, Lcom/kestrel/BBVP/Title;->mdownloadFont:Lorg/anddev/andengine/opengl/font/Font;

    .line 267
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getTextureManager()Lorg/anddev/andengine/opengl/texture/TextureManager;

    move-result-object v0

    const/4 v2, 0x5

    new-array v2, v2, [Lorg/anddev/andengine/opengl/texture/ITexture;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mSprite:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v2, v4

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mcheck:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v2, v4

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v2, v4

    const/4 v4, 0x3

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mDFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v2, v4

    const/4 v4, 0x4

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mHTP:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v2, v4

    invoke-virtual {v0, v2}, Lorg/anddev/andengine/opengl/texture/TextureManager;->loadTextures([Lorg/anddev/andengine/opengl/texture/ITexture;)V

    .line 268
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getFontManager()Lorg/anddev/andengine/opengl/font/FontManager;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Lorg/anddev/andengine/opengl/font/Font;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/kestrel/BBVP/Title;->mdownloadFont:Lorg/anddev/andengine/opengl/font/Font;

    aput-object v5, v2, v4

    invoke-virtual {v0, v2}, Lorg/anddev/andengine/opengl/font/FontManager;->loadFonts([Lorg/anddev/andengine/opengl/font/Font;)V

    .line 269
    return-void
.end method

.method public onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
    .registers 25

    .prologue
    .line 273
    sget-boolean v3, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-eqz v3, :cond_61e

    .line 274
    const-string v3, "http://iruinefree02.opendrive.com/files/M180Njg3NjYyOF9GNFVncl8zMjEy/version.json"

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->versionurl:Ljava/lang/String;

    .line 279
    :goto_a
    invoke-static {}, Lcom/kestrel/BBVP/PublicData;->redownload()V

    .line 280
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v4, Lorg/anddev/andengine/entity/util/FPSLogger;

    invoke-direct {v4}, Lorg/anddev/andengine/entity/util/FPSLogger;-><init>()V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/Engine;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 281
    new-instance v3, Lorg/anddev/andengine/entity/scene/Scene;

    invoke-direct {v3}, Lorg/anddev/andengine/entity/scene/Scene;-><init>()V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 282
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v4, Lorg/anddev/andengine/entity/scene/background/ColorBackground;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v7}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;-><init>(FFF)V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/scene/Scene;->setBackground(Lorg/anddev/andengine/entity/scene/background/IBackground;)V

    .line 283
    new-instance v3, Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-direct {v3}, Lorg/anddev/andengine/engine/camera/hud/HUD;-><init>()V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    .line 284
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v3}, Lorg/anddev/andengine/engine/camera/hud/HUD;->setOnAreaTouchTraversalFrontToBack()V

    .line 285
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;->setTouchAreaBindingEnabled(Z)V

    .line 286
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/camera/Camera;->setHUD(Lorg/anddev/andengine/engine/camera/hud/HUD;)V

    .line 287
    const-string v3, ""

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Lcom/kestrel/BBVP/Title;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v21

    .line 288
    .local v21, "mapsinformation":Landroid/content/SharedPreferences;
    const-string v3, "version"

    const/4 v4, 0x0

    move-object/from16 v0, v21

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/kestrel/BBVP/Title;->version:I

    .line 289
    const/16 v20, 0x0

    .local v20, "i":I
    :goto_6c
    const/16 v3, 0x64

    move/from16 v0, v20

    if-lt v0, v3, :cond_626

    .line 296
    const/high16 v3, 0x7f040000

    move-object/from16 v0, p0

    invoke-static {v0, v3}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    .line 298
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->start()V

    .line 299
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/kestrel/BBVP/Title;->isplaying:Z

    .line 300
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    move-object/from16 v0, p0

    invoke-virtual {v3, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 302
    new-instance v2, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x44480000    # 800.0f

    const/high16 v6, 0x43f00000    # 480.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/kestrel/BBVP/Title;->blackTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct/range {v2 .. v7}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFFFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 303
    .local v2, "blackbackground":Lorg/anddev/andengine/entity/sprite/Sprite;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v3, v2}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 305
    new-instance v3, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->backgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 307
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/high16 v4, 0x43c80000    # 400.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    const/high16 v5, 0x43f00000    # 480.0f

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 308
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotationCenter(FF)V

    .line 309
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenter(FF)V

    .line 310
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/Title$2;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Lcom/kestrel/BBVP/Title$2;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 336
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 337
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->background:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 338
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/Title;->backgroundupdate()V

    .line 340
    new-instance v3, Lorg/anddev/andengine/entity/primitive/Rectangle;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x44480000    # 800.0f

    const/high16 v7, 0x43f00000    # 480.0f

    invoke-direct {v3, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;-><init>(FFFF)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 341
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v7, 0x3f333333    # 0.7f

    invoke-virtual {v3, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setColor(FFFF)V

    .line 342
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setZIndex(I)V

    .line 343
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setVisible(Z)V

    .line 344
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->black:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 346
    new-instance v3, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->mikubodyTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->getHeight()I

    move-result v5

    rsub-int v5, v5, 0x1e0

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->mikubodyTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 347
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 349
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setCurrentTileIndex(I)V

    .line 350
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 351
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->mikubody:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    new-instance v7, Lcom/kestrel/BBVP/Title$3;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Lcom/kestrel/BBVP/Title$3;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v4, v5, v6, v7}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 362
    new-instance v22, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/high16 v3, 0x43410000    # 193.0f

    const/high16 v4, 0x436b0000    # 235.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->mikumouthTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-object/from16 v0, v22

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 363
    .local v22, "mikumouth":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    const/4 v3, 0x1

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 364
    const/4 v3, 0x0

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setCurrentTileIndex(I)V

    .line 366
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v22

    invoke-virtual {v3, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 367
    new-instance v3, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x1

    new-instance v6, Lcom/kestrel/BBVP/Title$4;

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-direct {v6, v0, v1}, Lcom/kestrel/BBVP/Title$4;-><init>(Lcom/kestrel/BBVP/Title;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 376
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x41400000    # 12.0f

    new-instance v6, Lcom/kestrel/BBVP/Title$5;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Lcom/kestrel/BBVP/Title$5;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 385
    new-instance v23, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->titleTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    rsub-int v3, v3, 0x190

    int-to-float v3, v3

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->titleTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, v23

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 386
    .local v23, "title":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x2

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 387
    const v3, 0x3e99999a    # 0.3f

    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3e99999a    # 0.3f

    move-object/from16 v0, v23

    invoke-virtual {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 388
    new-instance v3, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v4, 0x3f800000    # 1.0f

    new-instance v5, Lcom/kestrel/BBVP/Title$6;

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    invoke-direct {v5, v0, v1}, Lcom/kestrel/BBVP/Title$6;-><init>(Lcom/kestrel/BBVP/Title;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v3, v4, v5}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 401
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-object/from16 v0, v23

    invoke-virtual {v3, v0}, Lorg/anddev/andengine/engine/camera/hud/HUD;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 403
    new-instance v3, Lcom/kestrel/BBVP/Title$7;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->titlebuttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int v4, v4, 0x320

    add-int/lit8 v4, v4, -0x14

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->titlebuttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v5

    rsub-int v5, v5, 0x1e0

    add-int/lit8 v5, v5, -0x14

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->titlebuttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v4, v5, v6}, Lcom/kestrel/BBVP/Title$7;-><init>(Lcom/kestrel/BBVP/Title;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->button:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 451
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->button:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 452
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->button:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 453
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->button:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 455
    new-instance v10, Lorg/anddev/andengine/entity/primitive/Rectangle;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x44480000    # 800.0f

    const/high16 v6, 0x43f00000    # 480.0f

    invoke-direct {v10, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/primitive/Rectangle;-><init>(FFFF)V

    .line 456
    .local v10, "checkbackground":Lorg/anddev/andengine/entity/primitive/Rectangle;
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v6, 0x3f666666    # 0.9f

    invoke-virtual {v10, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setColor(FFFF)V

    .line 457
    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setZIndex(I)V

    .line 458
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v10}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 459
    new-instance v9, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->checkTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-direct {v9, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 460
    .local v9, "check":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    const/high16 v3, 0x43c80000    # 400.0f

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    const/high16 v4, 0x43700000    # 240.0f

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    const/high16 v5, 0x42dc0000    # 110.0f

    add-float/2addr v4, v5

    invoke-virtual {v9, v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 461
    const/4 v3, 0x1

    invoke-virtual {v9, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 462
    const-wide/16 v3, 0xc8

    invoke-virtual {v9, v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(J)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 463
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v9}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 465
    new-instance v12, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTP0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    rsub-int v3, v3, 0x190

    int-to-float v3, v3

    const/high16 v4, 0x42700000    # 60.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v12, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 466
    .local v12, "htp0":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    invoke-virtual {v12, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 467
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 468
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v12}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 469
    new-instance v13, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v13, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 470
    .local v13, "htp1":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    invoke-virtual {v13, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 471
    const/4 v3, 0x0

    invoke-virtual {v13, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 472
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 473
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v13}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 474
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP2TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 475
    .local v14, "htp2":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    invoke-virtual {v14, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 476
    const/4 v3, 0x0

    invoke-virtual {v14, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 477
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v14}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 479
    new-instance v15, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP3TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v15, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 480
    .local v15, "htp3":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    invoke-virtual {v15, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 481
    const/4 v3, 0x0

    invoke-virtual {v15, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 482
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 483
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v15}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 484
    new-instance v16, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP4TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, v16

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 485
    .local v16, "htp4":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    move-object/from16 v0, v16

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 486
    const/4 v3, 0x0

    move-object/from16 v0, v16

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 487
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 488
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 489
    new-instance v17, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP5TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, v17

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 490
    .local v17, "htp5":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 491
    const/4 v3, 0x0

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 492
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    move-object/from16 v0, v17

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 493
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v17

    invoke-virtual {v3, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 494
    new-instance v18, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP6TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, v18

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 495
    .local v18, "htp6":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 496
    const/4 v3, 0x0

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 497
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    move-object/from16 v0, v18

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 498
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v18

    invoke-virtual {v3, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 499
    new-instance v19, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->HTP7TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, v19

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 500
    .local v19, "htp7":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v3, 0x1

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 501
    const/4 v3, 0x0

    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 502
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->HTPA:Ljava/util/ArrayList;

    move-object/from16 v0, v19

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 503
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v19

    invoke-virtual {v3, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 505
    new-instance v3, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v4

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v5

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    const/high16 v6, 0x42340000    # 45.0f

    add-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 506
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 507
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 508
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 509
    new-instance v3, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->downloadbarTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v6}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    sub-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->downloadbarTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 510
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 511
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenter(FF)V

    .line 512
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/Title;->downloadbarfloat:F

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 513
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 514
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->downloadbar:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 516
    new-instance v3, Lorg/anddev/andengine/entity/text/ChangeableText;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->mdownloadFont:Lorg/anddev/andengine/opengl/font/Font;

    const-string v7, "0%"

    const/4 v8, 0x4

    invoke-direct/range {v3 .. v8}, Lorg/anddev/andengine/entity/text/ChangeableText;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;I)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    .line 517
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->downloadbarbackground:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/text/ChangeableText;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 518
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setZIndex(I)V

    .line 519
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setVisible(Z)V

    .line 520
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->downloadtext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 522
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    .line 523
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->setZIndex(I)V

    .line 524
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->sortChildren()V

    .line 525
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 527
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->setZIndex(I)V

    .line 528
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v3}, Lorg/anddev/andengine/engine/camera/hud/HUD;->sortChildren()V

    .line 529
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->getX()F

    move-result v4

    const/high16 v5, 0x43f00000    # 480.0f

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/Entity;->setPosition(FF)V

    .line 530
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/Title;->miku:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 531
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 533
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/Title$8;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Lcom/kestrel/BBVP/Title$8;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/scene/Scene;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 539
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v3

    .line 277
    .end local v2    # "blackbackground":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v9    # "check":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .end local v10    # "checkbackground":Lorg/anddev/andengine/entity/primitive/Rectangle;
    .end local v12    # "htp0":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v13    # "htp1":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v14    # "htp2":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v15    # "htp3":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v16    # "htp4":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v17    # "htp5":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v18    # "htp6":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v19    # "htp7":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v20    # "i":I
    .end local v21    # "mapsinformation":Landroid/content/SharedPreferences;
    .end local v22    # "mikumouth":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .end local v23    # "title":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_61e
    const-string v3, "http://iruinefree02.opendrive.com/files/M180Njg3NjYyOF9GNFVncl8zMjEy/version.json"

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/kestrel/BBVP/Title;->versionurl:Ljava/lang/String;

    goto/16 :goto_a

    .line 290
    .restart local v20    # "i":I
    .restart local v21    # "mapsinformation":Landroid/content/SharedPreferences;
    :cond_626
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "host"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v20 .. v20}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    move-object/from16 v0, v21

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 291
    .local v11, "h":Ljava/lang/String;
    const-string v3, ""

    if-eq v11, v3, :cond_64c

    .line 292
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title;->host:Ljava/util/ArrayList;

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    :cond_64c
    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_6c
.end method

.method public onPauseGame()V
    .registers 2

    .prologue
    .line 1110
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1111
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 1115
    :goto_11
    return-void

    .line 1113
    :cond_12
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    goto :goto_11
.end method

.method public onResumeGame()V
    .registers 5

    .prologue
    .line 1117
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/kestrel/BBVP/Title;->isplaying:Z

    if-eqz v0, :cond_16

    .line 1118
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->mMP:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1136
    :cond_15
    :goto_15
    return-void

    .line 1119
    :cond_16
    iget-boolean v0, p0, Lcom/kestrel/BBVP/Title;->isplaying:Z

    if-nez v0, :cond_15

    .line 1120
    iget-object v0, p0, Lcom/kestrel/BBVP/Title;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v2, 0x40a00000    # 5.0f

    new-instance v3, Lcom/kestrel/BBVP/Title$15;

    invoke-direct {v3, p0}, Lcom/kestrel/BBVP/Title$15;-><init>(Lcom/kestrel/BBVP/Title;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/camera/hud/HUD;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    goto :goto_15
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass1 (com.kestrel.BBVP.Title$1)
.class Lcom/kestrel/BBVP/Title$1;
.super Landroid/os/Handler;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/Title;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    .line 104
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 13
    .param p1, "msg"    # Landroid/os/Message;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ShowToast"
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 110
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_10

    .line 112
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_104

    .line 166
    :cond_10
    :goto_10
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 167
    return-void

    .line 115
    :pswitch_14
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    const-string v2, "Cannot read or write to SDCARD!"

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 116
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$0(Lcom/kestrel/BBVP/Title;)V

    goto :goto_10

    .line 119
    :pswitch_25
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$1(Lcom/kestrel/BBVP/Title;)I

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$2(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_48

    .line 120
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    const-string v2, "Download failed. Please try again later!"

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 121
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$0(Lcom/kestrel/BBVP/Title;)V

    goto :goto_10

    .line 123
    :cond_48
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$1(Lcom/kestrel/BBVP/Title;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/Title;->access$3(Lcom/kestrel/BBVP/Title;I)V

    .line 124
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    iget-object v2, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$4(Lcom/kestrel/BBVP/Title;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/Title;->access$5(Lcom/kestrel/BBVP/Title;I)V

    goto :goto_10

    .line 128
    :pswitch_5f
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    const-string v2, "No networking, Please connection Internet and try again"

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 129
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$0(Lcom/kestrel/BBVP/Title;)V

    goto :goto_10

    .line 132
    :pswitch_70
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    const-string v2, "Check data is failed, Please try again later!"

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 133
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$0(Lcom/kestrel/BBVP/Title;)V

    goto :goto_10

    .line 136
    :pswitch_81
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    const-string v2, "Download failed. Please try again later!!"

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 137
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$0(Lcom/kestrel/BBVP/Title;)V

    goto/16 :goto_10

    .line 141
    :pswitch_93
    :try_start_93
    new-instance v10, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/KGS/BBVP/detail.json"

    invoke-direct {v10, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    .local v10, "yourFile":Ljava/io/File;
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_a7} :catch_f9

    .line 143
    .local v9, "stream":Ljava/io/FileInputStream;
    const/4 v8, 0x0

    .line 145
    .local v8, "jsonStr":Ljava/lang/String;
    :try_start_a8
    invoke-virtual {v9}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 146
    .local v0, "fc":Ljava/nio/channels/FileChannel;
    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v6

    .line 148
    .local v6, "bb":Ljava/nio/MappedByteBuffer;
    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/nio/charset/Charset;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 151
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-virtual {v1, v8}, Lcom/kestrel/BBVP/Title;->getMap(Ljava/lang/String;)Ljava/util/Map;

    .line 152
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$6(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 153
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$7(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 154
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$8(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/text/ChangeableText;->setVisible(Z)V

    .line 155
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    iget-object v2, p0, Lcom/kestrel/BBVP/Title$1;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$4(Lcom/kestrel/BBVP/Title;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/Title;->access$5(Lcom/kestrel/BBVP/Title;I)V
    :try_end_f4
    .catchall {:try_start_a8 .. :try_end_f4} :catchall_ff

    .line 159
    :try_start_f4
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_f4 .. :try_end_f7} :catch_f9

    goto/16 :goto_10

    .line 161
    .end local v0    # "fc":Ljava/nio/channels/FileChannel;
    .end local v6    # "bb":Ljava/nio/MappedByteBuffer;
    .end local v8    # "jsonStr":Ljava/lang/String;
    .end local v9    # "stream":Ljava/io/FileInputStream;
    .end local v10    # "yourFile":Ljava/io/File;
    :catch_f9
    move-exception v7

    .line 162
    .local v7, "e":Ljava/lang/Exception;
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_10

    .line 158
    .end local v7    # "e":Ljava/lang/Exception;
    .restart local v8    # "jsonStr":Ljava/lang/String;
    .restart local v9    # "stream":Ljava/io/FileInputStream;
    .restart local v10    # "yourFile":Ljava/io/File;
    :catchall_ff
    move-exception v1

    .line 159
    :try_start_100
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V

    .line 160
    throw v1
    :try_end_104
    .catch Ljava/lang/Exception; {:try_start_100 .. :try_end_104} :catch_f9

    .line 112
    :pswitch_data_104
    .packed-switch 0x0
        :pswitch_14
        :pswitch_25
        :pswitch_5f
        :pswitch_70
        :pswitch_81
        :pswitch_93
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass10 (com.kestrel.BBVP.Title$10)
.class Lcom/kestrel/BBVP/Title$10;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->backgroundupdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    .line 568
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/Title$10;)Lcom/kestrel/BBVP/Title;
    .registers 2

    .prologue
    .line 568
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 20
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 571
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float v10, v1, v2

    .line 572
    .local v10, "scale":F
    new-instance v9, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;

    move-result-object v1

    const/16 v2, 0x320

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x11

    int-to-float v1, v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;

    move-result-object v2

    const/16 v3, 0x1e0

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x11

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v3}, Lcom/kestrel/BBVP/Title;->access$23(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v3

    invoke-direct {v9, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 573
    .local v9, "cube":Lorg/anddev/andengine/entity/sprite/Sprite;
    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v9, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotationCenter(FF)V

    .line 574
    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v9, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenter(FF)V

    .line 575
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;

    move-result-object v1

    const/16 v2, 0x168

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v9, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotation(F)V

    .line 576
    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 577
    new-instance v11, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v12, Lcom/kestrel/BBVP/Title$10$1;

    move-object/from16 v0, p0

    invoke-direct {v12, v0, v9}, Lcom/kestrel/BBVP/Title$10$1;-><init>(Lcom/kestrel/BBVP/Title$10;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    const/4 v1, 0x2

    new-array v13, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v14, 0x0

    .line 593
    new-instance v15, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x3

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/4 v1, 0x0

    .line 594
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4, v10}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    aput-object v2, v16, v1

    const/4 v1, 0x1

    .line 595
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v16, v1

    const/16 v17, 0x2

    .line 596
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    .line 593
    aput-object v1, v16, v17

    invoke-direct/range {v15 .. v16}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v15, v13, v14

    const/4 v14, 0x1

    .line 598
    new-instance v15, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x3

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/4 v1, 0x0

    .line 599
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    invoke-direct {v2, v3, v10, v4}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    aput-object v2, v16, v1

    const/4 v1, 0x1

    .line 600
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v16, v1

    const/16 v17, 0x2

    .line 601
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    .line 598
    aput-object v1, v16, v17

    invoke-direct/range {v15 .. v16}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v15, v13, v14

    invoke-direct {v11, v12, v13}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 577
    invoke-virtual {v9, v11}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 604
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v9}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 605
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Title$10;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 606
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass10.AnonymousClass1 (com.kestrel.BBVP.Title$10$1)
.class Lcom/kestrel/BBVP/Title$10$1;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title$10;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/Title$10;

.field private final synthetic val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title$10;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$10$1;->this$1:Lcom/kestrel/BBVP/Title$10;

    iput-object p2, p0, Lcom/kestrel/BBVP/Title$10$1;->val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 577
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/Title$10$1;)Lcom/kestrel/BBVP/Title$10;
    .registers 2

    .prologue
    .line 577
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$10$1;->this$1:Lcom/kestrel/BBVP/Title$10;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/Title$10$1;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 6
    .param p2, "arg1"    # Lorg/anddev/andengine/entity/IEntity;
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
    .line 584
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$10$1;->this$1:Lcom/kestrel/BBVP/Title$10;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$10;->access$0(Lcom/kestrel/BBVP/Title$10;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$24(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/Title$10$1$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/Title$10$1;->val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/Title$10$1$1;-><init>(Lcom/kestrel/BBVP/Title$10$1;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 591
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/Title$10$1;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 3
    .param p2, "arg1"    # Lorg/anddev/andengine/entity/IEntity;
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
    .line 580
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass10.AnonymousClass1.RunnableC00961 (com.kestrel.BBVP.Title$10$1$1)
.class Lcom/kestrel/BBVP/Title$10$1$1;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title$10$1;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/Title$10$1;

.field private final synthetic val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title$10$1;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$10$1$1;->this$2:Lcom/kestrel/BBVP/Title$10$1;

    iput-object p2, p0, Lcom/kestrel/BBVP/Title$10$1$1;->val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 584
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 587
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$10$1$1;->val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 588
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$10$1$1;->this$2:Lcom/kestrel/BBVP/Title$10$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$10$1;->access$2(Lcom/kestrel/BBVP/Title$10$1;)Lcom/kestrel/BBVP/Title$10;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$10;->access$0(Lcom/kestrel/BBVP/Title$10;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/Title$10$1$1;->val$cube:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 589
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass11 (com.kestrel.BBVP.Title$11)
.class Lcom/kestrel/BBVP/Title$11;
.super Ljava/lang/Thread;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->checkdata()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$11;->this$0:Lcom/kestrel/BBVP/Title;

    .line 678
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 681
    :try_start_0
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$11;->this$0:Lcom/kestrel/BBVP/Title;

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->gamedetail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "detail.json"

    invoke-static {v1, v2, v3, v4}, Lcom/kestrel/BBVP/Title;->access$26(Lcom/kestrel/BBVP/Title;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_26} :catch_27

    .line 685
    :goto_26
    return-void

    .line 682
    :catch_27
    move-exception v0

    .line 683
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_26
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass12 (com.kestrel.BBVP.Title$12)
.class Lcom/kestrel/BBVP/Title$12;
.super Ljava/lang/Thread;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->checkdata()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$12;->this$0:Lcom/kestrel/BBVP/Title;

    .line 746
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 749
    :try_start_0
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$12;->this$0:Lcom/kestrel/BBVP/Title;

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->gamedetail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "KGS/BBVP/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "detail.json"

    invoke-static {v1, v2, v3, v4}, Lcom/kestrel/BBVP/Title;->access$26(Lcom/kestrel/BBVP/Title;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_26} :catch_27

    .line 753
    :goto_26
    return-void

    .line 750
    :catch_27
    move-exception v0

    .line 751
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_26
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass13 (com.kestrel.BBVP.Title$13)
.class Lcom/kestrel/BBVP/Title$13;
.super Ljava/lang/Thread;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->downloaddata(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    .line 800
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 803
    :try_start_0
    iget-object v2, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$2(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v4}, Lcom/kestrel/BBVP/Title;->access$1(Lcom/kestrel/BBVP/Title;)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v4}, Lcom/kestrel/BBVP/Title;->access$4(Lcom/kestrel/BBVP/Title;)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v4}, Lcom/kestrel/BBVP/Title;->access$4(Lcom/kestrel/BBVP/Title;)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "KGS/BBVP/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v5}, Lcom/kestrel/BBVP/Title;->access$4(Lcom/kestrel/BBVP/Title;)I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/kestrel/BBVP/Title$13;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v5}, Lcom/kestrel/BBVP/Title;->access$4(Lcom/kestrel/BBVP/Title;)I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v3, v4, v1}, Lcom/kestrel/BBVP/Title;->access$27(Lcom/kestrel/BBVP/Title;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_85
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_85} :catch_86

    .line 807
    :goto_85
    return-void

    .line 804
    :catch_86
    move-exception v0

    .line 805
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_85
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass14 (com.kestrel.BBVP.Title$14)
.class Lcom/kestrel/BBVP/Title$14;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->downloaddata(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    .line 823
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 826
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    if-eqz v1, :cond_43

    .line 827
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$24(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/engine/Engine;->getScene()Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    iget-object v2, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)Z

    .line 828
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1d
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/Entity;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_44

    .line 834
    const/4 v0, 0x0

    :goto_2a
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/Entity;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_7b

    .line 840
    const/4 v0, 0x0

    :goto_37
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_b3

    .line 847
    .end local v0    # "i":I
    :cond_43
    return-void

    .line 829
    .restart local v0    # "i":I
    :cond_44
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1, v3}, Lorg/anddev/andengine/entity/IEntity;->setIgnoreUpdate(Z)V

    .line 830
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->detachChildren()V

    .line 831
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 832
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 828
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 835
    :cond_7b
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1, v3}, Lorg/anddev/andengine/entity/IEntity;->setIgnoreUpdate(Z)V

    .line 836
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->detachChildren()V

    .line 837
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 838
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 834
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2a

    .line 841
    :cond_b3
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1, v3}, Lorg/anddev/andengine/entity/IEntity;->setIgnoreUpdate(Z)V

    .line 842
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->detachChildren()V

    .line 843
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 844
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$14;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$25(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 840
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_37
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass15 (com.kestrel.BBVP.Title$15)
.class Lcom/kestrel/BBVP/Title$15;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onResumeGame()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$15;->this$0:Lcom/kestrel/BBVP/Title;

    .line 1120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/Title$15;)Lcom/kestrel/BBVP/Title;
    .registers 2

    .prologue
    .line 1120
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$15;->this$0:Lcom/kestrel/BBVP/Title;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1123
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$15;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$28(Lcom/kestrel/BBVP/Title;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1124
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$15;->this$0:Lcom/kestrel/BBVP/Title;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/Title;->access$29(Lcom/kestrel/BBVP/Title;Z)V

    .line 1125
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$15;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v2, 0x41400000    # 12.0f

    new-instance v3, Lcom/kestrel/BBVP/Title$15$1;

    invoke-direct {v3, p0}, Lcom/kestrel/BBVP/Title$15$1;-><init>(Lcom/kestrel/BBVP/Title$15;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1133
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass15.AnonymousClass1 (com.kestrel.BBVP.Title$15$1)
.class Lcom/kestrel/BBVP/Title$15$1;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title$15;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/Title$15;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title$15;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$15$1;->this$1:Lcom/kestrel/BBVP/Title$15;

    .line 1125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1129
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$15$1;->this$1:Lcom/kestrel/BBVP/Title$15;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$15;->access$0(Lcom/kestrel/BBVP/Title$15;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$12(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setVisible(Z)V

    .line 1130
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$15$1;->this$1:Lcom/kestrel/BBVP/Title$15;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$15;->access$0(Lcom/kestrel/BBVP/Title$15;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x43f00000    # 480.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1131
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass16 (com.kestrel.BBVP.Title$16)
.class Lcom/kestrel/BBVP/Title$16;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onCompletion(Landroid/media/MediaPlayer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$16;->this$0:Lcom/kestrel/BBVP/Title;

    .line 1144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/Title$16;)Lcom/kestrel/BBVP/Title;
    .registers 2

    .prologue
    .line 1144
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$16;->this$0:Lcom/kestrel/BBVP/Title;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1147
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$16;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$28(Lcom/kestrel/BBVP/Title;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1148
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$16;->this$0:Lcom/kestrel/BBVP/Title;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/Title;->access$29(Lcom/kestrel/BBVP/Title;Z)V

    .line 1149
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$16;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v2, 0x41400000    # 12.0f

    new-instance v3, Lcom/kestrel/BBVP/Title$16$1;

    invoke-direct {v3, p0}, Lcom/kestrel/BBVP/Title$16$1;-><init>(Lcom/kestrel/BBVP/Title$16;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1157
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass16.AnonymousClass1 (com.kestrel.BBVP.Title$16$1)
.class Lcom/kestrel/BBVP/Title$16$1;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title$16;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/Title$16;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title$16;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$16$1;->this$1:Lcom/kestrel/BBVP/Title$16;

    .line 1149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1153
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$16$1;->this$1:Lcom/kestrel/BBVP/Title$16;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$16;->access$0(Lcom/kestrel/BBVP/Title$16;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$12(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setVisible(Z)V

    .line 1154
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$16$1;->this$1:Lcom/kestrel/BBVP/Title$16;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$16;->access$0(Lcom/kestrel/BBVP/Title$16;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x43f00000    # 480.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1155
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass2 (com.kestrel.BBVP.Title$2)
.class Lcom/kestrel/BBVP/Title$2;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$2;->this$0:Lcom/kestrel/BBVP/Title;

    .line 310
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 10
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/high16 v7, 0x43f00000    # 480.0f

    .line 313
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$2;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$9(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v2, 0x1

    new-array v2, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v3, 0x0

    .line 314
    new-instance v4, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v5, 0x3f000000    # 0.5f

    iget-object v6, p0, Lcom/kestrel/BBVP/Title$2;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v6}, Lcom/kestrel/BBVP/Title;->access$9(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v6

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    sub-float v6, v7, v6

    invoke-direct {v4, v5, v7, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    aput-object v4, v2, v3

    invoke-direct {v1, v2}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 313
    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 316
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass3 (com.kestrel.BBVP.Title$3)
.class Lcom/kestrel/BBVP/Title$3;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:I

.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$3;->this$0:Lcom/kestrel/BBVP/Title;

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 352
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/Title$3;->a:I

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x0

    .line 355
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$3;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/Title$3;->a:I

    .line 356
    iget v0, p0, Lcom/kestrel/BBVP/Title$3;->a:I

    if-gt v0, v3, :cond_23

    .line 357
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$3;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$11(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [J

    fill-array-data v1, :array_24

    invoke-virtual {v0, v1, v2, v3, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIZ)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 359
    :cond_23
    return-void

    .line 357
    :array_24
    .array-data 8
        0xc8
        0xc8
        0xc8
    .end array-data
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass4 (com.kestrel.BBVP.Title$4)
.class Lcom/kestrel/BBVP/Title$4;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:I

.field final synthetic this$0:Lcom/kestrel/BBVP/Title;

.field private final synthetic val$mikumouth:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$4;->this$0:Lcom/kestrel/BBVP/Title;

    iput-object p2, p0, Lcom/kestrel/BBVP/Title$4;->val$mikumouth:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 368
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/Title$4;->a:I

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 4
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 371
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$4;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$10(Lcom/kestrel/BBVP/Title;)Ljava/util/Random;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/Title$4;->a:I

    .line 372
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$4;->val$mikumouth:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v1, p0, Lcom/kestrel/BBVP/Title$4;->a:I

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setCurrentTileIndex(I)V

    .line 373
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass5 (com.kestrel.BBVP.Title$5)
.class Lcom/kestrel/BBVP/Title$5;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$5;->this$0:Lcom/kestrel/BBVP/Title;

    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 380
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$5;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$12(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setVisible(Z)V

    .line 381
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$5;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$13(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x43f00000    # 480.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 382
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass6 (com.kestrel.BBVP.Title$6)
.class Lcom/kestrel/BBVP/Title$6;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;

.field private final synthetic val$title:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$6;->this$0:Lcom/kestrel/BBVP/Title;

    iput-object p2, p0, Lcom/kestrel/BBVP/Title$6;->val$title:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 14
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 391
    iget-object v8, p0, Lcom/kestrel/BBVP/Title$6;->val$title:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v9, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v0, 0x5

    new-array v10, v0, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v11, 0x0

    .line 392
    new-instance v0, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3e99999a    # 0.3f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v0, v10, v11

    const/4 v11, 0x1

    .line 393
    new-instance v0, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v1, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3e99999a    # 0.3f

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3e99999a    # 0.3f

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v0, v10, v11

    const/4 v11, 0x2

    .line 394
    new-instance v0, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3e99999a    # 0.3f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v0, v10, v11

    const/4 v11, 0x3

    .line 395
    new-instance v0, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v1, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3e99999a    # 0.3f

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3e99999a    # 0.3f

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v0, v10, v11

    const/4 v11, 0x4

    .line 396
    new-instance v0, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3e99999a    # 0.3f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v0, v10, v11

    invoke-direct {v9, v10}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 391
    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 399
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass7 (com.kestrel.BBVP.Title$7)
.class Lcom/kestrel/BBVP/Title$7;
.super Lorg/anddev/andengine/entity/sprite/Sprite;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V
    .registers 5
    .param p2, "$anonymous0"    # F
    .param p3, "$anonymous1"    # F
    .param p4, "$anonymous2"    # Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$7;->this$0:Lcom/kestrel/BBVP/Title;

    .line 403
    invoke-direct {p0, p2, p3, p4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/Title$7;)Lcom/kestrel/BBVP/Title;
    .registers 2

    .prologue
    .line 403
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$7;->this$0:Lcom/kestrel/BBVP/Title;

    return-object v0
.end method


# virtual methods
.method public onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
    .registers 8
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;
    .param p2, "pTouchAreaLocalX"    # F
    .param p3, "pTouchAreaLocalY"    # F
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 406
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_40

    .line 448
    :goto_8
    return v3

    .line 408
    :pswitch_9
    const v1, 0x3f666666    # 0.9f

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/Title$7;->setScale(F)V

    goto :goto_8

    .line 411
    :pswitch_10
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/Title$7;->setScale(F)V

    .line 412
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$7;->this$0:Lcom/kestrel/BBVP/Title;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/Title;->access$14(Lcom/kestrel/BBVP/Title;Z)V

    .line 413
    new-instance v0, Lcom/kestrel/BBVP/Title$7$1;

    invoke-direct {v0, p0}, Lcom/kestrel/BBVP/Title$7$1;-><init>(Lcom/kestrel/BBVP/Title$7;)V

    .line 427
    .local v0, "handler":Landroid/os/Handler;
    new-instance v1, Lcom/kestrel/BBVP/Title$7$2;

    invoke-direct {v1, p0, v0}, Lcom/kestrel/BBVP/Title$7$2;-><init>(Lcom/kestrel/BBVP/Title$7;Landroid/os/Handler;)V

    .line 437
    invoke-virtual {v1}, Lcom/kestrel/BBVP/Title$7$2;->start()V

    .line 438
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$7;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$18(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/anddev/andengine/engine/camera/hud/HUD;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 439
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$7;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$19(Lcom/kestrel/BBVP/Title;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v3}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    .line 440
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$7;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$20(Lcom/kestrel/BBVP/Title;)V

    goto :goto_8

    .line 406
    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_9
        :pswitch_10
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass7.AnonymousClass1 (com.kestrel.BBVP.Title$7$1)
.class Lcom/kestrel/BBVP/Title$7$1;
.super Landroid/os/Handler;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title$7;->onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/Title$7;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title$7;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$7$1;->this$1:Lcom/kestrel/BBVP/Title$7;

    .line 413
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 416
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 417
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_14

    .line 424
    :goto_8
    return-void

    .line 419
    :pswitch_9
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$7$1;->this$1:Lcom/kestrel/BBVP/Title$7;

    invoke-static {v0}, Lcom/kestrel/BBVP/Title$7;->access$0(Lcom/kestrel/BBVP/Title$7;)Lcom/kestrel/BBVP/Title;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/Title;->access$15(Lcom/kestrel/BBVP/Title;)V

    goto :goto_8

    .line 417
    nop

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_9
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass7.AnonymousClass2 (com.kestrel.BBVP.Title$7$2)
.class Lcom/kestrel/BBVP/Title$7$2;
.super Ljava/lang/Thread;
.source "Title.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title$7;->onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/Title$7;

.field private final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title$7;Landroid/os/Handler;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$7$2;->this$1:Lcom/kestrel/BBVP/Title$7;

    iput-object p2, p0, Lcom/kestrel/BBVP/Title$7$2;->val$handler:Landroid/os/Handler;

    .line 427
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 429
    iget-object v2, p0, Lcom/kestrel/BBVP/Title$7$2;->this$1:Lcom/kestrel/BBVP/Title$7;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title$7;->access$0(Lcom/kestrel/BBVP/Title$7;)Lcom/kestrel/BBVP/Title;

    move-result-object v2

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$16(Lcom/kestrel/BBVP/Title;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/kestrel/BBVP/DetailLoading;->handleGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 430
    .local v1, "result":Ljava/lang/String;
    iget-object v2, p0, Lcom/kestrel/BBVP/Title$7$2;->this$1:Lcom/kestrel/BBVP/Title$7;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title$7;->access$0(Lcom/kestrel/BBVP/Title$7;)Lcom/kestrel/BBVP/Title;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/kestrel/BBVP/Title;->access$17(Lcom/kestrel/BBVP/Title;Ljava/lang/String;)Ljava/util/Map;

    .line 431
    iget-object v2, p0, Lcom/kestrel/BBVP/Title$7$2;->val$handler:Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 432
    .local v0, "message":Landroid/os/Message;
    const/4 v2, 0x1

    iput v2, v0, Landroid/os/Message;->what:I

    .line 433
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 435
    iget-object v2, p0, Lcom/kestrel/BBVP/Title$7$2;->val$handler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 436
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass8 (com.kestrel.BBVP.Title$8)
.class Lcom/kestrel/BBVP/Title$8;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$8;->this$0:Lcom/kestrel/BBVP/Title;

    .line 533
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 4
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 536
    iget-object v0, p0, Lcom/kestrel/BBVP/Title$8;->this$0:Lcom/kestrel/BBVP/Title;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/Title;->access$21(Lcom/kestrel/BBVP/Title;Z)V

    .line 537
    return-void
.end method

###### Class com.kestrel.BBVP.Title.AnonymousClass9 (com.kestrel.BBVP.Title$9)
.class Lcom/kestrel/BBVP/Title$9;
.super Ljava/lang/Object;
.source "Title.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Title;->HTPupdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field num:I

.field final synthetic this$0:Lcom/kestrel/BBVP/Title;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Title;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Title$9;->this$0:Lcom/kestrel/BBVP/Title;

    .line 547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 548
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/Title$9;->num:I

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/4 v3, 0x0

    .line 551
    iget v1, p0, Lcom/kestrel/BBVP/Title$9;->num:I

    iget-object v2, p0, Lcom/kestrel/BBVP/Title$9;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v2}, Lcom/kestrel/BBVP/Title;->access$22(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-lt v1, v2, :cond_21

    .line 552
    iput v3, p0, Lcom/kestrel/BBVP/Title$9;->num:I

    .line 556
    :goto_13
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_14
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$9;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$22(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_28

    .line 563
    return-void

    .line 554
    .end local v0    # "i":I
    :cond_21
    iget v1, p0, Lcom/kestrel/BBVP/Title$9;->num:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/kestrel/BBVP/Title$9;->num:I

    goto :goto_13

    .line 557
    .restart local v0    # "i":I
    :cond_28
    iget v1, p0, Lcom/kestrel/BBVP/Title$9;->num:I

    if-ne v0, v1, :cond_3f

    .line 558
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$9;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$22(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 556
    :goto_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 560
    :cond_3f
    iget-object v1, p0, Lcom/kestrel/BBVP/Title$9;->this$0:Lcom/kestrel/BBVP/Title;

    invoke-static {v1}, Lcom/kestrel/BBVP/Title;->access$22(Lcom/kestrel/BBVP/Title;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    goto :goto_3c
.end method
