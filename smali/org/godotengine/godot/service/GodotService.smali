###### Class org.godotengine.godot.service.GodotService (org.godotengine.godot.service.GodotService)
.class public Lorg/godotengine/godot/service/GodotService;
.super Landroid/app/Service;
.source "GodotService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/service/GodotService$Companion;,
        Lorg/godotengine/godot/service/GodotService$EngineError;,
        Lorg/godotengine/godot/service/GodotService$EngineStatus;,
        Lorg/godotengine/godot/service/GodotService$GodotServiceHost;,
        Lorg/godotengine/godot/service/GodotService$IncomingHandler;,
        Lorg/godotengine/godot/service/GodotService$RemoteListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u000b\u0008\u0016\u0018\u0000 /2\u00020\u0001:\u0006/01234B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0016\u001a\u00020\u0017H\u0016J\"\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u00192\u0006\u0010\u001d\u001a\u00020\u0019H\u0016J\u0016\u0010\u001e\u001a\u00020\u00172\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00060 H\u0015J\u0008\u0010!\u001a\u00020\"H\u0002J\u0008\u0010#\u001a\u00020\u0017H\u0016J\u0008\u0010$\u001a\u00020\u0017H\u0002J\u0014\u0010%\u001a\u0004\u0018\u00010&2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0016J\u0012\u0010\'\u001a\u00020\"2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0016J\u001f\u0010(\u001a\u0004\u0018\u00010)2\u000e\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010*H\u0002\u00a2\u0006\u0002\u0010+J\u0008\u0010,\u001a\u00020\u0017H\u0002J\u0008\u0010-\u001a\u00020\u0017H\u0002J\u0008\u0010.\u001a\u00020\u0017H\u0002R\u001e\u0010\u0004\u001a\u0012\u0012\u0004\u0012\u00020\u00060\u0005j\u0008\u0012\u0004\u0012\u00020\u0006`\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000c\u001a\u00060\rR\u00020\u0000X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0012\u0010\u0013\u001a\u0004\u0008\u0010\u0010\u0011R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00065"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "commandLineParams",
        "Ljava/util/ArrayList;",
        "",
        "Lkotlin/collections/ArrayList;",
        "handler",
        "Lorg/godotengine/godot/service/GodotService$IncomingHandler;",
        "messenger",
        "Landroid/os/Messenger;",
        "godotHost",
        "Lorg/godotengine/godot/service/GodotService$GodotServiceHost;",
        "godot",
        "Lorg/godotengine/godot/Godot;",
        "getGodot",
        "()Lorg/godotengine/godot/Godot;",
        "godot$delegate",
        "Lkotlin/Lazy;",
        "listener",
        "Lorg/godotengine/godot/service/GodotService$RemoteListener;",
        "onCreate",
        "",
        "onStartCommand",
        "",
        "intent",
        "Landroid/content/Intent;",
        "flags",
        "startId",
        "updateCommandLineParams",
        "args",
        "",
        "performEngineInitialization",
        "",
        "onDestroy",
        "forceQuitService",
        "onBind",
        "Landroid/os/IBinder;",
        "onUnbind",
        "initEngine",
        "Landroid/widget/FrameLayout;",
        "",
        "([Ljava/lang/String;)Landroid/widget/FrameLayout;",
        "startEngine",
        "stopEngine",
        "destroyEngine",
        "Companion",
        "EngineStatus",
        "EngineError",
        "RemoteListener",
        "IncomingHandler",
        "GodotServiceHost",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lorg/godotengine/godot/service/GodotService$Companion;

.field public static final EXTRA_MSG_PAYLOAD:Ljava/lang/String; = "extraMsgPayload"

.field public static final KEY_COMMAND_LINE_PARAMETERS:Ljava/lang/String; = "commandLineParameters"

.field public static final KEY_DISPLAY_ID:Ljava/lang/String; = "displayId"

.field public static final KEY_ENGINE_ERROR:Ljava/lang/String; = "engineError"

.field public static final KEY_ENGINE_STATUS:Ljava/lang/String; = "engineStatus"

.field public static final KEY_HEIGHT:Ljava/lang/String; = "height"

.field public static final KEY_HOST_TOKEN:Ljava/lang/String; = "hostToken"

.field public static final KEY_SURFACE_PACKAGE:Ljava/lang/String; = "surfacePackage"

.field public static final KEY_WIDTH:Ljava/lang/String; = "width"

.field public static final MSG_DESTROY_ENGINE:I = 0x3

.field public static final MSG_ENGINE_ERROR:I = 0x64

.field public static final MSG_ENGINE_RESTART_REQUESTED:I = 0x66

.field public static final MSG_ENGINE_STATUS_UPDATE:I = 0x65

.field public static final MSG_INIT_ENGINE:I = 0x0

.field public static final MSG_START_ENGINE:I = 0x1

.field public static final MSG_STOP_ENGINE:I = 0x2

.field public static final MSG_WRAP_ENGINE_WITH_SCVH:I = 0x4

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final commandLineParams:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final godot$delegate:Lkotlin/Lazy;

.field private final godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

.field private final handler:Lorg/godotengine/godot/service/GodotService$IncomingHandler;

.field private listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

.field private final messenger:Landroid/os/Messenger;


# direct methods
.method public static synthetic $r8$lambda$GvjxDZx2LxpiDaDdLJObqoDnRro(Lorg/godotengine/godot/service/GodotService;)V
    .registers 1

    invoke-static {p0}, Lorg/godotengine/godot/service/GodotService;->performEngineInitialization$lambda$1(Lorg/godotengine/godot/service/GodotService;)V

    return-void
.end method

