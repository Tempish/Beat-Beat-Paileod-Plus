###### Class com.kestrel.BBVP.GameOver (com.kestrel.BBVP.GameOver)
.class public Lcom/kestrel/BBVP/GameOver;
.super Lcom/kestrel/BBVP/BBVPBaseGameActivity;
.source "GameOver.java"


# static fields
.field private static final CAMERA_HEIGHT:I = 0x1e0

.field private static final CAMERA_WIDTH:I = 0x320


# instance fields
.field private ATextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private BTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private CTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private DTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private ETextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private FTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private SSTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private STextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private _scene:Lorg/anddev/andengine/entity/scene/Scene;

.field private backTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private backgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private bigBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private bigfont:Lorg/anddev/andengine/opengl/font/Font;

.field private congratulationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private entity:Lorg/anddev/andengine/entity/Entity;

.field private evaluate:I

.field private gameoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private highscore:I

.field private hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

.field private i0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i10TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i2TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i3TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i4TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i5TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i6TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i7TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i8TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private i9TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private informationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

.field private mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private miku:[Lorg/anddev/andengine/audio/sound/Sound;

.field private mikuconTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private mikuoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mmikucon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private newBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private newfont:Lorg/anddev/andengine/opengl/font/Font;

.field private seasonunlock:Z

.field private secret:Lorg/anddev/andengine/entity/Entity;

.field private secretArr:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/entity/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private secretTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private secretTextures2:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/texture/region/TextureRegion;",
            ">;"
        }
    .end annotation
.end field

