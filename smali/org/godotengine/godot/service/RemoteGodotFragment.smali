###### Class org.godotengine.godot.service.RemoteGodotFragment (org.godotengine.godot.service.RemoteGodotFragment)
.class public final Lorg/godotengine/godot/service/RemoteGodotFragment;
.super Landroidx/fragment/app/Fragment;
.source "RemoteGodotFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;,
        Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010*\u0001\u0014\u0008\u0007\u0018\u0000 02\u00020\u0001:\u000201B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\u0008\u0010\u001a\u001a\u00020\u0017H\u0016J&\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001f\u001a\u0004\u0018\u00010 2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u001a\u0010#\u001a\u00020\u00172\u0006\u0010$\u001a\u00020\u001c2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0019\u0010%\u001a\u00020\u00172\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u00a2\u0006\u0002\u0010\'J\u0010\u0010(\u001a\u00020\u00172\u0008\u0008\u0002\u0010)\u001a\u00020\nJ\u0008\u0010*\u001a\u00020\u0017H\u0002J\u0008\u0010+\u001a\u00020\u0017H\u0002J\u0008\u0010,\u001a\u00020\u0017H\u0002J\u0008\u0010-\u001a\u00020\u0017H\u0016J\u0008\u0010.\u001a\u00020\u0017H\u0016J\u0008\u0010/\u001a\u00020\u0017H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0010R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0015\u00a8\u00062"
    }
    d2 = {
        "Lorg/godotengine/godot/service/RemoteGodotFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "messengerForReply",
        "Landroid/os/Messenger;",
        "serviceMessenger",
        "remoteSurface",
        "Landroid/view/SurfaceView;",
        "engineInitialized",
        "",
        "fragmentStarted",
        "serviceBound",
        "remoteGameArgs",
        "",
        "",
        "[Ljava/lang/String;",
        "godotHost",
        "Lorg/godotengine/godot/GodotHost;",
        "serviceConnection",
        "org/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1",
        "Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;",
        "onAttach",
        "",
        "context",
        "Landroid/content/Context;",
        "onDetach",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "bundle",
        "Landroid/os/Bundle;",
        "onViewCreated",
        "view",
        "startRemoteGame",
        "args",
        "([Ljava/lang/String;)V",
        "stopRemoteGame",
        "destroyEngine",
        "initGodotEngine",
        "startGodotEngine",
        "stopGodotEngine",
        "onStart",
        "onStop",
        "onDestroy",
        "Companion",
        "IncomingHandler",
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
.field public static final Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private engineInitialized:Z

.field private fragmentStarted:Z

.field private godotHost:Lorg/godotengine/godot/GodotHost;

.field private final messengerForReply:Landroid/os/Messenger;

.field private remoteGameArgs:[Ljava/lang/String;

.field private remoteSurface:Landroid/view/SurfaceView;

.field private serviceBound:Z

.field private final serviceConnection:Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;

.field private serviceMessenger:Landroid/os/Messenger;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    .line 65
    const-class v0, Lorg/godotengine/godot/service/RemoteGodotFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 62
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 71
    new-instance v0, Landroid/os/Messenger;

    new-instance v1, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;-><init>(Ljava/lang/ref/WeakReference;)V

    check-cast v1, Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->messengerForReply:Landroid/os/Messenger;

    .line 83
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteGameArgs:[Ljava/lang/String;

    .line 87
    new-instance v0, Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;

    invoke-direct {v0, p0}, Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;-><init>(Lorg/godotengine/godot/service/RemoteGodotFragment;)V

    iput-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceConnection:Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;

    .line 61
    return-void
.end method

.method public static final synthetic access$getEngineInitialized$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Z
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->engineInitialized:Z

    return v0
.end method

.method public static final synthetic access$getMessengerForReply$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/os/Messenger;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->messengerForReply:Landroid/os/Messenger;

    return-object v0
.end method

.method public static final synthetic access$getRemoteGameArgs$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)[Ljava/lang/String;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteGameArgs:[Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getRemoteSurface$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/view/SurfaceView;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteSurface:Landroid/view/SurfaceView;

    return-object v0
.end method

.method public static final synthetic access$getServiceBound$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Z
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    return v0
.end method

.method public static final synthetic access$getServiceMessenger$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/os/Messenger;
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceMessenger:Landroid/os/Messenger;

    return-object v0
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 61
    sget-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$initGodotEngine(Lorg/godotengine/godot/service/RemoteGodotFragment;)V
    .registers 1
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    invoke-direct {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->initGodotEngine()V

    return-void
.end method

.method public static final synthetic access$setEngineInitialized$p(Lorg/godotengine/godot/service/RemoteGodotFragment;Z)V
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;
    .param p1, "<set-?>"    # Z

    .line 61
    iput-boolean p1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->engineInitialized:Z

    return-void
.end method

.method public static final synthetic access$setServiceMessenger$p(Lorg/godotengine/godot/service/RemoteGodotFragment;Landroid/os/Messenger;)V
    .registers 2
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;
    .param p1, "<set-?>"    # Landroid/os/Messenger;

    .line 61
    iput-object p1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceMessenger:Landroid/os/Messenger;

    return-void
.end method

.method public static final synthetic access$startGodotEngine(Lorg/godotengine/godot/service/RemoteGodotFragment;)V
    .registers 1
    .param p0, "$this"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 61
    invoke-direct {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->startGodotEngine()V

    return-void
.end method

.method private final initGodotEngine()V
    .registers 9

    .line 287
    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    if-nez v0, :cond_5

    .line 288
    return-void

    .line 291
    :cond_5
    nop

    .line 292
    :try_start_6
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_35

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$initGodotEngine_u24lambda_u242":Landroid/os/Message;
    const/4 v3, 0x0

    .line 293
    .local v3, "$i$a$-apply-RemoteGodotFragment$initGodotEngine$1":I
    const/4 v4, 0x0

    iput v4, v2, Landroid/os/Message;->what:I

    .line 294
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    .local v4, "$this$initGodotEngine_u24lambda_u242_u24lambda_u241":Landroid/os/Bundle;
    const/4 v5, 0x0

    .line 295
    .local v5, "$i$a$-apply-RemoteGodotFragment$initGodotEngine$1$1":I
    const-string v6, "commandLineParameters"

    iget-object v7, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteGameArgs:[Ljava/lang/String;

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 296
    nop

    .line 294
    .end local v4    # "$this$initGodotEngine_u24lambda_u242_u24lambda_u241":Landroid/os/Bundle;
    .end local v5    # "$i$a$-apply-RemoteGodotFragment$initGodotEngine$1$1":I
    nop

    .line 297
    iget-object v4, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->messengerForReply:Landroid/os/Messenger;

    iput-object v4, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 298
    nop

    .line 292
    .end local v2    # "$this$initGodotEngine_u24lambda_u242":Landroid/os/Message;
    .end local v3    # "$i$a$-apply-RemoteGodotFragment$initGodotEngine$1":I
    invoke-virtual {v0, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_29} :catch_2a

    goto :goto_35

    .line 299
    :catch_2a
    move-exception v0

    .line 300
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    const-string v2, "Unable to initialize Godot engine"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 302
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_35
    :goto_35
    return-void
.end method

.method private final startGodotEngine()V
    .registers 6

    .line 305
    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->engineInitialized:Z

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->fragmentStarted:Z

    if-nez v0, :cond_d

    goto :goto_30

    .line 308
    :cond_d
    nop

    .line 309
    :try_start_e
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_2f

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$startGodotEngine_u24lambda_u243":Landroid/os/Message;
    const/4 v3, 0x0

    .line 310
    .local v3, "$i$a$-apply-RemoteGodotFragment$startGodotEngine$1":I
    const/4 v4, 0x1

    iput v4, v2, Landroid/os/Message;->what:I

    .line 311
    iget-object v4, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->messengerForReply:Landroid/os/Messenger;

    iput-object v4, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 312
    nop

    .line 309
    .end local v2    # "$this$startGodotEngine_u24lambda_u243":Landroid/os/Message;
    .end local v3    # "$i$a$-apply-RemoteGodotFragment$startGodotEngine$1":I
    invoke-virtual {v0, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_23} :catch_24

    goto :goto_2f

    .line 313
    :catch_24
    move-exception v0

    .line 314
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    const-string v2, "Unable to start Godot engine"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 316
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    :goto_2f
    return-void

    .line 306
    :cond_30
    :goto_30
    return-void
.end method

.method private final stopGodotEngine()V
    .registers 6

    .line 319
    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->engineInitialized:Z

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->fragmentStarted:Z

    if-eqz v0, :cond_d

    goto :goto_30

    .line 322
    :cond_d
    nop

    .line 323
    :try_start_e
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_2f

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$stopGodotEngine_u24lambda_u244":Landroid/os/Message;
    const/4 v3, 0x0

    .line 324
    .local v3, "$i$a$-apply-RemoteGodotFragment$stopGodotEngine$1":I
    const/4 v4, 0x2

    iput v4, v2, Landroid/os/Message;->what:I

    .line 325
    iget-object v4, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->messengerForReply:Landroid/os/Messenger;

    iput-object v4, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 326
    nop

    .line 323
    .end local v2    # "$this$stopGodotEngine_u24lambda_u244":Landroid/os/Message;
    .end local v3    # "$i$a$-apply-RemoteGodotFragment$stopGodotEngine$1":I
    invoke-virtual {v0, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_23} :catch_24

    goto :goto_2f

    .line 327
    :catch_24
    move-exception v0

    .line 328
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    const-string v2, "Unable to stop Godot engine"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 330
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    :goto_2f
    return-void

    .line 320
    :cond_30
    :goto_30
    return-void
.end method

.method public static synthetic stopRemoteGame$default(Lorg/godotengine/godot/service/RemoteGodotFragment;ZILjava/lang/Object;)V
    .registers 4

    .line 269
    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_5

    move p1, p3

    :cond_5
    invoke-virtual {p0, p1}, Lorg/godotengine/godot/service/RemoteGodotFragment;->stopRemoteGame(Z)V

    return-void
.end method


# virtual methods
.method public onAttach(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 229
    invoke-virtual {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 230
    .local v0, "parentActivity":Landroidx/fragment/app/FragmentActivity;
    instance-of v1, v0, Lorg/godotengine/godot/GodotHost;

    if-eqz v1, :cond_16

    .line 231
    move-object v1, v0

    check-cast v1, Lorg/godotengine/godot/GodotHost;

    iput-object v1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->godotHost:Lorg/godotengine/godot/GodotHost;

    goto :goto_23

    .line 233
    :cond_16
    invoke-virtual {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v1

    .line 234
    .local v1, "parentFragment":Landroidx/fragment/app/Fragment;
    instance-of v2, v1, Lorg/godotengine/godot/GodotHost;

    if-eqz v2, :cond_23

    .line 235
    move-object v2, v1

    check-cast v2, Lorg/godotengine/godot/GodotHost;

    iput-object v2, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->godotHost:Lorg/godotengine/godot/GodotHost;

    .line 238
    .end local v1    # "parentFragment":Landroidx/fragment/app/Fragment;
    :cond_23
    :goto_23
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "bundle"    # Landroid/os/Bundle;

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 246
    sget v0, Lorg/godotengine/godot/R$layout;->remote_godot_fragment_layout:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onDestroy()V
    .registers 4

    .line 345
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lorg/godotengine/godot/service/RemoteGodotFragment;->stopRemoteGame$default(Lorg/godotengine/godot/service/RemoteGodotFragment;ZILjava/lang/Object;)V

    .line 346
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 347
    return-void
.end method

.method public onDetach()V
    .registers 2

    .line 241
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    .line 242
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->godotHost:Lorg/godotengine/godot/GodotHost;

    .line 243
    return-void
.end method

.method public onStart()V
    .registers 2

    .line 333
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 334
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->fragmentStarted:Z

    .line 335
    invoke-direct {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->startGodotEngine()V

    .line 336
    return-void
.end method

.method public onStop()V
    .registers 2

    .line 339
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    .line 340
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->fragmentStarted:Z

    .line 341
    invoke-direct {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->stopGodotEngine()V

    .line 342
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;
    .param p2, "bundle"    # Landroid/os/Bundle;

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 251
    sget v0, Lorg/godotengine/godot/R$id;->remote_godot_window_surface:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    iput-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteSurface:Landroid/view/SurfaceView;

    .line 252
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteSurface:Landroid/view/SurfaceView;

    if-eqz v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 254
    :cond_1a
    invoke-direct {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->initGodotEngine()V

    .line 255
    return-void
.end method

.method public final startRemoteGame([Ljava/lang/String;)V
    .registers 7
    .param p1, "args"    # [Ljava/lang/String;

    const-string v0, "args"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    sget-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Starting remote game with args: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteSurface:Landroid/view/SurfaceView;

    const/4 v1, 0x1

    if-eqz v0, :cond_2e

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 260
    :cond_2e
    iput-object p1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteGameArgs:[Ljava/lang/String;

    .line 261
    invoke-virtual {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 262
    new-instance v2, Landroid/content/Intent;

    invoke-virtual {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    const-class v4, Lorg/godotengine/godot/service/GodotService;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 263
    iget-object v3, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceConnection:Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;

    check-cast v3, Landroid/content/ServiceConnection;

    .line 264
    nop

    .line 261
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 266
    :cond_49
    iput-boolean v1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    .line 267
    return-void
.end method

.method public final stopRemoteGame(Z)V
    .registers 8
    .param p1, "destroyEngine"    # Z

    .line 270
    sget-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->TAG:Ljava/lang/String;

    const-string v1, "Stopping remote game"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteSurface:Landroid/view/SurfaceView;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 272
    :cond_f
    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->remoteGameArgs:[Ljava/lang/String;

    .line 274
    iget-boolean v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    if-eqz v0, :cond_3d

    .line 275
    if-eqz p1, :cond_2e

    .line 276
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_2e

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v2

    move-object v3, v2

    .local v3, "$this$stopRemoteGame_u24lambda_u240":Landroid/os/Message;
    const/4 v4, 0x0

    .line 277
    .local v4, "$i$a$-apply-RemoteGodotFragment$stopRemoteGame$1":I
    const/4 v5, 0x3

    iput v5, v3, Landroid/os/Message;->what:I

    .line 278
    iget-object v5, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->messengerForReply:Landroid/os/Messenger;

    iput-object v5, v3, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 279
    nop

    .line 276
    .end local v3    # "$this$stopRemoteGame_u24lambda_u240":Landroid/os/Message;
    .end local v4    # "$i$a$-apply-RemoteGodotFragment$stopRemoteGame$1":I
    invoke-virtual {v0, v2}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 281
    :cond_2e
    invoke-virtual {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3b

    iget-object v2, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceConnection:Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;

    check-cast v2, Landroid/content/ServiceConnection;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 282
    :cond_3b
    iput-boolean v1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment;->serviceBound:Z

    .line 284
    :cond_3d
    return-void
.end method

###### Class org.godotengine.godot.service.RemoteGodotFragment.Companion (org.godotengine.godot.service.RemoteGodotFragment$Companion)
.class public final Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;
.super Ljava/lang/Object;
.source "RemoteGodotFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/RemoteGodotFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "getTAG$lib_templateDebug",
        "()Ljava/lang/String;",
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

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTAG$lib_templateDebug()Ljava/lang/String;
    .registers 2

    .line 65
    invoke-static {}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.godotengine.godot.service.RemoteGodotFragment.IncomingHandler (org.godotengine.godot.service.RemoteGodotFragment$IncomingHandler)
.class final Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;
.super Landroid/os/Handler;
.source "RemoteGodotFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/RemoteGodotFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IncomingHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;",
        "Landroid/os/Handler;",
        "fragmentRef",
        "Ljava/lang/ref/WeakReference;",
        "Lorg/godotengine/godot/service/RemoteGodotFragment;",
        "<init>",
        "(Ljava/lang/ref/WeakReference;)V",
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
.field private final fragmentRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/RemoteGodotFragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;)V
    .registers 3
    .param p1, "fragmentRef"    # Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/service/RemoteGodotFragment;",
            ">;)V"
        }
    .end annotation

    const-string v0, "fragmentRef"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;->fragmentRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 14
    .param p1, "msg"    # Landroid/os/Message;

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;->fragmentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/service/RemoteGodotFragment;

    if-nez v0, :cond_10

    return-void

    .line 110
    .local v0, "fragment":Lorg/godotengine/godot/service/RemoteGodotFragment;
    :cond_10
    nop

    .line 111
    :try_start_11
    sget-object v1, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v1}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HandleMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_2f} :catch_243

    const/4 v2, 0x1

    const-string v3, "getString(...)"

    const-string v4, ""

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_264

    .line 219
    :try_start_38
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_263

    .line 203
    :pswitch_3d
    sget-object v1, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v1}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Engine restart requested"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getServiceBound$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getEngineInitialized$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Z

    move-result v1

    if-nez v1, :cond_55

    goto :goto_62

    .line 210
    :cond_55
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getRemoteGameArgs$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)[Ljava/lang/String;

    move-result-object v1

    .line 213
    .local v1, "currentArgs":[Ljava/lang/String;
    const/4 v3, 0x0

    invoke-static {v0, v5, v2, v3}, Lorg/godotengine/godot/service/RemoteGodotFragment;->stopRemoteGame$default(Lorg/godotengine/godot/service/RemoteGodotFragment;ZILjava/lang/Object;)V

    .line 216
    invoke-virtual {v0, v1}, Lorg/godotengine/godot/service/RemoteGodotFragment;->startRemoteGame([Ljava/lang/String;)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_60} :catch_243

    .end local v1    # "currentArgs":[Ljava/lang/String;
    goto/16 :goto_263

    .line 206
    :cond_62
    :goto_62
    return-void

    .line 115
    :pswitch_63
    nop

    .line 117
    :try_start_64
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v6, "engineStatus"

    invoke-virtual {v1, v6, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    invoke-static {v1}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->valueOf(Ljava/lang/String;)Lorg/godotengine/godot/service/GodotService$EngineStatus;

    move-result-object v1

    .line 119
    .local v1, "engineStatus":Lorg/godotengine/godot/service/GodotService$EngineStatus;
    sget-object v3, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v3}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Received engine status "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    sget-object v3, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_26e

    new-instance v2, Lkotlin/NoWhenBranchMatchedException;

    goto/16 :goto_191

    .line 158
    :pswitch_a0
    sget-object v3, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v3}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SurfaceControlViewHost created!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    .line 161
    const-string v4, "surfacePackage"

    .line 160
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 162
    .local v3, "surfacePackage":Landroid/view/SurfaceControlViewHost$SurfacePackage;
    if-nez v3, :cond_ca

    .line 163
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Unable to retrieve surface package from GodotService"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto/16 :goto_18f

    .line 165
    :cond_ca
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getRemoteSurface$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/view/SurfaceView;

    move-result-object v4

    if-eqz v4, :cond_d3

    invoke-virtual {v4, v3}, Landroid/view/SurfaceView;->setChildSurfacePackage(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 166
    :cond_d3
    invoke-static {v0, v2}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$setEngineInitialized$p(Lorg/godotengine/godot/service/RemoteGodotFragment;Z)V

    .line 167
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$startGodotEngine(Lorg/godotengine/godot/service/RemoteGodotFragment;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v3    # "surfacePackage":Landroid/view/SurfaceControlViewHost$SurfacePackage;
    goto/16 :goto_18f

    .line 153
    :pswitch_dd
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Engine destroyed!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-static {v0, v5}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$setEngineInitialized$p(Lorg/godotengine/godot/service/RemoteGodotFragment;Z)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_18f

    .line 149
    :pswitch_ef
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Engine stopped!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto/16 :goto_18f

    .line 145
    :pswitch_100
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Engine started!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto/16 :goto_18f

    .line 123
    :pswitch_111
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Engine initialized!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_64 .. :try_end_11c} :catch_195
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_11c} :catch_243

    .line 125
    nop

    .line 126
    :try_start_11d
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Creating SurfaceControlViewHost..."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getRemoteSurface$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/view/SurfaceView;

    move-result-object v2

    if-eqz v2, :cond_17a

    .local v2, "it":Landroid/view/SurfaceView;
    const/4 v3, 0x0

    .line 128
    .local v3, "$i$a$-let-RemoteGodotFragment$IncomingHandler$handleMessage$1":I
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getServiceMessenger$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/os/Messenger;

    move-result-object v4

    if-eqz v4, :cond_179

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v5

    move-object v6, v5

    .local v6, "$this$handleMessage_u24lambda_u242_u24lambda_u241":Landroid/os/Message;
    const/4 v7, 0x0

    .line 129
    .local v7, "$i$a$-apply-RemoteGodotFragment$IncomingHandler$handleMessage$1$1":I
    const/4 v8, 0x4

    iput v8, v6, Landroid/os/Message;->what:I

    .line 130
    invoke-virtual {v6}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v8

    .local v8, "$this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240":Landroid/os/Bundle;
    const/4 v9, 0x0

    .line 131
    .local v9, "$i$a$-apply-RemoteGodotFragment$IncomingHandler$handleMessage$1$1$1":I
    const-string v10, "hostToken"

    invoke-virtual {v2}, Landroid/view/SurfaceView;->getHostToken()Landroid/os/IBinder;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 132
    const-string v10, "displayId"

    invoke-virtual {v2}, Landroid/view/SurfaceView;->getDisplay()Landroid/view/Display;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/Display;->getDisplayId()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 133
    const-string v10, "width"

    invoke-virtual {v2}, Landroid/view/SurfaceView;->getWidth()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 134
    const-string v10, "height"

    invoke-virtual {v2}, Landroid/view/SurfaceView;->getHeight()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 135
    nop

    .line 130
    .end local v8    # "$this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240":Landroid/os/Bundle;
    .end local v9    # "$i$a$-apply-RemoteGodotFragment$IncomingHandler$handleMessage$1$1$1":I
    nop

    .line 136
    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$getMessengerForReply$p(Lorg/godotengine/godot/service/RemoteGodotFragment;)Landroid/os/Messenger;

    move-result-object v8

    iput-object v8, v6, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 137
    nop

    .line 128
    .end local v6    # "$this$handleMessage_u24lambda_u242_u24lambda_u241":Landroid/os/Message;
    .end local v7    # "$i$a$-apply-RemoteGodotFragment$IncomingHandler$handleMessage$1$1":I
    invoke-virtual {v4, v5}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_179
    .catch Landroid/os/RemoteException; {:try_start_11d .. :try_end_179} :catch_17b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11d .. :try_end_179} :catch_195

    .line 137
    :cond_179
    nop

    .line 127
    .end local v2    # "it":Landroid/view/SurfaceView;
    .end local v3    # "$i$a$-let-RemoteGodotFragment$IncomingHandler$handleMessage$1":I
    :cond_17a
    goto :goto_18e

    .line 139
    :catch_17b
    move-exception v2

    .line 140
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_17c
    sget-object v3, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v3}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Unable to set up SurfaceControlViewHost"

    move-object v5, v2

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v3, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_18e
    nop

    .line 121
    .end local v1    # "engineStatus":Lorg/godotengine/godot/service/GodotService$EngineStatus;
    :goto_18f
    goto/16 :goto_263

    .restart local v1    # "engineStatus":Lorg/godotengine/godot/service/GodotService$EngineStatus;
    :goto_191
    invoke-direct {v2}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    .end local v0    # "fragment":Lorg/godotengine/godot/service/RemoteGodotFragment;
    .end local p1    # "msg":Landroid/os/Message;
    throw v2
    :try_end_195
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17c .. :try_end_195} :catch_195
    .catch Landroid/os/RemoteException; {:try_start_17c .. :try_end_195} :catch_243

    .line 171
    .end local v1    # "engineStatus":Lorg/godotengine/godot/service/GodotService$EngineStatus;
    .restart local v0    # "fragment":Lorg/godotengine/godot/service/RemoteGodotFragment;
    .restart local p1    # "msg":Landroid/os/Message;
    :catch_195
    move-exception v1

    .line 172
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    :try_start_196
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to retrieve engine status update from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_1b6
    .catch Landroid/os/RemoteException; {:try_start_196 .. :try_end_1b6} :catch_243

    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    goto/16 :goto_263

    .line 177
    :pswitch_1b8
    nop

    .line 179
    :try_start_1b9
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "engineError"

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
    invoke-static {v1}, Lorg/godotengine/godot/service/GodotService$EngineError;->valueOf(Ljava/lang/String;)Lorg/godotengine/godot/service/GodotService$EngineError;

    move-result-object v1

    .line 181
    .local v1, "engineError":Lorg/godotengine/godot/service/GodotService$EngineError;
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Received engine error "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {v1}, Lorg/godotengine/godot/service/GodotService$EngineError;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_27c

    new-instance v2, Lkotlin/NoWhenBranchMatchedException;

    goto :goto_21a

    .line 194
    :pswitch_1f4
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SurfaceControlViewHost creation failed"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto :goto_219

    .line 190
    :pswitch_204
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Engine initialization failed"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto :goto_219

    .line 186
    :pswitch_214
    invoke-virtual {v0, v5}, Lorg/godotengine/godot/service/RemoteGodotFragment;->stopRemoteGame(Z)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 183
    .end local v1    # "engineError":Lorg/godotengine/godot/service/GodotService$EngineError;
    :goto_219
    goto :goto_263

    .restart local v1    # "engineError":Lorg/godotengine/godot/service/GodotService$EngineError;
    :goto_21a
    invoke-direct {v2}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    .end local v0    # "fragment":Lorg/godotengine/godot/service/RemoteGodotFragment;
    .end local p1    # "msg":Landroid/os/Message;
    throw v2
    :try_end_21e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b9 .. :try_end_21e} :catch_21e
    .catch Landroid/os/RemoteException; {:try_start_1b9 .. :try_end_21e} :catch_243

    .line 197
    .end local v1    # "engineError":Lorg/godotengine/godot/service/GodotService$EngineError;
    .restart local v0    # "fragment":Lorg/godotengine/godot/service/RemoteGodotFragment;
    .restart local p1    # "msg":Landroid/os/Message;
    :catch_21e
    move-exception v1

    .line 198
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    :try_start_21f
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to retrieve engine error from message "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_242
    .catch Landroid/os/RemoteException; {:try_start_21f .. :try_end_242} :catch_243

    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_263

    .line 221
    :catch_243
    move-exception v1

    .line 222
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v2, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to handle message "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 224
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_263
    return-void

    :pswitch_data_264
    .packed-switch 0x64
        :pswitch_1b8
        :pswitch_63
        :pswitch_3d
    .end packed-switch

    :pswitch_data_26e
    .packed-switch 0x1
        :pswitch_111
        :pswitch_100
        :pswitch_ef
        :pswitch_dd
        :pswitch_a0
    .end packed-switch

    :pswitch_data_27c
    .packed-switch 0x1
        :pswitch_214
        :pswitch_204
        :pswitch_1f4
    .end packed-switch
.end method

###### Class org.godotengine.godot.service.RemoteGodotFragment.IncomingHandler.WhenMappings (org.godotengine.godot.service.RemoteGodotFragment$IncomingHandler$WhenMappings)
.class public final synthetic Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler$WhenMappings;
.super Ljava/lang/Object;
.source "RemoteGodotFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I

.field public static final synthetic $EnumSwitchMapping$1:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    invoke-static {}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->values()[Lorg/godotengine/godot/service/GodotService$EngineStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_8
    sget-object v2, Lorg/godotengine/godot/service/GodotService$EngineStatus;->INITIALIZED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-virtual {v2}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    move-exception v2

    :goto_12
    const/4 v2, 0x2

    :try_start_13
    sget-object v3, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STARTED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-virtual {v3}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->ordinal()I

    move-result v3

    aput v2, v0, v3
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    move-exception v3

    :goto_1d
    const/4 v3, 0x3

    :try_start_1e
    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineStatus;->STOPPED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-virtual {v4}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->ordinal()I

    move-result v4

    aput v3, v0, v4
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception v4

    :goto_28
    :try_start_28
    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineStatus;->DESTROYED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-virtual {v4}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->ordinal()I

    move-result v4

    const/4 v5, 0x4

    aput v5, v0, v4
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v4

    :goto_33
    :try_start_33
    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineStatus;->SCVH_CREATED:Lorg/godotengine/godot/service/GodotService$EngineStatus;

    invoke-virtual {v4}, Lorg/godotengine/godot/service/GodotService$EngineStatus;->ordinal()I

    move-result v4

    const/4 v5, 0x5

    aput v5, v0, v4
    :try_end_3c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3c} :catch_3d

    goto :goto_3e

    :catch_3d
    move-exception v4

    :goto_3e
    sput-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-static {}, Lorg/godotengine/godot/service/GodotService$EngineError;->values()[Lorg/godotengine/godot/service/GodotService$EngineError;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_47
    sget-object v4, Lorg/godotengine/godot/service/GodotService$EngineError;->ALREADY_BOUND:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-virtual {v4}, Lorg/godotengine/godot/service/GodotService$EngineError;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_4f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_47 .. :try_end_4f} :catch_50

    goto :goto_51

    :catch_50
    move-exception v1

    :goto_51
    :try_start_51
    sget-object v1, Lorg/godotengine/godot/service/GodotService$EngineError;->INIT_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-virtual {v1}, Lorg/godotengine/godot/service/GodotService$EngineError;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_59
    .catch Ljava/lang/NoSuchFieldError; {:try_start_51 .. :try_end_59} :catch_5a

    goto :goto_5b

    :catch_5a
    move-exception v1

    :goto_5b
    :try_start_5b
    sget-object v1, Lorg/godotengine/godot/service/GodotService$EngineError;->SCVH_CREATION_FAILED:Lorg/godotengine/godot/service/GodotService$EngineError;

    invoke-virtual {v1}, Lorg/godotengine/godot/service/GodotService$EngineError;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_63
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5b .. :try_end_63} :catch_64

    goto :goto_65

    :catch_64
    move-exception v1

    :goto_65
    sput-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler$WhenMappings;->$EnumSwitchMapping$1:[I

    return-void
.end method

###### Class org.godotengine.godot.service.RemoteGodotFragment$serviceConnection$1 (org.godotengine.godot.service.RemoteGodotFragment$serviceConnection$1)
.class public final Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;
.super Ljava/lang/Object;
.source "RemoteGodotFragment.kt"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/godotengine/godot/service/RemoteGodotFragment;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J\u0012\u0010\u0008\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "org/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1",
        "Landroid/content/ServiceConnection;",
        "onServiceConnected",
        "",
        "name",
        "Landroid/content/ComponentName;",
        "service",
        "Landroid/os/IBinder;",
        "onServiceDisconnected",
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
.field final synthetic this$0:Lorg/godotengine/godot/service/RemoteGodotFragment;


# direct methods
.method constructor <init>(Lorg/godotengine/godot/service/RemoteGodotFragment;)V
    .registers 2
    .param p1, "$receiver"    # Lorg/godotengine/godot/service/RemoteGodotFragment;

    iput-object p1, p0, Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;->this$0:Lorg/godotengine/godot/service/RemoteGodotFragment;

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 89
    sget-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connected to service "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;->this$0:Lorg/godotengine/godot/service/RemoteGodotFragment;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    invoke-static {v0, v1}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$setServiceMessenger$p(Lorg/godotengine/godot/service/RemoteGodotFragment;Landroid/os/Messenger;)V

    .line 93
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;->this$0:Lorg/godotengine/godot/service/RemoteGodotFragment;

    invoke-static {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$initGodotEngine(Lorg/godotengine/godot/service/RemoteGodotFragment;)V

    .line 94
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 97
    sget-object v0, Lorg/godotengine/godot/service/RemoteGodotFragment;->Companion:Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;

    invoke-virtual {v0}, Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;->getTAG$lib_templateDebug()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Disconnected from service "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;->this$0:Lorg/godotengine/godot/service/RemoteGodotFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/godotengine/godot/service/RemoteGodotFragment;->access$setServiceMessenger$p(Lorg/godotengine/godot/service/RemoteGodotFragment;Landroid/os/Messenger;)V

    .line 99
    return-void
.end method
