###### Class com.kestrel.BBVP.Main (com.kestrel.BBVP.Main)
.class public Lcom/kestrel/BBVP/Main;
.super Lorg/anddev/andengine/ui/activity/BaseGameActivity;
.source "Main.java"


# static fields
.field private static final CAMERA_HEIGHT:I = 0x1e0

.field private static final CAMERA_WIDTH:I = 0x320


# instance fields
.field private _scene:Lorg/anddev/andengine/entity/scene/Scene;

.field private logoTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

.field private mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

.field private mlogo:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Lorg/anddev/andengine/ui/activity/BaseGameActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete()V
    .registers 1

    .prologue
    .line 46
    return-void
.end method

.method public onLoadEngine()Lorg/anddev/andengine/engine/Engine;
    .registers 9

    .prologue
    const/high16 v7, 0x44480000    # 800.0f

    const/high16 v5, 0x43f00000    # 480.0f

    const/4 v3, 0x0

    const/4 v6, 0x1

    .line 50
    new-instance v2, Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v3, v3, v7, v5}, Lorg/anddev/andengine/engine/camera/Camera;-><init>(FFFF)V

    iput-object v2, p0, Lcom/kestrel/BBVP/Main;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    .line 52
    new-instance v1, Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lorg/anddev/andengine/engine/options/EngineOptions;

    sget-object v3, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    new-instance v4, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;

    invoke-direct {v4, v7, v5}, Lorg/anddev/andengine/engine/options/resolutionpolicy/RatioResolutionPolicy;-><init>(FF)V

    iget-object v5, p0, Lcom/kestrel/BBVP/Main;->mBoundChaseCamera:Lorg/anddev/andengine/engine/camera/Camera;

    invoke-direct {v2, v6, v3, v4, v5}, Lorg/anddev/andengine/engine/options/EngineOptions;-><init>(ZLorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;Lorg/anddev/andengine/engine/camera/Camera;)V

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsMusic(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-virtual {v2, v6}, Lorg/anddev/andengine/engine/options/EngineOptions;->setNeedsSound(Z)Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/anddev/andengine/engine/Engine;-><init>(Lorg/anddev/andengine/engine/options/EngineOptions;)V

    .line 54
    .local v1, "engine":Lorg/anddev/andengine/engine/Engine;
    :try_start_28
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 55
    new-instance v2, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;

    invoke-direct {v2}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouchController;-><init>()V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->setTouchController(Lorg/anddev/andengine/input/touch/controller/ITouchController;)V

    .line 56
    invoke-static {p0}, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->isSupportedDistinct(Landroid/content/Context;)Z

    .line 65
    :goto_39
    return-object v1

    .line 60
    :cond_3a
    const-string v2, "Sorry your device does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_44
    .catch Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException; {:try_start_28 .. :try_end_44} :catch_45

    goto :goto_39

    .line 62
    :catch_45
    move-exception v0

    .line 63
    .local v0, "e":Lorg/anddev/andengine/extension/input/touch/exception/MultiTouchException;
    const-string v2, "Sorry your Android Version does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations."

    invoke-static {p0, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_39
.end method

.method public onLoadResources()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 70
    const-string v0, "gfx/"

    invoke-static {v0}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 71
    const-string v0, "mfx/"

    invoke-static {v0}, Lorg/anddev/andengine/audio/music/MusicFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 72
    const-string v0, "mfx/"

    invoke-static {v0}, Lorg/anddev/andengine/audio/sound/SoundFactory;->setAssetBasePath(Ljava/lang/String;)V

    .line 74
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const/16 v1, 0x400

    const/16 v2, 0x200

    sget-object v3, Lorg/anddev/andengine/opengl/texture/TextureOptions;->BILINEAR_PREMULTIPLYALPHA:Lorg/anddev/andengine/opengl/texture/TextureOptions;

    invoke-direct {v0, v1, v2, v3}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;-><init>(IILorg/anddev/andengine/opengl/texture/TextureOptions;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/Main;->mlogo:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    .line 75
    iget-object v0, p0, Lcom/kestrel/BBVP/Main;->mlogo:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    const-string v1, "logo.png"

    invoke-static {v0, p0, v1, v4, v4}, Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlasTextureRegionFactory;->createFromAsset(Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;Landroid/content/Context;Ljava/lang/String;II)Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/Main;->logoTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    .line 77
    iget-object v0, p0, Lcom/kestrel/BBVP/Main;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getTextureManager()Lorg/anddev/andengine/opengl/texture/TextureManager;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lorg/anddev/andengine/opengl/texture/ITexture;

    iget-object v2, p0, Lcom/kestrel/BBVP/Main;->mlogo:Lorg/anddev/andengine/opengl/texture/atlas/bitmap/BitmapTextureAtlas;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/opengl/texture/TextureManager;->loadTextures([Lorg/anddev/andengine/opengl/texture/ITexture;)V

    .line 78
    return-void
.end method

.method public onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
    .registers 18

    .prologue
    .line 82
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Main;->mEngine:Lorg/anddev/andengine/engine/Engine;

    new-instance v2, Lorg/anddev/andengine/entity/util/FPSLogger;

    invoke-direct {v2}, Lorg/anddev/andengine/entity/util/FPSLogger;-><init>()V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/engine/Engine;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 83
    new-instance v1, Lorg/anddev/andengine/entity/scene/Scene;

    invoke-direct {v1}, Lorg/anddev/andengine/entity/scene/Scene;-><init>()V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/kestrel/BBVP/Main;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    .line 84
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Main;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    new-instance v2, Lorg/anddev/andengine/entity/scene/background/ColorBackground;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/scene/background/ColorBackground;-><init>(FFF)V

    invoke-virtual {v1, v2}, Lorg/anddev/andengine/entity/scene/Scene;->setBackground(Lorg/anddev/andengine/entity/scene/background/IBackground;)V

    .line 86
    new-instance v9, Lorg/anddev/andengine/entity/sprite/Sprite;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/kestrel/BBVP/Main;->logoTextureRegion:Lorg/anddev/andengine/opengl/texture/region/TextureRegion;

    invoke-direct {v9, v1, v2, v3}, Lorg/anddev/andengine/entity/sprite/Sprite;-><init>(FFLorg/anddev/andengine/opengl/texture/region/TextureRegion;)V

    .line 87
    .local v9, "logo":Lorg/anddev/andengine/entity/sprite/Sprite;
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v9, v1, v2, v3, v4}, Lorg/anddev/andengine/entity/sprite/Sprite;->setColor(FFFF)V

    .line 88
    new-instance v10, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;

    new-instance v11, Lcom/kestrel/BBVP/Main$1;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Lcom/kestrel/BBVP/Main$1;-><init>(Lcom/kestrel/BBVP/Main;)V

    const/4 v1, 0x3

    new-array v12, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v13, 0x0

    .line 101
    new-instance v14, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 102
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v15, v16

    const/4 v1, 0x1

    .line 103
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 101
    aput-object v2, v15, v1

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v14, v12, v13

    const/4 v1, 0x1

    .line 105
    new-instance v2, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v3, 0x1

    new-array v3, v3, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/4 v4, 0x0

    .line 106
    new-instance v5, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 105
    aput-object v5, v3, v4

    invoke-direct {v2, v3}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v2, v12, v1

    const/4 v13, 0x2

    .line 108
    new-instance v14, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;

    const/4 v1, 0x2

    new-array v15, v1, [Lorg/anddev/andengine/entity/modifier/IEntityModifier;

    const/16 v16, 0x0

    .line 109
    new-instance v1, Lorg/anddev/andengine/entity/modifier/ColorModifier;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lorg/anddev/andengine/entity/modifier/ColorModifier;-><init>(FFFFFFF)V

    aput-object v1, v15, v16

    const/4 v1, 0x1

    .line 110
    new-instance v2, Lorg/anddev/andengine/entity/modifier/AlphaModifier;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lorg/anddev/andengine/entity/modifier/AlphaModifier;-><init>(FFF)V

    .line 108
    aput-object v2, v15, v1

    invoke-direct {v14, v15}, Lorg/anddev/andengine/entity/modifier/ParallelEntityModifier;-><init>([Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    aput-object v14, v12, v13

    invoke-direct {v10, v11, v12}, Lorg/anddev/andengine/entity/modifier/SequenceEntityModifier;-><init>(Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;[Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 88
    invoke-virtual {v9, v10}, Lorg/anddev/andengine/entity/sprite/Sprite;->registerEntityModifier(Lorg/anddev/andengine/entity/modifier/IEntityModifier;)V

    .line 113
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Main;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v1, v9}, Lorg/anddev/andengine/entity/scene/Scene;->attachChild(Lorg/anddev/andengine/entity/IEntity;)V

    .line 114
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/kestrel/BBVP/Main;->_scene:Lorg/anddev/andengine/entity/scene/Scene;

    return-object v1
.end method

###### Class com.kestrel.BBVP.Main.AnonymousClass1 (com.kestrel.BBVP.Main$1)
.class Lcom/kestrel/BBVP/Main$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Lorg/anddev/andengine/entity/modifier/IEntityModifier$IEntityModifierListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/Main;->onLoadScene()Lorg/anddev/andengine/entity/scene/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/Main;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/Main;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/Main$1;->this$0:Lcom/kestrel/BBVP/Main;

    .line 88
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

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/Main$1;->onModifierFinished(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 95
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 96
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/kestrel/BBVP/Main$1;->this$0:Lcom/kestrel/BBVP/Main;

    const-class v2, Lcom/kestrel/BBVP/Title;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 97
    iget-object v1, p0, Lcom/kestrel/BBVP/Main$1;->this$0:Lcom/kestrel/BBVP/Main;

    invoke-virtual {v1, v0}, Lcom/kestrel/BBVP/Main;->startActivity(Landroid/content/Intent;)V

    .line 98
    iget-object v1, p0, Lcom/kestrel/BBVP/Main$1;->this$0:Lcom/kestrel/BBVP/Main;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/Main;->finish()V

    .line 99
    return-void
.end method

.method public bridge synthetic onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/util/modifier/IModifier;

    check-cast p2, Lorg/anddev/andengine/entity/IEntity;

    invoke-virtual {p0, p1, p2}, Lcom/kestrel/BBVP/Main$1;->onModifierStarted(Lorg/anddev/andengine/util/modifier/IModifier;Lorg/anddev/andengine/entity/IEntity;)V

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
    .line 91
    .local p1, "arg0":Lorg/anddev/andengine/util/modifier/IModifier;, "Lorg/anddev/andengine/util/modifier/IModifier<Lorg/anddev/andengine/entity/IEntity;>;"
    return-void
.end method
