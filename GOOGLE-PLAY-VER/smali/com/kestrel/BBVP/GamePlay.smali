###### Class com.kestrel.BBVP.GamePlay (com.kestrel.BBVP.GamePlay)
.class public Lcom/kestrel/BBVP/GamePlay;
.super Lorg/anddev/andengine/ui/activity/LayoutGameActivity;
.source "GamePlay.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# static fields
.field private static final CAMERA_HEIGHT:I = 0x1e0

.field private static final CAMERA_WIDTH:I = 0x320

.field protected static final MENU_QUIT:I = 0x1

.field protected static final MENU_RESET:I


# instance fields
.field private COLUMN_COUNT:I

.field private HOLE_COUNT:I

.field private ROW_COUNT:I

.field private _scene:Lorg/anddev/andengine/entity/scene/Scene;

.field private autoFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

.field private autotext:Lorg/anddev/andengine/entity/text/Text;

.field private badTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private banner0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private bannerTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

.field private barlist:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/entity/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private bloodTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private bloodcolor:[[F

.field private buillianxian:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private buillianxiantime:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private buttonR:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/entity/primitive/Rectangle;",
            ">;"
        }
    .end annotation
.end field

.field private buttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private buttoncontacts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/ButtonContact;",
            ">;"
        }
    .end annotation
.end field

.field private buttoncontrel:I

.field private buttonlist:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/entity/sprite/AnimatedSprite;",
            ">;"
        }
    .end annotation
.end field

.field private canshowmenu:Z

.field private comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

.field private contectnum:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private continueTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private continuebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private exit:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private exitTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private goodTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private greatTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

.field private hpmax:I

.field private hpmin:I

.field private isintent:Z

.field private lianxian0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private lianxian1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private lianxianTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

.field private mFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field protected mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

.field private mautoFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mbad:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mcomboFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mgood:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mgreat:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mhitFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private missTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private mlianxian:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mlightflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private moveTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private mperfect:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

.field private mstrokeFont:Lorg/anddev/andengine/opengl/font/Font;

.field private normalfinish:Z

.field private paus:Z

.field private perfectTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

.field private point:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private pointTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private qishi:I

.field private qishiarr:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final random:Ljava/util/Random;

.field private scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

.field private slashTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private timecheck:F

.field private update2:Lorg/anddev/andengine/entity/Entity;

.field private update3:Lorg/anddev/andengine/entity/Entity;

.field private update4:Lorg/anddev/andengine/entity/Entity;

.field private videoView:Landroid/widget/VideoView;