.field private secreticon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private final secretnum:[I

.field private sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private smallBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private smallfont:Lorg/anddev/andengine/opengl/font/Font;


# direct methods
.method public constructor <init>()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v5, 0x7

    const/4 v2, 0x2

    const/4 v4, 0x4

    const/16 v3, 0x8

    .line 59
    invoke-direct {p0}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;-><init>()V

    .line 65
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    .line 66
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    .line 80
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/GameOver;->highscore:I

    .line 83
    new-array v0, v2, [Lorg/anddev/andengine/audio/sound/Sound;

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->miku:[Lorg/anddev/andengine/audio/sound/Sound;

    .line 86
    iput v5, p0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    .line 95
    iput-boolean v1, p0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    .line 111
    const/16 v0, 0x15

    new-array v0, v0, [I

    aput v1, v0, v2

    const/4 v1, 0x3

    aput v2, v0, v1

    const/4 v1, 0x3

    aput v1, v0, v4

    aput v4, v0, v5

    aput v4, v0, v3

    const/16 v1, 0x9

    const/4 v2, 0x5

    aput v2, v0, v1

    const/16 v1, 0xa

    const/4 v2, 0x6

    aput v2, v0, v1

    const/16 v1, 0xb

    aput v5, v0, v1

    const/16 v1, 0xc

    aput v4, v0, v1

    const/16 v1, 0xd

    aput v4, v0, v1

    const/16 v1, 0xe

    aput v3, v0, v1

    const/16 v1, 0xf

    aput v3, v0, v1

    const/16 v1, 0x10

    const/16 v2, 0x9

    aput v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0xa

    aput v2, v0, v1

    const/16 v1, 0x12

    aput v3, v0, v1

    const/16 v1, 0x13

    aput v3, v0, v1

    const/16 v1, 0x14

    aput v3, v0, v1

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretnum:[I

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretArr:Ljava/util/ArrayList;

    .line 59
    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;
    .registers 2

    .prologue
    .line 110
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    return-object v0
.end method

.method static synthetic access$1(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 2

    .prologue
    .line 113
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver;->sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-void
.end method

.method static synthetic access$10(Lcom/kestrel/BBVP/GameOver;)V
    .registers 1

    .prologue
    .line 601
    invoke-direct {p0}, Lcom/kestrel/BBVP/GameOver;->over()V

    return-void
.end method

.method static synthetic access$11(Lcom/kestrel/BBVP/GameOver;)[Lorg/anddev/andengine/audio/sound/Sound;
    .registers 2

    .prologue
    .line 83
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->miku:[Lorg/anddev/andengine/audio/sound/Sound;

    return-object v0
.end method

.method static synthetic access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 65
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v0
.end method

.method static synthetic access$14(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/Entity;)V
    .registers 2

    .prologue
    .line 65
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    return-void
.end method

.method static synthetic access$15(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/scene/Scene;)V
    .registers 2

    .prologue
    .line 63
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 66
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 113
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$4(Lcom/kestrel/BBVP/GameOver;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 108
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$5(Lcom/kestrel/BBVP/GameOver;)[I
    .registers 2

    .prologue
    .line 111
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretnum:[I

    return-object v0
.end method

.method static synthetic access$6(Lcom/kestrel/BBVP/GameOver;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 112
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretArr:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$7(Lcom/kestrel/BBVP/GameOver;Z)V
    .registers 2

    .prologue
    .line 95
    iput-boolean p1, p0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    return-void
.end method

.method static synthetic access$8(Lcom/kestrel/BBVP/GameOver;)Z
    .registers 2

    .prologue
    .line 95
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    return v0
.end method

.method static synthetic access$9(Lcom/kestrel/BBVP/GameOver;)I
    .registers 2

    .prologue
    .line 80
    iget v0, p0, Lcom/kestrel/BBVP/GameOver;->highscore:I

    return v0
.end method

.method private over()V
    .registers 3

    .prologue
    .line 602
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v1, Lcom/kestrel/BBVP/GameOver$13;

    invoke-direct {v1, p0}, Lcom/kestrel/BBVP/GameOver$13;-><init>(Lcom/kestrel/BBVP/GameOver;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 651
    return-void
.end method


# virtual methods
.method protected getLayoutID()I
    .registers 2

    .prologue
    .line 665
    const/high16 v0, 0x7f030000

    return v0
.end method

.method protected getRenderSurfaceViewID()I
    .registers 2

    .prologue
    .line 670
    const v0, 0x7f060006

    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 24
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 533
    const/4 v1, 0x4

    move/from16 v0, p1

    if-ne v0, v1, :cond_451

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_451

    .line 534
    const-string v1, ""

    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v1, v2}, Lcom/kestrel/BBVP/GameOver;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    .line 535
    .local v11, "mapsinformation":Landroid/content/SharedPreferences;
    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    .line 536
    .local v9, "editor":Landroid/content/SharedPreferences$Editor;
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    if-nez v1, :cond_3ff

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    if-eqz v1, :cond_3ff

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_3ff

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v2, v2, 0x8

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_3ff

    .line 537
    new-instance v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver;->secretTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    rsub-int v2, v2, 0x190

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GameOver;->secretTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    rsub-int v3, v3, 0xf0

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->secretTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/kestrel/BBVP/GameOver;->sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 538
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver;->sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 539
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_9d
    const/16 v1, 0x15

    if-lt v10, v1, :cond_12c

    .line 569
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v2, v2, 0x8

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v9, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 570
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 571
    const/4 v10, 0x1

    :goto_e6
    const/16 v1, 0x8

    if-lt v10, v1, :cond_32c

    .line 576
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    if-eqz v1, :cond_122

    .line 578
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "unlock"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v9, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 579
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 581
    :cond_122
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    .line 596
    .end local v10    # "i":I
    :cond_12a
    :goto_12a
    const/4 v1, 0x1

    .line 598
    .end local v9    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v11    # "mapsinformation":Landroid/content/SharedPreferences;
    :goto_12b
    return v1

    .line 540
    .restart local v9    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v10    # "i":I
    .restart local v11    # "mapsinformation":Landroid/content/SharedPreferences;
    :cond_12c
    rem-int/lit8 v13, v10, 0x7

    .line 541
    .local v13, "sx":I
    div-int/lit8 v14, v10, 0x7

    .line 542
    .local v14, "sy":I
    if-nez v14, :cond_174

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, v13, 0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "easy"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_28b

    .line 543
    :cond_174
    const/4 v1, 0x1

    if-ne v14, v1, :cond_1b9

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, v13, 0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "normal"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_28b

    .line 544
    :cond_1b9
    const/4 v1, 0x2

    if-ne v14, v1, :cond_1fe

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, v13, 0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "hard"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_28b

    .line 546
    :cond_1fe
    new-instance v12, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    int-to-float v2, v13

    const v3, 0x422b6d91

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->sicon:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v1

    mul-int/lit8 v3, v14, 0x3c

    int-to-float v3, v3

    add-float/2addr v3, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->secretnum:[I

    aget v4, v4, v10

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v12, v2, v3, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 547
    .local v12, "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v1, 0x3

    invoke-virtual {v12, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 548
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->secretArr:Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 549
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v1, v12}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 550
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    const-string v2, "easy"

    if-ne v1, v2, :cond_28f

    if-nez v14, :cond_28f

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v13, 0x1

    if-ne v1, v2, :cond_28f

    .line 551
    new-instance v15, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x1

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 552
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v19, v20

    const/4 v1, 0x1

    .line 553
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v19, v1

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    invoke-direct/range {v15 .. v16}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 551
    invoke-virtual {v12, v15}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 539
    .end local v12    # "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_28b
    :goto_28b
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_9d

    .line 555
    .restart local v12    # "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_28f
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    const-string v2, "normal"

    if-ne v1, v2, :cond_2dd

    const/4 v1, 0x1

    if-ne v14, v1, :cond_2dd

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v13, 0x1

    if-ne v1, v2, :cond_2dd

    .line 556
    new-instance v15, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x1

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 557
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v19, v20

    const/4 v1, 0x1

    .line 558
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v19, v1

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    invoke-direct/range {v15 .. v16}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 556
    invoke-virtual {v12, v15}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    goto :goto_28b

    .line 560
    :cond_2dd
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    const-string v2, "hard"

    if-ne v1, v2, :cond_28b

    const/4 v1, 0x2

    if-ne v14, v1, :cond_28b

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v13, 0x1

    if-ne v1, v2, :cond_28b

    .line 561
    new-instance v15, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x1

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 562
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v19, v20

    const/4 v1, 0x1

    .line 563
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v19, v1

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    invoke-direct/range {v15 .. v16}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 561
    invoke-virtual {v12, v15}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    goto/16 :goto_28b

    .line 572
    .end local v12    # "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v13    # "sx":I
    .end local v14    # "sy":I
    :cond_32c
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "easy"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_371

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    .line 573
    :cond_371
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "normal"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_3b6

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    .line 574
    :cond_3b6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "hard"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_3fb

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lcom/kestrel/BBVP/GameOver;->seasonunlock:Z

    .line 571
    :cond_3fb
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_e6

    .line 583
    .end local v10    # "i":I
    :cond_3ff
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->signin:Z

    if-eqz v1, :cond_44c

    .line 584
    sget v1, Lcom/kestrel/BBVP/PublicData;->score:I

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GameOver;->highscore:I

    if-le v1, v2, :cond_447

    .line 585
    invoke-virtual/range {p0 .. p0}, Lcom/kestrel/BBVP/GameOver;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/games/GamesClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_12a

    .line 586
    invoke-virtual/range {p0 .. p0}, Lcom/kestrel/BBVP/GameOver;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "music"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget v3, Lcom/kestrel/BBVP/PublicData;->score:I

    int-to-long v3, v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/google/android/gms/games/GamesClient;->submitScore(Ljava/lang/String;J)V

    .line 587
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/GameOver;->over()V

    goto/16 :goto_12a

    .line 590
    :cond_447
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/GameOver;->over()V

    goto/16 :goto_12a

    .line 593
    :cond_44c
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/GameOver;->over()V

    goto/16 :goto_12a

    .line 598
    .end local v9    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v11    # "mapsinformation":Landroid/content/SharedPreferences;
    :cond_451
    invoke-super/range {p0 .. p2}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v1

    goto/16 :goto_12b
.end method

.method public onLoadComplete()V
    .registers 1

    .prologue
    .line 119
    return-void
.end method

.method public onLoadEngine()Lorg/anddev/andengine/engine/Engine;
    .registers 9

    .prologue
    const/high16 v7, 0x44480000    # 800.0f

    const/high16 v5, 0x43f00000    # 480.0f

    const/4 v3, 0x0

    const/4 v6, 0x1

    .line 132
    new-instance v2, Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v3, v3, v7, v5}, Lorg/anddev/andengine/engine/camera/Camera;-><init>(FFFF)V

    iput-object v2, p0, Lcom/kestrel/BBVP/GameOver;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    .line 134
    new-instance v1, Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lorg/anddev/andengine/engine/options/EngineOptions;

    sget-object v3, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    new-instance v4, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;

    invoke-direct {v4, v7, v5}, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;-><init>(FF)V

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v6, v3, v4, v5}, Lorg/anddev/andengine/engine/options/EngineOptions;-><init>(ZLorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;Lorg/anddev/andengine/engine/camera/Camera;)V

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsMusic(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsSound(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/anddev/andengine/engine/Engine;-><init>(Lorg/anddev/andengine/engine/options/EngineOptions;)V

    .line 136
    .local v1, "engine":Lorg/anddev/andengine/engine/Engine;
    :try_start_28
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 137
    new-instance v2, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;

    invoke-direct {v2}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;-><init>()V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->setTouchController(Lorg/anddev/andengine/input/touch/controller/ITouchController;)V

    .line 138
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupportedDistinct(Landroid/content/Context;)Z

    .line 147
    :goto_39
    return-object v1

    .line 142
    :cond_3a
    const-string v2, "Sorry your device does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_44
    .catch Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException; {:try_start_28 .. :try_end_44} :catch_45

    goto :goto_39

    .line 144
    :catch_45
    move-exception v0

    .line 145
    .local v0, "e":Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;
    const-string v2, "Sorry your Android Version does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    invoke-static {p0, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_39
.end method

.method public onLoadResources()V
    .registers 16

    .prologue
    const/4 v14, 0x1

    const/16 v8, 0x1a6

    const/16 v7, 0xa0

    const/16 v13, 0x100

    const/4 v2, 0x0

    .line 152
    const-string v0, "gfx/"

    invoke-static {v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 153
    const-string v0, "mfx/"

    invoke-static {v0}, Lorg/anddev/andengine/audio/music/MusicFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 154
    const-string v0, "mfx/"

    invoke-static {v0}, Lorg/anddev/andengine/audio/sound/SoundFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 156
    new-instance v12, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/FileBitmapTextureAtlasSource;

    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/KGS/BBVP/mv"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/background.kg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v12, v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/FileBitmapTextureAtlasSource;-><init>(Ljava/io/File;)V

    .line 157
    .local v12, "source":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/FileBitmapTextureAtlasSource;
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v3, 0x200

    sget-object v4, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v3, v13, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 158
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    invoke-static {v0, v12, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->backgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 160
    new-instance v10, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/FileBitmapTextureAtlasSource;

    new-instance v3, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/KGS/BBVP/mv"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v0, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v6, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/icon.kg"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v10, v3}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/FileBitmapTextureAtlasSource;-><init>(Ljava/io/File;)V

    .line 161
    .local v10, "icon":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/FileBitmapTextureAtlasSource;
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v3, 0x200

    sget-object v4, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v3, v13, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secreticon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 162
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secreticon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    invoke-static {v0, v10, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 164
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v3, 0x400

    const/16 v4, 0x200

    sget-object v5, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v3, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 165
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "gameoverinformation.png"

    invoke-static {v0, p0, v3, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->informationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 166
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "back.png"

    const/16 v4, 0xfb

    invoke-static {v0, p0, v3, v2, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->backTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 167
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "congratulation.png"

    const/16 v4, 0x13a

    invoke-static {v0, p0, v3, v2, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->congratulationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 168
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "gameover.png"

    const/16 v4, 0x16f

    invoke-static {v0, p0, v3, v2, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->gameoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 169
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateSS.png"

    invoke-static {v0, p0, v3, v2, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->SSTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 170
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateS.png"

    const/16 v4, 0x7f

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->STextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 171
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateA.png"

    const/16 v4, 0xfe

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->ATextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 172
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateB.png"

    const/16 v4, 0x17d

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->BTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 173
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateC.png"

    const/16 v4, 0x1fc

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->CTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 174
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateD.png"

    const/16 v4, 0x27b

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->DTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 175
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateE.png"

    const/16 v4, 0x2fa

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->ETextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 176
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "evaluateF.png"

    const/16 v4, 0x379

    invoke-static {v0, p0, v3, v4, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->FTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 178
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v3, 0x200

    sget-object v4, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v3, v13, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 179
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i0.png"

    invoke-static {v0, p0, v3, v2, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 180
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 181
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i1.png"

    const/16 v4, 0x2b

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 182
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i2.png"

    const/16 v4, 0x56

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i2TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 184
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i2TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i3.png"

    const/16 v4, 0x81

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i3TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 186
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i3TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i4.png"

    const/16 v4, 0xac

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i4TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 188
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i4TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i5.png"

    const/16 v4, 0xd7

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i5TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 190
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i5TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i6.png"

    const/16 v4, 0x102

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i6TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 192
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i6TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i7.png"

    const/16 v4, 0x12d

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i7TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 194
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i7TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i8.png"

    const/16 v4, 0x158

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i8TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 196
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i8TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i9.png"

    const/16 v4, 0x183

    invoke-static {v0, p0, v3, v4, v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i9TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 198
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i9TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 199
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v3, "secret/i10.png"

    const/16 v4, 0x1ae

    const/16 v5, 0x50

    invoke-static {v0, p0, v3, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->i10TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 200
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->secretTextures2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->i10TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v3, 0x800

    const/16 v4, 0x400

    sget-object v5, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v6, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v3, v4, v5, v6}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mmikucon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 203
    new-instance v1, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v0, "gfx/mikucon.png"

    invoke-direct {v1, p0, v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 204
    .local v1, "onmikucon":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    new-instance v11, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v0, "gfx/mikuover.png"

    invoke-direct {v11, p0, v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 205
    .local v11, "onmikuover":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mmikucon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v3, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v4, 0x800

    const/16 v5, 0x400

    invoke-direct {v3, v4, v5}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    invoke-static {v0, v3, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 206
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mmikucon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v4, 0x3

    const/4 v5, 0x2

    move v3, v2

    invoke-static/range {v0 .. v5}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mikuconTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 207
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver;->mmikucon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v6, 0x23e

    const/4 v7, 0x3

    const/4 v8, 0x2

    move-object v4, v11

    move v5, v2

    invoke-static/range {v3 .. v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mikuoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 210
    :try_start_27c
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->miku:[Lorg/anddev/andengine/audio/sound/Sound;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/Engine;->getSoundManager()Lorg/anddev/andengine/audio/sound/SoundManager;

    move-result-object v4

    const-string v5, "e.mp3"

    invoke-static {v4, p0, v5}, Lorg/anddev/andengine/audio/sound/SoundFactory;->createSoundFromAsset(Lorg/anddev/andengine/audio/sound/SoundManager;Landroid/content/Context;Ljava/lang/String;)Lorg/anddev/andengine/audio/sound/Sound;

    move-result-object v4

    aput-object v4, v0, v3

    .line 211
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->miku:[Lorg/anddev/andengine/audio/sound/Sound;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/Engine;->getSoundManager()Lorg/anddev/andengine/audio/sound/SoundManager;

    move-result-object v4

    const-string v5, "laugh.mp3"

    invoke-static {v4, p0, v5}, Lorg/anddev/andengine/audio/sound/SoundFactory;->createSoundFromAsset(Lorg/anddev/andengine/audio/sound/SoundManager;Landroid/content/Context;Ljava/lang/String;)Lorg/anddev/andengine/audio/sound/Sound;

    move-result-object v4

    aput-object v4, v0, v3
    :try_end_29e
    .catch Ljava/io/IOException; {:try_start_27c .. :try_end_29e} :catch_35d

    .line 216
    :goto_29e
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v3, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v13, v13, v3}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->smallBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 217
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->smallBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v3, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    invoke-direct {v3, v13, v13}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    invoke-static {v0, v3, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 218
    new-instance v3, Lorg/anddev/andengine/opengl/font/Font;

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->smallBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v6, 0x41a00000    # 20.0f

    const/4 v8, -0x1

    move v7, v14

    invoke-direct/range {v3 .. v8}, Lorg/anddev/andengine/opengl/font/Font;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZI)V

    iput-object v3, p0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    .line 220
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v3, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v13, v13, v3}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->newBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 221
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->newBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v3, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    invoke-direct {v3, v13, v13}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    invoke-static {v0, v3, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 222
    new-instance v3, Lorg/anddev/andengine/opengl/font/Font;

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->newBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v6, 0x41700000    # 15.0f

    const/4 v8, -0x1

    move v7, v14

    invoke-direct/range {v3 .. v8}, Lorg/anddev/andengine/opengl/font/Font;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZI)V

    iput-object v3, p0, Lcom/kestrel/BBVP/GameOver;->newfont:Lorg/anddev/andengine/opengl/font/Font;

    .line 224
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v3, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v13, v13, v3}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GameOver;->bigBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 225
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->bigBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v3, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    invoke-direct {v3, v13, v13}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    invoke-static {v0, v3, v2, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 226
    new-instance v3, Lorg/anddev/andengine/opengl/font/Font;

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->bigBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v6, 0x41f00000    # 30.0f

    const/4 v8, -0x1

    move v7, v14

    invoke-direct/range {v3 .. v8}, Lorg/anddev/andengine/opengl/font/Font;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZI)V

    iput-object v3, p0, Lcom/kestrel/BBVP/GameOver;->bigfont:Lorg/anddev/andengine/opengl/font/Font;

    .line 228
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getTextureManager()Lorg/anddev/andengine/opengl/texture/TextureManager;

    move-result-object v0

    const/16 v3, 0x8

    new-array v3, v3, [Lorg/anddev/andengine/opengl/texture/ITexture;

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->minformation:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v4, v3, v2

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->mmikucon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v4, v3, v14

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->smallBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->bigBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v3, v4

    const/4 v4, 0x4

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->mbackground:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v3, v4

    const/4 v4, 0x5

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->newBitmap:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v3, v4

    const/4 v4, 0x6

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->msecret:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v3, v4

    const/4 v4, 0x7

    iget-object v5, p0, Lcom/kestrel/BBVP/GameOver;->secreticon:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v5, v3, v4

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/opengl/texture/TextureManager;->loadTextures([Lorg/anddev/andengine/opengl/texture/ITexture;)V

    .line 229
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getFontManager()Lorg/anddev/andengine/opengl/font/FontManager;

    move-result-object v0

    const/4 v3, 0x3

    new-array v3, v3, [Lorg/anddev/andengine/opengl/font/Font;

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    aput-object v4, v3, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GameOver;->bigfont:Lorg/anddev/andengine/opengl/font/Font;

    aput-object v2, v3, v14

    const/4 v2, 0x2

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver;->newfont:Lorg/anddev/andengine/opengl/font/Font;

    aput-object v4, v3, v2

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/opengl/font/FontManager;->loadFonts([Lorg/anddev/andengine/opengl/font/Font;)V

    .line 230
    return-void

    .line 212
    :catch_35d
    move-exception v9

    .line 213
    .local v9, "e":Ljava/io/IOException;
    invoke-static {v9}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/Throwable;)V

    goto/16 :goto_29e
.end method

.method public onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
    .registers 30

    .prologue
    .line 234
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v5, Lorg/anddev/andengine/entity/util/FPSLogger;

    invoke-direct {v5}, Lorg/anddev/andengine/entity/util/FPSLogger;-><init>()V

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/engine/Engine;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 235
    new-instance v4, Lorg/anddev/andengine/entity/scene/Scene;

    invoke-direct {v4}, Lorg/anddev/andengine/entity/scene/Scene;-><init>()V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 236
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v5, Lorg/anddev/andengine/entity/scene/background/ColorBackground;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v28, 0x0

    move/from16 v0, v28

    invoke-direct {v5, v6, v7, v0}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;-><init>(FFF)V

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->setBackground(Lorg/anddev/andengine/entity/scene/background/IBackground;)V

    .line 237
    new-instance v4, Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-direct {v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;-><init>()V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    .line 238
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;->setOnAreaTouchTraversalFrontToBack()V

    .line 239
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/engine/camera/hud/HUD;->setTouchAreaBindingEnabled(Z)V

    .line 240
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/engine/camera/Camera;->setHUD(Lorg/anddev/andengine/engine/camera/hud/HUD;)V

    .line 241
    const-string v4, ""

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lcom/kestrel/BBVP/GameOver;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 242
    .local v8, "mapsinformation":Landroid/content/SharedPreferences;
    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    .line 244
    .local v13, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v4, "season"

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v7, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "music"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v5, v5, 0x8

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "score"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v8, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Lcom/kestrel/BBVP/GameOver;->highscore:I

    .line 246
    new-instance v2, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x44480000    # 800.0f

    const/high16 v6, 0x43f00000    # 480.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/kestrel/BBVP/GameOver;->backgroundTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct/range {v2 .. v7}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFFFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 247
    .local v2, "background":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 248
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v2}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 249
    new-instance v10, Lorg/anddev/andengine/entity/primitive/Rectangle;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x44480000    # 800.0f

    const/high16 v7, 0x43f00000    # 480.0f

    invoke-direct {v10, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;-><init>(FFFF)V

    .line 250
    .local v10, "black":Lorg/anddev/andengine/entity/primitive/Rectangle;
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v7, 0x3f333333    # 0.7f

    invoke-virtual {v10, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setColor(FFFF)V

    .line 251
    const/4 v4, 0x0

    invoke-virtual {v10, v4}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setZIndex(I)V

    .line 252
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v10}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 254
    new-instance v3, Lcom/kestrel/BBVP/GameOver$1;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->backTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int v4, v4, 0x320

    add-int/lit8 v4, v4, -0xa

    int-to-float v5, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->backTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v4

    rsub-int v4, v4, 0x1e0

    add-int/lit8 v4, v4, -0xa

    int-to-float v6, v4

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/kestrel/BBVP/GameOver;->backTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/kestrel/BBVP/GameOver$1;-><init>(Lcom/kestrel/BBVP/GameOver;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;Landroid/content/SharedPreferences;)V

    .line 327
    .local v3, "back":Lorg/anddev/andengine/entity/sprite/Sprite;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/engine/camera/hud/HUD;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 328
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/engine/camera/hud/HUD;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 330
    sget-boolean v4, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    if-nez v4, :cond_6ac

    .line 331
    sget v4, Lcom/kestrel/BBVP/PublicData;->perfect:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->great:I

    add-int/2addr v4, v5

    sget v5, Lcom/kestrel/BBVP/PublicData;->good:I

    add-int/2addr v4, v5

    sget v5, Lcom/kestrel/BBVP/PublicData;->bad:I

    add-int/2addr v4, v5

    sget v5, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int v26, v4, v5

    .line 332
    .local v26, "point":I
    div-int/lit8 v25, v26, 0x8

    .line 333
    .local v25, "pl":I
    sget v4, Lcom/kestrel/BBVP/PublicData;->miss:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->bad:I

    add-int v9, v4, v5

    .line 334
    .local v9, "bad":I
    sget v4, Lcom/kestrel/BBVP/PublicData;->great:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->good:I

    add-int v16, v4, v5

    .line 335
    .local v16, "good":I
    if-eqz v9, :cond_13c

    .line 336
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    .line 338
    :cond_13c
    move-object/from16 v0, p0

    iget v0, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    move/from16 v18, v0

    .local v18, "i":I
    :goto_142
    if-gtz v18, :cond_4ea

    .line 348
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x7

    if-ne v4, v5, :cond_510

    .line 349
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->SSTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->SSTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 350
    .local v14, "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 351
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$2;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$2;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 357
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 429
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_17d
    :goto_17d
    new-instance v20, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v4, 0x0

    const v5, 0x43f08000    # 481.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->mikuconTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-object/from16 v0, v20

    invoke-direct {v0, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 431
    .local v20, "mikucon":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    const-wide/16 v4, 0x64

    move-object/from16 v0, v20

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(J)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 432
    const/4 v4, 0x1

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 433
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, v20

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 434
    new-instance v12, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->congratulationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    rsub-int v4, v4, 0x190

    int-to-float v4, v4

    const/high16 v5, -0x3d380000    # -100.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->congratulationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v12, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 435
    .local v12, "con":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v12, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 436
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$10;

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-direct {v6, v0, v1, v12}, Lcom/kestrel/BBVP/GameOver$10;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v12, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 444
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v12}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 464
    .end local v9    # "bad":I
    .end local v12    # "con":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v16    # "good":I
    .end local v18    # "i":I
    .end local v20    # "mikucon":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .end local v25    # "pl":I
    .end local v26    # "point":I
    :goto_1d8
    new-instance v19, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->informationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int v4, v4, 0x320

    add-int/lit8 v4, v4, -0x28

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GameOver;->informationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    rsub-int v5, v5, 0xf0

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->informationTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-object/from16 v0, v19

    invoke-direct {v0, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 465
    .local v19, "information":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x0

    move-object/from16 v0, v19

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 466
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 468
    new-instance v24, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->perfect:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v24

    invoke-direct {v0, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 469
    .local v24, "perfect":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual/range {v24 .. v24}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x41c00000    # 24.0f

    add-float/2addr v5, v6

    move-object/from16 v0, v24

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 470
    const/4 v4, 0x1

    move-object/from16 v0, v24

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 471
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 473
    new-instance v17, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->great:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v17

    invoke-direct {v0, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 474
    .local v17, "great":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual/range {v17 .. v17}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x42480000    # 50.0f

    add-float/2addr v5, v6

    move-object/from16 v0, v17

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 475
    const/4 v4, 0x1

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 476
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v17

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 478
    new-instance v16, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->good:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v16

    invoke-direct {v0, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 479
    .local v16, "good":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual/range {v16 .. v16}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x42960000    # 75.0f

    add-float/2addr v5, v6

    move-object/from16 v0, v16

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 480
    const/4 v4, 0x1

    move-object/from16 v0, v16

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 481
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 483
    new-instance v9, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->bad:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 484
    .local v9, "bad":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual {v9}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x42cc0000    # 102.0f

    add-float/2addr v5, v6

    invoke-virtual {v9, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 485
    const/4 v4, 0x1

    invoke-virtual {v9, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 486
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v4, v9}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 488
    new-instance v22, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->miss:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v22

    invoke-direct {v0, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 489
    .local v22, "miss":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual/range {v22 .. v22}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x42fe0000    # 127.0f

    add-float/2addr v5, v6

    move-object/from16 v0, v22

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 490
    const/4 v4, 0x1

    move-object/from16 v0, v22

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 491
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v22

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 493
    new-instance v11, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->smallfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v11, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 494
    .local v11, "combo":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x431c0000    # 156.0f

    add-float/2addr v5, v6

    invoke-virtual {v11, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 495
    const/4 v4, 0x1

    invoke-virtual {v11, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 496
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v4, v11}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 498
    new-instance v27, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->bigfont:Lorg/anddev/andengine/opengl/font/Font;

    sget v7, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v27

    invoke-direct {v0, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 499
    .local v27, "score":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual/range {v27 .. v27}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x42200000    # 40.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v19 .. v19}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    const/high16 v6, 0x43450000    # 197.0f

    add-float/2addr v5, v6

    move-object/from16 v0, v27

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 500
    const/4 v4, 0x1

    move-object/from16 v0, v27

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 501
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v27

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 503
    sget v4, Lcom/kestrel/BBVP/PublicData;->score:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/kestrel/BBVP/GameOver;->highscore:I

    if-le v4, v5, :cond_483

    .line 504
    new-instance v23, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {v27 .. v27}, Lorg/anddev/andengine/entity/text/Text;->getX()F

    move-result v4

    invoke-virtual/range {v27 .. v27}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->newfont:Lorg/anddev/andengine/opengl/font/Font;

    const-string v7, "NEW"

    move-object/from16 v0, v23

    invoke-direct {v0, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 505
    .local v23, "newtext":Lorg/anddev/andengine/entity/text/Text;
    invoke-virtual/range {v27 .. v27}, Lorg/anddev/andengine/entity/text/Text;->getX()F

    move-result v4

    invoke-virtual/range {v23 .. v23}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x40a00000    # 5.0f

    sub-float/2addr v4, v5

    invoke-virtual/range {v27 .. v27}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    invoke-virtual/range {v27 .. v27}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v6

    add-float/2addr v5, v6

    invoke-virtual/range {v23 .. v23}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v6

    sub-float/2addr v5, v6

    const/high16 v6, 0x40800000    # 4.0f

    sub-float/2addr v5, v6

    move-object/from16 v0, v23

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 506
    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f333333    # 0.7f

    const/4 v6, 0x0

    move-object/from16 v0, v23

    invoke-virtual {v0, v4, v5, v6}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFF)V

    .line 507
    const/4 v4, 0x1

    move-object/from16 v0, v23

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 508
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    move-object/from16 v0, v23

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 509
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v4, "season"

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v7, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "music"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v5, v5, 0x8

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "score"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-interface {v13, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 510
    invoke-interface {v13}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 514
    .end local v23    # "newtext":Lorg/anddev/andengine/entity/text/Text;
    :cond_483
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    const/high16 v5, 0x44480000    # 800.0f

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lorg/anddev/andengine/entity/Entity;->setPosition(FF)V

    .line 515
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/Entity;->setZIndex(I)V

    .line 516
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    new-instance v5, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v6, 0x3f800000    # 1.0f

    new-instance v7, Lcom/kestrel/BBVP/GameOver$12;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Lcom/kestrel/BBVP/GameOver$12;-><init>(Lcom/kestrel/BBVP/GameOver;)V

    invoke-direct {v5, v6, v7}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 522
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/engine/camera/hud/HUD;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 523
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/Entity;->setZIndex(I)V

    .line 524
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    .line 525
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GameOver;->secret:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/engine/camera/hud/HUD;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 526
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->hud:Lorg/anddev/andengine/engine/camera/hud/HUD;

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/camera/hud/HUD;->sortChildren()V

    .line 527
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->entity:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->sortChildren()V

    .line 528
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 529
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v4

    .line 339
    .end local v11    # "combo":Lorg/anddev/andengine/entity/text/Text;
    .end local v17    # "great":Lorg/anddev/andengine/entity/text/Text;
    .end local v19    # "information":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v22    # "miss":Lorg/anddev/andengine/entity/text/Text;
    .end local v24    # "perfect":Lorg/anddev/andengine/entity/text/Text;
    .end local v27    # "score":Lorg/anddev/andengine/entity/text/Text;
    .local v9, "bad":I
    .local v16, "good":I
    .restart local v18    # "i":I
    .restart local v25    # "pl":I
    .restart local v26    # "point":I
    :cond_4ea
    move/from16 v0, v25

    if-lt v9, v0, :cond_4fa

    .line 340
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    .line 341
    sub-int v9, v9, v25

    .line 343
    :cond_4fa
    move/from16 v0, v16

    move/from16 v1, v25

    if-lt v0, v1, :cond_50c

    .line 344
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    .line 345
    sub-int v16, v16, v25

    .line 338
    :cond_50c
    add-int/lit8 v18, v18, -0x1

    goto/16 :goto_142

    .line 358
    :cond_510
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x6

    if-ne v4, v5, :cond_54b

    .line 359
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->STextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->STextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 360
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 361
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$3;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$3;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 367
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 368
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_54b
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_586

    .line 369
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->ATextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->ATextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 370
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 371
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$4;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$4;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 377
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 378
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_586
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_5c1

    .line 379
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->BTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->BTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 380
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 381
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$5;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$5;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 387
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 388
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_5c1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_5fc

    .line 389
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->CTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->CTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 390
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 391
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$6;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$6;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 397
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 398
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_5fc
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_637

    .line 399
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->DTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->DTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 400
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 401
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$7;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$7;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 407
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 408
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_637
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_672

    .line 409
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->ETextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->ETextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 410
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 411
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$8;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$8;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 417
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 418
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_672
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GameOver;->evaluate:I

    if-nez v4, :cond_17d

    .line 419
    new-instance v14, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->FTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x0

    int-to-float v4, v4

    const/high16 v5, 0x42e60000    # 115.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->FTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v14, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 420
    .restart local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 421
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$9;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v14}, Lcom/kestrel/BBVP/GameOver$9;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v14, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 427
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v14}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_17d

    .line 446
    .end local v9    # "bad":I
    .end local v14    # "eva":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v16    # "good":I
    .end local v18    # "i":I
    .end local v25    # "pl":I
    .end local v26    # "point":I
    :cond_6ac
    new-instance v21, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v4, 0x0

    const/high16 v5, 0x43f00000    # 480.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->mikuoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-object/from16 v0, v21

    invoke-direct {v0, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 448
    .local v21, "mikugameover":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    const-wide/16 v4, 0x64

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(J)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 449
    const/4 v4, 0x1

    move-object/from16 v0, v21

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 450
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, v21

    invoke-virtual {v4, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 451
    new-instance v15, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->gameoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    rsub-int v4, v4, 0x190

    int-to-float v4, v4

    const/high16 v5, -0x3d380000    # -100.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GameOver;->gameoverTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v15, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 452
    .local v15, "gameover":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v4, 0x1

    invoke-virtual {v15, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 453
    new-instance v4, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Lcom/kestrel/BBVP/GameOver$11;

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-direct {v6, v0, v1, v15}, Lcom/kestrel/BBVP/GameOver$11;-><init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v15, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 461
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v15}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_1d8
.end method

.method protected onSetContentView()V
    .registers 4

    .prologue
    .line 123
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 124
    .local v0, "metric":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameOver;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 125
    const/high16 v1, 0x7f030000

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameOver;->setContentView(I)V

    .line 126
    const v1, 0x7f060006

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameOver;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    iput-object v1, p0, Lcom/kestrel/BBVP/GameOver;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    .line 127
    iget-object v1, p0, Lcom/kestrel/BBVP/GameOver;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    iget-object v2, p0, Lcom/kestrel/BBVP/GameOver;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setRenderer(Lorg/anddev/andengine/engine/Engine;)V

    .line 128
    return-void
.end method

.method public onSignInFailed()V
    .registers 2

    .prologue
    .line 655
    const/4 v0, 0x0

    sput-boolean v0, Lcom/kestrel/BBVP/PublicData;->signin:Z

    .line 656
    return-void
.end method

.method public onSignInSucceeded()V
    .registers 2

    .prologue
    .line 660
    const/4 v0, 0x1

    sput-boolean v0, Lcom/kestrel/BBVP/PublicData;->signin:Z

    .line 661
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass1 (com.kestrel.BBVP.GameOver$1)
.class Lcom/kestrel/BBVP/GameOver$1;
.super Lorg/anddev/andengine/entity/sprite/Sprite;
.source "GameOver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$mapsinformation:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;Landroid/content/SharedPreferences;)V
    .registers 6
    .param p2, "$anonymous0"    # F
    .param p3, "$anonymous1"    # F
    .param p4, "$anonymous2"    # Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p5, p0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    .line 254
    invoke-direct {p0, p2, p3, p4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    return-void
.end method


# virtual methods
.method public onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
    .registers 24
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;
    .param p2, "pTouchAreaLocalX"    # F
    .param p3, "pTouchAreaLocalY"    # F

    .prologue
    .line 256
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_4c8

    .line 324
    :cond_7
    :goto_7
    const/4 v1, 0x1

    return v1

    .line 258
    :pswitch_9
    const v1, 0x3f666666    # 0.9f

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/GameOver$1;->setScale(F)V

    goto :goto_7

    .line 261
    :pswitch_12
    const/high16 v1, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/GameOver$1;->setScale(F)V

    .line 262
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    if-nez v1, :cond_45e

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    if-eqz v1, :cond_45e

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_45e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v3, v3, 0x8

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_45e

    .line 263
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    .line 264
    .local v9, "editor":Landroid/content/SharedPreferences$Editor;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    new-instance v2, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$0(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    rsub-int v3, v3, 0x190

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v4}, Lcom/kestrel/BBVP/GameOver;->access$0(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    rsub-int v4, v4, 0xf0

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v5}, Lcom/kestrel/BBVP/GameOver;->access$0(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GameOver;->access$1(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 265
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$2(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v2}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 266
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_c1
    const/16 v1, 0x15

    if-lt v10, v1, :cond_158

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "music"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v2, v2, 0x8

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v9, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 296
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 297
    const/4 v10, 0x1

    :goto_10a
    const/16 v1, 0x8

    if-lt v10, v1, :cond_376

    .line 302
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$8(Lcom/kestrel/BBVP/GameOver;)Z

    move-result v1

    if-eqz v1, :cond_14a

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "unlock"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v9, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 305
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 307
    :cond_14a
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$2(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->setVisible(Z)V

    goto/16 :goto_7

    .line 267
    :cond_158
    rem-int/lit8 v12, v10, 0x7

    .line 268
    .local v12, "sx":I
    div-int/lit8 v13, v10, 0x7

    .line 269
    .local v13, "sy":I
    if-nez v13, :cond_1a4

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v12, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "easy"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2d9

    .line 270
    :cond_1a4
    const/4 v1, 0x1

    if-ne v13, v1, :cond_1ed

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v12, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "normal"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2d9

    .line 271
    :cond_1ed
    const/4 v1, 0x2

    if-ne v13, v1, :cond_236

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v12, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "hard"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2d9

    .line 273
    :cond_236
    new-instance v11, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    int-to-float v2, v12

    const v3, 0x422b6d91

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v1

    mul-int/lit8 v3, v13, 0x3c

    int-to-float v3, v3

    add-float/2addr v3, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$4(Lcom/kestrel/BBVP/GameOver;)Ljava/util/ArrayList;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v4}, Lcom/kestrel/BBVP/GameOver;->access$5(Lcom/kestrel/BBVP/GameOver;)[I

    move-result-object v4

    aget v4, v4, v10

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v11, v2, v3, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 274
    .local v11, "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v1, 0x3

    invoke-virtual {v11, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 275
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$6(Lcom/kestrel/BBVP/GameOver;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$2(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1, v11}, Lorg/anddev/andengine/entity/Entity;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 277
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    const-string v2, "easy"

    if-ne v1, v2, :cond_2dd

    if-nez v13, :cond_2dd

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v12, 0x1

    if-ne v1, v2, :cond_2dd

    .line 278
    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x1

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 279
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 280
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 278
    invoke-virtual {v11, v14}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 266
    .end local v11    # "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_2d9
    :goto_2d9
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_c1

    .line 282
    .restart local v11    # "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_2dd
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    const-string v2, "normal"

    if-ne v1, v2, :cond_329

    const/4 v1, 0x1

    if-ne v13, v1, :cond_329

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v12, 0x1

    if-ne v1, v2, :cond_329

    .line 283
    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x1

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 284
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 285
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 283
    invoke-virtual {v11, v14}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    goto :goto_2d9

    .line 287
    :cond_329
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    const-string v2, "hard"

    if-ne v1, v2, :cond_2d9

    const/4 v1, 0x2

    if-ne v13, v1, :cond_2d9

    sget v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    rem-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v12, 0x1

    if-ne v1, v2, :cond_2d9

    .line 288
    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x1

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 289
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 290
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 288
    invoke-virtual {v11, v14}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    goto/16 :goto_2d9

    .line 298
    .end local v11    # "si":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v12    # "sx":I
    .end local v13    # "sy":I
    :cond_376
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "easy"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_3c2

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GameOver;->access$7(Lcom/kestrel/BBVP/GameOver;Z)V

    .line 299
    :cond_3c2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "normal"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_40e

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GameOver;->access$7(Lcom/kestrel/BBVP/GameOver;Z)V

    .line 300
    :cond_40e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->val$mapsinformation:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "season"

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    sget v5, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "music"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "hard"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_45a

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GameOver;->access$7(Lcom/kestrel/BBVP/GameOver;Z)V

    .line 297
    :cond_45a
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_10a

    .line 309
    .end local v9    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v10    # "i":I
    :cond_45e
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->signin:Z

    if-eqz v1, :cond_4bf

    .line 310
    sget v1, Lcom/kestrel/BBVP/PublicData;->score:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v2}, Lcom/kestrel/BBVP/GameOver;->access$9(Lcom/kestrel/BBVP/GameOver;)I

    move-result v2

    if-le v1, v2, :cond_4b6

    .line 311
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/GameOver;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/games/GamesClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 312
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/GameOver;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "music"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v4, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget v3, Lcom/kestrel/BBVP/PublicData;->score:I

    int-to-long v3, v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/google/android/gms/games/GamesClient;->submitScore(Ljava/lang/String;J)V

    .line 313
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$10(Lcom/kestrel/BBVP/GameOver;)V

    goto/16 :goto_7

    .line 316
    :cond_4b6
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$10(Lcom/kestrel/BBVP/GameOver;)V

    goto/16 :goto_7

    .line 319
    :cond_4bf
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GameOver$1;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v1}, Lcom/kestrel/BBVP/GameOver;->access$10(Lcom/kestrel/BBVP/GameOver;)V

    goto/16 :goto_7

    .line 256
    :pswitch_data_4c8
    .packed-switch 0x0
        :pswitch_9
        :pswitch_12
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass10 (com.kestrel.BBVP.GameOver$10)
.class Lcom/kestrel/BBVP/GameOver$10;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$con:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$mikucon:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$10;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$10;->val$mikucon:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GameOver$10;->val$con:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 436
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 8
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/high16 v5, 0x3f000000    # 0.5f

    .line 439
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$10;->val$mikucon:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    iget-object v2, p0, Lcom/kestrel/BBVP/GameOver$10;->val$mikucon:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$10;->val$mikucon:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver$10;->val$mikucon:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-direct {v1, v5, v2, v3}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 440
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$10;->val$con:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v2, -0x3d380000    # -100.0f

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v1, v5, v2, v3}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 441
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$10;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v0}, Lcom/kestrel/BBVP/GameOver;->access$11(Lcom/kestrel/BBVP/GameOver;)[Lorg/anddev/andengine/audio/sound/Sound;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/anddev/andengine/audio/sound/Sound;->play()V

    .line 442
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass11 (com.kestrel.BBVP.GameOver$11)
.class Lcom/kestrel/BBVP/GameOver$11;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$gameover:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$mikugameover:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$11;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$11;->val$mikugameover:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GameOver$11;->val$gameover:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 8
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/high16 v5, 0x3f000000    # 0.5f

    .line 456
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$11;->val$mikugameover:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    iget-object v2, p0, Lcom/kestrel/BBVP/GameOver$11;->val$mikugameover:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$11;->val$mikugameover:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver$11;->val$mikugameover:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-direct {v1, v5, v2, v3}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 457
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$11;->val$gameover:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v2, -0x3d380000    # -100.0f

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v1, v5, v2, v3}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 458
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$11;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v0}, Lcom/kestrel/BBVP/GameOver;->access$11(Lcom/kestrel/BBVP/GameOver;)[Lorg/anddev/andengine/audio/sound/Sound;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/anddev/andengine/audio/sound/Sound;->play()V

    .line 459
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass12 (com.kestrel.BBVP.GameOver$12)
.class Lcom/kestrel/BBVP/GameOver$12;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$12;->this$0:Lcom/kestrel/BBVP/GameOver;

    .line 516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 519
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$12;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v0}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v0

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x44480000    # 800.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/Entity;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 520
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass13 (com.kestrel.BBVP.GameOver$13)
.class Lcom/kestrel/BBVP/GameOver$13;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->over()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    .line 602
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 605
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 606
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v3

    invoke-virtual {v3, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 607
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 608
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v4}, Lcom/kestrel/BBVP/GameOver;->access$3(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 609
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3, v7}, Lcom/kestrel/BBVP/GameOver;->access$1(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 611
    :cond_32
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$6(Lcom/kestrel/BBVP/GameOver;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_4e

    .line 612
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$6(Lcom/kestrel/BBVP/GameOver;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_48
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_ed

    .line 619
    :cond_4e
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4f
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->getChildCount()I

    move-result v3

    if-gtz v3, :cond_106

    .line 624
    const/4 v1, 0x0

    :goto_5c
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v3

    if-gtz v3, :cond_136

    .line 629
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    if-eqz v3, :cond_99

    .line 630
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3, v6}, Lorg/anddev/andengine/entity/Entity;->setIgnoreUpdate(Z)V

    .line 631
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->clearEntityModifiers()V

    .line 632
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 633
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/Entity;->detachSelf()Z

    .line 634
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3, v7}, Lcom/kestrel/BBVP/GameOver;->access$14(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/Entity;)V

    .line 636
    :cond_99
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    if-eqz v3, :cond_d3

    .line 637
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3, v6}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 638
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 639
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/scene/Scene;->clearTouchAreas()V

    .line 640
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 641
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 642
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3, v7}, Lcom/kestrel/BBVP/GameOver;->access$15(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/scene/Scene;)V

    .line 644
    :cond_d3
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 645
    .local v2, "intent":Landroid/content/Intent;
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    const-class v4, Lcom/kestrel/BBVP/SelectRoom;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 646
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-virtual {v3, v2}, Lcom/kestrel/BBVP/GameOver;->startActivity(Landroid/content/Intent;)V

    .line 647
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-virtual {v3}, Lcom/kestrel/BBVP/GameOver;->finish()V

    .line 648
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 649
    return-void

    .line 612
    .end local v1    # "i":I
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_ed
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 613
    .local v0, "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    invoke-virtual {v0, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 614
    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 615
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_48

    .line 620
    .end local v0    # "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    .restart local v1    # "i":I
    :cond_106
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v3

    invoke-interface {v3}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 621
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v3

    invoke-interface {v3}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 622
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v4}, Lcom/kestrel/BBVP/GameOver;->access$12(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/anddev/andengine/entity/Entity;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/Entity;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 619
    const/4 v1, 0x0

    goto/16 :goto_4f

    .line 625
    :cond_136
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v3

    invoke-interface {v3}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 626
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v3

    invoke-interface {v3}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 627
    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v3}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GameOver$13;->this$0:Lcom/kestrel/BBVP/GameOver;

    invoke-static {v4}, Lcom/kestrel/BBVP/GameOver;->access$13(Lcom/kestrel/BBVP/GameOver;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 624
    const/4 v1, 0x0

    goto/16 :goto_5c
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass2 (com.kestrel.BBVP.GameOver$2)
.class Lcom/kestrel/BBVP/GameOver$2;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$2;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$2;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 354
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$2;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$2;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 355
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass3 (com.kestrel.BBVP.GameOver$3)
.class Lcom/kestrel/BBVP/GameOver$3;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$3;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$3;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 361
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 364
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$3;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$3;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 365
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass4 (com.kestrel.BBVP.GameOver$4)
.class Lcom/kestrel/BBVP/GameOver$4;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$4;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$4;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 374
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$4;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$4;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 375
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass5 (com.kestrel.BBVP.GameOver$5)
.class Lcom/kestrel/BBVP/GameOver$5;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$5;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$5;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 384
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$5;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$5;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 385
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass6 (com.kestrel.BBVP.GameOver$6)
.class Lcom/kestrel/BBVP/GameOver$6;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$6;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$6;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 391
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 394
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$6;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$6;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 395
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass7 (com.kestrel.BBVP.GameOver$7)
.class Lcom/kestrel/BBVP/GameOver$7;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$7;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$7;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 404
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$7;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$7;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 405
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass8 (com.kestrel.BBVP.GameOver$8)
.class Lcom/kestrel/BBVP/GameOver$8;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$8;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$8;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 411
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 414
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$8;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$8;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 415
    return-void
.end method

###### Class com.kestrel.BBVP.GameOver.AnonymousClass9 (com.kestrel.BBVP.GameOver$9)
.class Lcom/kestrel/BBVP/GameOver$9;
.super Ljava/lang/Object;
.source "GameOver.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GameOver;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GameOver;

.field private final synthetic val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GameOver;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GameOver$9;->this$0:Lcom/kestrel/BBVP/GameOver;

    iput-object p2, p0, Lcom/kestrel/BBVP/GameOver$9;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 421
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 424
    iget-object v0, p0, Lcom/kestrel/BBVP/GameOver$9;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const/high16 v2, 0x3f000000    # 0.5f

    iget-object v3, p0, Lcom/kestrel/BBVP/GameOver$9;->val$eva:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 425
    return-void
.end method
