###### Class org.anddev.andengine.engine.options.EngineOptions (org.anddev.andengine.engine.options.EngineOptions)
.class public Lorg/anddev/andengine/engine/options/EngineOptions;
.super Ljava/lang/Object;
.source "EngineOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;
    }
.end annotation


# instance fields
.field private final mCamera:Lorg/anddev/andengine/engine/camera/Camera;

.field private final mFullscreen:Z

.field private mNeedsMusic:Z

.field private mNeedsSound:Z

.field private final mRenderOptions:Lorg/anddev/andengine/engine/options/RenderOptions;

.field private final mResolutionPolicy:Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;

.field private final mScreenOrientation:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

.field private final mTouchOptions:Lorg/anddev/andengine/engine/options/TouchOptions;

.field private mUpdateThreadPriority:I

.field private mWakeLockOptions:Lorg/anddev/andengine/engine/options/WakeLockOptions;


# direct methods
.method public constructor <init>(ZLorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;Lorg/anddev/andengine/engine/camera/Camera;)V
    .registers 6
    .param p1, "pFullscreen"    # Z
    .param p2, "pScreenOrientation"    # Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;
    .param p3, "pResolutionPolicy"    # Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;
    .param p4, "pCamera"    # Lorg/anddev/andengine/engine/camera/Camera;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lorg/anddev/andengine/engine/options/TouchOptions;

    invoke-direct {v0}, Lorg/anddev/andengine/engine/options/TouchOptions;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mTouchOptions:Lorg/anddev/andengine/engine/options/TouchOptions;

    .line 28
    new-instance v0, Lorg/anddev/andengine/engine/options/RenderOptions;

    invoke-direct {v0}, Lorg/anddev/andengine/engine/options/RenderOptions;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mRenderOptions:Lorg/anddev/andengine/engine/options/RenderOptions;

    .line 32
    sget-object v0, Lorg/anddev/andengine/engine/options/WakeLockOptions;->SCREEN_BRIGHT:Lorg/anddev/andengine/engine/options/WakeLockOptions;

    iput-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mWakeLockOptions:Lorg/anddev/andengine/engine/options/WakeLockOptions;

    .line 33
    const/4 v0, 0x0

    iput v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mUpdateThreadPriority:I

    .line 40
    iput-boolean p1, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mFullscreen:Z

    .line 41
    iput-object p2, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mScreenOrientation:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    .line 42
    iput-object p3, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mResolutionPolicy:Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;

    .line 43
    iput-object p4, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mCamera:Lorg/anddev/andengine/engine/camera/Camera;

    .line 44
    return-void
.end method


# virtual methods
.method public getCamera()Lorg/anddev/andengine/engine/camera/Camera;
    .registers 2

    .prologue
    .line 71
    iget-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mCamera:Lorg/anddev/andengine/engine/camera/Camera;

    return-object v0
.end method

.method public getRenderOptions()Lorg/anddev/andengine/engine/options/RenderOptions;
    .registers 2

    .prologue
    .line 55
    iget-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mRenderOptions:Lorg/anddev/andengine/engine/options/RenderOptions;

    return-object v0
.end method

.method public getResolutionPolicy()Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;
    .registers 2

    .prologue
    .line 67
    iget-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mResolutionPolicy:Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;

    return-object v0
.end method

.method public getScreenOrientation()Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mScreenOrientation:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    return-object v0
.end method

.method public getTouchOptions()Lorg/anddev/andengine/engine/options/TouchOptions;
    .registers 2

    .prologue
    .line 51
    iget-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mTouchOptions:Lorg/anddev/andengine/engine/options/TouchOptions;

    return-object v0
.end method

.method public getUpdateThreadPriority()I
    .registers 2

    .prologue
    .line 75
    iget v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mUpdateThreadPriority:I

    return v0
.end method

.method public getWakeLockOptions()Lorg/anddev/andengine/engine/options/WakeLockOptions;
    .registers 2

    .prologue
    .line 104
    iget-object v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mWakeLockOptions:Lorg/anddev/andengine/engine/options/WakeLockOptions;

    return-object v0
.end method

.method public isFullscreen()Z
    .registers 2

    .prologue
    .line 59
    iget-boolean v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mFullscreen:Z

    return v0
.end method

.method public needsMusic()Z
    .registers 2

    .prologue
    .line 95
    iget-boolean v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mNeedsMusic:Z

    return v0
.end method

.method public needsSound()Z
    .registers 2

    .prologue
    .line 86
    iget-boolean v0, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mNeedsSound:Z

    return v0
.end method

.method public setNeedsMusic(Z)Lorg/anddev/andengine/engine/options/EngineOptions;
    .registers 2
    .param p1, "pNeedsMusic"    # Z

    .prologue
    .line 99
    iput-boolean p1, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mNeedsMusic:Z

    .line 100
    return-object p0
.end method

.method public setNeedsSound(Z)Lorg/anddev/andengine/engine/options/EngineOptions;
    .registers 2
    .param p1, "pNeedsSound"    # Z

    .prologue
    .line 90
    iput-boolean p1, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mNeedsSound:Z

    .line 91
    return-object p0
.end method

.method public setUpdateThreadPriority(I)V
    .registers 2
    .param p1, "pUpdateThreadPriority"    # I

    .prologue
    .line 82
    iput p1, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mUpdateThreadPriority:I

    .line 83
    return-void
.end method

.method public setWakeLockOptions(Lorg/anddev/andengine/engine/options/WakeLockOptions;)Lorg/anddev/andengine/engine/options/EngineOptions;
    .registers 2
    .param p1, "pWakeLockOptions"    # Lorg/anddev/andengine/engine/options/WakeLockOptions;

    .prologue
    .line 108
    iput-object p1, p0, Lorg/anddev/andengine/engine/options/EngineOptions;->mWakeLockOptions:Lorg/anddev/andengine/engine/options/WakeLockOptions;

    .line 109
    return-object p0
.end method

###### Class org.anddev.andengine.engine.options.EngineOptions.ScreenOrientation (org.anddev.andengine.engine.options.EngineOptions$ScreenOrientation)
.class public final enum Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;
.super Ljava/lang/Enum;
.source "EngineOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/engine/options/EngineOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ScreenOrientation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

.field public static final enum LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

.field public static final enum PORTRAIT:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 125
    new-instance v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    const-string v1, "LANDSCAPE"

    invoke-direct {v0, v1, v2}, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;-><init>(Ljava/lang/String;I)V

    .line 129
    sput-object v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    .line 130
    new-instance v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    const-string v1, "PORTRAIT"

    invoke-direct {v0, v1, v3}, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->PORTRAIT:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    .line 124
    const/4 v0, 0x2

    new-array v0, v0, [Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    sget-object v1, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->LANDSCAPE:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    aput-object v1, v0, v2

    sget-object v1, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->PORTRAIT:Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    aput-object v1, v0, v3

    sput-object v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->ENUM$VALUES:[Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .prologue
    .line 124
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;
    .registers 2

    .prologue
    .line 1
    const-class v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    return-object v0
.end method

.method public static values()[Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;->ENUM$VALUES:[Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    array-length v1, v0

    new-array v2, v1, [Lorg/anddev/andengine/engine/options/EngineOptions$ScreenOrientation;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