# direct methods
.method public constructor <init>()V
    .registers 8

    .prologue
    const/4 v6, 0x6

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v3, 0x3

    .line 82
    invoke-direct {p0}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;-><init>()V

    .line 96
    iput v6, p0, Lcom/kestrel/BBVP/GamePlay;->COLUMN_COUNT:I

    .line 98
    iput v5, p0, Lcom/kestrel/BBVP/GamePlay;->ROW_COUNT:I

    .line 100
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay;->COLUMN_COUNT:I

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay;->ROW_COUNT:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->HOLE_COUNT:I

    .line 101
    const/16 v0, 0x14

    new-array v0, v0, [[F

    .line 102
    new-array v1, v3, [F

    fill-array-data v1, :array_132

    aput-object v1, v0, v4

    const/4 v1, 0x1

    .line 103
    new-array v2, v3, [F

    fill-array-data v2, :array_13c

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 104
    new-array v2, v3, [F

    fill-array-data v2, :array_146

    aput-object v2, v0, v1

    .line 105
    new-array v1, v3, [F

    fill-array-data v1, :array_150

    aput-object v1, v0, v3

    .line 106
    new-array v1, v3, [F

    fill-array-data v1, :array_15a

    aput-object v1, v0, v5

    const/4 v1, 0x5

    .line 107
    new-array v2, v3, [F

    fill-array-data v2, :array_164

    aput-object v2, v0, v1

    .line 108
    new-array v1, v3, [F

    fill-array-data v1, :array_16e

    aput-object v1, v0, v6

    const/4 v1, 0x7

    .line 109
    new-array v2, v3, [F

    fill-array-data v2, :array_178

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 110
    new-array v2, v3, [F

    fill-array-data v2, :array_182

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 111
    new-array v2, v3, [F

    fill-array-data v2, :array_18c

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 112
    new-array v2, v3, [F

    fill-array-data v2, :array_196

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 113
    new-array v2, v3, [F

    fill-array-data v2, :array_1a0

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 114
    new-array v2, v3, [F

    fill-array-data v2, :array_1aa

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 115
    new-array v2, v3, [F

    fill-array-data v2, :array_1b4

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 116
    new-array v2, v3, [F

    fill-array-data v2, :array_1be

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 117
    new-array v2, v3, [F

    fill-array-data v2, :array_1c8

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 118
    new-array v2, v3, [F

    fill-array-data v2, :array_1d2

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 119
    new-array v2, v3, [F

    fill-array-data v2, :array_1dc

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 120
    new-array v2, v3, [F

    fill-array-data v2, :array_1e6

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 121
    new-array v2, v3, [F

    fill-array-data v2, :array_1f0

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->bloodcolor:[[F

    .line 127
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    .line 142
    iput-boolean v4, p0, Lcom/kestrel/BBVP/GamePlay;->paus:Z

    .line 151
    iput-boolean v4, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    .line 152
    sget v0, Lcom/kestrel/BBVP/PublicData;->hp:I

    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->hpmin:I

    .line 153
    sget v0, Lcom/kestrel/BBVP/PublicData;->hp:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    .line 154
    iput-boolean v4, p0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    .line 157
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buillianxian:Ljava/util/ArrayList;

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buillianxiantime:Ljava/util/ArrayList;

    .line 168
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->barlist:Ljava/util/ArrayList;

    .line 169
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonR:Ljava/util/ArrayList;

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    .line 172
    const v0, 0x3c23d70a    # 0.01f

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->timecheck:F

    .line 179
    iput-boolean v4, p0, Lcom/kestrel/BBVP/GamePlay;->normalfinish:Z

    .line 180
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->update2:Lorg/anddev/andengine/entity/Entity;

    .line 181
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->update3:Lorg/anddev/andengine/entity/Entity;

    .line 182
    new-instance v0, Lorg/anddev/andengine/entity/Entity;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/Entity;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->update4:Lorg/anddev/andengine/entity/Entity;

    .line 82
    return-void

    .line 102
    nop

    :array_132
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data

    .line 103
    :array_13c
    .array-data 4
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
        0x0
    .end array-data

    .line 104
    :array_146
    .array-data 4
        0x3f800000    # 1.0f
        0x3ecccccd    # 0.4f
        0x0
    .end array-data

    .line 105
    :array_150
    .array-data 4
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x0
    .end array-data

    .line 106
    :array_15a
    .array-data 4
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x0
    .end array-data

    .line 107
    :array_164
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    .line 108
    :array_16e
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    .line 109
    :array_178
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    .line 110
    :array_182
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    .line 111
    :array_18c
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    .line 112
    :array_196
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    .line 113
    :array_1a0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
    .end array-data

    .line 114
    :array_1aa
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3ecccccd    # 0.4f
    .end array-data

    .line 115
    :array_1b4
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
    .end array-data

    .line 116
    :array_1be
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
    .end array-data

    .line 117
    :array_1c8
    .array-data 4
        0x0
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data

    .line 118
    :array_1d2
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    .line 119
    :array_1dc
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data

    .line 120
    :array_1e6
    .array-data 4
        0x0
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
    .end array-data

    .line 121
    :array_1f0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;
    .registers 2

    .prologue
    .line 82
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    return-object v0
.end method

.method static synthetic access$1(Lcom/kestrel/BBVP/GamePlay;)Z
    .registers 2

    .prologue
    .line 142
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->paus:Z

    return v0
.end method

.method static synthetic access$10(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 1

    .prologue
    .line 1032
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->buttoncontectrandom()V

    return-void
.end method

.method static synthetic access$11(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 161
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buillianxiantime:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$12(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 1

    .prologue
    .line 1050
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->randomlianxian()V

    return-void
.end method

.method static synthetic access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 170
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$14(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
    .registers 4

    .prologue
    .line 1245
    invoke-direct {p0, p1, p2, p3}, Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    return-void
.end method

.method static synthetic access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 159
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$16(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 1

    .prologue
    .line 2809
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->goback()V

    return-void
.end method

.method static synthetic access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 180
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->update2:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 181
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->update3:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;
    .registers 2

    .prologue
    .line 182
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->update4:Lorg/anddev/andengine/entity/Entity;

    return-object v0
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;
    .registers 2

    .prologue
    .line 130
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    return-object v0
.end method

.method static synthetic access$20(Lcom/kestrel/BBVP/GamePlay;)F
    .registers 2

    .prologue
    .line 172
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay;->timecheck:F

    return v0
.end method

.method static synthetic access$21(Lcom/kestrel/BBVP/GamePlay;)Z
    .registers 2

    .prologue
    .line 154
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    return v0
.end method

.method static synthetic access$22(Lcom/kestrel/BBVP/GamePlay;Z)V
    .registers 2

    .prologue
    .line 154
    iput-boolean p1, p0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    return-void
.end method

.method static synthetic access$23(Lcom/kestrel/BBVP/GamePlay;Z)V
    .registers 2

    .prologue
    .line 179
    iput-boolean p1, p0, Lcom/kestrel/BBVP/GamePlay;->normalfinish:Z

    return-void
.end method

.method static synthetic access$24(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 3

    .prologue
    .line 2122
    invoke-direct {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay;->perfect(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    return-void
.end method

.method static synthetic access$25(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 3

    .prologue
    .line 2240
    invoke-direct {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay;->great(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    return-void
.end method

.method static synthetic access$26(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 3

    .prologue
    .line 2358
    invoke-direct {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay;->good(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    return-void
.end method

.method static synthetic access$27(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 3

    .prologue
    .line 2476
    invoke-direct {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay;->bad(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    return-void
.end method

.method static synthetic access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 165
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->point:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$29(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 1

    .prologue
    .line 2699
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->gameover()V

    return-void
.end method

.method static synthetic access$3(Lcom/kestrel/BBVP/GamePlay;)I
    .registers 2

    .prologue
    .line 152
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay;->hpmin:I

    return v0
.end method

.method static synthetic access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;
    .registers 2

    .prologue
    .line 129
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->missTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    return-object v0
.end method

.method static synthetic access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;
    .registers 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v0
.end method

.method static synthetic access$32(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V
    .registers 6

    .prologue
    .line 1941
    invoke-direct/range {p0 .. p5}, Lcom/kestrel/BBVP/GamePlay;->lianxianperfect(Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V

    return-void
.end method

.method static synthetic access$33(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;
    .registers 2

    .prologue
    .line 164
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->lianxian1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    return-object v0
.end method

.method static synthetic access$34(Lcom/kestrel/BBVP/GamePlay;Z)V
    .registers 2

    .prologue
    .line 142
    iput-boolean p1, p0, Lcom/kestrel/BBVP/GamePlay;->paus:Z

    return-void
.end method

.method static synthetic access$35(Lcom/kestrel/BBVP/GamePlay;Landroid/widget/VideoView;)V
    .registers 2

    .prologue
    .line 130
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    return-void
.end method

.method static synthetic access$36(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 169
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonR:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;
    .registers 2

    .prologue
    .line 171
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    return-object v0
.end method

.method static synthetic access$38(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/ChangeableText;)V
    .registers 2

    .prologue
    .line 171
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    return-void
.end method

.method static synthetic access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 167
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->exit:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 168
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->barlist:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$40(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 2

    .prologue
    .line 167
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->exit:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-void
.end method

.method static synthetic access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 166
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->continuebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$42(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 2

    .prologue
    .line 166
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->continuebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-void
.end method

.method static synthetic access$43(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 2

    .prologue
    .line 165
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->point:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-void
.end method

.method static synthetic access$44(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 2

    .prologue
    .line 174
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-void
.end method

.method static synthetic access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;
    .registers 2

    .prologue
    .line 178
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    return-object v0
.end method

.method static synthetic access$46(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 2

    .prologue
    .line 178
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    return-void
.end method

.method static synthetic access$47(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/scene/Scene;)V
    .registers 2

    .prologue
    .line 87
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-void
.end method

.method static synthetic access$5(Lcom/kestrel/BBVP/GamePlay;)[[F
    .registers 2

    .prologue
    .line 101
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->bloodcolor:[[F

    return-object v0
.end method

.method static synthetic access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;
    .registers 2

    .prologue
    .line 133
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttoncontacts:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;
    .registers 2

    .prologue
    .line 174
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

    return-object v0
.end method

.method static synthetic access$8(Lcom/kestrel/BBVP/GamePlay;I)V
    .registers 2

    .prologue
    .line 1044
    invoke-direct {p0, p1}, Lcom/kestrel/BBVP/GamePlay;->buttoncontect(I)V

    return-void
.end method

.method static synthetic access$9(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 1

    .prologue
    .line 944
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->buttoncontectcheck()V

    return-void
.end method

.method private bad(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 22
    .param p1, "glass"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .param p2, "num"    # I

    .prologue
    .line 2477
    new-instance v11, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->badTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v4

    invoke-direct {v11, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 2478
    .local v11, "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 2479
    const-wide/16 v2, 0x32

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$28;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v5, v0, v1, v11}, Lcom/kestrel/BBVP/GamePlay$28;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(JZLorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2495
    const/4 v2, 0x2

    invoke-virtual {v11, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 2496
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v11}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2498
    new-instance v10, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    const-string v5, "BAD"

    invoke-direct {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2499
    .local v10, "hittext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2500
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2501
    const/4 v2, 0x2

    invoke-virtual {v10, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2502
    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2503
    new-instance v12, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v13, Lcom/kestrel/BBVP/GamePlay$29;

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v13, v0, v1, v10}, Lcom/kestrel/BBVP/GamePlay$29;-><init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x2

    new-array v14, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v15, 0x0

    .line 2521
    new-instance v16, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    .line 2522
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v17, v18

    const/4 v2, 0x1

    .line 2523
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v17, v2

    const/4 v2, 0x2

    .line 2524
    new-instance v3, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    .line 2521
    aput-object v3, v17, v2

    invoke-direct/range {v16 .. v17}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v16, v14, v15

    const/4 v15, 0x1

    .line 2526
    new-instance v16, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x2

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    .line 2527
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v17, v18

    const/4 v2, 0x1

    .line 2528
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 2526
    aput-object v3, v17, v2

    invoke-direct/range {v16 .. v17}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v16, v14, v15

    invoke-direct {v12, v13, v14}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2503
    invoke-virtual {v10, v12}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2531
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v10}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2533
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->badblood:I

    sub-int/2addr v2, v3

    if-lez v2, :cond_14c

    .line 2534
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->badblood:I

    sub-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 2543
    :cond_142
    :goto_142
    const/4 v2, 0x0

    sput v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 2544
    sget v2, Lcom/kestrel/BBVP/PublicData;->bad:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->bad:I

    .line 2547
    return-void

    .line 2536
    :cond_14c
    const/4 v2, 0x0

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 2537
    sget-boolean v2, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v2, :cond_142

    .line 2538
    const/4 v2, 0x1

    sput-boolean v2, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 2539
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    .line 2540
    invoke-direct/range {p0 .. p0}, Lcom/kestrel/BBVP/GamePlay;->gameover()V

    goto :goto_142
.end method

.method private buttoncontect(I)V
    .registers 4
    .param p1, "pint"    # I

    .prologue
    .line 1045
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1046
    invoke-direct {p0, p1}, Lcom/kestrel/BBVP/GamePlay;->loadupdate(I)V

    .line 1048
    return-void
.end method

.method private buttoncontectcheck()V
    .registers 7

    .prologue
    const/16 v5, 0x17

    .line 946
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_33b

    .line 959
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_33b

    .line 960
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x1

    if-gt v2, v5, :cond_51

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_51

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 961
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 963
    :cond_51
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x5

    if-gt v2, v5, :cond_90

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_90

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, 0x5

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_90

    .line 964
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 966
    :cond_90
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x6

    if-gt v2, v5, :cond_cf

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_cf

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, 0x6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_cf

    .line 967
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 969
    :cond_cf
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x7

    if-gt v2, v5, :cond_10e

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10e

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, 0x7

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_10e

    .line 970
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 972
    :cond_10e
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_14d

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14d

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_14d

    .line 973
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 975
    :cond_14d
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x5

    if-ltz v2, :cond_18c

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18c

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, -0x5

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_18c

    .line 976
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 978
    :cond_18c
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x6

    if-ltz v2, :cond_1cb

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1cb

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, -0x6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_1cb

    .line 979
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 981
    :cond_1cb
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x7

    if-ltz v2, :cond_20a

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20a

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v4, v4, -0x7

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_20a

    .line 982
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 984
    :cond_20a
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_33b

    .line 985
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x2

    if-gt v2, v5, :cond_235

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_235

    .line 986
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 988
    :cond_235
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x4

    if-gt v2, v5, :cond_258

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_258

    .line 989
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 991
    :cond_258
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0x8

    if-gt v2, v5, :cond_27b

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27b

    .line 992
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 994
    :cond_27b
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, 0xc

    if-gt v2, v5, :cond_29e

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29e

    .line 995
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 997
    :cond_29e
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x2

    if-ltz v2, :cond_2c1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c1

    .line 998
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1000
    :cond_2c1
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x4

    if-ltz v2, :cond_2e4

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e4

    .line 1001
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1003
    :cond_2e4
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0x8

    if-ltz v2, :cond_307

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_307

    .line 1004
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1006
    :cond_307
    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v2, v2, -0xc

    if-ltz v2, :cond_32a

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32a

    .line 1007
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    add-int/lit8 v3, v3, -0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1009
    :cond_32a
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_33b

    .line 1010
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_333
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_373

    .line 1019
    .end local v0    # "i":I
    :cond_33b
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eqz v2, :cond_38b

    .line 1020
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    iput v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttoncontrel:I

    .line 1021
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttoncontrel:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1022
    .local v1, "q":I
    iput v1, p0, Lcom/kestrel/BBVP/GamePlay;->qishi:I

    .line 1023
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1024
    invoke-direct {p0, v1}, Lcom/kestrel/BBVP/GamePlay;->loadupdate(I)V

    .line 1025
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 1030
    .end local v1    # "q":I
    :goto_372
    return-void

    .line 1011
    .restart local v0    # "i":I
    :cond_373
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_388

    .line 1012
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->qishiarr:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1010
    :cond_388
    add-int/lit8 v0, v0, 0x1

    goto :goto_333

    .line 1028
    .end local v0    # "i":I
    :cond_38b
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->buttoncontectcheck()V

    goto :goto_372
.end method

.method private buttoncontectrandom()V
    .registers 4

    .prologue
    .line 1034
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 1035
    .local v0, "buttoncontrel":I
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_33

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getUserData()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_33

    .line 1036
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1037
    invoke-direct {p0, v0}, Lcom/kestrel/BBVP/GamePlay;->loadupdate(I)V

    .line 1042
    :goto_32
    return-void

    .line 1040
    :cond_33
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->buttoncontectrandom()V

    goto :goto_32
.end method

.method private gameover()V
    .registers 4

    .prologue
    .line 2700
    iget-boolean v1, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    if-nez v1, :cond_21

    .line 2701
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    .line 2702
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lcom/kestrel/BBVP/GamePlay$32;

    invoke-direct {v2, p0}, Lcom/kestrel/BBVP/GamePlay$32;-><init>(Lcom/kestrel/BBVP/GamePlay;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2801
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2802
    .local v0, "intent":Landroid/content/Intent;
    const-class v1, Lcom/kestrel/BBVP/GameOver;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2803
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay;->startActivity(Landroid/content/Intent;)V

    .line 2804
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 2806
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_21
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GamePlay;->finish()V

    .line 2807
    return-void
.end method

.method private goback()V
    .registers 4

    .prologue
    .line 2810
    iget-boolean v1, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    if-nez v1, :cond_21

    .line 2811
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    .line 2812
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lcom/kestrel/BBVP/GamePlay$33;

    invoke-direct {v2, p0}, Lcom/kestrel/BBVP/GamePlay$33;-><init>(Lcom/kestrel/BBVP/GamePlay;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2905
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2906
    .local v0, "intent":Landroid/content/Intent;
    const-class v1, Lcom/kestrel/BBVP/SelectRoom;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2907
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay;->startActivity(Landroid/content/Intent;)V

    .line 2908
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 2910
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_21
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GamePlay;->finish()V

    .line 2911
    return-void
.end method

.method private good(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 23
    .param p1, "glass"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .param p2, "num"    # I

    .prologue
    .line 2359
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 2360
    sget v2, Lcom/kestrel/BBVP/PublicData;->score:I

    const v3, 0x3b9ac9ff

    if-lt v2, v3, :cond_2c1

    .line 2361
    const v2, 0x3b9ac9ff

    sput v2, Lcom/kestrel/BBVP/PublicData;->score:I

    .line 2365
    :goto_12
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    if-le v2, v3, :cond_1c

    .line 2366
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    sput v2, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    .line 2368
    :cond_1c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    sget v3, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/text/ChangeableText;->setText(Ljava/lang/String;)V

    .line 2369
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/high16 v3, 0x44480000    # 800.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v4

    sub-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    const/high16 v4, -0x3fc00000    # -3.0f

    invoke-virtual {v2, v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 2370
    new-instance v12, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->goodTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v4

    invoke-direct {v12, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 2371
    .local v12, "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v12, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 2372
    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v12, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScaleCenter(FF)V

    .line 2373
    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v12, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScale(F)V

    .line 2374
    const-wide/16 v2, 0x32

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$25;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v5, v0, v1, v12}, Lcom/kestrel/BBVP/GamePlay$25;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v12, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(JZLorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2390
    const/4 v2, 0x2

    invoke-virtual {v12, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 2391
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v12}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2393
    new-instance v11, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    const-string v5, "GOOD"

    invoke-direct {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2394
    .local v11, "hittext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2395
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2396
    const/4 v2, 0x2

    invoke-virtual {v11, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2397
    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2398
    new-instance v13, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v14, Lcom/kestrel/BBVP/GamePlay$26;

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v14, v0, v1, v11}, Lcom/kestrel/BBVP/GamePlay$26;-><init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x2

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 2416
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2417
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v7, 0x3f19999a    # 0.6f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2418
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2419
    new-instance v3, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    .line 2416
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/16 v16, 0x1

    .line 2421
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x2

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2422
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v6, 0x3f19999a    # 0.6f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2423
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 2421
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v13, v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2398
    invoke-virtual {v11, v13}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2426
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v11}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2428
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2a8

    .line 2429
    new-instance v10, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "COMBO "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v6, Lcom/kestrel/BBVP/PublicData;->combo:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2430
    .local v10, "combotext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2431
    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getX()F

    move-result v2

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2432
    const/4 v2, 0x2

    invoke-virtual {v10, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2433
    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2434
    new-instance v13, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v14, Lcom/kestrel/BBVP/GamePlay$27;

    move-object/from16 v0, p0

    invoke-direct {v14, v0, v10}, Lcom/kestrel/BBVP/GamePlay$27;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x3

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 2451
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2452
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3e800000    # 0.25f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const v7, 0x3e99999a    # 0.3f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2453
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2454
    new-instance v3, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    sub-float/2addr v6, v7

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2451
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/4 v2, 0x1

    .line 2456
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v15, v2

    const/16 v16, 0x2

    .line 2457
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2458
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3e800000    # 0.25f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v6, 0x3e99999a    # 0.3f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2459
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2460
    new-instance v3, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    sub-float/2addr v5, v6

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    sub-float/2addr v6, v7

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2457
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v13, v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2434
    invoke-virtual {v10, v13}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2463
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v10}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2466
    .end local v10    # "combotext":Lorg/anddev/andengine/entity/text/Text;
    :cond_2a8
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->goodblood:I

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    if-gt v2, v3, :cond_2cc

    .line 2467
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->goodblood:I

    add-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 2471
    :goto_2ba
    sget v2, Lcom/kestrel/BBVP/PublicData;->good:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->good:I

    .line 2474
    return-void

    .line 2363
    .end local v11    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    .end local v12    # "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2c1
    sget v2, Lcom/kestrel/BBVP/PublicData;->score:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->combo:I

    mul-int/lit8 v3, v3, 0x1e

    add-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->score:I

    goto/16 :goto_12

    .line 2469
    .restart local v11    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    .restart local v12    # "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2cc
    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    goto :goto_2ba
.end method

.method private great(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 23
    .param p1, "glass"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .param p2, "num"    # I

    .prologue
    .line 2241
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 2242
    sget v2, Lcom/kestrel/BBVP/PublicData;->score:I

    const v3, 0x3b9ac9ff

    if-lt v2, v3, :cond_2be

    .line 2243
    const v2, 0x3b9ac9ff

    sput v2, Lcom/kestrel/BBVP/PublicData;->score:I

    .line 2247
    :goto_12
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    if-le v2, v3, :cond_1c

    .line 2248
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    sput v2, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    .line 2250
    :cond_1c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    sget v3, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/text/ChangeableText;->setText(Ljava/lang/String;)V

    .line 2251
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/high16 v3, 0x44480000    # 800.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v4

    sub-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    const/high16 v4, -0x3fc00000    # -3.0f

    invoke-virtual {v2, v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 2252
    new-instance v12, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->greatTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v4

    invoke-direct {v12, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 2253
    .local v12, "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v12, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 2254
    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v12, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScaleCenter(FF)V

    .line 2255
    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v12, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScale(F)V

    .line 2256
    const-wide/16 v2, 0x32

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$22;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v5, v0, v1, v12}, Lcom/kestrel/BBVP/GamePlay$22;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v12, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(JZLorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2272
    const/4 v2, 0x2

    invoke-virtual {v12, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 2273
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v12}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2275
    new-instance v11, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    const-string v5, "GREAT"

    invoke-direct {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2276
    .local v11, "hittext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2277
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2278
    const/4 v2, 0x2

    invoke-virtual {v11, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2279
    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2280
    new-instance v13, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v14, Lcom/kestrel/BBVP/GamePlay$23;

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v14, v0, v1, v11}, Lcom/kestrel/BBVP/GamePlay$23;-><init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x2

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 2298
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2299
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const v7, 0x3f19999a    # 0.6f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2300
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2301
    new-instance v3, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    .line 2298
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/16 v16, 0x1

    .line 2303
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x2

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2304
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v6, 0x3f19999a    # 0.6f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2305
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 2303
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v13, v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2280
    invoke-virtual {v11, v13}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2308
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v11}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2310
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2a5

    .line 2311
    new-instance v10, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "COMBO "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v6, Lcom/kestrel/BBVP/PublicData;->combo:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2312
    .local v10, "combotext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2313
    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getX()F

    move-result v2

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2314
    const/4 v2, 0x2

    invoke-virtual {v10, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2315
    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2316
    new-instance v13, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v14, Lcom/kestrel/BBVP/GamePlay$24;

    move-object/from16 v0, p0

    invoke-direct {v14, v0, v10}, Lcom/kestrel/BBVP/GamePlay$24;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x3

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 2333
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2334
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3e800000    # 0.25f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const v7, 0x3e99999a    # 0.3f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2335
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2336
    new-instance v3, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    sub-float/2addr v6, v7

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2333
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/4 v2, 0x1

    .line 2338
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v15, v2

    const/16 v16, 0x2

    .line 2339
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2340
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3e800000    # 0.25f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v6, 0x3e99999a    # 0.3f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2341
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2342
    new-instance v3, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    sub-float/2addr v5, v6

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    sub-float/2addr v6, v7

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2339
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v13, v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2316
    invoke-virtual {v10, v13}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2345
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v10}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2348
    .end local v10    # "combotext":Lorg/anddev/andengine/entity/text/Text;
    :cond_2a5
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->greatblood:I

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    if-gt v2, v3, :cond_2c9

    .line 2349
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->greatblood:I

    add-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 2353
    :goto_2b7
    sget v2, Lcom/kestrel/BBVP/PublicData;->great:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->great:I

    .line 2356
    return-void

    .line 2245
    .end local v11    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    .end local v12    # "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2be
    sget v2, Lcom/kestrel/BBVP/PublicData;->score:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->combo:I

    mul-int/lit8 v3, v3, 0x28

    add-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->score:I

    goto/16 :goto_12

    .line 2351
    .restart local v11    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    .restart local v12    # "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2c9
    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    goto :goto_2b7
.end method

.method private lianxianperfect(Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V
    .registers 27
    .param p1, "glass"    # Lorg/anddev/andengine/entity/sprite/Sprite;
    .param p2, "kuang"    # Lorg/anddev/andengine/entity/sprite/Sprite;
    .param p3, "num1"    # I
    .param p4, "num2"    # I
    .param p5, "potion"    # I

    .prologue
    .line 1942
    sget v4, Lcom/kestrel/BBVP/PublicData;->combo:I

    add-int/lit8 v4, v4, 0x1

    sput v4, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1943
    sget v4, Lcom/kestrel/BBVP/PublicData;->score:I

    const v5, 0x3b9ac9ff

    if-lt v4, v5, :cond_2c9

    .line 1944
    const v4, 0x3b9ac9ff

    sput v4, Lcom/kestrel/BBVP/PublicData;->score:I

    .line 1948
    :goto_12
    sget v4, Lcom/kestrel/BBVP/PublicData;->combo:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    if-le v4, v5, :cond_1c

    .line 1949
    sget v4, Lcom/kestrel/BBVP/PublicData;->combo:I

    sput v4, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    .line 1951
    :cond_1c
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    sget v5, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->setText(Ljava/lang/String;)V

    .line 1952
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/high16 v5, 0x44480000    # 800.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v6

    sub-float/2addr v5, v6

    const/high16 v6, 0x41200000    # 10.0f

    sub-float/2addr v5, v6

    const/high16 v6, -0x3fc00000    # -3.0f

    invoke-virtual {v4, v5, v6}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 1954
    new-instance v3, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    add-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay;->lianxian0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v6}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1955
    .local v3, "lianxian0":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    if-nez p5, :cond_2d4

    .line 1956
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1957
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 1972
    :cond_93
    :goto_93
    const/4 v4, 0x3

    new-array v4, v4, [J

    fill-array-data v4, :array_398

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    new-instance v8, Lcom/kestrel/BBVP/GamePlay$16;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v8, v0, v1, v3, v2}, Lcom/kestrel/BBVP/GamePlay$16;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-virtual/range {v3 .. v8}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2014
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 2015
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2038
    new-instance v13, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    const-string v7, "PERFECT"

    invoke-direct {v13, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2039
    .local v13, "hittext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v13, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2040
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-virtual {v13, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2041
    const/4 v4, 0x3

    invoke-virtual {v13, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2042
    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v13, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2043
    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v15, Lcom/kestrel/BBVP/GamePlay$17;

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    invoke-direct {v15, v0, v1, v2, v13}, Lcom/kestrel/BBVP/GamePlay$17;-><init>(Lcom/kestrel/BBVP/GamePlay;IILorg/anddev/andengine/entity/text/Text;)V

    const/4 v4, 0x2

    new-array v0, v4, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    .line 2062
    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v4, 0x3

    new-array v0, v4, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 2063
    new-instance v4, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct/range {v4 .. v11}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v4, v19, v20

    const/4 v4, 0x1

    .line 2064
    new-instance v5, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v5, v19, v4

    const/4 v4, 0x2

    .line 2065
    new-instance v5, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    .line 2062
    aput-object v5, v19, v4

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    const/16 v17, 0x1

    .line 2067
    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v4, 0x2

    new-array v0, v4, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 2068
    new-instance v4, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v11}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v4, v19, v20

    const/4 v4, 0x1

    .line 2069
    new-instance v5, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 2067
    aput-object v5, v19, v4

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    invoke-direct/range {v14 .. v16}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2043
    invoke-virtual {v13, v14}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2072
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v13}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2074
    sget v4, Lcom/kestrel/BBVP/PublicData;->combo:I

    const/4 v5, 0x2

    if-lt v4, v5, :cond_2b0

    .line 2075
    new-instance v12, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay;->comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "COMBO "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v8, Lcom/kestrel/BBVP/PublicData;->combo:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v12, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2076
    .local v12, "combotext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v12, v4, v5, v6, v7}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2077
    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getX()F

    move-result v4

    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual {v13}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    sub-float/2addr v5, v6

    invoke-virtual {v12, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2078
    const/4 v4, 0x3

    invoke-virtual {v12, v4}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2079
    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v12, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2080
    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v15, Lcom/kestrel/BBVP/GamePlay$18;

    move-object/from16 v0, p0

    invoke-direct {v15, v0, v12}, Lcom/kestrel/BBVP/GamePlay$18;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V

    const/4 v4, 0x3

    new-array v0, v4, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    .line 2097
    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v4, 0x3

    new-array v0, v4, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 2098
    new-instance v4, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v5, 0x3e800000    # 0.25f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const v9, 0x3e99999a    # 0.3f

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v11}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v4, v19, v20

    const/4 v4, 0x1

    .line 2099
    new-instance v5, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v6, 0x3e800000    # 0.25f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v5, v19, v4

    const/4 v4, 0x2

    .line 2100
    new-instance v5, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v6, 0x3e800000    # 0.25f

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v7

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v8

    const/high16 v9, 0x41a00000    # 20.0f

    sub-float/2addr v8, v9

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2097
    aput-object v5, v19, v4

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    const/4 v4, 0x1

    .line 2102
    new-instance v5, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v5, v16, v4

    const/16 v17, 0x2

    .line 2103
    new-instance v18, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v4, 0x3

    new-array v0, v4, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    .line 2104
    new-instance v4, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v5, 0x3e800000    # 0.25f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const v8, 0x3e99999a    # 0.3f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v11}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v4, v19, v20

    const/4 v4, 0x1

    .line 2105
    new-instance v5, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v6, 0x3e800000    # 0.25f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v5, v19, v4

    const/4 v4, 0x2

    .line 2106
    new-instance v5, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v6, 0x3e800000    # 0.25f

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v7

    const/high16 v8, 0x41a00000    # 20.0f

    sub-float/2addr v7, v8

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v8

    const/high16 v9, 0x42200000    # 40.0f

    sub-float/2addr v8, v9

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2103
    aput-object v5, v19, v4

    invoke-direct/range {v18 .. v19}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v18, v16, v17

    invoke-direct/range {v14 .. v16}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2080
    invoke-virtual {v12, v14}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2109
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v12}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2112
    .end local v12    # "combotext":Lorg/anddev/andengine/entity/text/Text;
    :cond_2b0
    sget v4, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->perfectblood:I

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    if-gt v4, v5, :cond_390

    .line 2113
    sget v4, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->perfectblood:I

    add-int/2addr v4, v5

    sput v4, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 2117
    :goto_2c2
    sget v4, Lcom/kestrel/BBVP/PublicData;->perfect:I

    add-int/lit8 v4, v4, 0x1

    sput v4, Lcom/kestrel/BBVP/PublicData;->perfect:I

    .line 2120
    return-void

    .line 1946
    .end local v3    # "lianxian0":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .end local v13    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    :cond_2c9
    sget v4, Lcom/kestrel/BBVP/PublicData;->score:I

    sget v5, Lcom/kestrel/BBVP/PublicData;->combo:I

    mul-int/lit16 v5, v5, 0xc8

    add-int/2addr v4, v5

    sput v4, Lcom/kestrel/BBVP/PublicData;->score:I

    goto/16 :goto_12

    .line 1958
    .restart local v3    # "lianxian0":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2d4
    const/4 v4, 0x1

    move/from16 v0, p5

    if-ne v0, v4, :cond_30a

    .line 1959
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1960
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    goto/16 :goto_93

    .line 1961
    :cond_30a
    const/4 v4, 0x2

    move/from16 v0, p5

    if-ne v0, v4, :cond_34d

    .line 1962
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    const/high16 v6, 0x41200000    # 10.0f

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1963
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 1964
    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setRotationCenter(FF)V

    .line 1965
    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setRotation(F)V

    goto/16 :goto_93

    .line 1966
    :cond_34d
    const/4 v4, 0x3

    move/from16 v0, p5

    if-ne v0, v4, :cond_93

    .line 1967
    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    const/high16 v6, 0x41200000    # 10.0f

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1968
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 1969
    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setRotationCenter(FF)V

    .line 1970
    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setRotation(F)V

    goto/16 :goto_93

    .line 2115
    .restart local v13    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    :cond_390
    move-object/from16 v0, p0

    iget v4, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    sput v4, Lcom/kestrel/BBVP/PublicData;->hp:I

    goto/16 :goto_2c2

    .line 1972
    :array_398
    .array-data 8
        0x32
        0x32
        0x32
    .end array-data
.end method

.method private loadbar()V
    .registers 21

    .prologue
    .line 867
    const/high16 v13, 0x40a00000    # 5.0f

    .line 868
    .local v13, "x":F
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_3
    const/16 v2, 0x14

    if-lt v12, v2, :cond_1c9

    .line 879
    new-instance v1, Lorg/anddev/andengine/entity/text/ChangeableText;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->mstrokeFont:Lorg/anddev/andengine/opengl/font/Font;

    sget v5, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lorg/anddev/andengine/util/HorizontalAlign;->CENTER:Lorg/anddev/andengine/util/HorizontalAlign;

    const/16 v7, 0x9

    invoke-direct/range {v1 .. v7}, Lorg/anddev/andengine/entity/text/ChangeableText;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;Lorg/anddev/andengine/util/HorizontalAlign;I)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    .line 880
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/high16 v3, 0x44480000    # 800.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v4

    sub-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    const/high16 v4, -0x3fc00000    # -3.0f

    invoke-virtual {v2, v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 881
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/text/ChangeableText;->setZIndex(I)V

    .line 882
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 884
    new-instance v1, Lorg/anddev/andengine/entity/text/ChangeableText;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->mstrokeFont:Lorg/anddev/andengine/opengl/font/Font;

    sget-object v5, Lcom/kestrel/BBVP/PublicData;->musicname:Ljava/util/ArrayList;

    sget v6, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    sget-object v6, Lorg/anddev/andengine/util/HorizontalAlign;->CENTER:Lorg/anddev/andengine/util/HorizontalAlign;

    const/16 v7, 0x32

    invoke-direct/range {v1 .. v7}, Lorg/anddev/andengine/entity/text/ChangeableText;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;Lorg/anddev/andengine/util/HorizontalAlign;I)V

    .line 885
    .local v1, "name":Lorg/anddev/andengine/entity/text/ChangeableText;
    const/high16 v2, 0x43c80000    # 400.0f

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, -0x3fc00000    # -3.0f

    invoke-virtual {v1, v2, v3}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 886
    invoke-virtual {v1}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/text/ChangeableText;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lorg/anddev/andengine/entity/text/ChangeableText;->setScaleCenter(FF)V

    .line 887
    invoke-virtual {v1}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v2

    const/high16 v3, 0x434d0000    # 205.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_224

    .line 888
    const/high16 v2, 0x434d0000    # 205.0f

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v3

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/text/ChangeableText;->setScale(F)V

    .line 892
    :goto_97
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/text/ChangeableText;->setZIndex(I)V

    .line 893
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v1}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 896
    new-instance v10, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->bannerTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v10, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 897
    .local v10, "banner":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x4

    invoke-virtual {v10, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 898
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v10}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 900
    new-instance v2, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay;->banner0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 901
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 902
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFFF)V

    .line 903
    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v2, 0x1

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 904
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x2

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 905
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 906
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v4, 0x3e4ccccd    # 0.2f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 904
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 903
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/kestrel/BBVP/GamePlay;->bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    .line 910
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay;->banner0:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 912
    new-instance v2, Lorg/anddev/andengine/entity/sprite/Sprite;

    const v3, 0x43938000    # 295.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay;->pointTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->point:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 913
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->point:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 914
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay;->point:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 915
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->point:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v3, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v4, 0x3dcccccd    # 0.1f

    const/4 v5, 0x1

    new-instance v6, Lcom/kestrel/BBVP/GamePlay$4;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Lcom/kestrel/BBVP/GamePlay$4;-><init>(Lcom/kestrel/BBVP/GamePlay;)V

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 931
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    .line 933
    sget-boolean v2, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-eqz v2, :cond_1c1

    .line 934
    new-instance v2, Lorg/anddev/andengine/entity/text/Text;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay;->autoFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    const-string v6, "AUTO\nPLAY"

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    .line 935
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 936
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    const v3, 0x3e99999a    # 0.3f

    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3e99999a    # 0.3f

    const v6, 0x3e99999a    # 0.3f

    invoke-virtual {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 937
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    const/high16 v3, 0x43c80000    # 400.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    const/high16 v4, 0x43700000    # 240.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 938
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay;->autotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 941
    :cond_1c1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 942
    return-void

    .line 869
    .end local v1    # "name":Lorg/anddev/andengine/entity/text/ChangeableText;
    .end local v10    # "banner":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_1c9
    new-instance v11, Lorg/anddev/andengine/entity/sprite/Sprite;

    const v2, 0x40333333    # 2.8f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay;->bloodTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v3

    invoke-direct {v11, v13, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 870
    .local v11, "blood":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x2

    invoke-virtual {v11, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 871
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->bloodcolor:[[F

    aget-object v2, v2, v12

    const/4 v3, 0x0

    aget v2, v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay;->bloodcolor:[[F

    aget-object v3, v3, v12

    const/4 v4, 0x1

    aget v3, v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->bloodcolor:[[F

    aget-object v4, v4, v12

    const/4 v5, 0x2

    aget v4, v4, v5

    invoke-virtual {v11, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 872
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->barlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 873
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay;->hpmin:I

    div-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    if-le v12, v2, :cond_211

    .line 874
    const/4 v2, 0x0

    invoke-virtual {v11, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 876
    :cond_211
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v11}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 877
    float-to-double v2, v13

    const-wide v4, 0x4021666666666666L    # 8.7

    add-double/2addr v2, v4

    double-to-float v13, v2

    .line 868
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    .line 890
    .end local v11    # "blood":Lorg/anddev/andengine/entity/sprite/Sprite;
    .restart local v1    # "name":Lorg/anddev/andengine/entity/text/ChangeableText;
    :cond_224
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/text/ChangeableText;->setScale(F)V

    goto/16 :goto_97
.end method

.method private loadcube()V
    .registers 14

    .prologue
    const/high16 v4, 0x42dc0000    # 110.0f

    const/high16 v12, 0x425c0000    # 55.0f

    const/high16 v11, 0x40000000    # 2.0f

    .line 748
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_7
    iget v1, p0, Lcom/kestrel/BBVP/GamePlay;->HOLE_COUNT:I

    if-lt v8, v1, :cond_11

    .line 863
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 864
    return-void

    .line 749
    :cond_11
    iget v1, p0, Lcom/kestrel/BBVP/GamePlay;->COLUMN_COUNT:I

    div-int v10, v8, v1

    .line 750
    .local v10, "y":I
    iget v1, p0, Lcom/kestrel/BBVP/GamePlay;->COLUMN_COUNT:I

    rem-int v9, v8, v1

    .line 751
    .local v9, "x":I
    move v7, v8

    .line 752
    .local v7, "num":I
    new-instance v6, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    mul-int/lit8 v1, v9, 0x6e

    add-int/lit8 v1, v1, 0x37

    int-to-float v1, v1

    mul-int/lit8 v2, v10, 0x6e

    add-int/lit8 v2, v2, 0xf

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v6, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 754
    .local v6, "cube":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v11

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v2

    div-float/2addr v2, v11

    invoke-virtual {v6, v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setRotationCenter(FF)V

    .line 755
    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v11

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v2

    div-float/2addr v2, v11

    invoke-virtual {v6, v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScaleCenter(FF)V

    .line 756
    const/16 v1, 0x31

    invoke-virtual {v6, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setCurrentTileIndex(I)V

    .line 757
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 758
    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    .line 759
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 760
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1, v6}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 761
    new-instance v0, Lcom/kestrel/BBVP/GamePlay$3;

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v1

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v11

    add-float/2addr v1, v2

    sub-float v2, v1, v12

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v1

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    div-float/2addr v3, v11

    add-float/2addr v1, v3

    sub-float v3, v1, v12

    move-object v1, p0

    move v5, v4

    invoke-direct/range {v0 .. v7}, Lcom/kestrel/BBVP/GamePlay$3;-><init>(Lcom/kestrel/BBVP/GamePlay;FFFFLorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 858
    .local v0, "cuber":Lorg/anddev/andengine/entity/primitive/Rectangle;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 860
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->buttonR:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 748
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_7
.end method

.method private loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
    .registers 24
    .param p1, "cube"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .param p2, "pint1"    # I
    .param p3, "pint2"    # I

    .prologue
    .line 1246
    sget-boolean v2, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v2, :cond_21

    .line 1247
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(I)V

    .line 1248
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buillianxian:Ljava/util/ArrayList;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1249
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buillianxian:Ljava/util/ArrayList;

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1251
    :cond_21
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v18

    .line 1252
    .local v18, "x":F
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v19

    .line 1253
    .local v19, "y":F
    new-instance v7, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->moveTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v7, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1254
    .local v7, "movebutton":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x4

    invoke-virtual {v7, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 1255
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v7}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1257
    new-instance v1, Lcom/kestrel/BBVP/GamePlay$7;

    invoke-virtual {v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    invoke-virtual {v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    invoke-virtual {v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v5

    invoke-virtual {v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v6

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/kestrel/BBVP/GamePlay$7;-><init>(Lcom/kestrel/BBVP/GamePlay;FFFFLorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 1337
    .local v1, "rec":Lorg/anddev/andengine/entity/primitive/Rectangle;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v1}, Lorg/anddev/andengine/entity/scene/Scene;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 1339
    sub-int v2, p3, p2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1a7

    .line 1340
    const-string v2, "heng1"

    invoke-virtual {v7, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 1341
    new-instance v8, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    add-float/2addr v3, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v2

    const/high16 v4, 0x41900000    # 18.0f

    add-float/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->lianxianTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v8, v3, v2, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1342
    .local v8, "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 1343
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v8}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1344
    new-instance v6, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->slashTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1345
    .local v6, "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "wood"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_152

    .line 1346
    const v2, 0x3f0f5c29    # 0.56f

    const v3, 0x3e851eb8    # 0.26f

    const v4, 0x3cf5c28f    # 0.03f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1356
    :cond_dd
    :goto_dd
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1357
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 1358
    new-instance v2, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$8;

    move-object/from16 v5, p0

    move/from16 v9, p2

    move/from16 v10, p3

    move-object v11, v1

    invoke-direct/range {v4 .. v11}, Lcom/kestrel/BBVP/GamePlay$8;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v5, 0x0

    .line 1449
    new-instance v9, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v10, 0x3ecccccd    # 0.4f

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct/range {v9 .. v14}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v9, v3, v5

    const/4 v5, 0x1

    .line 1450
    new-instance v9, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const v10, 0x3f333333    # 0.7f

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v11

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v12

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v13

    add-float/2addr v12, v13

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v13

    sub-float/2addr v12, v13

    const/high16 v13, 0x40400000    # 3.0f

    sub-float/2addr v12, v13

    invoke-direct {v9, v10, v11, v12}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    aput-object v9, v3, v5

    invoke-direct {v2, v4, v3}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1358
    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1453
    new-instance v9, Lcom/kestrel/BBVP/GamePlay$9;

    move-object/from16 v10, p0

    move-object v11, v7

    move/from16 v12, v18

    move-object v13, v1

    move-object v14, v8

    move/from16 v15, p2

    move/from16 v16, p3

    move-object/from16 v17, v6

    invoke-direct/range {v9 .. v17}, Lcom/kestrel/BBVP/GamePlay$9;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1485
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1937
    .end local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_14a
    :goto_14a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 1938
    return-void

    .line 1347
    .restart local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    .restart local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_152
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "whiteware"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_170

    .line 1348
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1349
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_dd

    .line 1350
    :cond_170
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "metal"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_185

    .line 1351
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_dd

    .line 1352
    :cond_185
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "gold"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_dd

    .line 1353
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1354
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_dd

    .line 1486
    .end local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_1a7
    sub-int v2, p2, p3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2e1

    .line 1487
    const-string v2, "heng2"

    invoke-virtual {v7, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 1488
    new-instance v8, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    add-float/2addr v3, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v2

    const/high16 v4, 0x41900000    # 18.0f

    add-float/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->lianxianTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v8, v3, v2, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1489
    .restart local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 1490
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v8}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1491
    new-instance v6, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    const/high16 v3, 0x42dc0000    # 110.0f

    add-float/2addr v2, v3

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->slashTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1492
    .restart local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "wood"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28c

    .line 1493
    const v2, 0x3f0f5c29    # 0.56f

    const v3, 0x3e851eb8    # 0.26f

    const v4, 0x3cf5c28f    # 0.03f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1503
    :cond_220
    :goto_220
    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1504
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setFlippedHorizontal(Z)V

    .line 1505
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 1506
    new-instance v2, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$10;

    move-object/from16 v5, p0

    move/from16 v9, p2

    move/from16 v10, p3

    move-object v11, v1

    invoke-direct/range {v4 .. v11}, Lcom/kestrel/BBVP/GamePlay$10;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v5, 0x0

    .line 1597
    new-instance v9, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v10, 0x3ecccccd    # 0.4f

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct/range {v9 .. v14}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v9, v3, v5

    const/4 v5, 0x1

    .line 1598
    new-instance v9, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const v10, 0x3f333333    # 0.7f

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v11

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v12

    const/high16 v13, 0x40400000    # 3.0f

    add-float/2addr v12, v13

    invoke-direct {v9, v10, v11, v12}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    aput-object v9, v3, v5

    invoke-direct {v2, v4, v3}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1506
    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1601
    new-instance v9, Lcom/kestrel/BBVP/GamePlay$11;

    move-object/from16 v10, p0

    move-object v11, v7

    move/from16 v12, v18

    move-object v13, v1

    move-object v14, v8

    move/from16 v15, p2

    move/from16 v16, p3

    move-object/from16 v17, v6

    invoke-direct/range {v9 .. v17}, Lcom/kestrel/BBVP/GamePlay$11;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1633
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_14a

    .line 1494
    :cond_28c
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "whiteware"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2aa

    .line 1495
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1496
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_220

    .line 1497
    :cond_2aa
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "metal"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2bf

    .line 1498
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_220

    .line 1499
    :cond_2bf
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "gold"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_220

    .line 1500
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1501
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_220

    .line 1634
    .end local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_2e1
    sub-int v2, p3, p2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_446

    .line 1635
    const-string v2, "shu1"

    invoke-virtual {v7, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 1636
    new-instance v8, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    add-float/2addr v2, v3

    const/high16 v3, 0x41880000    # 17.0f

    sub-float v3, v2, v3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v2

    const/high16 v4, 0x41900000    # 18.0f

    add-float/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->lianxianTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v8, v3, v2, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1637
    .restart local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v8, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotationCenter(FF)V

    .line 1638
    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v8, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotation(F)V

    .line 1639
    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 1640
    new-instance v6, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    const/high16 v3, 0x42d00000    # 104.0f

    sub-float/2addr v2, v3

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->slashTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1641
    .restart local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "wood"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f1

    .line 1642
    const v2, 0x3f0f5c29    # 0.56f

    const v3, 0x3e851eb8    # 0.26f

    const v4, 0x3cf5c28f    # 0.03f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1652
    :cond_36f
    :goto_36f
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1653
    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v6, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotationCenter(FF)V

    .line 1654
    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotation(F)V

    .line 1655
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 1656
    new-instance v2, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$12;

    move-object/from16 v5, p0

    move/from16 v9, p2

    move/from16 v10, p3

    move-object v11, v1

    invoke-direct/range {v4 .. v11}, Lcom/kestrel/BBVP/GamePlay$12;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v5, 0x0

    .line 1747
    new-instance v9, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v10, 0x3ecccccd    # 0.4f

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct/range {v9 .. v14}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v9, v3, v5

    const/4 v5, 0x1

    .line 1748
    new-instance v9, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const v10, 0x3f333333    # 0.7f

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v11

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v12

    const/high16 v13, 0x42e20000    # 113.0f

    add-float/2addr v12, v13

    invoke-direct {v9, v10, v11, v12}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    aput-object v9, v3, v5

    invoke-direct {v2, v4, v3}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1656
    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1751
    new-instance v9, Lcom/kestrel/BBVP/GamePlay$13;

    move-object/from16 v10, p0

    move-object v11, v7

    move/from16 v12, v19

    move-object v13, v1

    move-object v14, v8

    move/from16 v15, p2

    move/from16 v16, p3

    move-object/from16 v17, v6

    invoke-direct/range {v9 .. v17}, Lcom/kestrel/BBVP/GamePlay$13;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1783
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1784
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v8}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_14a

    .line 1643
    :cond_3f1
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "whiteware"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40f

    .line 1644
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1645
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_36f

    .line 1646
    :cond_40f
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "metal"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_424

    .line 1647
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_36f

    .line 1648
    :cond_424
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "gold"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36f

    .line 1649
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1650
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_36f

    .line 1785
    .end local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    .end local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_446
    sub-int v2, p2, p3

    const/4 v3, 0x6

    if-ne v2, v3, :cond_14a

    .line 1786
    const-string v2, "shu2"

    invoke-virtual {v7, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 1787
    new-instance v8, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    add-float/2addr v2, v3

    const/high16 v3, 0x41880000    # 17.0f

    sub-float v3, v2, v3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v2

    const/high16 v4, 0x41800000    # 16.0f

    add-float/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->lianxianTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v8, v3, v2, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1788
    .restart local v8    # "kuang1":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v8, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotationCenter(FF)V

    .line 1789
    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v8, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotation(F)V

    .line 1790
    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setZIndex(I)V

    .line 1791
    new-instance v6, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    const/high16 v3, 0x42d00000    # 104.0f

    sub-float/2addr v2, v3

    invoke-virtual {v8}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x42e20000    # 113.0f

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->slashTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v4

    invoke-direct {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 1792
    .restart local v6    # "slash":Lorg/anddev/andengine/entity/sprite/Sprite;
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "wood"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_556

    .line 1793
    const v2, 0x3f0f5c29    # 0.56f

    const v3, 0x3e851eb8    # 0.26f

    const v4, 0x3cf5c28f    # 0.03f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1803
    :cond_4d4
    :goto_4d4
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1804
    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v6, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotationCenter(FF)V

    .line 1805
    const/high16 v2, -0x3d4c0000    # -90.0f

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setRotation(F)V

    .line 1806
    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleX(F)V

    .line 1807
    new-instance v2, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$14;

    move-object/from16 v5, p0

    move/from16 v9, p2

    move/from16 v10, p3

    move-object v11, v1

    invoke-direct/range {v4 .. v11}, Lcom/kestrel/BBVP/GamePlay$14;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v5, 0x0

    .line 1898
    new-instance v9, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v10, 0x3ecccccd    # 0.4f

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct/range {v9 .. v14}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v9, v3, v5

    const/4 v5, 0x1

    .line 1899
    new-instance v9, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const v10, 0x3f333333    # 0.7f

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v11

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v12

    const/high16 v13, 0x42dc0000    # 110.0f

    sub-float/2addr v12, v13

    invoke-direct {v9, v10, v11, v12}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    aput-object v9, v3, v5

    invoke-direct {v2, v4, v3}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1807
    invoke-virtual {v6, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1902
    new-instance v9, Lcom/kestrel/BBVP/GamePlay$15;

    move-object/from16 v10, p0

    move-object v11, v7

    move/from16 v12, v19

    move-object v13, v1

    move-object v14, v8

    move/from16 v15, p2

    move/from16 v16, p3

    move-object/from16 v17, v6

    invoke-direct/range {v9 .. v17}, Lcom/kestrel/BBVP/GamePlay$15;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1934
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1935
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v8}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    goto/16 :goto_14a

    .line 1794
    :cond_556
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "whiteware"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_574

    .line 1795
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1796
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_4d4

    .line 1797
    :cond_574
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "metal"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_589

    .line 1798
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_4d4

    .line 1799
    :cond_589
    sget-object v2, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    const-string v3, "gold"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d4

    .line 1800
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v8, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    .line 1801
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f547ae1    # 0.83f

    const v4, 0x3ea8f5c3    # 0.33f

    invoke-virtual {v6, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFF)V

    goto/16 :goto_4d4
.end method

.method private loadupdate(I)V
    .registers 13
    .param p1, "pint"    # I

    .prologue
    const/4 v1, 0x2

    const/16 v5, 0x13

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1076
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v9

    .line 1077
    .local v9, "a":I
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v10

    .line 1078
    .local v10, "b":I
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v0, :cond_1a

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(I)V

    .line 1079
    :cond_1a
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setRotation(F)V

    .line 1081
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    .line 1083
    if-nez v9, :cond_65

    .line 1084
    if-nez v10, :cond_59

    .line 1085
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 1089
    :goto_40
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    new-array v1, v5, [J

    fill-array-data v1, :array_98

    const/16 v3, 0x12

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$5;

    invoke-direct {v5, p0, p1}, Lcom/kestrel/BBVP/GamePlay$5;-><init>(Lcom/kestrel/BBVP/GamePlay;I)V

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1242
    :goto_58
    return-void

    .line 1087
    :cond_59
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    goto :goto_40

    .line 1163
    :cond_65
    if-nez v10, :cond_8b

    .line 1164
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 1168
    :goto_72
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    new-array v4, v5, [J

    fill-array-data v4, :array_e8

    const/16 v6, 0x25

    new-instance v8, Lcom/kestrel/BBVP/GamePlay$6;

    invoke-direct {v8, p0, p1}, Lcom/kestrel/BBVP/GamePlay$6;-><init>(Lcom/kestrel/BBVP/GamePlay;I)V

    move v7, v2

    invoke-virtual/range {v3 .. v8}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    goto :goto_58

    .line 1166
    :cond_8b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    goto :goto_72

    .line 1089
    nop

    :array_98
    .array-data 8
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
    .end array-data

    .line 1168
    :array_e8
    .array-data 8
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
    .end array-data
.end method

.method private perfect(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 23
    .param p1, "glass"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .param p2, "num"    # I

    .prologue
    .line 2123
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 2124
    sget v2, Lcom/kestrel/BBVP/PublicData;->score:I

    const v3, 0x3b9ac9ff

    if-lt v2, v3, :cond_2c1

    .line 2125
    const v2, 0x3b9ac9ff

    sput v2, Lcom/kestrel/BBVP/PublicData;->score:I

    .line 2129
    :goto_12
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    if-le v2, v3, :cond_1c

    .line 2130
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    sput v2, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    .line 2132
    :cond_1c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    sget v3, Lcom/kestrel/BBVP/PublicData;->score:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/text/ChangeableText;->setText(Ljava/lang/String;)V

    .line 2133
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    const/high16 v3, 0x44480000    # 800.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->scoretext:Lorg/anddev/andengine/entity/text/ChangeableText;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->getWidth()F

    move-result v4

    sub-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    const/high16 v4, -0x3fc00000    # -3.0f

    invoke-virtual {v2, v3, v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->setPosition(FF)V

    .line 2134
    new-instance v12, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->perfectTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v4

    invoke-direct {v12, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 2135
    .local v12, "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v12, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 2136
    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v12}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v12, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScaleCenter(FF)V

    .line 2137
    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v12, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setScale(F)V

    .line 2138
    const-wide/16 v2, 0x32

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$19;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v5, v0, v1, v12}, Lcom/kestrel/BBVP/GamePlay$19;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v12, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(JZLorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2154
    const/4 v2, 0x2

    invoke-virtual {v12, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 2155
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v12}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2157
    new-instance v11, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    const-string v5, "PERFECT"

    invoke-direct {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2158
    .local v11, "hittext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v11, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2159
    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2160
    const/4 v2, 0x2

    invoke-virtual {v11, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2161
    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v11, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2162
    new-instance v13, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v14, Lcom/kestrel/BBVP/GamePlay$20;

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v14, v0, v1, v11}, Lcom/kestrel/BBVP/GamePlay$20;-><init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x2

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 2180
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2181
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const v5, 0x3f19999a    # 0.6f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2182
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2183
    new-instance v3, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFF)V

    .line 2180
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/16 v16, 0x1

    .line 2185
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x2

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2186
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3f000000    # 0.5f

    const v4, 0x3f19999a    # 0.6f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2187
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 2185
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v13, v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2162
    invoke-virtual {v11, v13}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2190
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v11}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2192
    sget v2, Lcom/kestrel/BBVP/PublicData;->combo:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2a8

    .line 2193
    new-instance v10, Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "COMBO "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v6, Lcom/kestrel/BBVP/PublicData;->combo:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;-><init>(FFLorg/anddev/andengine/opengl/font/Font;Ljava/lang/String;)V

    .line 2194
    .local v10, "combotext":Lorg/anddev/andengine/entity/text/Text;
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v10, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/text/Text;->setColor(FFFF)V

    .line 2195
    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getX()F

    move-result v2

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {v11}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    sub-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setPosition(FF)V

    .line 2196
    const/4 v2, 0x2

    invoke-virtual {v10, v2}, Lorg/anddev/andengine/entity/text/Text;->setZIndex(I)V

    .line 2197
    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v10, v2, v3}, Lorg/anddev/andengine/entity/text/Text;->setScaleCenter(FF)V

    .line 2198
    new-instance v13, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v14, Lcom/kestrel/BBVP/GamePlay$21;

    move-object/from16 v0, p0

    invoke-direct {v14, v0, v10}, Lcom/kestrel/BBVP/GamePlay$21;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V

    const/4 v2, 0x3

    new-array v15, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 2215
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2216
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3e800000    # 0.25f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const v7, 0x3e99999a    # 0.3f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2217
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2218
    new-instance v3, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    sub-float/2addr v6, v7

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2215
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/4 v2, 0x1

    .line 2220
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v15, v2

    const/16 v16, 0x2

    .line 2221
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v2, 0x3

    new-array v0, v2, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 2222
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v3, 0x3e800000    # 0.25f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v6, 0x3e99999a    # 0.3f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v2, v18, v19

    const/4 v2, 0x1

    .line 2223
    new-instance v3, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    aput-object v3, v18, v2

    const/4 v2, 0x2

    .line 2224
    new-instance v3, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    sub-float/2addr v5, v6

    invoke-virtual {v10}, Lorg/anddev/andengine/entity/text/Text;->getY()F

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    sub-float/2addr v6, v7

    invoke-direct {v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 2221
    aput-object v3, v18, v2

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v13, v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2198
    invoke-virtual {v10, v13}, Lorg/anddev/andengine/entity/text/Text;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 2227
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v2, v10}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2230
    .end local v10    # "combotext":Lorg/anddev/andengine/entity/text/Text;
    :cond_2a8
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->perfectblood:I

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    if-gt v2, v3, :cond_2cc

    .line 2231
    sget v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->perfectblood:I

    add-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 2235
    :goto_2ba
    sget v2, Lcom/kestrel/BBVP/PublicData;->perfect:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/kestrel/BBVP/PublicData;->perfect:I

    .line 2238
    return-void

    .line 2127
    .end local v11    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    .end local v12    # "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2c1
    sget v2, Lcom/kestrel/BBVP/PublicData;->score:I

    sget v3, Lcom/kestrel/BBVP/PublicData;->combo:I

    mul-int/lit8 v3, v3, 0x32

    add-int/2addr v2, v3

    sput v2, Lcom/kestrel/BBVP/PublicData;->score:I

    goto/16 :goto_12

    .line 2233
    .restart local v11    # "hittext":Lorg/anddev/andengine/entity/text/Text;
    .restart local v12    # "perfect":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_2cc
    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay;->hpmax:I

    sput v2, Lcom/kestrel/BBVP/PublicData;->hp:I

    goto :goto_2ba
.end method

.method private randomlianxian()V
    .registers 7

    .prologue
    const/16 v5, 0x17

    .line 1051
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 1052
    .local v0, "arrow":I
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->random:Ljava/util/Random;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 1053
    .local v1, "lianxian1":I
    if-nez v0, :cond_6f

    add-int/lit8 v2, v1, 0x1

    if-gt v2, v5, :cond_6f

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6f

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6f

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 1054
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1055
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1056
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    add-int/lit8 v3, v1, 0x1

    invoke-direct {p0, v2, v1, v3}, Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    .line 1072
    :goto_6e
    return-void

    .line 1057
    :cond_6f
    const/4 v2, 0x1

    if-ne v0, v2, :cond_ca

    add-int/lit8 v2, v1, -0x1

    if-ltz v2, :cond_ca

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ca

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ca

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_ca

    .line 1058
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1059
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1060
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    add-int/lit8 v3, v1, -0x1

    invoke-direct {p0, v2, v1, v3}, Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    goto :goto_6e

    .line 1061
    :cond_ca
    const/4 v2, 0x2

    if-ne v0, v2, :cond_126

    add-int/lit8 v2, v1, 0x6

    if-gt v2, v5, :cond_126

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_126

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_126

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    add-int/lit8 v4, v1, 0x6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_126

    .line 1062
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1063
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1064
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    add-int/lit8 v3, v1, 0x6

    invoke-direct {p0, v2, v1, v3}, Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    goto/16 :goto_6e

    .line 1065
    :cond_126
    const/4 v2, 0x3

    if-ne v0, v2, :cond_182

    add-int/lit8 v2, v1, -0x6

    if-ltz v2, :cond_182

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_182

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, -0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_182

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    add-int/lit8 v4, v1, -0x6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/entity/shape/IShape;

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->collidesWith(Lorg/anddev/andengine/entity/shape/IShape;)Z

    move-result v2

    if-eqz v2, :cond_182

    .line 1066
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1067
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->contectnum:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, -0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1068
    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->buttonlist:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    add-int/lit8 v3, v1, -0x6

    invoke-direct {p0, v2, v1, v3}, Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    goto/16 :goto_6e

    .line 1070
    :cond_182
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->randomlianxian()V

    goto/16 :goto_6e
.end method


# virtual methods
.method protected createMenuScene()V
    .registers 5

    .prologue
    .line 2564
    new-instance v0, Lcom/kestrel/BBVP/GamePlay$30;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->continueTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v1}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getWidth()I

    move-result v1

    rsub-int v1, v1, 0x190

    add-int/lit8 v1, v1, -0x1e

    int-to-float v1, v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->continueTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    rsub-int v2, v2, 0xf0

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->continueTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/kestrel/BBVP/GamePlay$30;-><init>(Lcom/kestrel/BBVP/GamePlay;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->continuebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 2582
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->continuebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2583
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->continuebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 2585
    new-instance v0, Lcom/kestrel/BBVP/GamePlay$31;

    const/high16 v1, 0x43d70000    # 430.0f

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->exitTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/texture/region/TextureRegion;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    rsub-int v2, v2, 0xf0

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->exitTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/kestrel/BBVP/GamePlay$31;-><init>(Lcom/kestrel/BBVP/GamePlay;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->exit:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 2694
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->exit:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 2695
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->exit:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->registerTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)V

    .line 2696
    return-void
.end method

.method protected getLayoutID()I
    .registers 2

    .prologue
    .line 208
    const v0, 0x7f030002

    return v0
.end method

.method protected getRenderSurfaceViewID()I
    .registers 2

    .prologue
    .line 213
    const v0, 0x7f06000b

    return v0
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 7
    .param p1, "pvideoView"    # Landroid/media/MediaPlayer;

    .prologue
    const/4 v4, 0x0

    .line 721
    sget-boolean v3, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v3, :cond_6e

    .line 722
    iget-boolean v3, p0, Lcom/kestrel/BBVP/GamePlay;->normalfinish:Z

    if-nez v3, :cond_66

    .line 723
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

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/mv.km"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 724
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 725
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->goback()V

    .line 734
    .end local v0    # "f":Ljava/io/File;
    :goto_3b
    sget-boolean v3, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v3, :cond_65

    .line 735
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "\u6ed1\u52a8"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 736
    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buillianxian:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_72

    .line 739
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "\u65f6\u95f4\u70b9"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 740
    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay;->buillianxiantime:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_82

    .line 744
    :cond_65
    return-void

    .line 727
    :cond_66
    sput-boolean v4, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 728
    iput-boolean v4, p0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    .line 729
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->gameover()V

    goto :goto_3b

    .line 732
    :cond_6e
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->goback()V

    goto :goto_3b

    .line 736
    :cond_72
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 737
    .local v1, "i":I
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v1}, Ljava/io/PrintStream;->println(I)V

    goto :goto_4c

    .line 740
    .end local v1    # "i":I
    :cond_82
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 741
    .local v2, "p":I
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(I)V

    goto :goto_5f
.end method

.method public onCreateEngine(Lorg/anddev/andengine/engine/options/EngineOptions;)Lorg/anddev/andengine/engine/Engine;
    .registers 4
    .param p1, "pEngineOptions"    # Lorg/anddev/andengine/engine/options/EngineOptions;

    .prologue
    .line 256
    new-instance v0, Lorg/anddev/andengine/engine/FixedStepEngine;

    const/16 v1, 0x14

    invoke-direct {v0, p1, v1}, Lorg/anddev/andengine/engine/FixedStepEngine;-><init>(Lorg/anddev/andengine/engine/options/EngineOptions;I)V

    return-object v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 7
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v3, 0x0

    const/4 v0, 0x1

    .line 2914
    const/4 v1, 0x4

    if-ne p1, v1, :cond_26

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_26

    .line 2915
    iget-boolean v1, p0, Lcom/kestrel/BBVP/GamePlay;->canshowmenu:Z

    if-eqz v1, :cond_25

    .line 2916
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->hasChildScene()Z

    move-result v1

    if-nez v1, :cond_25

    .line 2920
    iput-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->paus:Z

    .line 2921
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->pause()V

    .line 2922
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1, v2, v3, v0, v0}, Lorg/anddev/andengine/entity/scene/Scene;->setChildScene(Lorg/anddev/andengine/entity/scene/Scene;ZZZ)V

    .line 2940
    :cond_25
    :goto_25
    return v0

    .line 2926
    :cond_26
    const/4 v1, 0x3

    if-eq p1, v1, :cond_25

    .line 2928
    const/16 v1, 0x54

    if-eq p1, v1, :cond_25

    .line 2930
    const/16 v1, 0x52

    if-ne p1, v1, :cond_4c

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_4c

    .line 2931
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->hasChildScene()Z

    move-result v1

    if-nez v1, :cond_25

    .line 2935
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->pause()V

    .line 2936
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1, v2, v3, v0, v0}, Lorg/anddev/andengine/entity/scene/Scene;->setChildScene(Lorg/anddev/andengine/entity/scene/Scene;ZZZ)V

    goto :goto_25

    .line 2940
    :cond_4c
    invoke-super {p0, p1, p2}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_25
.end method

.method public onLoadComplete()V
    .registers 5

    .prologue
    .line 218
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v2, 0x3c23d70a    # 0.01f

    new-instance v3, Lcom/kestrel/BBVP/GamePlay$1;

    invoke-direct {v3, p0}, Lcom/kestrel/BBVP/GamePlay$1;-><init>(Lcom/kestrel/BBVP/GamePlay;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 229
    return-void
.end method

.method public onLoadEngine()Lorg/anddev/andengine/engine/Engine;
    .registers 9

    .prologue
    const/high16 v7, 0x44480000    # 800.0f

    const/high16 v5, 0x43f00000    # 480.0f

    const/4 v3, 0x0

    const/4 v6, 0x1

    .line 236
    new-instance v2, Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v3, v3, v7, v5}, Lorg/anddev/andengine/engine/camera/Camera;-><init>(FFFF)V

    iput-object v2, p0, Lcom/kestrel/BBVP/GamePlay;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    .line 238
    new-instance v1, Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lorg/anddev/andengine/engine/options/EngineOptions;

    sget-object v3, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    new-instance v4, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;

    invoke-direct {v4, v7, v5}, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;-><init>(FF)V

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v6, v3, v4, v5}, Lorg/anddev/andengine/engine/options/EngineOptions;-><init>(ZLorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;Lorg/anddev/andengine/engine/camera/Camera;)V

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsMusic(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsSound(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/anddev/andengine/engine/Engine;-><init>(Lorg/anddev/andengine/engine/options/EngineOptions;)V

    .line 241
    .local v1, "engine":Lorg/anddev/andengine/engine/Engine;
    :try_start_28
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 242
    new-instance v2, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;

    invoke-direct {v2}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;-><init>()V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->setTouchController(Lorg/anddev/andengine/input/touch/controller/ITouchController;)V

    .line 243
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupportedDistinct(Landroid/content/Context;)Z

    .line 252
    :goto_39
    return-object v1

    .line 247
    :cond_3a
    const-string v2, "Sorry your device does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_44
    .catch Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException; {:try_start_28 .. :try_end_44} :catch_45

    goto :goto_39

    .line 249
    :catch_45
    move-exception v0

    .line 250
    .local v0, "e":Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;
    const-string v2, "Sorry your Android Version does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    invoke-static {p0, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_39
.end method

.method public onLoadResources()V
    .registers 26

    .prologue
    .line 261
    const-string v2, "gfx/"

    invoke-static {v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 262
    const-string v2, "mfx/"

    invoke-static {v2}, Lorg/anddev/andengine/audio/music/MusicFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 263
    const-string v2, "mfx/"

    invoke-static {v2}, Lorg/anddev/andengine/audio/sound/SoundFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 265
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x400

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 266
    new-instance v3, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "gfx/button_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".png"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 267
    .local v3, "onbutton":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x800

    const/16 v8, 0x400

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 268
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/4 v7, 0x5

    invoke-static/range {v2 .. v7}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->buttonTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 270
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x800

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mlightflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 271
    new-instance v5, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "gfx/broken_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".png"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-direct {v5, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 272
    .local v5, "onmiss":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mlightflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x800

    const/16 v8, 0x800

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 273
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay;->mlightflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xa

    const/4 v9, 0x1

    invoke-static/range {v4 .. v9}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->missTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 275
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x800

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mperfect:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 276
    new-instance v7, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v2, "gfx/perfect.png"

    move-object/from16 v0, p0

    invoke-direct {v7, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 277
    .local v7, "onperfect":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mperfect:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x800

    const/16 v8, 0x800

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 278
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay;->mperfect:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v11, 0x5

    invoke-static/range {v6 .. v11}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->perfectTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 280
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x400

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbad:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 281
    new-instance v9, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v2, "gfx/bad.png"

    move-object/from16 v0, p0

    invoke-direct {v9, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 282
    .local v9, "onbed":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbad:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x800

    const/16 v8, 0x400

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 283
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mbad:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x6

    const/4 v13, 0x5

    invoke-static/range {v8 .. v13}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->badTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 285
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x800

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mgood:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 286
    new-instance v11, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v2, "gfx/good.png"

    move-object/from16 v0, p0

    invoke-direct {v11, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 287
    .local v11, "ongood":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mgood:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x400

    const/16 v8, 0x400

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 288
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/kestrel/BBVP/GamePlay;->mgood:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x5

    const/4 v15, 0x5

    invoke-static/range {v10 .. v15}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->goodTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 290
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x800

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mgreat:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 291
    new-instance v13, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v2, "gfx/great.png"

    move-object/from16 v0, p0

    invoke-direct {v13, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 292
    .local v13, "ongreat":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mgreat:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x400

    const/16 v8, 0x400

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 293
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/kestrel/BBVP/GamePlay;->mgreat:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x6

    const/16 v17, 0x5

    invoke-static/range {v12 .. v17}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->greatTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 295
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x800

    sget-object v8, Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;->RGBA_4444:Lorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;

    sget-object v10, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8, v10}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/bitmap/BitmapTexture$BitmapTextureFormat;Lorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mlianxian:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 296
    new-instance v15, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v2, "gfx/lianxian0.png"

    move-object/from16 v0, p0

    invoke-direct {v15, v0, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 297
    .local v15, "onlianxian0":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    new-instance v24, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;

    const-string v2, "gfx/lianxian1.png"

    move-object/from16 v0, v24

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v2}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/AssetBitmapTextureAtlasSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 298
    .local v24, "onlianxian1":Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mlianxian:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x800

    const/16 v8, 0x800

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 299
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/kestrel/BBVP/GamePlay;->mlianxian:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x5

    const/16 v19, 0x2

    invoke-static/range {v14 .. v19}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->lianxian0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 300
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/kestrel/BBVP/GamePlay;->mlianxian:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    move-object/from16 v16, v0

    const/16 v18, 0x0

    const/16 v19, 0xee

    const/16 v20, 0x5

    const/16 v21, 0x4

    move-object/from16 v17, v24

    invoke-static/range {v16 .. v21}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createTiledFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;IIII)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->lianxian1TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    .line 302
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x800

    const/16 v6, 0x800

    sget-object v8, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 303
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "banner.png"

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->bannerTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 304
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "banner0.png"

    const/4 v6, 0x0

    const/16 v8, 0x1a

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->banner0TextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 305
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "blood.png"

    const/16 v6, 0x2f

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->bloodTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 306
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "point.png"

    const/16 v6, 0x43

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->pointTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 307
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "continue.png"

    const/16 v6, 0x49

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->continueTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 308
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "exit.png"

    const/16 v6, 0xe6

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->exitTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 309
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "lianxian.png"

    const/16 v6, 0x183

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->lianxianTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 310
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v4, "slash.png"

    const/16 v6, 0x25e

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->slashTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 311
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "move_"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ".png"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x2c4

    const/16 v8, 0x34

    move-object/from16 v0, p0

    invoke-static {v2, v0, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->moveTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 314
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x200

    const/16 v6, 0x200

    sget-object v8, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 315
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x200

    const/16 v8, 0x200

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 316
    new-instance v16, Lorg/anddev/andengine/opengl/font/Font;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/kestrel/BBVP/GamePlay;->mFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    move-object/from16 v17, v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v4, 0x1

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v18

    const/high16 v19, 0x41a00000    # 20.0f

    const/16 v20, 0x1

    const/16 v21, -0x1

    invoke-direct/range {v16 .. v21}, Lorg/anddev/andengine/opengl/font/Font;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZI)V

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/kestrel/BBVP/GamePlay;->mstrokeFont:Lorg/anddev/andengine/opengl/font/Font;

    .line 318
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x200

    const/16 v6, 0x200

    sget-object v8, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mcomboFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 319
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mcomboFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x200

    const/16 v8, 0x200

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 320
    new-instance v16, Lorg/anddev/andengine/opengl/font/StrokeFont;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/kestrel/BBVP/GamePlay;->mcomboFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    move-object/from16 v17, v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v4, 0x1

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v18

    const/high16 v19, 0x41f00000    # 30.0f

    const/16 v20, 0x1

    const/16 v21, -0x1

    const/high16 v22, 0x3fc00000    # 1.5f

    const/high16 v23, -0x1000000

    invoke-direct/range {v16 .. v23}, Lorg/anddev/andengine/opengl/font/StrokeFont;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZIFI)V

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/kestrel/BBVP/GamePlay;->comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    .line 322
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x200

    const/16 v6, 0x200

    sget-object v8, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mhitFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 323
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mhitFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x200

    const/16 v8, 0x200

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 324
    new-instance v16, Lorg/anddev/andengine/opengl/font/StrokeFont;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/kestrel/BBVP/GamePlay;->mhitFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    move-object/from16 v17, v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v4, 0x1

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v18

    const/high16 v19, 0x42200000    # 40.0f

    const/16 v20, 0x1

    const/16 v21, -0x1

    const/high16 v22, 0x40000000    # 2.0f

    const/high16 v23, -0x1000000

    invoke-direct/range {v16 .. v23}, Lorg/anddev/andengine/opengl/font/StrokeFont;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZIFI)V

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    .line 326
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v4, 0x200

    const/16 v6, 0x200

    sget-object v8, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mautoFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 327
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mautoFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    new-instance v4, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;

    const/16 v6, 0x200

    const/16 v8, 0x200

    invoke-direct {v4, v6, v8}, Lcom/kestrel/BBVP/TransparentBitmapTextureAtlasSource;-><init>(II)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v4, v6, v8}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromSource(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Lorg/anddev/andengine/opengl/texture/atlas/bitmap/source/IBitmapTextureAtlasSource;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 328
    new-instance v16, Lorg/anddev/andengine/opengl/font/StrokeFont;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/kestrel/BBVP/GamePlay;->mautoFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    move-object/from16 v17, v0

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v4, 0x1

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v18

    const/high16 v19, 0x43480000    # 200.0f

    const/16 v20, 0x1

    const/16 v21, -0x1

    const/high16 v22, 0x40000000    # 2.0f

    const/high16 v23, -0x1000000

    invoke-direct/range {v16 .. v23}, Lorg/anddev/andengine/opengl/font/StrokeFont;-><init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZIFI)V

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/kestrel/BBVP/GamePlay;->autoFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    .line 330
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v2}, Lorg/anddev/andengine/engine/Engine;->getTextureManager()Lorg/anddev/andengine/opengl/texture/TextureManager;

    move-result-object v2

    const/16 v4, 0xc

    new-array v4, v4, [Lorg/anddev/andengine/opengl/texture/ITexture;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mbar:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x2

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x3

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mlightflash:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x4

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mperfect:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x5

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mbad:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x6

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mgood:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/4 v6, 0x7

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mgreat:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/16 v6, 0x8

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mcomboFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/16 v6, 0x9

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mhitFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/16 v6, 0xa

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mlianxian:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    const/16 v6, 0xb

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mautoFont:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v8, v4, v6

    invoke-virtual {v2, v4}, Lorg/anddev/andengine/opengl/texture/TextureManager;->loadTextures([Lorg/anddev/andengine/opengl/texture/ITexture;)V

    .line 331
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v2}, Lorg/anddev/andengine/engine/Engine;->getFontManager()Lorg/anddev/andengine/opengl/font/FontManager;

    move-result-object v2

    const/4 v4, 0x4

    new-array v4, v4, [Lorg/anddev/andengine/opengl/font/Font;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->mstrokeFont:Lorg/anddev/andengine/opengl/font/Font;

    aput-object v8, v4, v6

    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->comboFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    aput-object v8, v4, v6

    const/4 v6, 0x2

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->hitFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    aput-object v8, v4, v6

    const/4 v6, 0x3

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay;->autoFont:Lorg/anddev/andengine/opengl/font/StrokeFont;

    aput-object v8, v4, v6

    invoke-virtual {v2, v4}, Lorg/anddev/andengine/opengl/font/FontManager;->loadFonts([Lorg/anddev/andengine/opengl/font/Font;)V

    .line 332
    return-void
.end method

.method public onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
    .registers 15

    .prologue
    const/4 v13, 0x0

    const v1, 0x3e4ccccd    # 0.2f

    const/4 v12, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 336
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v4, Lorg/anddev/andengine/entity/util/FPSLogger;

    invoke-direct {v4}, Lorg/anddev/andengine/entity/util/FPSLogger;-><init>()V

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/engine/Engine;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 337
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mstrokeFont:Lorg/anddev/andengine/opengl/font/Font;

    const-string v4, "1234567890"

    invoke-virtual {v4}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/opengl/font/Font;->prepareLetters([C)V

    .line 341
    new-instance v0, Lorg/anddev/andengine/entity/scene/Scene;

    invoke-direct {v0}, Lorg/anddev/andengine/entity/scene/Scene;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 342
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v4, Lorg/anddev/andengine/entity/scene/background/ColorBackground;

    invoke-direct {v4, v3, v3, v3, v3}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;-><init>(FFFF)V

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/scene/Scene;->setBackground(Lorg/anddev/andengine/entity/scene/background/IBackground;)V

    .line 343
    new-instance v0, Lorg/anddev/andengine/entity/scene/menu/MenuScene;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v0, v4}, Lorg/anddev/andengine/entity/scene/menu/MenuScene;-><init>(Lorg/anddev/andengine/engine/camera/Camera;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 344
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v4, Lorg/anddev/andengine/entity/scene/background/ColorBackground;

    invoke-direct {v4, v3, v3, v3, v2}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;-><init>(FFFF)V

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/scene/Scene;->setBackground(Lorg/anddev/andengine/entity/scene/background/IBackground;)V

    .line 345
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GamePlay;->createMenuScene()V

    .line 346
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->setOnAreaTouchTraversalFrontToBack()V

    .line 347
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v0, v12}, Lorg/anddev/andengine/entity/scene/Scene;->setTouchAreaBindingEnabled(Z)V

    .line 352
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->loadcube()V

    .line 353
    invoke-direct {p0}, Lcom/kestrel/BBVP/GamePlay;->loadbar()V

    .line 354
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->timecheck:Z

    if-eqz v0, :cond_a9

    .line 355
    const v0, 0x3a83126f    # 0.001f

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->timecheck:F

    .line 359
    :goto_5d
    new-instance v8, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-array v9, v12, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    .line 360
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v0, 0x2

    new-array v11, v0, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    .line 361
    new-instance v0, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    move v4, v2

    move v5, v3

    move v6, v2

    move v7, v3

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v0, v11, v13

    .line 362
    new-instance v0, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 360
    aput-object v0, v11, v12

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 359
    aput-object v10, v9, v13

    invoke-direct {v8, v9}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 365
    .local v8, "bannermodifier":Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay;->timecheck:F

    new-instance v3, Lcom/kestrel/BBVP/GamePlay$2;

    invoke-direct {v3, p0, v8}, Lcom/kestrel/BBVP/GamePlay$2;-><init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;)V

    invoke-direct {v1, v2, v12, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FZLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 713
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->update2:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 714
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->update3:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 715
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->update4:Lorg/anddev/andengine/entity/Entity;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 716
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v0

    .line 357
    .end local v8    # "bannermodifier":Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;
    :cond_a9
    const v0, 0x3c23d70a    # 0.01f

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay;->timecheck:F

    goto :goto_5d
.end method

.method public onPauseGame()V
    .registers 2

    .prologue
    .line 2551
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    .line 2552
    :cond_15
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->paus:Z

    .line 2553
    return-void
.end method

.method public onResumeGame()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 2557
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->isintent:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay;->paus:Z

    if-eqz v0, :cond_16

    .line 2558
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    .line 2559
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lorg/anddev/andengine/entity/scene/Scene;->setChildScene(Lorg/anddev/andengine/entity/scene/Scene;ZZZ)V

    .line 2561
    :cond_16
    return-void
.end method

.method protected onSetContentView()V
    .registers 10

    .prologue
    const/16 v1, 0x8

    .line 189
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay;->setContentView(I)V

    .line 190
    const v0, 0x7f06000a

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/VideoView;

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    .line 191
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/KGS/BBVP/mv"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/mv.km"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 192
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v0, p0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 193
    new-instance v8, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/KGS/BBVP/mv"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".btm"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 195
    .local v8, "xml":Ljava/io/File;
    :try_start_7c
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v8}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 196
    .local v7, "inStream":Ljava/io/FileInputStream;
    invoke-static {v7}, Lcom/kestrel/BBVP/SaxBMPService;->readXML(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->buttoncontacts:Ljava/util/List;
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_87} :catch_b5

    .line 199
    .end local v7    # "inStream":Ljava/io/FileInputStream;
    :goto_87
    const v0, 0x7f06000b

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    iput-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    .line 200
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setZOrderOnTop(Z)V

    .line 201
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    const/16 v5, 0x10

    const/4 v6, 0x0

    move v2, v1

    move v3, v1

    move v4, v1

    invoke-virtual/range {v0 .. v6}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setEGLConfigChooser(IIIIII)V

    .line 202
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v1, -0x3

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 203
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay;->mRenderSurfaceView:Lorg/anddev/andengine/opengl/view/RenderSurfaceView;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setRenderer(Lorg/anddev/andengine/engine/Engine;)V

    .line 204
    return-void

    .line 197
    :catch_b5
    move-exception v0

    goto :goto_87
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass1 (com.kestrel.BBVP.GamePlay$1)
.class Lcom/kestrel/BBVP/GamePlay$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->onLoadComplete()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$1;->this$0:Lcom/kestrel/BBVP/GamePlay;

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 3
    .param p1, "pTimerHandler"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 222
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$1;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/anddev/andengine/engine/Engine;->unregisterUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 223
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$1;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$1(Lcom/kestrel/BBVP/GamePlay;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 224
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$1;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 226
    :cond_1a
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass10 (com.kestrel.BBVP.GamePlay$10)
.class Lcom/kestrel/BBVP/GamePlay$10;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$10;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1506
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$10;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 16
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
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    const/4 v12, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    .line 1523
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v12}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1524
    iget-object v8, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v9, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v0, Lcom/kestrel/BBVP/GamePlay$10$2;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v5, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$pint1:I

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$pint2:I

    iget-object v7, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/kestrel/BBVP/GamePlay$10$2;-><init>(Lcom/kestrel/BBVP/GamePlay$10;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v1, 0x1

    new-array v7, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v10, 0x0

    .line 1593
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v2, 0x3ecccccd    # 0.4f

    move v3, v11

    move v4, v12

    move v5, v11

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v1, v7, v10

    invoke-direct {v9, v0, v7}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1524
    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1595
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$10;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 8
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
    .line 1509
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1510
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-eqz v0, :cond_1e

    .line 1511
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v2, 0x3f666666    # 0.9f

    new-instance v3, Lcom/kestrel/BBVP/GamePlay$10$1;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$10;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-direct {v3, p0, v4}, Lcom/kestrel/BBVP/GamePlay$10$1;-><init>(Lcom/kestrel/BBVP/GamePlay$10;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1520
    :cond_1e
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass10.AnonymousClass1 (com.kestrel.BBVP.GamePlay$10$1)
.class Lcom/kestrel/BBVP/GamePlay$10$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$10;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$10;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$10;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$10$1;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$10$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1511
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 8
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1514
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1515
    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const v2, 0x3e4ccccd    # 0.2f

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$10$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$10$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    const/high16 v5, 0x42dc0000    # 110.0f

    sub-float/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    .line 1514
    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1517
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass10.AnonymousClass2 (com.kestrel.BBVP.GamePlay$10$2)
.class Lcom/kestrel/BBVP/GamePlay$10$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$10;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$10;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$10;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1524
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$10$2;)Lcom/kestrel/BBVP/GamePlay$10;
    .registers 2

    .prologue
    .line 1524
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$10$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 16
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
    .line 1530
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    new-instance v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1531
    .local v0, "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x41300000    # 11.0f

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1532
    const/16 v1, 0xa

    new-array v1, v1, [J

    fill-array-data v1, :array_128

    const/4 v2, 0x0

    const/16 v3, 0x9

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$10$2$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$pint1:I

    iget v7, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$pint2:I

    invoke-direct {v5, p0, v6, v7, v0}, Lcom/kestrel/BBVP/GamePlay$10$2$1;-><init>(Lcom/kestrel/BBVP/GamePlay$10$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1549
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v11, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v12, 0x0

    .line 1550
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v1, v11, v12

    const/4 v1, 0x1

    .line 1551
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 1549
    aput-object v2, v11, v1

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1548
    invoke-virtual {v0, v10}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1554
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1555
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1556
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_109

    .line 1557
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1566
    :cond_b7
    :goto_b7
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1567
    sget v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 1568
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1569
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v7

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$10$2$2;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v6, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/kestrel/BBVP/GamePlay$10$2$2;-><init>(Lcom/kestrel/BBVP/GamePlay$10$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v7, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1588
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1589
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1590
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    const/high16 v3, 0x42dc0000    # 110.0f

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1591
    return-void

    .line 1559
    :cond_109
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1560
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v1, :cond_b7

    .line 1561
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 1562
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 1563
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2;->this$1:Lcom/kestrel/BBVP/GamePlay$10;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$29(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_b7

    .line 1532
    nop

    :array_128
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$10$2;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 1527
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass10.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.GamePlay$10$2$1)
.class Lcom/kestrel/BBVP/GamePlay$10$2$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$10$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$10$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1532
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$10$2$1;)Lcom/kestrel/BBVP/GamePlay$10$2;
    .registers 2

    .prologue
    .line 1532
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1535
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10$2;->access$2(Lcom/kestrel/BBVP/GamePlay$10$2;)Lcom/kestrel/BBVP/GamePlay$10;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->val$pint1:I

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->val$pint2:I

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$10$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1546
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass10.AnonymousClass2.AnonymousClass1.RunnableC00811 (com.kestrel.BBVP.GamePlay$10$2$1$1)
.class Lcom/kestrel/BBVP/GamePlay$10$2$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$10$2$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/kestrel/BBVP/GamePlay$10$2$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$10$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$10$2$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1535
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1538
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$10$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$10$2$1;)Lcom/kestrel/BBVP/GamePlay$10$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10$2;->access$2(Lcom/kestrel/BBVP/GamePlay$10$2;)Lcom/kestrel/BBVP/GamePlay$10;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$pint1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1539
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$10$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$10$2$1;)Lcom/kestrel/BBVP/GamePlay$10$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10$2;->access$2(Lcom/kestrel/BBVP/GamePlay$10$2;)Lcom/kestrel/BBVP/GamePlay$10;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$pint2:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1540
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_45

    .line 1541
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1542
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1544
    :cond_45
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass10.AnonymousClass2.RunnableC00822 (com.kestrel.BBVP.GamePlay$10$2$2)
.class Lcom/kestrel/BBVP/GamePlay$10$2$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$10$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$10$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1572
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1573
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1574
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1576
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1577
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1578
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1580
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_2b

    .line 1581
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1582
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1584
    :cond_2b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1585
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$10$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10$2;->access$2(Lcom/kestrel/BBVP/GamePlay$10$2;)Lcom/kestrel/BBVP/GamePlay$10;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$10;->access$2(Lcom/kestrel/BBVP/GamePlay$10;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$10$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1586
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass11 (com.kestrel.BBVP.GamePlay$11)
.class Lcom/kestrel/BBVP/GamePlay$11;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/IUpdateHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$x:F


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 9

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$11;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$x:F

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$pint1:I

    iput p7, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$pint2:I

    iput-object p8, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$11;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1601
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onUpdate(F)V
    .registers 8
    .param p1, "arg0"    # F

    .prologue
    const/high16 v2, 0x42dc0000    # 110.0f

    .line 1607
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$x:F

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_57

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 1608
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1609
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$x:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1610
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$pint1:I

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$pint2:I

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/kestrel/BBVP/GamePlay;->access$32(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V

    .line 1611
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1612
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$11$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$11;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$11$1;-><init>(Lcom/kestrel/BBVP/GamePlay$11;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1630
    :cond_57
    return-void
.end method

.method public reset()V
    .registers 1

    .prologue
    .line 1604
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass11.AnonymousClass1 (com.kestrel.BBVP.GamePlay$11$1)
.class Lcom/kestrel/BBVP/GamePlay$11$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$11;->onUpdate(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$11;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$11;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->this$1:Lcom/kestrel/BBVP/GamePlay$11;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1612
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1616
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1617
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1618
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1620
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1621
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1622
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1624
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1625
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->this$1:Lcom/kestrel/BBVP/GamePlay$11;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$11;->access$0(Lcom/kestrel/BBVP/GamePlay$11;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$11$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1627
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass12 (com.kestrel.BBVP.GamePlay$12)
.class Lcom/kestrel/BBVP/GamePlay$12;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$12;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1656
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$12;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 15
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
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    const/high16 v11, 0x3f800000    # 1.0f

    .line 1673
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1674
    iget-object v8, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v9, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v0, Lcom/kestrel/BBVP/GamePlay$12$2;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v5, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$pint1:I

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$pint2:I

    iget-object v7, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/kestrel/BBVP/GamePlay$12$2;-><init>(Lcom/kestrel/BBVP/GamePlay$12;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v1, 0x1

    new-array v7, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v10, 0x0

    .line 1743
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v2, 0x3ecccccd    # 0.4f

    const/4 v4, 0x0

    move v3, v11

    move v5, v11

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v1, v7, v10

    invoke-direct {v9, v0, v7}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1674
    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1745
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$12;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 8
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
    .line 1659
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1660
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-eqz v0, :cond_1e

    .line 1661
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v2, 0x3f666666    # 0.9f

    new-instance v3, Lcom/kestrel/BBVP/GamePlay$12$1;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$12;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-direct {v3, p0, v4}, Lcom/kestrel/BBVP/GamePlay$12$1;-><init>(Lcom/kestrel/BBVP/GamePlay$12;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1670
    :cond_1e
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass12.AnonymousClass1 (com.kestrel.BBVP.GamePlay$12$1)
.class Lcom/kestrel/BBVP/GamePlay$12$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$12;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$12;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$12;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$12$1;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$12$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1661
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 8
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1664
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1665
    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const v2, 0x3e4ccccd    # 0.2f

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$12$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$12$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    const/high16 v5, 0x42dc0000    # 110.0f

    add-float/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 1664
    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1667
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass12.AnonymousClass2 (com.kestrel.BBVP.GamePlay$12$2)
.class Lcom/kestrel/BBVP/GamePlay$12$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$12;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$12;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$12;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1674
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$12$2;)Lcom/kestrel/BBVP/GamePlay$12;
    .registers 2

    .prologue
    .line 1674
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$12$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 16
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
    .line 1680
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    new-instance v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1681
    .local v0, "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x41300000    # 11.0f

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1682
    const/16 v1, 0xa

    new-array v1, v1, [J

    fill-array-data v1, :array_122

    const/4 v2, 0x0

    const/16 v3, 0x9

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$12$2$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$pint1:I

    iget v7, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$pint2:I

    invoke-direct {v5, p0, v6, v7, v0}, Lcom/kestrel/BBVP/GamePlay$12$2$1;-><init>(Lcom/kestrel/BBVP/GamePlay$12$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1699
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v11, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v12, 0x0

    .line 1700
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v1, v11, v12

    const/4 v1, 0x1

    .line 1701
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 1699
    aput-object v2, v11, v1

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1698
    invoke-virtual {v0, v10}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1704
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1705
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1706
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_104

    .line 1707
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1716
    :cond_b7
    :goto_b7
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1717
    sget v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 1718
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1719
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v7

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$12$2$2;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v6, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/kestrel/BBVP/GamePlay$12$2$2;-><init>(Lcom/kestrel/BBVP/GamePlay$12$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v7, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1738
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1739
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1740
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    const/high16 v3, 0x42d00000    # 104.0f

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1741
    return-void

    .line 1709
    :cond_104
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1710
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v1, :cond_b7

    .line 1711
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 1712
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 1713
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2;->this$1:Lcom/kestrel/BBVP/GamePlay$12;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$29(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_b7

    .line 1682
    :array_122
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$12$2;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 1677
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass12.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.GamePlay$12$2$1)
.class Lcom/kestrel/BBVP/GamePlay$12$2$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$12$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$12$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1682
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$12$2$1;)Lcom/kestrel/BBVP/GamePlay$12$2;
    .registers 2

    .prologue
    .line 1682
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1685
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12$2;->access$2(Lcom/kestrel/BBVP/GamePlay$12$2;)Lcom/kestrel/BBVP/GamePlay$12;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->val$pint1:I

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->val$pint2:I

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$12$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1696
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass12.AnonymousClass2.AnonymousClass1.RunnableC00831 (com.kestrel.BBVP.GamePlay$12$2$1$1)
.class Lcom/kestrel/BBVP/GamePlay$12$2$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$12$2$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/kestrel/BBVP/GamePlay$12$2$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$12$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$12$2$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1685
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1688
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$12$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$12$2$1;)Lcom/kestrel/BBVP/GamePlay$12$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12$2;->access$2(Lcom/kestrel/BBVP/GamePlay$12$2;)Lcom/kestrel/BBVP/GamePlay$12;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$pint1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1689
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$12$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$12$2$1;)Lcom/kestrel/BBVP/GamePlay$12$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12$2;->access$2(Lcom/kestrel/BBVP/GamePlay$12$2;)Lcom/kestrel/BBVP/GamePlay$12;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$pint2:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1690
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_45

    .line 1691
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1692
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1694
    :cond_45
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass12.AnonymousClass2.RunnableC00842 (com.kestrel.BBVP.GamePlay$12$2$2)
.class Lcom/kestrel/BBVP/GamePlay$12$2$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$12$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$12$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1719
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1722
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1723
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1724
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1726
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1727
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1728
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1730
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_2b

    .line 1731
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1732
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1734
    :cond_2b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1735
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$12$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12$2;->access$2(Lcom/kestrel/BBVP/GamePlay$12$2;)Lcom/kestrel/BBVP/GamePlay$12;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$12;->access$2(Lcom/kestrel/BBVP/GamePlay$12;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$12$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1736
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass13 (com.kestrel.BBVP.GamePlay$13)
.class Lcom/kestrel/BBVP/GamePlay$13;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/IUpdateHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$y:F


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 9

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$13;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$y:F

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$pint1:I

    iput p7, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$pint2:I

    iput-object p8, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1751
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$13;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1751
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onUpdate(F)V
    .registers 8
    .param p1, "arg0"    # F

    .prologue
    const/high16 v3, 0x42dc0000    # 110.0f

    .line 1757
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$y:F

    add-float/2addr v1, v3

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_57

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 1758
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1759
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$y:F

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1760
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$pint1:I

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$pint2:I

    const/4 v5, 0x2

    invoke-static/range {v0 .. v5}, Lcom/kestrel/BBVP/GamePlay;->access$32(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V

    .line 1761
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1762
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$13$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$13;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$13$1;-><init>(Lcom/kestrel/BBVP/GamePlay$13;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1780
    :cond_57
    return-void
.end method

.method public reset()V
    .registers 1

    .prologue
    .line 1754
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass13.AnonymousClass1 (com.kestrel.BBVP.GamePlay$13$1)
.class Lcom/kestrel/BBVP/GamePlay$13$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$13;->onUpdate(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$13;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$13;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->this$1:Lcom/kestrel/BBVP/GamePlay$13;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1762
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1765
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1766
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1767
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1769
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1770
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1771
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1774
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1775
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->this$1:Lcom/kestrel/BBVP/GamePlay$13;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$13;->access$0(Lcom/kestrel/BBVP/GamePlay$13;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$13$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1777
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass14 (com.kestrel.BBVP.GamePlay$14)
.class Lcom/kestrel/BBVP/GamePlay$14;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$14;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1807
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1807
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$14;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 15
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
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    const/high16 v11, 0x3f800000    # 1.0f

    .line 1824
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1825
    iget-object v8, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v9, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v0, Lcom/kestrel/BBVP/GamePlay$14$2;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v5, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$pint1:I

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$pint2:I

    iget-object v7, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/kestrel/BBVP/GamePlay$14$2;-><init>(Lcom/kestrel/BBVP/GamePlay$14;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v1, 0x1

    new-array v7, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v10, 0x0

    .line 1894
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v2, 0x3ecccccd    # 0.4f

    const/4 v4, 0x0

    move v3, v11

    move v5, v11

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v1, v7, v10

    invoke-direct {v9, v0, v7}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1825
    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1896
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$14;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 8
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
    .line 1810
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1811
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-eqz v0, :cond_1e

    .line 1812
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v2, 0x3f666666    # 0.9f

    new-instance v3, Lcom/kestrel/BBVP/GamePlay$14$1;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$14;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-direct {v3, p0, v4}, Lcom/kestrel/BBVP/GamePlay$14$1;-><init>(Lcom/kestrel/BBVP/GamePlay$14;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1821
    :cond_1e
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass14.AnonymousClass1 (com.kestrel.BBVP.GamePlay$14$1)
.class Lcom/kestrel/BBVP/GamePlay$14$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$14;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$14;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$14;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$14$1;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$14$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1812
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 8
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1815
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1816
    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveYModifier;

    const v2, 0x3e4ccccd    # 0.2f

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$14$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$14$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v4

    const/high16 v5, 0x42dc0000    # 110.0f

    sub-float/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveYModifier;-><init>(FFF)V

    .line 1815
    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1818
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass14.AnonymousClass2 (com.kestrel.BBVP.GamePlay$14$2)
.class Lcom/kestrel/BBVP/GamePlay$14$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$14;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$14;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$14;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1825
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$14$2;)Lcom/kestrel/BBVP/GamePlay$14;
    .registers 2

    .prologue
    .line 1825
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$14$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 16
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
    .line 1831
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    new-instance v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1832
    .local v0, "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x41300000    # 11.0f

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1833
    const/16 v1, 0xa

    new-array v1, v1, [J

    fill-array-data v1, :array_122

    const/4 v2, 0x0

    const/16 v3, 0x9

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$14$2$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$pint1:I

    iget v7, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$pint2:I

    invoke-direct {v5, p0, v6, v7, v0}, Lcom/kestrel/BBVP/GamePlay$14$2$1;-><init>(Lcom/kestrel/BBVP/GamePlay$14$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1850
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v11, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v12, 0x0

    .line 1851
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v1, v11, v12

    const/4 v1, 0x1

    .line 1852
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 1850
    aput-object v2, v11, v1

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1849
    invoke-virtual {v0, v10}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1855
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1856
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1857
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_104

    .line 1858
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1867
    :cond_b7
    :goto_b7
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1868
    sget v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 1869
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1870
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v7

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$14$2$2;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v6, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/kestrel/BBVP/GamePlay$14$2$2;-><init>(Lcom/kestrel/BBVP/GamePlay$14$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v7, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1889
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1890
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1891
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    const/high16 v3, 0x42d00000    # 104.0f

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x42e20000    # 113.0f

    add-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1892
    return-void

    .line 1860
    :cond_104
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1861
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v1, :cond_b7

    .line 1862
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 1863
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 1864
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2;->this$1:Lcom/kestrel/BBVP/GamePlay$14;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$29(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_b7

    .line 1833
    :array_122
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$14$2;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 1828
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass14.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.GamePlay$14$2$1)
.class Lcom/kestrel/BBVP/GamePlay$14$2$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$14$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$14$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1833
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$14$2$1;)Lcom/kestrel/BBVP/GamePlay$14$2;
    .registers 2

    .prologue
    .line 1833
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1836
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14$2;->access$2(Lcom/kestrel/BBVP/GamePlay$14$2;)Lcom/kestrel/BBVP/GamePlay$14;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->val$pint1:I

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->val$pint2:I

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$14$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1847
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass14.AnonymousClass2.AnonymousClass1.RunnableC00851 (com.kestrel.BBVP.GamePlay$14$2$1$1)
.class Lcom/kestrel/BBVP/GamePlay$14$2$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$14$2$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/kestrel/BBVP/GamePlay$14$2$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$14$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$14$2$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1836
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1839
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$14$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$14$2$1;)Lcom/kestrel/BBVP/GamePlay$14$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14$2;->access$2(Lcom/kestrel/BBVP/GamePlay$14$2;)Lcom/kestrel/BBVP/GamePlay$14;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$pint1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1840
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$14$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$14$2$1;)Lcom/kestrel/BBVP/GamePlay$14$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14$2;->access$2(Lcom/kestrel/BBVP/GamePlay$14$2;)Lcom/kestrel/BBVP/GamePlay$14;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$pint2:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1841
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_45

    .line 1842
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1843
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1845
    :cond_45
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass14.AnonymousClass2.RunnableC00862 (com.kestrel.BBVP.GamePlay$14$2$2)
.class Lcom/kestrel/BBVP/GamePlay$14$2$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$14$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$14$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1870
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1873
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1874
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1875
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1877
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1878
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1879
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1881
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_2b

    .line 1882
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1883
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1885
    :cond_2b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1886
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$14$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14$2;->access$2(Lcom/kestrel/BBVP/GamePlay$14$2;)Lcom/kestrel/BBVP/GamePlay$14;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$14;->access$2(Lcom/kestrel/BBVP/GamePlay$14;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$14$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1887
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass15 (com.kestrel.BBVP.GamePlay$15)
.class Lcom/kestrel/BBVP/GamePlay$15;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/IUpdateHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$y:F


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 9

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$15;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$y:F

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$pint1:I

    iput p7, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$pint2:I

    iput-object p8, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1902
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$15;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1902
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onUpdate(F)V
    .registers 8
    .param p1, "arg0"    # F

    .prologue
    const/high16 v3, 0x42dc0000    # 110.0f

    .line 1908
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$y:F

    sub-float/2addr v1, v3

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_57

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 1909
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1910
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$y:F

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1911
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$pint1:I

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$pint2:I

    const/4 v5, 0x3

    invoke-static/range {v0 .. v5}, Lcom/kestrel/BBVP/GamePlay;->access$32(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V

    .line 1912
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1913
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$15$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$15;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$15$1;-><init>(Lcom/kestrel/BBVP/GamePlay$15;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1931
    :cond_57
    return-void
.end method

.method public reset()V
    .registers 1

    .prologue
    .line 1905
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass15.AnonymousClass1 (com.kestrel.BBVP.GamePlay$15$1)
.class Lcom/kestrel/BBVP/GamePlay$15$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$15;->onUpdate(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$15;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$15;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->this$1:Lcom/kestrel/BBVP/GamePlay$15;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1913
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1916
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1917
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1918
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1920
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1921
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1922
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1925
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1926
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->this$1:Lcom/kestrel/BBVP/GamePlay$15;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$15;->access$0(Lcom/kestrel/BBVP/GamePlay$15;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$15$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1928
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass16 (com.kestrel.BBVP.GamePlay$16)
.class Lcom/kestrel/BBVP/GamePlay$16;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->lianxianperfect(Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$16;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$glass:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1972
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$16;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1972
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 11
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    .line 1975
    new-instance v6, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$33(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v0

    invoke-direct {v6, v1, v1, v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1976
    .local v6, "lianxian1":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$glass:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$glass:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$glass:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$glass:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v2

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v6}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-virtual {v6, v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1977
    const-wide/16 v0, 0x32

    new-instance v2, Lcom/kestrel/BBVP/GamePlay$16$1;

    invoke-direct {v2, p0, v6}, Lcom/kestrel/BBVP/GamePlay$16$1;-><init>(Lcom/kestrel/BBVP/GamePlay$16;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v6, v0, v1, v4, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate(JZLorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1991
    const/4 v0, 0x2

    invoke-virtual {v6, v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1992
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    invoke-virtual {v0, v6}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1993
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 1994
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x7

    new-array v1, v1, [J

    fill-array-data v1, :array_76

    const/4 v2, 0x3

    const/16 v3, 0x9

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$16$2;

    iget-object v7, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v8, p0, Lcom/kestrel/BBVP/GamePlay$16;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v5, p0, v7, v8}, Lcom/kestrel/BBVP/GamePlay$16$2;-><init>(Lcom/kestrel/BBVP/GamePlay$16;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2012
    return-void

    .line 1994
    :array_76
    .array-data 8
        0x32
        0x32
        0x32
        0x32
        0x32
        0x32
        0x32
    .end array-data
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass16.AnonymousClass1 (com.kestrel.BBVP.GamePlay$16$1)
.class Lcom/kestrel/BBVP/GamePlay$16$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$16;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$16;

.field private final synthetic val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$16;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$16$1;->this$1:Lcom/kestrel/BBVP/GamePlay$16;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$16$1;->val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1977
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1980
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$1;->this$1:Lcom/kestrel/BBVP/GamePlay$16;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$16;->access$0(Lcom/kestrel/BBVP/GamePlay$16;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$16$1$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$16$1;->val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$16$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$16$1;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1989
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass16.AnonymousClass1.RunnableC00871 (com.kestrel.BBVP.GamePlay$16$1$1)
.class Lcom/kestrel/BBVP/GamePlay$16$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$16$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$16$1;

.field private final synthetic val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$16$1;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$16$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$16$1;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$16$1$1;->val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1980
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1983
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$1$1;->val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_f

    .line 1984
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$1$1;->val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1985
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$1$1;->val$lianxian1:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1987
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass16.AnonymousClass2 (com.kestrel.BBVP.GamePlay$16$2)
.class Lcom/kestrel/BBVP/GamePlay$16$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$16;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$16;

.field private final synthetic val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$16;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$16$2;->this$1:Lcom/kestrel/BBVP/GamePlay$16;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$16$2;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$16$2;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1994
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1997
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2;->this$1:Lcom/kestrel/BBVP/GamePlay$16;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$16;->access$0(Lcom/kestrel/BBVP/GamePlay$16;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$16$2$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$16$2;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$16$2;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$16$2$1;-><init>(Lcom/kestrel/BBVP/GamePlay$16$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2010
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass16.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.GamePlay$16$2$1)
.class Lcom/kestrel/BBVP/GamePlay$16$2$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$16$2;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$16$2;

.field private final synthetic val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$16$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$16$2;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1997
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 2000
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 2001
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 2002
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$kuang:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2004
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_1d

    .line 2005
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 2006
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$16$2$1;->val$lianxian0:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2008
    :cond_1d
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass17 (com.kestrel.BBVP.GamePlay$17)
.class Lcom/kestrel/BBVP/GamePlay$17;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->lianxianperfect(Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;

.field private final synthetic val$num1:I

.field private final synthetic val$num2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;IILorg/anddev/andengine/entity/text/Text;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$num1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$num2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2043
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$17;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2049
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$num1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$num1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2050
    :cond_2d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$num2:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$num2:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2051
    :cond_5a
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$17$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$17;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$17$1;-><init>(Lcom/kestrel/BBVP/GamePlay$17;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2060
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$17;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2046
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass17.AnonymousClass1 (com.kestrel.BBVP.GamePlay$17$1)
.class Lcom/kestrel/BBVP/GamePlay$17$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$17;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$17;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$17;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$17$1;->this$1:Lcom/kestrel/BBVP/GamePlay$17;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$17$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2051
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2054
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2055
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2056
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$17$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2058
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass18 (com.kestrel.BBVP.GamePlay$18)
.class Lcom/kestrel/BBVP/GamePlay$18;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->lianxianperfect(Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$18;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$18;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2080
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$18;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2086
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$18;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$18$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$18;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$18$1;-><init>(Lcom/kestrel/BBVP/GamePlay$18;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2095
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$18;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2083
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass18.AnonymousClass1 (com.kestrel.BBVP.GamePlay$18$1)
.class Lcom/kestrel/BBVP/GamePlay$18$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$18;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$18;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$18;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$18$1;->this$1:Lcom/kestrel/BBVP/GamePlay$18;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$18$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2086
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2089
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$18$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2090
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$18$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2091
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$18$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2093
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass19 (com.kestrel.BBVP.GamePlay$19)
.class Lcom/kestrel/BBVP/GamePlay$19;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->perfect(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$19;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$19;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$19;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 2141
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$19;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$19$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$19;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$19;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$19$1;-><init>(Lcom/kestrel/BBVP/GamePlay$19;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2151
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass19.AnonymousClass1 (com.kestrel.BBVP.GamePlay$19$1)
.class Lcom/kestrel/BBVP/GamePlay$19$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$19;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$19;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$19;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->this$1:Lcom/kestrel/BBVP/GamePlay$19;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2144
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setUserData(Ljava/lang/Object;)V

    .line 2145
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_15

    .line 2146
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 2147
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$19$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2149
    :cond_15
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2 (com.kestrel.BBVP.GamePlay$2)
.class Lcom/kestrel/BBVP/GamePlay$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final BPM:F

.field beat:I

.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field timecontrel:F

.field private final synthetic val$bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

.field final xiaojie:F


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;)V
    .registers 5

    .prologue
    const/high16 v1, 0x42700000    # 60.0f

    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$2;->val$bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 366
    sget v0, Lcom/kestrel/BBVP/PublicData;->beat:F

    div-float v0, v1, v0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$2;->timecontrel:F

    .line 367
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    .line 368
    sget v0, Lcom/kestrel/BBVP/PublicData;->beat:F

    div-float v0, v1, v0

    const v1, 0x3b03126f    # 0.002f

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$2;->BPM:F

    .line 369
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay$2;->BPM:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 365
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 23
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 372
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$3(Lcom/kestrel/BBVP/GamePlay;)I

    move-result v2

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x2

    if-gt v1, v2, :cond_2c5

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2c5

    .line 374
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    const-string v2, "warning"

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 375
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v13, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x2

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 376
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 377
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v2, 0x3e4ccccd    # 0.2f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget v3, v3, v4

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v5

    const/4 v6, 0x0

    aget-object v5, v5, v6

    const/4 v6, 0x1

    aget v5, v5, v6

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v7}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v7

    const/4 v8, 0x0

    aget-object v7, v7, v8

    const/4 v8, 0x2

    aget v7, v7, v8

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 378
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 376
    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/16 v16, 0x1

    .line 380
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 381
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v2, 0x3e4ccccd    # 0.2f

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v4

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget v4, v4, v5

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v6}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v6

    const/4 v7, 0x0

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget v6, v6, v7

    const/4 v7, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v8}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v8

    const/16 v20, 0x0

    aget-object v8, v8, v20

    const/16 v20, 0x2

    aget v8, v8, v20

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 382
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 380
    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    invoke-direct {v13, v14}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 375
    invoke-virtual {v12, v13}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 385
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    const-string v2, "warning"

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 386
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v13, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x2

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 387
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 388
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v2, 0x3e4ccccd    # 0.2f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v3

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget v3, v3, v4

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v5

    const/4 v6, 0x1

    aget-object v5, v5, v6

    const/4 v6, 0x1

    aget v5, v5, v6

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v7}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v7

    const/4 v8, 0x1

    aget-object v7, v7, v8

    const/4 v8, 0x2

    aget v7, v7, v8

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 389
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 387
    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/16 v16, 0x1

    .line 391
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 392
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v2, 0x3e4ccccd    # 0.2f

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v4

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget v4, v4, v5

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v6}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v6

    const/4 v7, 0x1

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget v6, v6, v7

    const/4 v7, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v8}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v8

    const/16 v20, 0x1

    aget-object v8, v8, v20

    const/16 v20, 0x2

    aget v8, v8, v20

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 393
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 391
    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    invoke-direct {v13, v14}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 386
    invoke-virtual {v12, v13}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 396
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    const-string v2, "warning"

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setUserData(Ljava/lang/Object;)V

    .line 397
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v13, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;

    new-instance v14, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    const/4 v1, 0x2

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 398
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 399
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v2, 0x3e4ccccd    # 0.2f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v3

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget v3, v3, v4

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v5

    const/4 v6, 0x2

    aget-object v5, v5, v6

    const/4 v6, 0x1

    aget v5, v5, v6

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v7}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v7

    const/4 v8, 0x2

    aget-object v7, v7, v8

    const/4 v8, 0x2

    aget v7, v7, v8

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 400
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 398
    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    const/16 v16, 0x1

    .line 402
    new-instance v17, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v0, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 403
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const v2, 0x3e4ccccd    # 0.2f

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v4

    const/4 v5, 0x2

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget v4, v4, v5

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v6}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v6

    const/4 v7, 0x2

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget v6, v6, v7

    const/4 v7, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v8}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v8

    const/16 v20, 0x2

    aget-object v8, v8, v20

    const/16 v20, 0x2

    aget v8, v8, v20

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v18, v19

    const/4 v1, 0x1

    .line 404
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const v3, 0x3e4ccccd    # 0.2f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 402
    aput-object v2, v18, v1

    invoke-direct/range {v17 .. v18}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v17, v15, v16

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    invoke-direct {v13, v14}, Lorg/anddev/andengine/entity/modifier/LoopEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 397
    invoke-virtual {v12, v13}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 408
    :cond_2c5
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2c6
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v10, v1, :cond_5af

    .line 423
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_571

    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->ttb:I

    if-gt v1, v2, :cond_571

    .line 425
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->timecheck:Z

    if-nez v1, :cond_315

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v2

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getdelay()I

    move-result v1

    sget v3, Lcom/kestrel/BBVP/PublicData;->delay:I

    add-int/2addr v1, v3

    if-ge v2, v1, :cond_337

    :cond_315
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->timecheck:Z

    if-eqz v1, :cond_95c

    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->timecontrel:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->BPM:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_95c

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->start:I

    add-int/lit16 v2, v2, -0x384

    if-lt v1, v2, :cond_95c

    .line 426
    :cond_337
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->timecheck:Z

    if-eqz v1, :cond_34c

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(I)V

    .line 428
    :cond_34c
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->val$bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->unregisterEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)Z

    .line 429
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->val$bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;->reset()V

    .line 430
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->val$bannermodifier:Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 431
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3eb

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter1()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3eb

    .line 432
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getid0()I

    move-result v1

    if-nez v1, :cond_6bc

    .line 433
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-nez v1, :cond_6a6

    .line 434
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter1()I

    move-result v1

    const/16 v2, 0x63

    if-eq v1, v2, :cond_69d

    .line 435
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter1()I

    move-result v1

    invoke-static {v2, v1}, Lcom/kestrel/BBVP/GamePlay;->access$8(Lcom/kestrel/BBVP/GamePlay;I)V

    .line 489
    :cond_3eb
    :goto_3eb
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_466

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter2()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_466

    .line 490
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 491
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter2()I

    move-result v11

    .line 492
    .local v11, "point":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getid1()I

    move-result v1

    if-nez v1, :cond_80c

    .line 493
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$2$2;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v11}, Lcom/kestrel/BBVP/GamePlay$2$2;-><init>(Lcom/kestrel/BBVP/GamePlay$2;I)V

    invoke-direct {v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 559
    .end local v11    # "point":I
    :cond_466
    :goto_466
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_4e4

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter3()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_4e4

    .line 560
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 561
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter3()I

    move-result v11

    .line 562
    .restart local v11    # "point":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getid2()I

    move-result v1

    if-nez v1, :cond_87a

    .line 563
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$2$4;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v11}, Lcom/kestrel/BBVP/GamePlay$2$4;-><init>(Lcom/kestrel/BBVP/GamePlay$2;I)V

    invoke-direct {v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 629
    .end local v11    # "point":I
    :cond_4e4
    :goto_4e4
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_562

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter4()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_562

    .line 630
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 631
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter4()I

    move-result v11

    .line 632
    .restart local v11    # "point":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getid3()I

    move-result v1

    if-nez v1, :cond_8eb

    .line 633
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v3, v4

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$2$6;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v11}, Lcom/kestrel/BBVP/GamePlay$2$6;-><init>(Lcom/kestrel/BBVP/GamePlay$2;I)V

    invoke-direct {v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 699
    .end local v11    # "point":I
    :cond_562
    :goto_562
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->timecontrel:F

    .line 700
    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    .line 706
    :cond_571
    :goto_571
    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->ttb:I

    if-ge v1, v2, :cond_594

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getdelay()I

    move-result v1

    const v2, 0xc34ff

    if-lt v1, v2, :cond_5ae

    :cond_594
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$21(Lcom/kestrel/BBVP/GamePlay;)Z

    move-result v1

    if-eqz v1, :cond_5ae

    .line 707
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 708
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$23(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 710
    :cond_5ae
    return-void

    .line 409
    :cond_5af
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$3(Lcom/kestrel/BBVP/GamePlay;)I

    move-result v2

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    if-gt v10, v1, :cond_62f

    .line 410
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$3(Lcom/kestrel/BBVP/GamePlay;)I

    move-result v2

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x2

    if-le v1, v2, :cond_619

    .line 411
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearEntityModifiers()V

    .line 412
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v2

    aget-object v2, v2, v10

    const/4 v3, 0x0

    aget v2, v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v3

    aget-object v3, v3, v10

    const/4 v4, 0x1

    aget v3, v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v4

    aget-object v4, v4, v10

    const/4 v5, 0x2

    aget v4, v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFFF)V

    .line 414
    :cond_619
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 408
    :goto_62b
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2c6

    .line 416
    :cond_62f
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$3(Lcom/kestrel/BBVP/GamePlay;)I

    move-result v2

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x2

    if-le v1, v2, :cond_68a

    .line 417
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearEntityModifiers()V

    .line 418
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v2

    aget-object v2, v2, v10

    const/4 v3, 0x0

    aget v2, v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v3

    aget-object v3, v3, v10

    const/4 v4, 0x1

    aget v3, v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$5(Lcom/kestrel/BBVP/GamePlay;)[[F

    move-result-object v4

    aget-object v4, v4, v10

    const/4 v5, 0x2

    aget v4, v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3, v4, v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFFF)V

    .line 420
    :cond_68a
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    goto :goto_62b

    .line 437
    :cond_69d
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3eb

    .line 440
    :cond_6a6
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v1, :cond_6b3

    .line 441
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3eb

    .line 443
    :cond_6b3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$10(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3eb

    .line 447
    :cond_6bc
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v1, :cond_6d5

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$11(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 448
    :cond_6d5
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_6fb

    .line 449
    :goto_6de
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_6fb

    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v1, 0x4

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v2, v1, :cond_708

    .line 455
    :cond_6fb
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-eqz v1, :cond_71b

    .line 456
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3eb

    .line 450
    :cond_708
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 451
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 452
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_6de

    .line 458
    :cond_71b
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$6(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/ButtonContact;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/ButtonContact;->getmatter1()I

    move-result v1

    const/16 v2, 0x63

    if-eq v1, v2, :cond_803

    .line 459
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_7b5

    .line 460
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v1, v4, v2}, Lcom/kestrel/BBVP/GamePlay;->access$14(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    .line 461
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 462
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 463
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 464
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 465
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto/16 :goto_3eb

    .line 467
    :cond_7b5
    new-instance v1, Lcom/kestrel/BBVP/GamePlay$2$1;

    move-object/from16 v0, p0

    invoke-direct {v1, v0}, Lcom/kestrel/BBVP/GamePlay$2$1;-><init>(Lcom/kestrel/BBVP/GamePlay$2;)V

    .line 478
    invoke-virtual {v1}, Lcom/kestrel/BBVP/GamePlay$2$1;->start()V

    .line 479
    new-instance v9, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/KGS/BBVP/mv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v9, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 480
    .local v9, "f":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 481
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$16(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3eb

    .line 484
    .end local v9    # "f":Ljava/io/File;
    :cond_803
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3eb

    .line 512
    .restart local v11    # "point":I
    :cond_80c
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v1, :cond_825

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$11(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 513
    :cond_825
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_84a

    .line 514
    :goto_82d
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_84a

    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v1, 0x4

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v2, v1, :cond_867

    .line 520
    :cond_84a
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$2$3;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v11}, Lcom/kestrel/BBVP/GamePlay$2$3;-><init>(Lcom/kestrel/BBVP/GamePlay$2;I)V

    invoke-direct {v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    goto/16 :goto_466

    .line 515
    :cond_867
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 516
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 517
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_82d

    .line 582
    :cond_87a
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v1, :cond_893

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$11(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 583
    :cond_893
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_8b8

    .line 584
    :goto_89b
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_8b8

    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v1, 0x4

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v2, v1, :cond_8d8

    .line 590
    :cond_8b8
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$2$5;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v11}, Lcom/kestrel/BBVP/GamePlay$2$5;-><init>(Lcom/kestrel/BBVP/GamePlay$2;I)V

    invoke-direct {v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    goto/16 :goto_4e4

    .line 585
    :cond_8d8
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 586
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 587
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_89b

    .line 652
    :cond_8eb
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v1, :cond_904

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$11(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 653
    :cond_904
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_929

    .line 654
    :goto_90c
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_929

    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->beat:I

    add-int/lit8 v2, v1, 0x4

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v2, v1, :cond_949

    .line 660
    :cond_929
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v1

    new-instance v2, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/kestrel/BBVP/GamePlay$2;->xiaojie:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v3, v4

    new-instance v4, Lcom/kestrel/BBVP/GamePlay$2$7;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v11}, Lcom/kestrel/BBVP/GamePlay$2$7;-><init>(Lcom/kestrel/BBVP/GamePlay$2;I)V

    invoke-direct {v2, v3, v4}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/Entity;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    goto/16 :goto_562

    .line 655
    :cond_949
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 656
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 657
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_90c

    .line 701
    .end local v11    # "point":I
    :cond_95c
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->timecheck:Z

    if-eqz v1, :cond_571

    .line 702
    move-object/from16 v0, p0

    iget v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->timecontrel:F

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/kestrel/BBVP/GamePlay$2;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$20(Lcom/kestrel/BBVP/GamePlay;)F

    move-result v2

    add-float/2addr v1, v2

    move-object/from16 v0, p0

    iput v1, v0, Lcom/kestrel/BBVP/GamePlay$2;->timecontrel:F

    goto/16 :goto_571
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.GamePlay$2$1)
.class Lcom/kestrel/BBVP/GamePlay$2$1;
.super Ljava/lang/Thread;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$1;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    .line 467
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 470
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 471
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$1;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const-string v2, "Data error,Please re-check and re-download the data."

    .line 472
    const/4 v3, 0x1

    .line 471
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 473
    .local v0, "toast":Landroid/widget/Toast;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, v4, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 474
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 476
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 477
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.C00882 (com.kestrel.BBVP.GamePlay$2$2)
.class Lcom/kestrel/BBVP/GamePlay$2$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;

.field private final synthetic val$point:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->val$point:I

    .line 493
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 4
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 496
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-nez v0, :cond_20

    .line 497
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->val$point:I

    const/16 v1, 0x63

    if-eq v0, v1, :cond_16

    .line 498
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->val$point:I

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/GamePlay;->access$8(Lcom/kestrel/BBVP/GamePlay;I)V

    .line 509
    :goto_15
    return-void

    .line 500
    :cond_16
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15

    .line 503
    :cond_20
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v0, :cond_2e

    .line 504
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15

    .line 506
    :cond_2e
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$2;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$10(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass3 (com.kestrel.BBVP.GamePlay$2$3)
.class Lcom/kestrel/BBVP/GamePlay$2$3;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;

.field private final synthetic val$point:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->val$point:I

    .line 520
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$2$3;)Lcom/kestrel/BBVP/GamePlay$2;
    .registers 2

    .prologue
    .line 520
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 9
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 523
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-eqz v1, :cond_10

    .line 524
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    .line 555
    :goto_f
    return-void

    .line 526
    :cond_10
    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->val$point:I

    const/16 v2, 0x63

    if-eq v1, v2, :cond_e4

    .line 527
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_96

    .line 528
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v1, v4, v2}, Lcom/kestrel/BBVP/GamePlay;->access$14(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    .line 529
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 530
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 531
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 532
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 533
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto/16 :goto_f

    .line 535
    :cond_96
    new-instance v1, Lcom/kestrel/BBVP/GamePlay$2$3$1;

    invoke-direct {v1, p0}, Lcom/kestrel/BBVP/GamePlay$2$3$1;-><init>(Lcom/kestrel/BBVP/GamePlay$2$3;)V

    .line 546
    invoke-virtual {v1}, Lcom/kestrel/BBVP/GamePlay$2$3$1;->start()V

    .line 547
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/KGS/BBVP/mv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 548
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 549
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$16(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_f

    .line 552
    .end local v0    # "f":Ljava/io/File;
    :cond_e4
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_f
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass3.AnonymousClass1 (com.kestrel.BBVP.GamePlay$2$3$1)
.class Lcom/kestrel/BBVP/GamePlay$2$3$1;
.super Ljava/lang/Thread;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2$3;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$2$3;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2$3;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$3$1;->this$2:Lcom/kestrel/BBVP/GamePlay$2$3;

    .line 535
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 538
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 539
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$3$1;->this$2:Lcom/kestrel/BBVP/GamePlay$2$3;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2$3;->access$0(Lcom/kestrel/BBVP/GamePlay$2$3;)Lcom/kestrel/BBVP/GamePlay$2;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const-string v2, "Data error,Please re-check and re-download the data."

    .line 540
    const/4 v3, 0x1

    .line 539
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 541
    .local v0, "toast":Landroid/widget/Toast;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, v4, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 542
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 544
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 545
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass4 (com.kestrel.BBVP.GamePlay$2$4)
.class Lcom/kestrel/BBVP/GamePlay$2$4;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;

.field private final synthetic val$point:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->val$point:I

    .line 563
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 4
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 566
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-nez v0, :cond_20

    .line 567
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->val$point:I

    const/16 v1, 0x63

    if-eq v0, v1, :cond_16

    .line 568
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->val$point:I

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/GamePlay;->access$8(Lcom/kestrel/BBVP/GamePlay;I)V

    .line 579
    :goto_15
    return-void

    .line 570
    :cond_16
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15

    .line 573
    :cond_20
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v0, :cond_2e

    .line 574
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15

    .line 576
    :cond_2e
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$4;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$10(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass5 (com.kestrel.BBVP.GamePlay$2$5)
.class Lcom/kestrel/BBVP/GamePlay$2$5;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;

.field private final synthetic val$point:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->val$point:I

    .line 590
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$2$5;)Lcom/kestrel/BBVP/GamePlay$2;
    .registers 2

    .prologue
    .line 590
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 9
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 593
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-eqz v1, :cond_10

    .line 594
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    .line 625
    :goto_f
    return-void

    .line 596
    :cond_10
    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->val$point:I

    const/16 v2, 0x63

    if-eq v1, v2, :cond_e4

    .line 597
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_96

    .line 598
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v1, v4, v2}, Lcom/kestrel/BBVP/GamePlay;->access$14(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    .line 599
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 600
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 601
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 602
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 603
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto/16 :goto_f

    .line 605
    :cond_96
    new-instance v1, Lcom/kestrel/BBVP/GamePlay$2$5$1;

    invoke-direct {v1, p0}, Lcom/kestrel/BBVP/GamePlay$2$5$1;-><init>(Lcom/kestrel/BBVP/GamePlay$2$5;)V

    .line 616
    invoke-virtual {v1}, Lcom/kestrel/BBVP/GamePlay$2$5$1;->start()V

    .line 617
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/KGS/BBVP/mv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 618
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 619
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$16(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_f

    .line 622
    .end local v0    # "f":Ljava/io/File;
    :cond_e4
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_f
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass5.AnonymousClass1 (com.kestrel.BBVP.GamePlay$2$5$1)
.class Lcom/kestrel/BBVP/GamePlay$2$5$1;
.super Ljava/lang/Thread;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2$5;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$2$5;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2$5;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$5$1;->this$2:Lcom/kestrel/BBVP/GamePlay$2$5;

    .line 605
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 608
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 609
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$5$1;->this$2:Lcom/kestrel/BBVP/GamePlay$2$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2$5;->access$0(Lcom/kestrel/BBVP/GamePlay$2$5;)Lcom/kestrel/BBVP/GamePlay$2;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const-string v2, "Data error,Please re-check and re-download the data."

    .line 610
    const/4 v3, 0x1

    .line 609
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 611
    .local v0, "toast":Landroid/widget/Toast;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, v4, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 612
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 614
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 615
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass6 (com.kestrel.BBVP.GamePlay$2$6)
.class Lcom/kestrel/BBVP/GamePlay$2$6;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;

.field private final synthetic val$point:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->val$point:I

    .line 633
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 4
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 636
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-nez v0, :cond_20

    .line 637
    iget v0, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->val$point:I

    const/16 v1, 0x63

    if-eq v0, v1, :cond_16

    .line 638
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->val$point:I

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/GamePlay;->access$8(Lcom/kestrel/BBVP/GamePlay;I)V

    .line 649
    :goto_15
    return-void

    .line 640
    :cond_16
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15

    .line 643
    :cond_20
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    if-eqz v0, :cond_2e

    .line 644
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$9(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15

    .line 646
    :cond_2e
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$6;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$10(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_15
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass7 (com.kestrel.BBVP.GamePlay$2$7)
.class Lcom/kestrel/BBVP/GamePlay$2$7;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$2;

.field private final synthetic val$point:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->val$point:I

    .line 660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$2$7;)Lcom/kestrel/BBVP/GamePlay$2;
    .registers 2

    .prologue
    .line 660
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    return-object v0
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 9
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 663
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    if-eqz v1, :cond_10

    .line 664
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    .line 695
    :goto_f
    return-void

    .line 666
    :cond_10
    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->val$point:I

    const/16 v2, 0x63

    if-eq v1, v2, :cond_e4

    .line 667
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_96

    .line 668
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v1, v4, v2}, Lcom/kestrel/BBVP/GamePlay;->access$14(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V

    .line 669
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 670
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 671
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 672
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 673
    sget-object v1, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto/16 :goto_f

    .line 675
    :cond_96
    new-instance v1, Lcom/kestrel/BBVP/GamePlay$2$7$1;

    invoke-direct {v1, p0}, Lcom/kestrel/BBVP/GamePlay$2$7$1;-><init>(Lcom/kestrel/BBVP/GamePlay$2$7;)V

    .line 686
    invoke-virtual {v1}, Lcom/kestrel/BBVP/GamePlay$2$7$1;->start()V

    .line 687
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/KGS/BBVP/mv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/kestrel/BBVP/PublicData;->musicID:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 688
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 689
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$16(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_f

    .line 692
    .end local v0    # "f":Ljava/io/File;
    :cond_e4
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7;->this$1:Lcom/kestrel/BBVP/GamePlay$2;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$12(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_f
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass2.AnonymousClass7.AnonymousClass1 (com.kestrel.BBVP.GamePlay$2$7$1)
.class Lcom/kestrel/BBVP/GamePlay$2$7$1;
.super Ljava/lang/Thread;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$2$7;->onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$2$7;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$2$7;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$2$7$1;->this$2:Lcom/kestrel/BBVP/GamePlay$2$7;

    .line 675
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 678
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 679
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$2$7$1;->this$2:Lcom/kestrel/BBVP/GamePlay$2$7;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2$7;->access$0(Lcom/kestrel/BBVP/GamePlay$2$7;)Lcom/kestrel/BBVP/GamePlay$2;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$2;->access$0(Lcom/kestrel/BBVP/GamePlay$2;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const-string v2, "Data error,Please re-check and re-download the data."

    .line 680
    const/4 v3, 0x1

    .line 679
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 681
    .local v0, "toast":Landroid/widget/Toast;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, v4, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 682
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 684
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 685
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass20 (com.kestrel.BBVP.GamePlay$20)
.class Lcom/kestrel/BBVP/GamePlay$20;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->perfect(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;

.field private final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$20;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$20;->val$num:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$20;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$20;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2168
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$20;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$20;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2169
    :cond_2d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$20$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$20;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$20$1;-><init>(Lcom/kestrel/BBVP/GamePlay$20;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2178
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$20;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2165
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass20.AnonymousClass1 (com.kestrel.BBVP.GamePlay$20$1)
.class Lcom/kestrel/BBVP/GamePlay$20$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$20;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$20;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$20;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$20$1;->this$1:Lcom/kestrel/BBVP/GamePlay$20;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$20$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2172
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2173
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2174
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$20$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2176
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass21 (com.kestrel.BBVP.GamePlay$21)
.class Lcom/kestrel/BBVP/GamePlay$21;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->perfect(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$21;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$21;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$21;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2204
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$21;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$21$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$21;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$21$1;-><init>(Lcom/kestrel/BBVP/GamePlay$21;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2213
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$21;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2201
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass21.AnonymousClass1 (com.kestrel.BBVP.GamePlay$21$1)
.class Lcom/kestrel/BBVP/GamePlay$21$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$21;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$21;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$21;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$21$1;->this$1:Lcom/kestrel/BBVP/GamePlay$21;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$21$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2207
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$21$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2208
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$21$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2209
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$21$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2211
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass22 (com.kestrel.BBVP.GamePlay$22)
.class Lcom/kestrel/BBVP/GamePlay$22;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->great(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$22;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$22;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$22;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 2259
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$22;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$22$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$22;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$22;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$22$1;-><init>(Lcom/kestrel/BBVP/GamePlay$22;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2269
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass22.AnonymousClass1 (com.kestrel.BBVP.GamePlay$22$1)
.class Lcom/kestrel/BBVP/GamePlay$22$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$22;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$22;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$22;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->this$1:Lcom/kestrel/BBVP/GamePlay$22;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2262
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setUserData(Ljava/lang/Object;)V

    .line 2263
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_15

    .line 2264
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 2265
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$22$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2267
    :cond_15
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass23 (com.kestrel.BBVP.GamePlay$23)
.class Lcom/kestrel/BBVP/GamePlay$23;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->great(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;

.field private final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$23;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$23;->val$num:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$23;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$23;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2286
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$23;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$23;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2287
    :cond_2d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$23$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$23;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$23$1;-><init>(Lcom/kestrel/BBVP/GamePlay$23;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2296
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$23;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2283
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass23.AnonymousClass1 (com.kestrel.BBVP.GamePlay$23$1)
.class Lcom/kestrel/BBVP/GamePlay$23$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$23;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$23;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$23;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$23$1;->this$1:Lcom/kestrel/BBVP/GamePlay$23;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$23$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2290
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2291
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2292
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$23$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2294
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass24 (com.kestrel.BBVP.GamePlay$24)
.class Lcom/kestrel/BBVP/GamePlay$24;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->great(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$24;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$24;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$24;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2322
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$24;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$24$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$24;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$24$1;-><init>(Lcom/kestrel/BBVP/GamePlay$24;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2331
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$24;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2319
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass24.AnonymousClass1 (com.kestrel.BBVP.GamePlay$24$1)
.class Lcom/kestrel/BBVP/GamePlay$24$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$24;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$24;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$24;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$24$1;->this$1:Lcom/kestrel/BBVP/GamePlay$24;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$24$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2325
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$24$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2326
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$24$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2327
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$24$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2329
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass25 (com.kestrel.BBVP.GamePlay$25)
.class Lcom/kestrel/BBVP/GamePlay$25;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->good(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$25;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$25;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$25;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 2377
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$25;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$25$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$25;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$25;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$25$1;-><init>(Lcom/kestrel/BBVP/GamePlay$25;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2387
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass25.AnonymousClass1 (com.kestrel.BBVP.GamePlay$25$1)
.class Lcom/kestrel/BBVP/GamePlay$25$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$25;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$25;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$25;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->this$1:Lcom/kestrel/BBVP/GamePlay$25;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2380
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setUserData(Ljava/lang/Object;)V

    .line 2381
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_15

    .line 2382
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 2383
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$25$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2385
    :cond_15
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass26 (com.kestrel.BBVP.GamePlay$26)
.class Lcom/kestrel/BBVP/GamePlay$26;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->good(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;

.field private final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$26;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$26;->val$num:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$26;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$26;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2404
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$26;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$26;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2405
    :cond_2d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$26$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$26;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$26$1;-><init>(Lcom/kestrel/BBVP/GamePlay$26;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2414
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$26;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2401
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass26.AnonymousClass1 (com.kestrel.BBVP.GamePlay$26$1)
.class Lcom/kestrel/BBVP/GamePlay$26$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$26;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$26;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$26;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$26$1;->this$1:Lcom/kestrel/BBVP/GamePlay$26;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$26$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2408
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2409
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2410
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$26$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2412
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass27 (com.kestrel.BBVP.GamePlay$27)
.class Lcom/kestrel/BBVP/GamePlay$27;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->good(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$27;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$27;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$27;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2440
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$27;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$27$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$27;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$27$1;-><init>(Lcom/kestrel/BBVP/GamePlay$27;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2449
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$27;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2437
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass27.AnonymousClass1 (com.kestrel.BBVP.GamePlay$27$1)
.class Lcom/kestrel/BBVP/GamePlay$27$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$27;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$27;

.field private final synthetic val$combotext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$27;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$27$1;->this$1:Lcom/kestrel/BBVP/GamePlay$27;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$27$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    .line 2440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2443
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$27$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2444
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$27$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2445
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$27$1;->val$combotext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2447
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass28 (com.kestrel.BBVP.GamePlay$28)
.class Lcom/kestrel/BBVP/GamePlay$28;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->bad(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$28;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$28;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$28;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2479
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 2482
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$28;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$28$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$28;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$28;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$28$1;-><init>(Lcom/kestrel/BBVP/GamePlay$28;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2492
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass28.AnonymousClass1 (com.kestrel.BBVP.GamePlay$28$1)
.class Lcom/kestrel/BBVP/GamePlay$28$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$28;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$28;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$28;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->this$1:Lcom/kestrel/BBVP/GamePlay$28;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2482
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2485
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setUserData(Ljava/lang/Object;)V

    .line 2486
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_15

    .line 2487
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 2488
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$28$1;->val$perfect:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2490
    :cond_15
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass29 (com.kestrel.BBVP.GamePlay$29)
.class Lcom/kestrel/BBVP/GamePlay$29;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->bad(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;

.field private final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;ILorg/anddev/andengine/entity/text/Text;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$29;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$29;->val$num:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$29;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2503
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$29;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2509
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$29;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$29;->val$num:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2510
    :cond_2d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$29$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$29;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-direct {v1, p0, v2}, Lcom/kestrel/BBVP/GamePlay$29$1;-><init>(Lcom/kestrel/BBVP/GamePlay$29;Lorg/anddev/andengine/entity/text/Text;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2519
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$29;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 2506
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass29.AnonymousClass1 (com.kestrel.BBVP.GamePlay$29$1)
.class Lcom/kestrel/BBVP/GamePlay$29$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$29;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$29;

.field private final synthetic val$hittext:Lorg/anddev/andengine/entity/text/Text;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$29;Lorg/anddev/andengine/entity/text/Text;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$29$1;->this$1:Lcom/kestrel/BBVP/GamePlay$29;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$29$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    .line 2510
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2513
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    if-eqz v0, :cond_f

    .line 2514
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/text/Text;->detachSelf()Z

    .line 2515
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$29$1;->val$hittext:Lorg/anddev/andengine/entity/text/Text;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2517
    :cond_f
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass3 (com.kestrel.BBVP.GamePlay$3)
.class Lcom/kestrel/BBVP/GamePlay$3;
.super Lorg/anddev/andengine/entity/primitive/Rectangle;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadcube()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;FFFFLorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V
    .registers 8
    .param p2, "$anonymous0"    # F
    .param p3, "$anonymous1"    # F
    .param p4, "$anonymous2"    # F
    .param p5, "$anonymous3"    # F

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p6, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iput p7, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    .line 761
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/anddev/andengine/entity/primitive/Rectangle;-><init>(FFFF)V

    return-void
.end method


# virtual methods
.method public onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
    .registers 10
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;
    .param p2, "pTouchAreaLocalX"    # F
    .param p3, "pTouchAreaLocalY"    # F

    .prologue
    const/16 v5, 0x2c

    const/16 v4, 0x2a

    const/16 v1, 0x29

    const/16 v2, 0x28

    const/4 v3, 0x0

    .line 763
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_1c0

    .line 855
    :cond_10
    :goto_10
    const/4 v0, 0x1

    return v0

    .line 766
    :pswitch_12
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->isAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 769
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-lt v0, v4, :cond_59

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-gt v0, v5, :cond_59

    .line 770
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$24(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 771
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 772
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 773
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 775
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 777
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto :goto_10

    .line 778
    :cond_59
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-eq v0, v1, :cond_6b

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_8e

    .line 779
    :cond_6b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$25(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 780
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 781
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 782
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 784
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 786
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto :goto_10

    .line 787
    :cond_8e
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-eq v0, v2, :cond_a0

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_c4

    .line 788
    :cond_a0
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$26(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 789
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 790
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 791
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 793
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 795
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto/16 :goto_10

    .line 799
    :cond_c4
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$27(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 800
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 801
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 802
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 804
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 805
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto/16 :goto_10

    .line 811
    :pswitch_e8
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->isAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 814
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-lt v0, v4, :cond_130

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-gt v0, v5, :cond_130

    .line 815
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$24(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 816
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 817
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 818
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 820
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 822
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto/16 :goto_10

    .line 823
    :cond_130
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-eq v0, v1, :cond_142

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_166

    .line 824
    :cond_142
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$25(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 825
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 826
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 827
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 829
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 831
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto/16 :goto_10

    .line 832
    :cond_166
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    if-eq v0, v2, :cond_178

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getCurrentTileIndex()I

    move-result v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_19c

    .line 833
    :cond_178
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$26(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 834
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 835
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 836
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 838
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 840
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto/16 :goto_10

    .line 844
    :cond_19c
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$num:I

    invoke-static {v0, v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$27(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 845
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->stopAnimation()V

    .line 846
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 847
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 849
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 850
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$3;->val$cube:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    goto/16 :goto_10

    .line 763
    :pswitch_data_1c0
    .packed-switch 0x0
        :pswitch_12
        :pswitch_e8
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass30 (com.kestrel.BBVP.GamePlay$30)
.class Lcom/kestrel/BBVP/GamePlay$30;
.super Lorg/anddev/andengine/entity/sprite/Sprite;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->createMenuScene()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V
    .registers 5
    .param p2, "$anonymous0"    # F
    .param p3, "$anonymous1"    # F
    .param p4, "$anonymous2"    # Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$30;->this$0:Lcom/kestrel/BBVP/GamePlay;

    .line 2564
    invoke-direct {p0, p2, p3, p4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    return-void
.end method


# virtual methods
.method public onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
    .registers 6
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;
    .param p2, "pTouchAreaLocalX"    # F
    .param p3, "pTouchAreaLocalY"    # F

    .prologue
    .line 2566
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_2e

    .line 2579
    :goto_7
    const/4 v0, 0x1

    return v0

    .line 2568
    :pswitch_9
    const v0, 0x3f666666    # 0.9f

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay$30;->setScale(F)V

    goto :goto_7

    .line 2571
    :pswitch_10
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GamePlay$30;->setScale(F)V

    .line 2574
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$30;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 2575
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$30;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->back()V

    .line 2576
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$30;->this$0:Lcom/kestrel/BBVP/GamePlay;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kestrel/BBVP/GamePlay;->access$34(Lcom/kestrel/BBVP/GamePlay;Z)V

    goto :goto_7

    .line 2566
    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_9
        :pswitch_10
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass31 (com.kestrel.BBVP.GamePlay$31)
.class Lcom/kestrel/BBVP/GamePlay$31;
.super Lorg/anddev/andengine/entity/sprite/Sprite;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->createMenuScene()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V
    .registers 5
    .param p2, "$anonymous0"    # F
    .param p3, "$anonymous1"    # F
    .param p4, "$anonymous2"    # Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$31;->this$0:Lcom/kestrel/BBVP/GamePlay;

    .line 2585
    invoke-direct {p0, p2, p3, p4}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 2585
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$31;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
    .registers 7
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;
    .param p2, "pTouchAreaLocalX"    # F
    .param p3, "pTouchAreaLocalY"    # F

    .prologue
    .line 2587
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_3e

    .line 2691
    :goto_7
    const/4 v1, 0x1

    return v1

    .line 2589
    :pswitch_9
    const v1, 0x3f666666    # 0.9f

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GamePlay$31;->setScale(F)V

    goto :goto_7

    .line 2592
    :pswitch_10
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GamePlay$31;->setScale(F)V

    .line 2593
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$31;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v1

    new-instance v2, Lcom/kestrel/BBVP/GamePlay$31$1;

    invoke-direct {v2, p0}, Lcom/kestrel/BBVP/GamePlay$31$1;-><init>(Lcom/kestrel/BBVP/GamePlay$31;)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 2685
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2686
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$31;->this$0:Lcom/kestrel/BBVP/GamePlay;

    const-class v2, Lcom/kestrel/BBVP/SelectRoom;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2687
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$31;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-virtual {v1, v0}, Lcom/kestrel/BBVP/GamePlay;->startActivity(Landroid/content/Intent;)V

    .line 2688
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$31;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/GamePlay;->finish()V

    .line 2689
    invoke-static {}, Ljava/lang/System;->gc()V

    goto :goto_7

    .line 2587
    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_9
        :pswitch_10
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass31.AnonymousClass1 (com.kestrel.BBVP.GamePlay$31$1)
.class Lcom/kestrel/BBVP/GamePlay$31$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$31;->onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$31;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$31;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    .line 2593
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 2596
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/Engine;->clearUpdateHandlers()V

    .line 2597
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2598
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2599
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2600
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2601
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 2602
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/VideoView;->stopPlayback()V

    .line 2603
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$35(Lcom/kestrel/BBVP/GamePlay;Landroid/widget/VideoView;)V

    .line 2604
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_74
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2e2

    .line 2610
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$36(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_88
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2fb

    .line 2616
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_314

    .line 2622
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    if-eqz v4, :cond_e6

    .line 2623
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/text/ChangeableText;->setIgnoreUpdate(Z)V

    .line 2624
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->detachChildren()V

    .line 2625
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/TextVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2626
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$38(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/ChangeableText;)V

    .line 2628
    :cond_e6
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_12a

    .line 2629
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2630
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2631
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2632
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$40(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2634
    :cond_12a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_16e

    .line 2635
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2636
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2637
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2638
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$42(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2640
    :cond_16e
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_1b2

    .line 2641
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2642
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2643
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2644
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$43(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2646
    :cond_1b2
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_1f6

    .line 2647
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2648
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2649
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2650
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$44(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2652
    :cond_1f6
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v4

    if-eqz v4, :cond_23a

    .line 2653
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2654
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/Text;->detachChildren()V

    .line 2655
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/Text;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/TextVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2656
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$46(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V

    .line 2658
    :cond_23a
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_23b
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v4

    if-gtz v4, :cond_32d

    .line 2663
    const/4 v3, 0x0

    :goto_24a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v4

    if-gtz v4, :cond_365

    .line 2668
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    if-eqz v4, :cond_298

    .line 2669
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 2670
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 2671
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2672
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 2673
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iput-object v8, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 2675
    :cond_298
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    if-eqz v4, :cond_2e1

    .line 2676
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 2677
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 2678
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2679
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 2680
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$47(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/scene/Scene;)V

    .line 2682
    :cond_2e1
    return-void

    .line 2604
    .end local v3    # "i":I
    :cond_2e2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 2605
    .local v0, "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    invoke-virtual {v0, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2606
    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2607
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_74

    .line 2610
    .end local v0    # "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_2fb
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 2611
    .local v1, "b":Lorg/anddev/andengine/entity/primitive/Rectangle;
    invoke-virtual {v1, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 2612
    invoke-virtual {v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->detachChildren()V

    .line 2613
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_88

    .line 2616
    .end local v1    # "b":Lorg/anddev/andengine/entity/primitive/Rectangle;
    :cond_314
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2617
    .local v2, "c":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual {v2, v7}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2618
    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachChildren()V

    .line 2619
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_9c

    .line 2659
    .end local v2    # "c":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .restart local v3    # "i":I
    :cond_32d
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 2660
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 2661
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    iget-object v5, v5, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v5, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 2658
    const/4 v3, 0x0

    goto/16 :goto_23b

    .line 2664
    :cond_365
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 2665
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 2666
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v4

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$31$1;->this$1:Lcom/kestrel/BBVP/GamePlay$31;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay$31;->access$0(Lcom/kestrel/BBVP/GamePlay$31;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v5

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v5

    invoke-virtual {v5, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 2663
    const/4 v3, 0x0

    goto/16 :goto_24a
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass32 (com.kestrel.BBVP.GamePlay$32)
.class Lcom/kestrel/BBVP/GamePlay$32;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->gameover()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    .line 2702
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 2705
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/Engine;->clearUpdateHandlers()V

    .line 2706
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2707
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2708
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2709
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2710
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 2711
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/VideoView;->stopPlayback()V

    .line 2712
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$35(Lcom/kestrel/BBVP/GamePlay;Landroid/widget/VideoView;)V

    .line 2713
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_62

    .line 2714
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_23a

    .line 2721
    :cond_62
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$36(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_7e

    .line 2722
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$36(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_78
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_253

    .line 2729
    :cond_7e
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_9a

    .line 2730
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_94
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_26c

    .line 2737
    :cond_9a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    if-eqz v4, :cond_ca

    .line 2738
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/text/ChangeableText;->setIgnoreUpdate(Z)V

    .line 2739
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->detachChildren()V

    .line 2740
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/TextVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2741
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$38(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/ChangeableText;)V

    .line 2743
    :cond_ca
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_fa

    .line 2744
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2745
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2746
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2747
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$40(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2749
    :cond_fa
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_12a

    .line 2750
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2751
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2752
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2753
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$42(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2755
    :cond_12a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_15a

    .line 2756
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2757
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2758
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2759
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$43(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2761
    :cond_15a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_18a

    .line 2762
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2763
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2764
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2765
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$44(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2767
    :cond_18a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v4

    if-eqz v4, :cond_1ba

    .line 2768
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/text/Text;->setIgnoreUpdate(Z)V

    .line 2769
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/Text;->detachChildren()V

    .line 2770
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$45(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/Text;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/Text;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/TextVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2771
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$46(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/Text;)V

    .line 2773
    :cond_1ba
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1bb
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v4

    if-gtz v4, :cond_285

    .line 2778
    const/4 v3, 0x0

    :goto_1c6
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v4

    if-gtz v4, :cond_2ad

    .line 2783
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    if-eqz v4, :cond_1ff

    .line 2784
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 2785
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 2786
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearTouchAreas()V

    .line 2787
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2788
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 2789
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object v8, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 2791
    :cond_1ff
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    if-eqz v4, :cond_239

    .line 2792
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 2793
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 2794
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearTouchAreas()V

    .line 2795
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2796
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 2797
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$47(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/scene/Scene;)V

    .line 2799
    :cond_239
    return-void

    .line 2714
    .end local v3    # "i":I
    :cond_23a
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 2715
    .local v0, "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    invoke-virtual {v0, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2716
    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2717
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_5c

    .line 2722
    .end local v0    # "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_253
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 2723
    .local v1, "b":Lorg/anddev/andengine/entity/primitive/Rectangle;
    invoke-virtual {v1, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 2724
    invoke-virtual {v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->detachChildren()V

    .line 2725
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_78

    .line 2730
    .end local v1    # "b":Lorg/anddev/andengine/entity/primitive/Rectangle;
    :cond_26c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2731
    .local v2, "c":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual {v2, v7}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2732
    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachChildren()V

    .line 2733
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_94

    .line 2774
    .end local v2    # "c":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .restart local v3    # "i":I
    :cond_285
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 2775
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 2776
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v5, v5, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v5, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 2773
    const/4 v3, 0x0

    goto/16 :goto_1bb

    .line 2779
    :cond_2ad
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 2780
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 2781
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$32;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v5

    invoke-virtual {v5, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 2778
    const/4 v3, 0x0

    goto/16 :goto_1c6
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass33 (com.kestrel.BBVP.GamePlay$33)
.class Lcom/kestrel/BBVP/GamePlay$33;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->goback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    .line 2812
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 2815
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/engine/Engine;->clearUpdateHandlers()V

    .line 2816
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2817
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$17(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2818
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$18(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2819
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$19(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/Entity;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/Entity;->clearUpdateHandlers()V

    .line 2820
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 2821
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/VideoView;->stopPlayback()V

    .line 2822
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$35(Lcom/kestrel/BBVP/GamePlay;Landroid/widget/VideoView;)V

    .line 2823
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_62

    .line 2824
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$4(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_20a

    .line 2831
    :cond_62
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$36(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_7e

    .line 2832
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$36(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_78
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_223

    .line 2839
    :cond_7e
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_9a

    .line 2840
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_94
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_23c

    .line 2847
    :cond_9a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    if-eqz v4, :cond_ca

    .line 2848
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/text/ChangeableText;->setIgnoreUpdate(Z)V

    .line 2849
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/text/ChangeableText;->detachChildren()V

    .line 2850
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$37(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/text/ChangeableText;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/text/ChangeableText;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/TextVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2851
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$38(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/text/ChangeableText;)V

    .line 2853
    :cond_ca
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_fa

    .line 2854
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2855
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2856
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$39(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2857
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$40(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2859
    :cond_fa
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_12a

    .line 2860
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2861
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2862
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$41(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2863
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$42(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2865
    :cond_12a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_15a

    .line 2866
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2867
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2868
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2869
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$43(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2871
    :cond_15a
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    if-eqz v4, :cond_18a

    .line 2872
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2873
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2874
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$7(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v5

    invoke-virtual {v5}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 2875
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$44(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    .line 2877
    :cond_18a
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_18b
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v4

    if-gtz v4, :cond_255

    .line 2882
    const/4 v3, 0x0

    :goto_196
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->getChildCount()I

    move-result v4

    if-gtz v4, :cond_27d

    .line 2887
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    if-eqz v4, :cond_1cf

    .line 2888
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 2889
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 2890
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearTouchAreas()V

    .line 2891
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2892
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 2893
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object v8, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 2895
    :cond_1cf
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    if-eqz v4, :cond_209

    .line 2896
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/anddev/andengine/entity/scene/Scene;->setIgnoreUpdate(Z)V

    .line 2897
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearEntityModifiers()V

    .line 2898
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearTouchAreas()V

    .line 2899
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->clearUpdateHandlers()V

    .line 2900
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/scene/Scene;->detachSelf()Z

    .line 2901
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4, v8}, Lcom/kestrel/BBVP/GamePlay;->access$47(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/scene/Scene;)V

    .line 2903
    :cond_209
    return-void

    .line 2824
    .end local v3    # "i":I
    :cond_20a
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 2825
    .local v0, "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    invoke-virtual {v0, v7}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 2826
    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachChildren()V

    .line 2827
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_5c

    .line 2832
    .end local v0    # "a":Lorg/anddev/andengine/entity/sprite/Sprite;
    :cond_223
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 2833
    .local v1, "b":Lorg/anddev/andengine/entity/primitive/Rectangle;
    invoke-virtual {v1, v7}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 2834
    invoke-virtual {v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->detachChildren()V

    .line 2835
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_78

    .line 2840
    .end local v1    # "b":Lorg/anddev/andengine/entity/primitive/Rectangle;
    :cond_23c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 2841
    .local v2, "c":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    invoke-virtual {v2, v7}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 2842
    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachChildren()V

    .line 2843
    invoke-static {}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    move-result-object v5

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getVertexBuffer()Lorg/anddev/andengine/opengl/vertex/RectangleVertexBuffer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    goto/16 :goto_94

    .line 2878
    .end local v2    # "c":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    .restart local v3    # "i":I
    :cond_255
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 2879
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 2880
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v4, v4, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v5, v5, Lcom/kestrel/BBVP/GamePlay;->mMenuScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v5, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 2877
    const/4 v3, 0x0

    goto/16 :goto_18b

    .line 2883
    :cond_27d
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearEntityModifiers()V

    .line 2884
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/anddev/andengine/entity/IEntity;->clearUpdateHandlers()V

    .line 2885
    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v4}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v4

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$33;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v5}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v5

    invoke-virtual {v5, v3}, Lorg/anddev/andengine/entity/scene/Scene;->getChild(I)Lorg/anddev/andengine/entity/IEntity;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/anddev/andengine/entity/scene/Scene;->detachChild(Lorg/anddev/andengine/entity/IEntity;)Z

    .line 2882
    const/4 v3, 0x0

    goto/16 :goto_196
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass4 (com.kestrel.BBVP.GamePlay$4)
.class Lcom/kestrel/BBVP/GamePlay$4;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadbar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field jiacheng:F

.field postion:F

.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$4;->this$0:Lcom/kestrel/BBVP/GamePlay;

    .line 915
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 918
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->jiacheng:F

    .line 919
    const/high16 v0, 0x434d0000    # 205.0f

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$4;->jiacheng:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->postion:F

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 5
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 922
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 925
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$4;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$2(Lcom/kestrel/BBVP/GamePlay;)Landroid/widget/VideoView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->jiacheng:F

    .line 926
    const/high16 v0, 0x434d0000    # 205.0f

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$4;->jiacheng:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->postion:F

    .line 927
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$4;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v0

    const v1, 0x43938000    # 295.0f

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$4;->postion:F

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$4;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v2}, Lcom/kestrel/BBVP/GamePlay;->access$28(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/sprite/Sprite;

    move-result-object v2

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 929
    :cond_45
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass5 (com.kestrel.BBVP.GamePlay$5)
.class Lcom/kestrel/BBVP/GamePlay$5;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadupdate(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$5;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    .line 1089
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1089
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 9
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    const/16 v2, 0x26

    const/4 v4, 0x0

    .line 1092
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 1093
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 1095
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_4b

    .line 1096
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/16 v1, 0xc

    new-array v1, v1, [J

    fill-array-data v1, :array_6c

    const/16 v3, 0x31

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$5$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    invoke-direct {v5, p0, v6}, Lcom/kestrel/BBVP/GamePlay$5$1;-><init>(Lcom/kestrel/BBVP/GamePlay$5;I)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1160
    :goto_4a
    return-void

    .line 1146
    :cond_4b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x6

    new-array v1, v1, [J

    fill-array-data v1, :array_a0

    const/16 v3, 0x2b

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$5$2;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$5;->val$pint:I

    invoke-direct {v5, p0, v6}, Lcom/kestrel/BBVP/GamePlay$5$2;-><init>(Lcom/kestrel/BBVP/GamePlay$5;I)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    goto :goto_4a

    .line 1096
    :array_6c
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data

    .line 1146
    :array_a0
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass5.AnonymousClass1 (com.kestrel.BBVP.GamePlay$5$1)
.class Lcom/kestrel/BBVP/GamePlay$5$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$5;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$5;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$5;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    .line 1096
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$5$1;)Lcom/kestrel/BBVP/GamePlay$5;
    .registers 2

    .prologue
    .line 1096
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 15
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1099
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getUserData()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_12c

    .line 1100
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    .line 1103
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_13a

    .line 1104
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1113
    :cond_3c
    :goto_3c
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1114
    sget v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 1115
    new-instance v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1116
    .local v0, "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    add-float/2addr v2, v1

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    add-float/2addr v1, v3

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v1, v3

    const/high16 v3, 0x41300000    # 11.0f

    add-float/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1117
    const/16 v1, 0xa

    new-array v1, v1, [J

    fill-array-data v1, :array_15a

    const/4 v2, 0x0

    const/16 v3, 0x9

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$5$1$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->val$pint:I

    invoke-direct {v5, p0, v6, v0}, Lcom/kestrel/BBVP/GamePlay$5$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$5$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1133
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v11, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v12, 0x0

    .line 1134
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v1, v11, v12

    const/4 v1, 0x1

    .line 1135
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 1133
    aput-object v2, v11, v1

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1132
    invoke-virtual {v0, v10}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1138
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1139
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1142
    .end local v0    # "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_12c
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 1143
    return-void

    .line 1106
    :cond_13a
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1107
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v1, :cond_3c

    .line 1108
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 1109
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 1110
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$29(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3c

    .line 1117
    nop

    :array_15a
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass5.AnonymousClass1.C00891 (com.kestrel.BBVP.GamePlay$5$1$1)
.class Lcom/kestrel/BBVP/GamePlay$5$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$5$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$5$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$5$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$5$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->val$pint:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$5$1$1;)Lcom/kestrel/BBVP/GamePlay$5$1;
    .registers 2

    .prologue
    .line 1117
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$5$1;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1120
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$5$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5$1;->access$0(Lcom/kestrel/BBVP/GamePlay$5$1;)Lcom/kestrel/BBVP/GamePlay$5;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->val$pint:I

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$5$1$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1130
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass5.AnonymousClass1.C00891.RunnableC00901 (com.kestrel.BBVP.GamePlay$5$1$1$1)
.class Lcom/kestrel/BBVP/GamePlay$5$1$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$5$1$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/kestrel/BBVP/GamePlay$5$1$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$5$1$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$5$1$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->val$pint:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1123
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$5$1$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5$1$1;->access$0(Lcom/kestrel/BBVP/GamePlay$5$1$1;)Lcom/kestrel/BBVP/GamePlay$5$1;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5$1;->access$0(Lcom/kestrel/BBVP/GamePlay$5$1;)Lcom/kestrel/BBVP/GamePlay$5;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->val$pint:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1124
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_2a

    .line 1125
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1126
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1128
    :cond_2a
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass5.AnonymousClass2 (com.kestrel.BBVP.GamePlay$5$2)
.class Lcom/kestrel/BBVP/GamePlay$5$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$5;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$5;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$5;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    .line 1146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1149
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_77

    .line 1150
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    .line 1151
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/16 v1, 0x31

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setCurrentTileIndex(I)V

    .line 1152
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 1153
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->val$pint:I

    invoke-static {v1, v0, v2}, Lcom/kestrel/BBVP/GamePlay;->access$24(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 1156
    :cond_77
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$5$2;->this$1:Lcom/kestrel/BBVP/GamePlay$5;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$5;->access$0(Lcom/kestrel/BBVP/GamePlay$5;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 1157
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass6 (com.kestrel.BBVP.GamePlay$6)
.class Lcom/kestrel/BBVP/GamePlay$6;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadupdate(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$6;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    .line 1168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1168
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 9
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    const/16 v2, 0x26

    const/4 v4, 0x0

    .line 1171
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedHorizontal(Z)V

    .line 1172
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0, v4}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setFlippedVertical(Z)V

    .line 1174
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_4b

    .line 1175
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/16 v1, 0xc

    new-array v1, v1, [J

    fill-array-data v1, :array_6c

    const/16 v3, 0x31

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$6$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    invoke-direct {v5, p0, v6}, Lcom/kestrel/BBVP/GamePlay$6$1;-><init>(Lcom/kestrel/BBVP/GamePlay$6;I)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1239
    :goto_4a
    return-void

    .line 1225
    :cond_4b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x6

    new-array v1, v1, [J

    fill-array-data v1, :array_a0

    const/16 v3, 0x2b

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$6$2;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$6;->val$pint:I

    invoke-direct {v5, p0, v6}, Lcom/kestrel/BBVP/GamePlay$6$2;-><init>(Lcom/kestrel/BBVP/GamePlay$6;I)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    goto :goto_4a

    .line 1175
    :array_6c
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data

    .line 1225
    :array_a0
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass6.AnonymousClass1 (com.kestrel.BBVP.GamePlay$6$1)
.class Lcom/kestrel/BBVP/GamePlay$6$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$6;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$6;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$6;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    .line 1175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$6$1;)Lcom/kestrel/BBVP/GamePlay$6;
    .registers 2

    .prologue
    .line 1175
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 15
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1178
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getUserData()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_12c

    .line 1179
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    .line 1182
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_13a

    .line 1183
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1192
    :cond_3c
    :goto_3c
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1193
    sget v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 1194
    new-instance v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1195
    .local v0, "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getX()F

    move-result v2

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    add-float/2addr v2, v1

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getY()F

    move-result v3

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v1

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    add-float/2addr v1, v3

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v1, v3

    const/high16 v3, 0x41300000    # 11.0f

    add-float/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1196
    const/16 v1, 0xa

    new-array v1, v1, [J

    fill-array-data v1, :array_15a

    const/4 v2, 0x0

    const/16 v3, 0x9

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$6$1$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->val$pint:I

    invoke-direct {v5, p0, v6, v0}, Lcom/kestrel/BBVP/GamePlay$6$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$6$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1212
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v11, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v12, 0x0

    .line 1213
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v1, v11, v12

    const/4 v1, 0x1

    .line 1214
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 1212
    aput-object v2, v11, v1

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1211
    invoke-virtual {v0, v10}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1217
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1218
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1221
    .end local v0    # "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    :cond_12c
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 1222
    return-void

    .line 1185
    :cond_13a
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1186
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v1, :cond_3c

    .line 1187
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 1188
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 1189
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$29(Lcom/kestrel/BBVP/GamePlay;)V

    goto/16 :goto_3c

    .line 1196
    nop

    :array_15a
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass6.AnonymousClass1.C00911 (com.kestrel.BBVP.GamePlay$6$1$1)
.class Lcom/kestrel/BBVP/GamePlay$6$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$6$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$6$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$6$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$6$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->val$pint:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$6$1$1;)Lcom/kestrel/BBVP/GamePlay$6$1;
    .registers 2

    .prologue
    .line 1196
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$6$1;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 6
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1199
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->this$2:Lcom/kestrel/BBVP/GamePlay$6$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6$1;->access$0(Lcom/kestrel/BBVP/GamePlay$6$1;)Lcom/kestrel/BBVP/GamePlay$6;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->val$pint:I

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3}, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$6$1$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1209
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass6.AnonymousClass1.C00911.RunnableC00921 (com.kestrel.BBVP.GamePlay$6$1$1$1)
.class Lcom/kestrel/BBVP/GamePlay$6$1$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$6$1$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/kestrel/BBVP/GamePlay$6$1$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$6$1$1;ILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$6$1$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->val$pint:I

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1202
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$6$1$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6$1$1;->access$0(Lcom/kestrel/BBVP/GamePlay$6$1$1;)Lcom/kestrel/BBVP/GamePlay$6$1;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6$1;->access$0(Lcom/kestrel/BBVP/GamePlay$6$1;)Lcom/kestrel/BBVP/GamePlay$6;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->val$pint:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1203
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_2a

    .line 1204
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1205
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$1$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1207
    :cond_2a
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass6.AnonymousClass2 (com.kestrel.BBVP.GamePlay$6$2)
.class Lcom/kestrel/BBVP/GamePlay$6$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$6;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$6;

.field private final synthetic val$pint:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$6;I)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    .line 1225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1228
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_77

    .line 1229
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setVisible(Z)V

    .line 1230
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/16 v1, 0x31

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setCurrentTileIndex(I)V

    .line 1231
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->clearUpdateHandlers()V

    .line 1232
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$13(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->val$pint:I

    invoke-static {v1, v0, v2}, Lcom/kestrel/BBVP/GamePlay;->access$24(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/AnimatedSprite;I)V

    .line 1235
    :cond_77
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$6$2;->this$1:Lcom/kestrel/BBVP/GamePlay$6;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$6;->access$0(Lcom/kestrel/BBVP/GamePlay$6;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->sortChildren()V

    .line 1236
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass7 (com.kestrel.BBVP.GamePlay$7)
.class Lcom/kestrel/BBVP/GamePlay$7;
.super Lorg/anddev/andengine/entity/primitive/Rectangle;
.source "GamePlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field canmove:Z

.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field x:F

.field xx:F

.field y:F

.field yy:F


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;FFFFLorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 8
    .param p2, "$anonymous0"    # F
    .param p3, "$anonymous1"    # F
    .param p4, "$anonymous2"    # F
    .param p5, "$anonymous3"    # F

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$7;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p6, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1257
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/anddev/andengine/entity/primitive/Rectangle;-><init>(FFFF)V

    .line 1258
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    .line 1259
    invoke-virtual {p6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    .line 1260
    invoke-virtual {p6}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    return-void
.end method


# virtual methods
.method public onAreaTouched(Lorg/anddev/andengine/input/touch/TouchEvent;FF)Z
    .registers 11
    .param p1, "pSceneTouchEvent"    # Lorg/anddev/andengine/input/touch/TouchEvent;
    .param p2, "pTouchAreaLocalX"    # F
    .param p3, "pTouchAreaLocalY"    # F

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    const/high16 v2, -0x3d240000    # -110.0f

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v3, 0x42dc0000    # 110.0f

    .line 1264
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_2bc

    .line 1334
    :cond_f
    :goto_f
    return v6

    .line 1266
    :pswitch_10
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    if-nez v0, :cond_f

    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_f

    .line 1267
    iput-boolean v6, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    .line 1268
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    .line 1269
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    goto :goto_f

    .line 1273
    :pswitch_27
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_b4

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "heng1"

    if-ne v0, v1, :cond_b4

    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    if-eqz v0, :cond_b4

    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_b4

    .line 1274
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_79

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    sub-float/2addr v0, v1

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_79

    .line 1275
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1314
    :cond_61
    :goto_61
    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GamePlay$7;->getWidth()F

    move-result v1

    div-float/2addr v1, v4

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v1

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GamePlay$7;->getHeight()F

    move-result v2

    div-float/2addr v2, v4

    sub-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/kestrel/BBVP/GamePlay$7;->setPosition(FF)V

    goto :goto_f

    .line 1276
    :cond_79
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    add-float/2addr v1, v3

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_9c

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    sub-float/2addr v0, v1

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_9c

    .line 1277
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    add-float/2addr v1, v3

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto :goto_61

    .line 1281
    :cond_9c
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto :goto_61

    .line 1283
    :cond_b4
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_129

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "heng2"

    if-ne v0, v1, :cond_129

    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    if-eqz v0, :cond_129

    .line 1284
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_ec

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    sub-float/2addr v0, v1

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_ec

    .line 1285
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1286
    :cond_ec
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    sub-float/2addr v1, v3

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_110

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    sub-float/2addr v0, v1

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_110

    .line 1287
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    sub-float/2addr v1, v3

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1291
    :cond_110
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1293
    :cond_129
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_19e

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "shu1"

    if-ne v0, v1, :cond_19e

    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    if-eqz v0, :cond_19e

    .line 1294
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_161

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    sub-float/2addr v0, v1

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_161

    .line 1295
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1296
    :cond_161
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    add-float/2addr v1, v3

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_185

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    sub-float/2addr v0, v1

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_185

    .line 1297
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1301
    :cond_185
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1303
    :cond_19e
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "shu2"

    if-ne v0, v1, :cond_61

    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    if-eqz v0, :cond_61

    .line 1304
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1d6

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    sub-float/2addr v0, v1

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_1d6

    .line 1305
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1306
    :cond_1d6
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    sub-float/2addr v1, v3

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1fa

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    sub-float/2addr v0, v1

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_1fa

    .line 1307
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1311
    :cond_1fa
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_61

    .line 1317
    :pswitch_213
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-nez v0, :cond_f

    .line 1318
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->canmove:Z

    .line 1319
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/kestrel/BBVP/GamePlay$7;->setPosition(FF)V

    .line 1320
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "heng1"

    if-ne v0, v1, :cond_24e

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    sub-float/2addr v0, v1

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_24e

    .line 1321
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    add-float/2addr v1, v3

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_f

    .line 1322
    :cond_24e
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "heng2"

    if-ne v0, v1, :cond_26f

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->xx:F

    sub-float/2addr v0, v1

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_26f

    .line 1323
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    sub-float/2addr v1, v3

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_f

    .line 1324
    :cond_26f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "shu1"

    if-ne v0, v1, :cond_290

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    sub-float/2addr v0, v1

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_290

    .line 1325
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_f

    .line 1326
    :cond_290
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getUserData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "shu2"

    if-ne v0, v1, :cond_2b1

    invoke-virtual {p1}, Lorg/anddev/andengine/input/touch/TouchEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->yy:F

    sub-float/2addr v0, v1

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_2b1

    .line 1327
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_f

    .line 1329
    :cond_2b1
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$7;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$7;->x:F

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$7;->y:F

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    goto/16 :goto_f

    .line 1264
    :pswitch_data_2bc
    .packed-switch 0x0
        :pswitch_10
        :pswitch_213
        :pswitch_27
    .end packed-switch
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass8 (com.kestrel.BBVP.GamePlay$8)
.class Lcom/kestrel/BBVP/GamePlay$8;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$8;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1358
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$8;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 15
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
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    const/high16 v11, 0x3f800000    # 1.0f

    .line 1375
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1376
    iget-object v8, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v9, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v0, Lcom/kestrel/BBVP/GamePlay$8$2;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v5, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$pint1:I

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$pint2:I

    iget-object v7, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/kestrel/BBVP/GamePlay$8$2;-><init>(Lcom/kestrel/BBVP/GamePlay$8;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V

    const/4 v1, 0x1

    new-array v7, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v10, 0x0

    .line 1445
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ScaleModifier;

    const v2, 0x3ecccccd    # 0.4f

    const/4 v4, 0x0

    move v3, v11

    move v5, v11

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lorg/anddev/andengine/entity/modifier/ScaleModifier;-><init>(FFFFF)V

    aput-object v1, v7, v10

    invoke-direct {v9, v0, v7}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1376
    invoke-virtual {v8, v9}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1447
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$8;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 8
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
    .line 1361
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1362
    sget-boolean v0, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    if-eqz v0, :cond_1e

    .line 1363
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    new-instance v1, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    const v2, 0x3f666666    # 0.9f

    new-instance v3, Lcom/kestrel/BBVP/GamePlay$8$1;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$8;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-direct {v3, p0, v4}, Lcom/kestrel/BBVP/GamePlay$8$1;-><init>(Lcom/kestrel/BBVP/GamePlay$8;Lorg/anddev/andengine/entity/sprite/Sprite;)V

    invoke-direct {v1, v2, v3}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 1372
    :cond_1e
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass8.AnonymousClass1 (com.kestrel.BBVP.GamePlay$8$1)
.class Lcom/kestrel/BBVP/GamePlay$8$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$8;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$8;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$8;Lorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$8$1;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$8$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 8
    .param p1, "arg0"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 1366
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1367
    new-instance v1, Lorg/anddev/andengine/entity/modifier/MoveXModifier;

    const v2, 0x3e4ccccd    # 0.2f

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$8$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$8$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v4

    const/high16 v5, 0x42dc0000    # 110.0f

    add-float/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lorg/anddev/andengine/entity/modifier/MoveXModifier;-><init>(FFF)V

    .line 1366
    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1369
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass8.AnonymousClass2 (com.kestrel.BBVP.GamePlay$8$2)
.class Lcom/kestrel/BBVP/GamePlay$8$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$8;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$8;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$8;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 8

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p5, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$pint1:I

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$pint2:I

    iput-object p7, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2(Lcom/kestrel/BBVP/GamePlay$8$2;)Lcom/kestrel/BBVP/GamePlay$8;
    .registers 2

    .prologue
    .line 1376
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$8$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

    return-void
.end method

.method public onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
    .registers 16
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
    .line 1382
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    new-instance v0, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v3

    invoke-static {v3}, Lcom/kestrel/BBVP/GamePlay;->access$30(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-virtual {v3}, Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;->deepCopy()Lorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TiledTextureRegion;)V

    .line 1383
    .local v0, "glass":Lorg/anddev/andengine/entity/sprite/AnimatedSprite;
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x41300000    # 11.0f

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setPosition(FF)V

    .line 1384
    const/16 v1, 0xa

    new-array v1, v1, [J

    fill-array-data v1, :array_120

    const/4 v2, 0x0

    const/16 v3, 0x9

    const/4 v4, 0x0

    new-instance v5, Lcom/kestrel/BBVP/GamePlay$8$2$1;

    iget v6, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$pint1:I

    iget v7, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$pint2:I

    invoke-direct {v5, p0, v6, v7, v0}, Lcom/kestrel/BBVP/GamePlay$8$2$1;-><init>(Lcom/kestrel/BBVP/GamePlay$8$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual/range {v0 .. v5}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->animate([JIIILorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;)Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1401
    new-instance v10, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v11, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v12, 0x0

    .line 1402
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v9

    invoke-direct/range {v1 .. v9}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    aput-object v1, v11, v12

    const/4 v1, 0x1

    .line 1403
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {}, Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;->getInstance()Lorg/anddev/andengine/util/modifier/ease/EaseQuartIn;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFFLorg/anddev/andengine/util/modifier/ease/IEaseFunction;)V

    .line 1401
    aput-object v2, v11, v1

    invoke-direct {v10, v11}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1400
    invoke-virtual {v0, v10}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 1406
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setZIndex(I)V

    .line 1407
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 1408
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    if-lez v1, :cond_101

    .line 1409
    sget v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    sget v2, Lcom/kestrel/BBVP/PublicData;->missblood:I

    sub-int/2addr v1, v2

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1418
    :cond_b7
    :goto_b7
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 1419
    sget v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 1420
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1421
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v7

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$8$2$2;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v5, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v6, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/kestrel/BBVP/GamePlay$8$2$2;-><init>(Lcom/kestrel/BBVP/GamePlay$8$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v7, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1440
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setVisible(Z)V

    .line 1441
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setScaleCenterX(F)V

    .line 1442
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1443
    return-void

    .line 1411
    :cond_101
    const/4 v1, 0x0

    sput v1, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 1412
    sget-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    if-nez v1, :cond_b7

    .line 1413
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 1414
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kestrel/BBVP/GamePlay;->access$22(Lcom/kestrel/BBVP/GamePlay;Z)V

    .line 1415
    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2;->this$1:Lcom/kestrel/BBVP/GamePlay$8;

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GamePlay;->access$29(Lcom/kestrel/BBVP/GamePlay;)V

    goto :goto_b7

    .line 1384
    nop

    :array_120
    .array-data 8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/GamePlay$8$2;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 1379
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass8.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.GamePlay$8$2$1)
.class Lcom/kestrel/BBVP/GamePlay$8$2$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/entity/sprite/AnimatedSprite$IAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$8$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$8$2;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$8$2$1;)Lcom/kestrel/BBVP/GamePlay$8$2;
    .registers 2

    .prologue
    .line 1384
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 7
    .param p1, "arg0"    # Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .prologue
    .line 1387
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8$2;->access$2(Lcom/kestrel/BBVP/GamePlay$8$2;)Lcom/kestrel/BBVP/GamePlay$8;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;

    iget v2, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->val$pint1:I

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->val$pint2:I

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;-><init>(Lcom/kestrel/BBVP/GamePlay$8$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1398
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass8.AnonymousClass2.AnonymousClass1.RunnableC00931 (com.kestrel.BBVP.GamePlay$8$2$1$1)
.class Lcom/kestrel/BBVP/GamePlay$8$2$1$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$8$2$1;->onAnimationEnd(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/kestrel/BBVP/GamePlay$8$2$1;

.field private final synthetic val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$8$2$1;IILorg/anddev/andengine/entity/sprite/AnimatedSprite;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$8$2$1;

    iput p2, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$pint1:I

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$pint2:I

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    .line 1387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1390
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$8$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$8$2$1;)Lcom/kestrel/BBVP/GamePlay$8$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8$2;->access$2(Lcom/kestrel/BBVP/GamePlay$8$2;)Lcom/kestrel/BBVP/GamePlay$8;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$pint1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1391
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->this$3:Lcom/kestrel/BBVP/GamePlay$8$2$1;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8$2$1;->access$0(Lcom/kestrel/BBVP/GamePlay$8$2$1;)Lcom/kestrel/BBVP/GamePlay$8$2;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8$2;->access$2(Lcom/kestrel/BBVP/GamePlay$8$2;)Lcom/kestrel/BBVP/GamePlay$8;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$15(Lcom/kestrel/BBVP/GamePlay;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$pint2:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1392
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    if-eqz v0, :cond_45

    .line 1393
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->detachSelf()Z

    .line 1394
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$1$1;->val$glass:Lorg/anddev/andengine/entity/sprite/AnimatedSprite;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/AnimatedSprite;->setIgnoreUpdate(Z)V

    .line 1396
    :cond_45
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass8.AnonymousClass2.RunnableC00942 (com.kestrel.BBVP.GamePlay$8$2$2)
.class Lcom/kestrel/BBVP/GamePlay$8$2$2;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$8$2;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$8$2;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1421
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1424
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1425
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1426
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1428
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1429
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1430
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1432
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_2b

    .line 1433
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1434
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1436
    :cond_2b
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1437
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->this$2:Lcom/kestrel/BBVP/GamePlay$8$2;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8$2;->access$2(Lcom/kestrel/BBVP/GamePlay$8$2;)Lcom/kestrel/BBVP/GamePlay$8;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$8;->access$2(Lcom/kestrel/BBVP/GamePlay$8;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$8$2$2;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1438
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass9 (com.kestrel.BBVP.GamePlay$9)
.class Lcom/kestrel/BBVP/GamePlay$9;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/IUpdateHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay;->loadlianxian(Lorg/anddev/andengine/entity/sprite/AnimatedSprite;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/GamePlay;

.field private final synthetic val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$pint1:I

.field private final synthetic val$pint2:I

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$x:F


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;FLorg/anddev/andengine/entity/primitive/Rectangle;Lorg/anddev/andengine/entity/sprite/Sprite;IILorg/anddev/andengine/entity/sprite/Sprite;)V
    .registers 9

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$9;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p3, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$x:F

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    iput-object p5, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput p6, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$pint1:I

    iput p7, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$pint2:I

    iput-object p8, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    .line 1453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/GamePlay$9;)Lcom/kestrel/BBVP/GamePlay;
    .registers 2

    .prologue
    .line 1453
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->this$0:Lcom/kestrel/BBVP/GamePlay;

    return-object v0
.end method


# virtual methods
.method public onUpdate(F)V
    .registers 8
    .param p1, "arg0"    # F

    .prologue
    const/high16 v2, 0x42dc0000    # 110.0f

    .line 1459
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$x:F

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_57

    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 1460
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1461
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v1, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$x:F

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/entity/sprite/Sprite;->setPosition(FF)V

    .line 1462
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->this$0:Lcom/kestrel/BBVP/GamePlay;

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget v3, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$pint1:I

    iget v4, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$pint2:I

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/kestrel/BBVP/GamePlay;->access$32(Lcom/kestrel/BBVP/GamePlay;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;III)V

    .line 1463
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$kuang1:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->clearUpdateHandlers()V

    .line 1464
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9;->this$0:Lcom/kestrel/BBVP/GamePlay;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$0(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    new-instance v1, Lcom/kestrel/BBVP/GamePlay$9$1;

    iget-object v2, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v3, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iget-object v4, p0, Lcom/kestrel/BBVP/GamePlay$9;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/kestrel/BBVP/GamePlay$9$1;-><init>(Lcom/kestrel/BBVP/GamePlay$9;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/engine/Engine;->runOnUpdateThread(Ljava/lang/Runnable;)V

    .line 1482
    :cond_57
    return-void
.end method

.method public reset()V
    .registers 1

    .prologue
    .line 1456
    return-void
.end method

###### Class com.kestrel.BBVP.GamePlay.AnonymousClass9.AnonymousClass1 (com.kestrel.BBVP.GamePlay$9$1)
.class Lcom/kestrel/BBVP/GamePlay$9$1;
.super Ljava/lang/Object;
.source "GamePlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/GamePlay$9;->onUpdate(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/GamePlay$9;

.field private final synthetic val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

.field private final synthetic val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

.field private final synthetic val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/GamePlay$9;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/sprite/Sprite;Lorg/anddev/andengine/entity/primitive/Rectangle;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->this$1:Lcom/kestrel/BBVP/GamePlay$9;

    iput-object p2, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p3, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    iput-object p4, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    .line 1464
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1468
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_f

    .line 1469
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1470
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$slash:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1472
    :cond_f
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    if-eqz v0, :cond_1d

    .line 1473
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/sprite/Sprite;->detachSelf()Z

    .line 1474
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$movebutton:Lorg/anddev/andengine/entity/sprite/Sprite;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/sprite/Sprite;->setIgnoreUpdate(Z)V

    .line 1476
    :cond_1d
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/primitive/Rectangle;->setIgnoreUpdate(Z)V

    .line 1477
    iget-object v0, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->this$1:Lcom/kestrel/BBVP/GamePlay$9;

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay$9;->access$0(Lcom/kestrel/BBVP/GamePlay$9;)Lcom/kestrel/BBVP/GamePlay;

    move-result-object v0

    invoke-static {v0}, Lcom/kestrel/BBVP/GamePlay;->access$31(Lcom/kestrel/BBVP/GamePlay;)Lorg/anddev/andengine/entity/scene/Scene;

    move-result-object v0

    iget-object v1, p0, Lcom/kestrel/BBVP/GamePlay$9$1;->val$rec:Lorg/anddev/andengine/entity/primitive/Rectangle;

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/entity/scene/Scene;->unregisterTouchArea(Lorg/anddev/andengine/entity/scene/Scene$ITouchArea;)Z

    .line 1479
    return-void
.end method