.method public static synthetic $r8$lambda$saeniqcn7l7bKUdVAjb3uUcaipg(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;
    .registers 1

    invoke-static {p0}, Lorg/godotengine/godot/service/GodotService;->godot_delegate$lambda$0(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/service/GodotService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/service/GodotService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService;->Companion:Lorg/godotengine/godot/service/GodotService$Companion;

    .line 68
    const-class v0, Lorg/godotengine/godot/service/GodotService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 65
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 288
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/godotengine/godot/service/GodotService;->commandLineParams:Ljava/util/ArrayList;

    .line 289
    new-instance v0, Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object v0, p0, Lorg/godotengine/godot/service/GodotService;->handler:Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    .line 290
    new-instance v0, Landroid/os/Messenger;

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->handler:Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    check-cast v1, Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/godotengine/godot/service/GodotService;->messenger:Landroid/os/Messenger;

    .line 291
    new-instance v0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    invoke-direct {v0, p0}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;-><init>(Lorg/godotengine/godot/service/GodotService;)V

    iput-object v0, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    .line 293
    new-instance v0, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda0;-><init>(Lorg/godotengine/godot/service/GodotService;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/service/GodotService;->godot$delegate:Lkotlin/Lazy;

    .line 65
    return-void
.end method

.method public static final synthetic access$destroyEngine(Lorg/godotengine/godot/service/GodotService;)V
    .registers 1
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->destroyEngine()V

    return-void
.end method

.method public static final synthetic access$forceQuitService(Lorg/godotengine/godot/service/GodotService;)V
    .registers 1
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->forceQuitService()V

    return-void
.end method

.method public static final synthetic access$getCommandLineParams$p(Lorg/godotengine/godot/service/GodotService;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->commandLineParams:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static final synthetic access$getGodot(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getHandler$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$IncomingHandler;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->handler:Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    return-object v0
.end method

.method public static final synthetic access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    return-object v0
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 65
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$initEngine(Lorg/godotengine/godot/service/GodotService;[Ljava/lang/String;)Landroid/widget/FrameLayout;
    .registers 3
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;
    .param p1, "args"    # [Ljava/lang/String;

    .line 65
    invoke-direct {p0, p1}, Lorg/godotengine/godot/service/GodotService;->initEngine([Ljava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$setListener$p(Lorg/godotengine/godot/service/GodotService;Lorg/godotengine/godot/service/GodotService$RemoteListener;)V
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;
    .param p1, "<set-?>"    # Lorg/godotengine/godot/service/GodotService$RemoteListener;

    .line 65
    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    return-void
.end method

.method public static final synthetic access$startEngine(Lorg/godotengine/godot/service/GodotService;)V
    .registers 1
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->startEngine()V

    return-void
.end method

.method public static final synthetic access$stopEngine(Lorg/godotengine/godot/service/GodotService;)V
    .registers 1
    .param p0, "$this"    # Lorg/godotengine/godot/service/GodotService;

    .line 65
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->stopEngine()V

    return-void
.end method

.method private final destroyEngine()V
    .registers 5

    .line 416
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/godotengine/godot/Godot;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_b

    .line 417
    return-void

    .line 420
    :cond_b
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/Godot;->onDestroy(Lorg/godotengine/godot/GodotHost;)V

    .line 422
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    sget-object v2, Lorg/godotengine/godot/service/GodotService$EngineStatus;->DESTROYED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const/4 v3, 0x2

    invoke-static {v0, v2, v1, v3, v1}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 423
    :cond_21
    iput-object v1, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    .line 424
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->forceQuitService()V

    .line 425
    return-void
.end method

.method private final forceQuitService()V
    .registers 3

    .line 352
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "Force quitting service"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    invoke-virtual {p0}, Lorg/godotengine/godot/service/GodotService;->stopSelf()V

    .line 354
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 355
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exit(I)V

    .line 356
    return-void
.end method

.method private final getGodot()Lorg/godotengine/godot/Godot;
    .registers 2

    .line 293
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->godot$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/Godot;

    return-object v0
.end method

.method private static final godot_delegate$lambda$0(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;
    .registers 4
    .param p0, "this$0"    # Lorg/godotengine/godot/service/GodotService;

    .line 293
    sget-object v0, Lorg/godotengine/godot/Godot;->Companion:Lorg/godotengine/godot/Godot$Companion;

    invoke-virtual {p0}, Lorg/godotengine/godot/service/GodotService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/Godot$Companion;->getInstance(Landroid/content/Context;)Lorg/godotengine/godot/Godot;

    move-result-object v0

    return-object v0
.end method

.method private final initEngine([Ljava/lang/String;)Landroid/widget/FrameLayout;
    .registers 7
    .param p1, "args"    # [Ljava/lang/String;

    .line 366
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/godotengine/godot/Godot;->isInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_37

    .line 367
    const/4 v0, 0x1

    if-eqz p1, :cond_19

    array-length v2, p1

    const/4 v3, 0x0

    if-nez v2, :cond_14

    move v2, v0

    goto :goto_15

    :cond_14
    move v2, v3

    :goto_15
    if-eqz v2, :cond_18

    goto :goto_19

    :cond_18
    move v0, v3

    :cond_19
    :goto_19
    if-nez v0, :cond_22

    .line 368
    invoke-static {p1}, Lkotlin/collections/ArraysKt;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/godotengine/godot/service/GodotService;->updateCommandLineParams(Ljava/util/List;)V

    .line 371
    :cond_22
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->performEngineInitialization()Z

    move-result v0

    if-nez v0, :cond_30

    .line 372
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to initialize Godot engine"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    return-object v1

    .line 375
    :cond_30
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v2, "Engine initialization complete!"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    :cond_37
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/godotengine/godot/Godot;->getContainerLayout$lib_templateDebug()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 379
    .local v0, "godotContainerLayout":Landroid/widget/FrameLayout;
    const/4 v2, 0x2

    if-nez v0, :cond_4c

    .line 380
    iget-object v3, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    if-eqz v3, :cond_5c

    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineError;->INIT_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-static {v3, v4, v1, v2, v1}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineError$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;ILjava/lang/Object;)V

    goto :goto_5c

    .line 382
    :cond_4c
    sget-object v3, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v4, "Initialized Godot engine"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    iget-object v3, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    if-eqz v3, :cond_5c

    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineStatus;->INITIALIZED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-static {v3, v4, v1, v2, v1}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 386
    :cond_5c
    :goto_5c
    return-object v0
.end method

.method private final performEngineInitialization()Z
    .registers 6

    .line 321
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "Performing engine initialization"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    nop

    .line 324
    :try_start_8
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    iget-object v2, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->getCommandLine()Ljava/util/ArrayList;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iget-object v3, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->getHostPlugins(Lorg/godotengine/godot/Godot;)Ljava/util/Set;

    move-result-object v3

    const-string v4, "getHostPlugins(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, v3}, Lorg/godotengine/godot/Godot;->initEngine(Lorg/godotengine/godot/GodotHost;Ljava/util/List;Ljava/util/Set;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 328
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2, v3}, Lorg/godotengine/godot/Godot;->onInitRenderView$default(Lorg/godotengine/godot/Godot;Lorg/godotengine/godot/GodotHost;Landroid/widget/FrameLayout;ILjava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_3f

    .line 331
    const/4 v0, 0x1

    return v0

    .line 329
    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unable to initialize engine render view"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 325
    :cond_47
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unable to initialize Godot engine layer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4f
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_4f} :catch_4f

    .line 332
    :catch_4f
    move-exception v0

    .line 333
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v1, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v2, "Engine initialization failed"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 334
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 336
    sget v1, Lorg/godotengine/godot/R$string;->error_engine_setup_message:I

    invoke-virtual {p0, v1}, Lorg/godotengine/godot/service/GodotService;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_74

    .line 338
    :cond_6d
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 334
    :goto_74
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 340
    .local v1, "errorMessage":Ljava/lang/String;
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v2

    sget v3, Lorg/godotengine/godot/R$string;->text_error_title:I

    invoke-virtual {p0, v3}, Lorg/godotengine/godot/service/GodotService;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda1;-><init>(Lorg/godotengine/godot/service/GodotService;)V

    invoke-virtual {v2, v1, v3, v4}, Lorg/godotengine/godot/Godot;->alert(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 341
    const/4 v2, 0x0

    return v2
.end method

.method private static final performEngineInitialization$lambda$1(Lorg/godotengine/godot/service/GodotService;)V
    .registers 4
    .param p0, "this$0"    # Lorg/godotengine/godot/service/GodotService;

    .line 340
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lorg/godotengine/godot/Godot;->destroyAndKillProcess$default(Lorg/godotengine/godot/Godot;Ljava/lang/Runnable;ILjava/lang/Object;)V

    return-void
.end method

.method private final startEngine()V
    .registers 5

    .line 390
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/godotengine/godot/Godot;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_12

    .line 391
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "Attempting to start uninitialized Godot engine instance"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    return-void

    .line 395
    :cond_12
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "Starting Godot engine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/Godot;->onStart(Lorg/godotengine/godot/GodotHost;)V

    .line 397
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/Godot;->onResume(Lorg/godotengine/godot/GodotHost;)V

    .line 399
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    if-eqz v0, :cond_3a

    sget-object v1, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STARTED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2, v3}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 400
    :cond_3a
    return-void
.end method

.method private final stopEngine()V
    .registers 5

    .line 403
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/godotengine/godot/Godot;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_12

    .line 404
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "Attempting to stop uninitialized Godot engine instance"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    return-void

    .line 408
    :cond_12
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "Stopping Godot engine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/Godot;->onPause(Lorg/godotengine/godot/GodotHost;)V

    .line 410
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->godotHost:Lorg/godotengine/godot/service/GodotService$GodotServiceHost;

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/Godot;->onStop(Lorg/godotengine/godot/GodotHost;)V

    .line 412
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->listener:Lorg/godotengine/godot/service/GodotService$RemoteListener;

    if-eqz v0, :cond_3a

    sget-object v1, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STOPPED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2, v3}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 413
    :cond_3a
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 358
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->messenger:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public onCreate()V
    .registers 3

    .line 297
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "OnCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 299
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 346
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    const-string v1, "OnDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 348
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->destroyEngine()V

    .line 349
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 303
    sget-object v0, Lorg/godotengine/godot/service/GodotService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Processing start command "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    if-eqz p1, :cond_23

    const-string v0, "extraMsgPayload"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    .line 305
    .local v0, "msg":Landroid/os/Message;
    :goto_24
    if-eqz v0, :cond_2b

    .line 306
    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService;->handler:Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    invoke-virtual {v1, v0}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->sendMessage(Landroid/os/Message;)Z

    .line 308
    :cond_2b
    const/4 v1, 0x2

    return v1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 361
    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService;->stopEngine()V

    .line 362
    const/4 v0, 0x0

    return v0
.end method

.method protected updateCommandLineParams(Ljava/util/List;)V
    .registers 4
    .param p1, "args"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "args"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->commandLineParams:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 315
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 316
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService;->commandLineParams:Ljava/util/ArrayList;

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 318
    :cond_1b
    return-void
.end method

###### Class org.godotengine.godot.service.GodotService.Companion (org.godotengine.godot.service.GodotService$Companion)
.class public final Lorg/godotengine/godot/service/GodotService$Companion;
.super Ljava/lang/Object;
.source "GodotService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/GodotService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u0008\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u00118\u0006X\u0087T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0011X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "EXTRA_MSG_PAYLOAD",
        "KEY_COMMAND_LINE_PARAMETERS",
        "KEY_HOST_TOKEN",
        "KEY_DISPLAY_ID",
        "KEY_WIDTH",
        "KEY_HEIGHT",
        "KEY_SURFACE_PACKAGE",
        "KEY_ENGINE_STATUS",
        "KEY_ENGINE_ERROR",
        "MSG_INIT_ENGINE",
        "",
        "MSG_START_ENGINE",
        "MSG_STOP_ENGINE",
        "MSG_DESTROY_ENGINE",
        "MSG_WRAP_ENGINE_WITH_SCVH",
        "MSG_ENGINE_ERROR",
        "MSG_ENGINE_STATUS_UPDATE",
        "MSG_ENGINE_RESTART_REQUESTED",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/service/GodotService$Companion;-><init>()V

    return-void
.end method

###### Class org.godotengine.godot.service.GodotService.EngineError (org.godotengine.godot.service.GodotService$EngineError)
.class public final enum Lorg/godotengine/godot/service/GodotService$EngineError;
.super Ljava/lang/Enum;
.source "GodotService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/GodotService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EngineError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/service/GodotService$EngineError;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService$EngineError;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "ALREADY_BOUND",
        "INIT_FAILED",
        "SCVH_CREATION_FAILED",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lorg/godotengine/godot/service/GodotService$EngineError;

.field public static final enum ALREADY_BOUND:Lorg/godotengine/godot/service/GodotService$EngineError;

.field public static final enum INIT_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

.field public static final enum SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;


# direct methods
.method private static final synthetic $values()[Lorg/godotengine/godot/service/GodotService$EngineError;
    .registers 3

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->ALREADY_BOUND:Lorg/godotengine/godot/service/GodotService$EngineError;

    sget-object v1, Lorg/godotengine/godot/service/GodotService$EngineError;->INIT_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    sget-object v2, Lorg/godotengine/godot/service/GodotService$EngineError;->SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    filled-new-array {v0, v1, v2}, [Lorg/godotengine/godot/service/GodotService$EngineError;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 106
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineError;

    const-string v1, "ALREADY_BOUND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->ALREADY_BOUND:Lorg/godotengine/godot/service/GodotService$EngineError;

    .line 107
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineError;

    const-string v1, "INIT_FAILED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->INIT_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    .line 108
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineError;

    const-string v1, "SCVH_CREATION_FAILED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-static {}, Lorg/godotengine/godot/service/GodotService$EngineError;->$values()[Lorg/godotengine/godot/service/GodotService$EngineError;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->$VALUES:[Lorg/godotengine/godot/service/GodotService$EngineError;

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->$VALUES:[Lorg/godotengine/godot/service/GodotService$EngineError;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 105
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/godotengine/godot/service/GodotService$EngineError;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 109
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/service/GodotService$EngineError;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 109
    check-cast v0, Lorg/godotengine/godot/service/GodotService$EngineError;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/service/GodotService$EngineError;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineError;->$VALUES:[Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 109
    check-cast v0, [Lorg/godotengine/godot/service/GodotService$EngineError;

    return-object v0
.end method

###### Class org.godotengine.godot.service.GodotService.EngineStatus (org.godotengine.godot.service.GodotService$EngineStatus)
.class public final enum Lorg/godotengine/godot/service/GodotService$EngineStatus;
.super Ljava/lang/Enum;
.source "GodotService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/GodotService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EngineStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/service/GodotService$EngineStatus;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0008\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService$EngineStatus;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "INITIALIZED",
        "SCVH_CREATED",
        "STARTED",
        "STOPPED",
        "DESTROYED",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lorg/godotengine/godot/service/GodotService$EngineStatus;

.field public static final enum DESTROYED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

.field public static final enum INITIALIZED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

.field public static final enum SCVH_CREATED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

.field public static final enum STARTED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

.field public static final enum STOPPED:Lorg/godotengine/godot/service/GodotService$EngineStatus;


# direct methods
.method private static final synthetic $values()[Lorg/godotengine/godot/service/GodotService$EngineStatus;
    .registers 5

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->INITIALIZED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    sget-object v1, Lorg/godotengine/godot/service/GodotService$EngineStatus;->SCVH_CREATED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    sget-object v2, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STARTED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    sget-object v3, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STOPPED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineStatus;->DESTROYED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/godotengine/godot/service/GodotService$EngineStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 98
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const-string v1, "INITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->INITIALIZED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    .line 99
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const-string v1, "SCVH_CREATED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->SCVH_CREATED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    .line 100
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const-string v1, "STARTED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STARTED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    .line 101
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const-string v1, "STOPPED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STOPPED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    .line 102
    new-instance v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    const-string v1, "DESTROYED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/service/GodotService$EngineStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->DESTROYED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-static {}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->$values()[Lorg/godotengine/godot/service/GodotService$EngineStatus;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->$VALUES:[Lorg/godotengine/godot/service/GodotService$EngineStatus;

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->$VALUES:[Lorg/godotengine/godot/service/GodotService$EngineStatus;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 97
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/godotengine/godot/service/GodotService$EngineStatus;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 103
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/service/GodotService$EngineStatus;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 103
    check-cast v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/service/GodotService$EngineStatus;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->$VALUES:[Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 103
    check-cast v0, [Lorg/godotengine/godot/service/GodotService$EngineStatus;

    return-object v0
.end method

###### Class org.godotengine.godot.service.GodotService.GodotServiceHost (org.godotengine.godot.service.GodotService$GodotServiceHost)
.class final Lorg/godotengine/godot/service/GodotService$GodotServiceHost;
.super Ljava/lang/Object;
.source "GodotService.kt"

# interfaces
.implements Lorg/godotengine/godot/GodotHost;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/GodotService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "GodotServiceHost"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\n\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u0012\u0012\u0004\u0012\u00020\n0\tj\u0008\u0012\u0004\u0012\u00020\n`\u000bH\u0016J\u0010\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0007H\u0016J\u0010\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0007H\u0016\u00a8\u0006\u0013"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService$GodotServiceHost;",
        "Lorg/godotengine/godot/GodotHost;",
        "<init>",
        "(Lorg/godotengine/godot/service/GodotService;)V",
        "getActivity",
        "",
        "getGodot",
        "Lorg/godotengine/godot/Godot;",
        "getCommandLine",
        "Ljava/util/ArrayList;",
        "",
        "Lkotlin/collections/ArrayList;",
        "runOnHostThread",
        "",
        "action",
        "Ljava/lang/Runnable;",
        "onGodotForceQuit",
        "instance",
        "onGodotRestartRequested",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lorg/godotengine/godot/service/GodotService;


# direct methods
.method public constructor <init>(Lorg/godotengine/godot/service/GodotService;)V
    .registers 2
    .param p1, "this$0"    # Lorg/godotengine/godot/service/GodotService;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 260
    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getActivity()Landroid/app/Activity;
    .registers 2

    .line 260
    invoke-virtual {p0}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->getActivity()Ljava/lang/Void;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0
.end method

.method public getActivity()Ljava/lang/Void;
    .registers 2

    .line 261
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCommandLine()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->access$getCommandLineParams$p(Lorg/godotengine/godot/service/GodotService;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getCommandLine()Ljava/util/List;
    .registers 2

    .line 260
    invoke-virtual {p0}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->getCommandLine()Ljava/util/ArrayList;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public getGodot()Lorg/godotengine/godot/Godot;
    .registers 2

    .line 262
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->access$getGodot(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;

    move-result-object v0

    return-object v0
.end method

.method public onGodotForceQuit(Lorg/godotengine/godot/Godot;)V
    .registers 4
    .param p1, "instance"    # Lorg/godotengine/godot/Godot;

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 274
    invoke-virtual {p0}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    if-ne p1, v0, :cond_19

    .line 275
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Force quitting Godot service"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->access$forceQuitService(Lorg/godotengine/godot/service/GodotService;)V

    .line 278
    :cond_19
    return-void
.end method

.method public onGodotRestartRequested(Lorg/godotengine/godot/Godot;)V
    .registers 4
    .param p1, "instance"    # Lorg/godotengine/godot/Godot;

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 281
    invoke-virtual {p0}, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->getGodot()Lorg/godotengine/godot/Godot;

    move-result-object v0

    if-ne p1, v0, :cond_1f

    .line 282
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Restarting Godot service"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineRestartRequested()V

    .line 285
    :cond_1f
    return-void
.end method

.method public runOnHostThread(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "action"    # Ljava/lang/Runnable;

    const-string v0, "action"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v1}, Lorg/godotengine/godot/service/GodotService;->access$getHandler$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    move-result-object v1

    invoke-virtual {v1}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 267
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$GodotServiceHost;->this$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->access$getHandler$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2a

    .line 269
    :cond_27
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 271
    :goto_2a
    return-void
.end method

###### Class org.godotengine.godot.service.GodotService.IncomingHandler (org.godotengine.godot.service.GodotService$IncomingHandler)
.class final Lorg/godotengine/godot/service/GodotService$IncomingHandler;
.super Landroid/os/Handler;
.source "GodotService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/GodotService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IncomingHandler"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0011"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService$IncomingHandler;",
        "Landroid/os/Handler;",
        "serviceRef",
        "Ljava/lang/ref/WeakReference;",
        "Lorg/godotengine/godot/service/GodotService;",
        "<init>",
        "(Ljava/lang/ref/WeakReference;)V",
        "viewHost",
        "Landroid/view/SurfaceControlViewHost;",
        "getViewHost",
        "()Landroid/view/SurfaceControlViewHost;",
        "setViewHost",
        "(Landroid/view/SurfaceControlViewHost;)V",
        "handleMessage",
        "",
        "msg",
        "Landroid/os/Message;",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final serviceRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/GodotService;",
            ">;"
        }
    .end annotation
.end field

.field private viewHost:Landroid/view/SurfaceControlViewHost;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;)V
    .registers 3
    .param p1, "serviceRef"    # Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/GodotService;",
            ">;)V"
        }
    .end annotation

    const-string v0, "serviceRef"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->serviceRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final getViewHost()Landroid/view/SurfaceControlViewHost;
    .registers 2

    .line 166
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->viewHost:Landroid/view/SurfaceControlViewHost;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 21
    .param p1, "msg"    # Landroid/os/Message;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "msg"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    iget-object v0, v1, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->serviceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/service/GodotService;

    if-nez v0, :cond_14

    return-void

    :cond_14
    move-object v3, v0

    .line 171
    .local v3, "service":Lorg/godotengine/godot/service/GodotService;
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HandleMessage: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iget-object v0, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v0, :cond_37

    .line 175
    invoke-super/range {p0 .. p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 176
    return-void

    .line 179
    :cond_37
    nop

    .line 180
    :try_start_38
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v0

    .line 181
    .local v0, "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    if-nez v0, :cond_53

    .line 182
    new-instance v4, Lorg/godotengine/godot/service/GodotService$RemoteListener;

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iget-object v6, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    const-string v7, "replyTo"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v5, v6}, Lorg/godotengine/godot/service/GodotService$RemoteListener;-><init>(Ljava/lang/ref/WeakReference;Landroid/os/Messenger;)V

    invoke-static {v3, v4}, Lorg/godotengine/godot/service/GodotService;->access$setListener$p(Lorg/godotengine/godot/service/GodotService;Lorg/godotengine/godot/service/GodotService$RemoteListener;)V

    goto :goto_84

    .line 183
    :cond_53
    invoke-virtual {v0}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->getReplyTo()Landroid/os/Messenger;

    move-result-object v4

    iget-object v5, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_84

    .line 184
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Engine is already bound to another client"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v4, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v5

    move-object v6, v5

    .local v6, "$this$handleMessage_u24lambda_u240":Landroid/os/Message;
    const/4 v7, 0x0

    .line 186
    .local v7, "$i$a$-apply-GodotService$IncomingHandler$handleMessage$1":I
    const/16 v8, 0x64

    iput v8, v6, Landroid/os/Message;->what:I

    .line 187
    invoke-virtual {v6}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v8

    const-string v9, "engineError"

    const-string v10, "ALREADY_BOUND"

    invoke-virtual {v8, v9, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    nop

    .line 185
    .end local v6    # "$this$handleMessage_u24lambda_u240":Landroid/os/Message;
    .end local v7    # "$i$a$-apply-GodotService$IncomingHandler$handleMessage$1":I
    invoke-virtual {v4, v5}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 189
    return-void

    .line 192
    :cond_84
    :goto_84
    iget v4, v2, Landroid/os/Message;->what:I

    packed-switch v4, :pswitch_data_1b8

    .line 252
    move-object/from16 v18, v0

    .end local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .local v18, "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    invoke-super/range {p0 .. p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_1a9

    .line 202
    .end local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    :pswitch_90
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-ge v4, v5, :cond_ad

    .line 203
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SDK version is less than the minimum required (30)"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v4

    if-eqz v4, :cond_ac

    sget-object v5, Lorg/godotengine/godot/service/GodotService$EngineError;->SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-static {v4, v5, v7, v6, v7}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineError$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 205
    :cond_ac
    return-void

    .line 208
    :cond_ad
    iget-object v4, v1, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->viewHost:Landroid/view/SurfaceControlViewHost;
    :try_end_af
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_af} :catch_1aa

    .line 209
    .local v4, "currentViewHost":Landroid/view/SurfaceControlViewHost;
    const-string v5, "surfacePackage"

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v10, "Attached Godot engine to SurfaceControlViewHost"

    if-eqz v4, :cond_da

    .line 210
    :try_start_b7
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v6

    if-eqz v6, :cond_d9

    .line 212
    sget-object v7, Lorg/godotengine/godot/service/GodotService$EngineStatus;->SCVH_CREATED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    .line 213
    new-array v9, v9, [Lkotlin/Pair;

    invoke-virtual {v4}, Landroid/view/SurfaceControlViewHost;->getSurfacePackage()Landroid/view/SurfaceControlViewHost$SurfacePackage;

    move-result-object v10

    invoke-static {v5, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v9, v8

    invoke-static {v9}, Landroidx/core/os/BundleKt;->bundleOf([Lkotlin/Pair;)Landroid/os/Bundle;

    move-result-object v5

    .line 211
    invoke-virtual {v6, v7, v5}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate(Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;)V

    .line 215
    :cond_d9
    return-void

    .line 218
    :cond_da
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v11

    .line 219
    .local v11, "msgData":Landroid/os/Bundle;
    invoke-virtual {v11}, Landroid/os/Bundle;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_f9

    .line 220
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v5

    const-string v8, "Invalid message data from binding client.. Aborting"

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v5

    if-eqz v5, :cond_f8

    sget-object v8, Lorg/godotengine/godot/service/GodotService$EngineError;->SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-static {v5, v8, v7, v6, v7}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineError$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 222
    :cond_f8
    return-void

    .line 225
    :cond_f9
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getGodot(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;

    move-result-object v12

    invoke-virtual {v12}, Lorg/godotengine/godot/Godot;->getContainerLayout$lib_templateDebug()Landroid/widget/FrameLayout;

    move-result-object v12

    .line 226
    .local v12, "godotContainerLayout":Landroid/widget/FrameLayout;
    if-nez v12, :cond_118

    .line 227
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v5

    const-string v8, "Invalid godot layout.. Aborting"

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v5

    if-eqz v5, :cond_117

    sget-object v8, Lorg/godotengine/godot/service/GodotService$EngineError;->SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-static {v5, v8, v7, v6, v7}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineError$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;ILjava/lang/Object;)V

    .line 229
    :cond_117
    return-void

    .line 232
    :cond_118
    const-string v6, "hostToken"

    invoke-virtual {v11, v6}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v6

    .line 233
    .local v6, "hostToken":Landroid/os/IBinder;
    const-string v7, "width"

    invoke-virtual {v11, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 234
    .local v7, "width":I
    const-string v13, "height"

    invoke-virtual {v11, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 235
    .local v13, "height":I
    const-string v14, "displayId"

    invoke-virtual {v11, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 236
    .local v14, "displayId":I
    const-class v15, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v3, v15}, Lorg/godotengine/godot/service/GodotService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/hardware/display/DisplayManager;

    .line 237
    invoke-virtual {v15, v14}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v15

    .line 236
    nop

    .line 239
    .local v15, "display":Landroid/view/Display;
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Setting up SurfaceControlViewHost"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    new-instance v8, Landroid/view/SurfaceControlViewHost;

    move-object v9, v3

    check-cast v9, Landroid/content/Context;

    invoke-direct {v8, v9, v15, v6}, Landroid/view/SurfaceControlViewHost;-><init>(Landroid/content/Context;Landroid/view/Display;Landroid/os/IBinder;)V

    move-object v9, v8

    .local v9, "$this$handleMessage_u24lambda_u241":Landroid/view/SurfaceControlViewHost;
    const/16 v17, 0x0

    .line 241
    .local v17, "$i$a$-apply-GodotService$IncomingHandler$handleMessage$2":I
    move-object/from16 v18, v0

    .end local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    move-object v0, v12

    check-cast v0, Landroid/view/View;

    invoke-virtual {v9, v0, v7, v13}, Landroid/view/SurfaceControlViewHost;->setView(Landroid/view/View;II)V

    .line 243
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$getListener$p(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/service/GodotService$RemoteListener;

    move-result-object v0

    if-eqz v0, :cond_180

    .line 245
    sget-object v10, Lorg/godotengine/godot/service/GodotService$EngineStatus;->SCVH_CREATED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    .line 246
    const/4 v2, 0x1

    new-array v2, v2, [Lkotlin/Pair;

    move-object/from16 v16, v4

    .end local v4    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    .local v16, "currentViewHost":Landroid/view/SurfaceControlViewHost;
    invoke-virtual {v9}, Landroid/view/SurfaceControlViewHost;->getSurfacePackage()Landroid/view/SurfaceControlViewHost$SurfacePackage;

    move-result-object v4

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-static {v2}, Landroidx/core/os/BundleKt;->bundleOf([Lkotlin/Pair;)Landroid/os/Bundle;

    move-result-object v2

    .line 244
    invoke-virtual {v0, v10, v2}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate(Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;)V

    goto :goto_182

    .end local v16    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    .restart local v4    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    :cond_180
    move-object/from16 v16, v4

    .line 248
    .end local v4    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    .restart local v16    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    :goto_182
    nop

    .line 240
    .end local v9    # "$this$handleMessage_u24lambda_u241":Landroid/view/SurfaceControlViewHost;
    .end local v17    # "$i$a$-apply-GodotService$IncomingHandler$handleMessage$2":I
    move-object v0, v8

    .line 249
    .end local v16    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    .local v0, "currentViewHost":Landroid/view/SurfaceControlViewHost;
    iput-object v0, v1, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->viewHost:Landroid/view/SurfaceControlViewHost;

    .end local v0    # "currentViewHost":Landroid/view/SurfaceControlViewHost;
    .end local v6    # "hostToken":Landroid/os/IBinder;
    .end local v7    # "width":I
    .end local v11    # "msgData":Landroid/os/Bundle;
    .end local v12    # "godotContainerLayout":Landroid/widget/FrameLayout;
    .end local v13    # "height":I
    .end local v14    # "displayId":I
    .end local v15    # "display":Landroid/view/Display;
    goto :goto_1b7

    .line 199
    .end local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .local v0, "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    :pswitch_187
    move-object/from16 v18, v0

    .end local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$destroyEngine(Lorg/godotengine/godot/service/GodotService;)V

    goto :goto_1b7

    .line 197
    .end local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    :pswitch_18d
    move-object/from16 v18, v0

    .end local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$stopEngine(Lorg/godotengine/godot/service/GodotService;)V

    goto :goto_1b7

    .line 195
    .end local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    :pswitch_193
    move-object/from16 v18, v0

    .end local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    invoke-static {v3}, Lorg/godotengine/godot/service/GodotService;->access$startEngine(Lorg/godotengine/godot/service/GodotService;)V

    goto :goto_1b7

    .line 193
    .end local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    :pswitch_199
    move-object/from16 v18, v0

    .end local v0    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    .restart local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "commandLineParameters"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lorg/godotengine/godot/service/GodotService;->access$initEngine(Lorg/godotengine/godot/service/GodotService;[Ljava/lang/String;)Landroid/widget/FrameLayout;
    :try_end_1a8
    .catch Landroid/os/RemoteException; {:try_start_b7 .. :try_end_1a8} :catch_1aa

    goto :goto_1b7

    .line 252
    .end local v18    # "serviceListener":Lorg/godotengine/godot/service/GodotService$RemoteListener;
    :goto_1a9
    goto :goto_1b7

    .line 254
    :catch_1aa
    move-exception v0

    .line 255
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Unable to handle message"

    move-object v5, v0

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v2, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 257
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b7
    return-void

    :pswitch_data_1b8
    .packed-switch 0x0
        :pswitch_199
        :pswitch_193
        :pswitch_18d
        :pswitch_187
        :pswitch_90
    .end packed-switch
.end method

.method public final setViewHost(Landroid/view/SurfaceControlViewHost;)V
    .registers 2
    .param p1, "<set-?>"    # Landroid/view/SurfaceControlViewHost;

    .line 166
    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->viewHost:Landroid/view/SurfaceControlViewHost;

    return-void
.end method

###### Class org.godotengine.godot.service.GodotService.RemoteListener (org.godotengine.godot.service.GodotService$RemoteListener)
.class final Lorg/godotengine/godot/service/GodotService$RemoteListener;
.super Ljava/lang/Object;
.source "GodotService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/GodotService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RemoteListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u001d\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u001a\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0012J\u001a\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0012J\u0006\u0010\u0016\u001a\u00020\u000eR\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Lorg/godotengine/godot/service/GodotService$RemoteListener;",
        "",
        "handlerRef",
        "Ljava/lang/ref/WeakReference;",
        "Lorg/godotengine/godot/service/GodotService$IncomingHandler;",
        "replyTo",
        "Landroid/os/Messenger;",
        "<init>",
        "(Ljava/lang/ref/WeakReference;Landroid/os/Messenger;)V",
        "getHandlerRef",
        "()Ljava/lang/ref/WeakReference;",
        "getReplyTo",
        "()Landroid/os/Messenger;",
        "onEngineError",
        "",
        "error",
        "Lorg/godotengine/godot/service/GodotService$EngineError;",
        "extras",
        "Landroid/os/Bundle;",
        "onEngineStatusUpdate",
        "status",
        "Lorg/godotengine/godot/service/GodotService$EngineStatus;",
        "onEngineRestartRequested",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final handlerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/GodotService$IncomingHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final replyTo:Landroid/os/Messenger;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Landroid/os/Messenger;)V
    .registers 4
    .param p1, "handlerRef"    # Ljava/lang/ref/WeakReference;
    .param p2, "replyTo"    # Landroid/os/Messenger;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/GodotService$IncomingHandler;",
            ">;",
            "Landroid/os/Messenger;",
            ")V"
        }
    .end annotation

    const-string v0, "handlerRef"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "replyTo"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->handlerRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->replyTo:Landroid/os/Messenger;

    return-void
.end method

.method public static synthetic onEngineError$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;ILjava/lang/Object;)V
    .registers 5

    .line 115
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    invoke-virtual {p0, p1, p2}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineError(Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic onEngineStatusUpdate$default(Lorg/godotengine/godot/service/GodotService$RemoteListener;Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;ILjava/lang/Object;)V
    .registers 5

    .line 129
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    invoke-virtual {p0, p1, p2}, Lorg/godotengine/godot/service/GodotService$RemoteListener;->onEngineStatusUpdate(Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public final getHandlerRef()Ljava/lang/ref/WeakReference;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/GodotService$IncomingHandler;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->handlerRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public final getReplyTo()Landroid/os/Messenger;
    .registers 2

    .line 114
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->replyTo:Landroid/os/Messenger;

    return-object v0
.end method

.method public final onEngineError(Lorg/godotengine/godot/service/GodotService$EngineError;Landroid/os/Bundle;)V
    .registers 10
    .param p1, "error"    # Lorg/godotengine/godot/service/GodotService$EngineError;
    .param p2, "extras"    # Landroid/os/Bundle;

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    nop

    .line 117
    :try_start_6
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->replyTo:Landroid/os/Messenger;

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$onEngineError_u24lambda_u240":Landroid/os/Message;
    const/4 v3, 0x0

    .line 118
    .local v3, "$i$a$-apply-GodotService$RemoteListener$onEngineError$1":I
    const/16 v4, 0x64

    iput v4, v2, Landroid/os/Message;->what:I

    .line 119
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "engineError"

    invoke-virtual {p1}, Lorg/godotengine/godot/service/GodotService$EngineError;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    if-eqz p2, :cond_2e

    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2e

    .line 121
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, p2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 123
    :cond_2e
    nop

    .line 117
    .end local v2    # "$this$onEngineError_u24lambda_u240":Landroid/os/Message;
    .end local v3    # "$i$a$-apply-GodotService$RemoteListener$onEngineError$1":I
    invoke-virtual {v0, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_32} :catch_33

    goto :goto_40

    .line 124
    :catch_33
    move-exception v0

    .line 125
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Unable to send engine error"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_40
    return-void
.end method

.method public final onEngineRestartRequested()V
    .registers 5

    .line 153
    nop

    .line 154
    :try_start_1
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->replyTo:Landroid/os/Messenger;

    const/4 v1, 0x0

    const/16 v2, 0x66

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_d} :catch_e

    goto :goto_1b

    .line 155
    :catch_e
    move-exception v0

    .line 156
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Unable to send restart request"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method public final onEngineStatusUpdate(Lorg/godotengine/godot/service/GodotService$EngineStatus;Landroid/os/Bundle;)V
    .registers 10
    .param p1, "status"    # Lorg/godotengine/godot/service/GodotService$EngineStatus;
    .param p2, "extras"    # Landroid/os/Bundle;

    const-string v0, "status"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    nop

    .line 131
    :try_start_6
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->replyTo:Landroid/os/Messenger;

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$onEngineStatusUpdate_u24lambda_u241":Landroid/os/Message;
    const/4 v3, 0x0

    .line 132
    .local v3, "$i$a$-apply-GodotService$RemoteListener$onEngineStatusUpdate$1":I
    const/16 v4, 0x65

    iput v4, v2, Landroid/os/Message;->what:I

    .line 133
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "engineStatus"

    invoke-virtual {p1}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    if-eqz p2, :cond_2e

    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2e

    .line 135
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, p2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 137
    :cond_2e
    nop

    .line 131
    .end local v2    # "$this$onEngineStatusUpdate_u24lambda_u241":Landroid/os/Message;
    .end local v3    # "$i$a$-apply-GodotService$RemoteListener$onEngineStatusUpdate$1":I
    invoke-virtual {v0, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_32} :catch_33

    goto :goto_40

    .line 138
    :catch_33
    move-exception v0

    .line 139
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Unable to send engine status update"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_40
    sget-object v0, Lorg/godotengine/godot/service/GodotService$EngineStatus;->DESTROYED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    if-ne p1, v0, :cond_71

    .line 143
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$RemoteListener;->handlerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/service/GodotService$IncomingHandler;

    if-nez v0, :cond_4f

    return-void

    .line 144
    .local v0, "handler":Lorg/godotengine/godot/service/GodotService$IncomingHandler;
    :cond_4f
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_71

    invoke-virtual {v0}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->getViewHost()Landroid/view/SurfaceControlViewHost;

    move-result-object v1

    if-eqz v1, :cond_71

    .line 145
    invoke-static {}, Lorg/godotengine/godot/service/GodotService;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Releasing SurfaceControlViewHost"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    invoke-virtual {v0}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->getViewHost()Landroid/view/SurfaceControlViewHost;

    move-result-object v1

    if-eqz v1, :cond_6d

    invoke-virtual {v1}, Landroid/view/SurfaceControlViewHost;->release()V

    .line 147
    :cond_6d
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/service/GodotService$IncomingHandler;->setViewHost(Landroid/view/SurfaceControlViewHost;)V

    .line 150
    .end local v0    # "handler":Lorg/godotengine/godot/service/GodotService$IncomingHandler;
    :cond_71
    return-void
.end method

###### Class org.godotengine.godot.service.GodotService$$ExternalSyntheticLambda0 (org.godotengine.godot.service.GodotService$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lorg/godotengine/godot/service/GodotService;


# direct methods
.method public synthetic constructor <init>(Lorg/godotengine/godot/service/GodotService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda0;->f$0:Lorg/godotengine/godot/service/GodotService;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda0;->f$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->$r8$lambda$saeniqcn7l7bKUdVAjb3uUcaipg(Lorg/godotengine/godot/service/GodotService;)Lorg/godotengine/godot/Godot;

    move-result-object v0

    return-object v0
.end method

###### Class org.godotengine.godot.service.GodotService$$ExternalSyntheticLambda1 (org.godotengine.godot.service.GodotService$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/godotengine/godot/service/GodotService;


# direct methods
.method public synthetic constructor <init>(Lorg/godotengine/godot/service/GodotService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda1;->f$0:Lorg/godotengine/godot/service/GodotService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/godotengine/godot/service/GodotService$$ExternalSyntheticLambda1;->f$0:Lorg/godotengine/godot/service/GodotService;

    invoke-static {v0}, Lorg/godotengine/godot/service/GodotService;->$r8$lambda$GvjxDZx2LxpiDaDdLJObqoDnRro(Lorg/godotengine/godot/service/GodotService;)V

    return-void
.end method
