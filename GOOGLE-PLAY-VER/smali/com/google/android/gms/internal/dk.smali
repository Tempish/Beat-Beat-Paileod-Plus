###### Class com.google.android.gms.internal.dk (com.google.android.gms.internal.dk)
.class public abstract Lcom/google/android/gms/internal/dk;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient;
.implements Lcom/google/android/gms/common/api/Api$a;
.implements Lcom/google/android/gms/internal/dl$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/dk$d;,
        Lcom/google/android/gms/internal/dk$f;,
        Lcom/google/android/gms/internal/dk$c;,
        Lcom/google/android/gms/internal/dk$b;,
        Lcom/google/android/gms/internal/dk$a;,
        Lcom/google/android/gms/internal/dk$e;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/os/IInterface;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/GooglePlayServicesClient;",
        "Lcom/google/android/gms/common/api/Api$a;",
        "Lcom/google/android/gms/internal/dl$b;"
    }
.end annotation


# static fields
.field public static final mG:[Ljava/lang/String;


# instance fields
.field private final jC:[Ljava/lang/String;

.field private final kB:Lcom/google/android/gms/internal/dl;

.field private mA:Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final mB:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/google/android/gms/internal/dk",
            "<TT;>.b<*>;>;"
        }
    .end annotation
.end field

.field private mC:Lcom/google/android/gms/internal/dk$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/dk",
            "<TT;>.e;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field mD:Z

.field mE:Z

.field private final mF:Ljava/lang/Object;

.field final mHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "service_esmobile"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "service_googleme"

    aput-object v2, v0, v1

    sput-object v0, Lcom/google/android/gms/internal/dk;->mG:[Ljava/lang/String;

    return-void
.end method

.method protected varargs constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;)V
    .registers 7

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    iput-boolean v1, p0, Lcom/google/android/gms/internal/dk;->mD:Z

    iput-boolean v1, p0, Lcom/google/android/gms/internal/dk;->mE:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->mF:Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    new-instance v0, Lcom/google/android/gms/internal/dl;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/google/android/gms/internal/dl;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/dl$b;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    new-instance v0, Lcom/google/android/gms/internal/dk$a;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/dk$a;-><init>(Lcom/google/android/gms/internal/dk;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p4}, Lcom/google/android/gms/internal/dk;->a([Ljava/lang/String;)V

    iput-object p4, p0, Lcom/google/android/gms/internal/dk;->jC:[Ljava/lang/String;

    invoke-static {p2}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/dk;->registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    invoke-static {p3}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/dk;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dk;Landroid/os/IInterface;)Landroid/os/IInterface;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/dk;->mA:Landroid/os/IInterface;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dk;Lcom/google/android/gms/internal/dk$e;)Lcom/google/android/gms/internal/dk$e;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dl;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    return-object v0
.end method

.method static synthetic b(Lcom/google/android/gms/internal/dk;)Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mF:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic c(Lcom/google/android/gms/internal/dk;)Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic d(Lcom/google/android/gms/internal/dk;)Landroid/os/IInterface;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mA:Landroid/os/IInterface;

    return-object v0
.end method

.method static synthetic e(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dk$e;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    return-object v0
.end method

.method static synthetic f(Lcom/google/android/gms/internal/dk;)Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method protected a(ILandroid/os/IBinder;Landroid/os/Bundle;)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    new-instance v3, Lcom/google/android/gms/internal/dk$f;

    invoke-direct {v3, p0, p1, p2, p3}, Lcom/google/android/gms/internal/dk$f;-><init>(Lcom/google/android/gms/internal/dk;ILandroid/os/IBinder;Landroid/os/Bundle;)V

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final a(Lcom/google/android/gms/internal/dk$b;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/dk",
            "<TT;>.b<*>;)V"
        }
    .end annotation

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_16

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_16
    move-exception v0

    :try_start_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v0
.end method

.method protected abstract a(Lcom/google/android/gms/internal/dq;Lcom/google/android/gms/internal/dk$d;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method protected varargs a([Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method protected abstract am()Ljava/lang/String;
.end method

.method protected abstract an()Ljava/lang/String;
.end method

.method public final bA()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->jC:[Ljava/lang/String;

    return-object v0
.end method

.method protected final bB()V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk;->isConnected()Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not connected. Call connect() and wait for onConnected() to be called."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    return-void
.end method

.method protected final bC()Landroid/os/IInterface;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk;->bB()V

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mA:Landroid/os/IInterface;

    return-object v0
.end method

.method public bb()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/dk;->mD:Z

    return v0
.end method

.method public bc()Landroid/os/Bundle;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public connect()V
    .registers 5

    const/4 v3, 0x3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/dk;->mD:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mF:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lcom/google/android/gms/internal/dk;->mE:Z

    monitor-exit v1
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_23

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_22
    :goto_22
    return-void

    :catchall_23
    move-exception v0

    :try_start_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v0

    :cond_26
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    if-eqz v0, :cond_43

    const-string v0, "GmsClient"

    const-string v1, "Calling connect() while still connected, missing disconnect()."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->mA:Landroid/os/IInterface;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm;->s(Landroid/content/Context;)Lcom/google/android/gms/internal/dm;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk;->am()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/dm;->b(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)V

    :cond_43
    new-instance v0, Lcom/google/android/gms/internal/dk$e;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/dk$e;-><init>(Lcom/google/android/gms/internal/dk;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm;->s(Landroid/content/Context;)Lcom/google/android/gms/internal/dm;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk;->am()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/dm;->a(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "GmsClient"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unable to connect to service: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk;->am()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_22
.end method

.method public disconnect()V
    .registers 6

    const/4 v4, 0x0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/dk;->mD:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mF:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    :try_start_8
    iput-boolean v2, p0, Lcom/google/android/gms/internal/dk;->mE:Z

    monitor-exit v1
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_26

    iget-object v2, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_e
    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v1, v0

    :goto_15
    if-ge v1, v3, :cond_29

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/dk$b;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk$b;->bE()V
    :try_end_22
    .catchall {:try_start_e .. :try_end_22} :catchall_47

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_15

    :catchall_26
    move-exception v0

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw v0

    :cond_29
    :try_start_29
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mB:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    monitor-exit v2
    :try_end_2f
    .catchall {:try_start_29 .. :try_end_2f} :catchall_47

    iput-object v4, p0, Lcom/google/android/gms/internal/dk;->mA:Landroid/os/IInterface;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm;->s(Landroid/content/Context;)Lcom/google/android/gms/internal/dm;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk;->am()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/dm;->b(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)V

    iput-object v4, p0, Lcom/google/android/gms/internal/dk;->mC:Lcom/google/android/gms/internal/dk$e;

    :cond_46
    return-void

    :catchall_47
    move-exception v0

    :try_start_48
    monitor-exit v2
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw v0
.end method

.method public final getContext()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public isConnected()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->mA:Landroid/os/IInterface;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public isConnecting()Z
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/dk;->mF:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/dk;->mE:Z

    monitor-exit v1

    return v0

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z

    move-result v0

    return v0
.end method

.method public isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z

    move-result v0

    return v0
.end method

.method protected abstract p(Landroid/os/IBinder;)Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            ")TT;"
        }
    .end annotation
.end method

.method public registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public registerConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method protected final u(Landroid/os/IBinder;)V
    .registers 4

    :try_start_0
    invoke-static {p1}, Lcom/google/android/gms/internal/dq$a;->w(Landroid/os/IBinder;)Lcom/google/android/gms/internal/dq;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/dk$d;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/dk$d;-><init>(Lcom/google/android/gms/internal/dk;)V

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dq;Lcom/google/android/gms/internal/dk$d;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    :goto_c
    return-void

    :catch_d
    move-exception v0

    const-string v0, "GmsClient"

    const-string v1, "service died"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c
.end method

.method public unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk;, "Lcom/google/android/gms/internal/dk<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk;->kB:Lcom/google/android/gms/internal/dl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dl;->unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

###### Class com.google.android.gms.internal.dk.a (com.google.android.gms.internal.dk$a)
.class final Lcom/google/android/gms/internal/dk$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation


# instance fields
.field final synthetic mH:Lcom/google/android/gms/internal/dk;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dk;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/dk$a;->mH:Lcom/google/android/gms/internal/dk;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk$a;, "Lcom/google/android/gms/internal/dk<TT;>.a;"
    const/4 v4, 0x2

    const/4 v3, 0x1

    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v3, :cond_19

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$a;->mH:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/dk$b;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk$b;->aQ()V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk$b;->unregister()V

    :goto_18
    return-void

    :cond_19
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$a;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->b(Lcom/google/android/gms/internal/dk;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_20
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$a;->mH:Lcom/google/android/gms/internal/dk;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/google/android/gms/internal/dk;->mE:Z

    monitor-exit v1
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_43

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_46

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$a;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dl;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/common/ConnectionResult;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/dl;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    goto :goto_18

    :catchall_43
    move-exception v0

    :try_start_44
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw v0

    :cond_46
    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v4, :cond_5d

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$a;->mH:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk;->isConnected()Z

    move-result v0

    if-nez v0, :cond_5d

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/dk$b;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk$b;->aQ()V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk$b;->unregister()V

    goto :goto_18

    :cond_5d
    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v4, :cond_65

    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v3, :cond_6d

    :cond_65
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/dk$b;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dk$b;->bD()V

    goto :goto_18

    :cond_6d
    const-string v0, "GmsClient"

    const-string v1, "Don\'t know how to handle this message."

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_18
.end method

###### Class com.google.android.gms.internal.dk.b (com.google.android.gms.internal.dk$b)
.class public abstract Lcom/google/android/gms/internal/dk$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x404
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T",
        "Listener:Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final synthetic mH:Lcom/google/android/gms/internal/dk;

.field private mI:Z

.field private mListener:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT",
            "Listener;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT",
            "Listener;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/gms/internal/dk$b;->mH:Lcom/google/android/gms/internal/dk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/dk$b;->mListener:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/dk$b;->mI:Z

    return-void
.end method


# virtual methods
.method protected abstract aQ()V
.end method

.method protected abstract b(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT",
            "Listener;",
            ")V"
        }
    .end annotation
.end method

.method public bD()V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$b;->mListener:Ljava/lang/Object;

    iget-boolean v1, p0, Lcom/google/android/gms/internal/dk$b;->mI:Z

    if-eqz v1, :cond_25

    const-string v1, "GmsClient"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Callback proxy "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " being reused. This is not safe."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_34

    if-eqz v0, :cond_3c

    :try_start_28
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/dk$b;->b(Ljava/lang/Object;)V
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2b} :catch_37

    :goto_2b
    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2d
    iput-boolean v0, p0, Lcom/google/android/gms/internal/dk$b;->mI:Z

    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_40

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk$b;->unregister()V

    return-void

    :catchall_34
    move-exception v0

    :try_start_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    throw v0

    :catch_37
    move-exception v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk$b;->aQ()V

    throw v0

    :cond_3c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk$b;->aQ()V

    goto :goto_2b

    :catchall_40
    move-exception v0

    :try_start_41
    monitor-exit p0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw v0
.end method

.method public bE()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/google/android/gms/internal/dk$b;->mListener:Ljava/lang/Object;

    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public unregister()V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dk$b;->bE()V

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$b;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->c(Lcom/google/android/gms/internal/dk;)Ljava/util/ArrayList;

    move-result-object v1

    monitor-enter v1

    :try_start_a
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$b;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->c(Lcom/google/android/gms/internal/dk;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :catchall_15
    move-exception v0

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_15

    throw v0
.end method

###### Class com.google.android.gms.internal.dk.c (com.google.android.gms.internal.dk$c)
.class public abstract Lcom/google/android/gms/internal/dk$c;
.super Lcom/google/android/gms/internal/dk$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T",
        "Listener:Ljava/lang/Object;",
        ">",
        "Lcom/google/android/gms/internal/dk",
        "<TT;>.b<TT",
        "Listener;",
        ">;"
    }
.end annotation


# instance fields
.field private final lb:Lcom/google/android/gms/common/data/DataHolder;

.field final synthetic mH:Lcom/google/android/gms/internal/dk;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT",
            "Listener;",
            "Lcom/google/android/gms/common/data/DataHolder;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/gms/internal/dk$c;->mH:Lcom/google/android/gms/internal/dk;

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/dk$c;->lb:Lcom/google/android/gms/common/data/DataHolder;

    return-void
.end method


# virtual methods
.method protected abstract a(Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT",
            "Listener;",
            "Lcom/google/android/gms/common/data/DataHolder;",
            ")V"
        }
    .end annotation
.end method

.method protected aQ()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$c;->lb:Lcom/google/android/gms/common/data/DataHolder;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$c;->lb:Lcom/google/android/gms/common/data/DataHolder;

    invoke-virtual {v0}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    :cond_9
    return-void
.end method

.method protected final b(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT",
            "Listener;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$c;->lb:Lcom/google/android/gms/common/data/DataHolder;

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/dk$c;->a(Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V

    return-void
.end method

.method public bridge synthetic bD()V
    .registers 1

    invoke-super {p0}, Lcom/google/android/gms/internal/dk$b;->bD()V

    return-void
.end method

.method public bridge synthetic bE()V
    .registers 1

    invoke-super {p0}, Lcom/google/android/gms/internal/dk$b;->bE()V

    return-void
.end method

.method public bridge synthetic unregister()V
    .registers 1

    invoke-super {p0}, Lcom/google/android/gms/internal/dk$b;->unregister()V

    return-void
.end method

###### Class com.google.android.gms.internal.dk.d (com.google.android.gms.internal.dk$d)
.class public final Lcom/google/android/gms/internal/dk$d;
.super Lcom/google/android/gms/internal/dp$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field private mJ:Lcom/google/android/gms/internal/dk;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dk;)V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/dp$a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/dk$d;->mJ:Lcom/google/android/gms/internal/dk;

    return-void
.end method


# virtual methods
.method public b(ILandroid/os/IBinder;Landroid/os/Bundle;)V
    .registers 6

    const-string v0, "onPostInitComplete can be called only once per call to getServiceFromBroker"

    iget-object v1, p0, Lcom/google/android/gms/internal/dk$d;->mJ:Lcom/google/android/gms/internal/dk;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$d;->mJ:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/dk;->a(ILandroid/os/IBinder;Landroid/os/Bundle;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/dk$d;->mJ:Lcom/google/android/gms/internal/dk;

    return-void
.end method

###### Class com.google.android.gms.internal.dk.e (com.google.android.gms.internal.dk$e)
.class final Lcom/google/android/gms/internal/dk$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "e"
.end annotation


# instance fields
.field final synthetic mH:Lcom/google/android/gms/internal/dk;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/dk;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/dk$e;->mH:Lcom/google/android/gms/internal/dk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4
    .param p1, "component"    # Landroid/content/ComponentName;
    .param p2, "binder"    # Landroid/os/IBinder;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk$e;, "Lcom/google/android/gms/internal/dk<TT;>.e;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$e;->mH:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/dk;->u(Landroid/os/IBinder;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4
    .param p1, "component"    # Landroid/content/ComponentName;

    .prologue
    .local p0, "this":Lcom/google/android/gms/internal/dk$e;, "Lcom/google/android/gms/internal/dk<TT;>.e;"
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$e;->mH:Lcom/google/android/gms/internal/dk;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;Landroid/os/IInterface;)Landroid/os/IInterface;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$e;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dl;->bG()V

    return-void
.end method

###### Class com.google.android.gms.internal.dk.f (com.google.android.gms.internal.dk$f)
.class public final Lcom/google/android/gms/internal/dk$f;
.super Lcom/google/android/gms/internal/dk$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x14
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<TT;>.b<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic mH:Lcom/google/android/gms/internal/dk;

.field public final mK:Landroid/os/Bundle;

.field public final mL:Landroid/os/IBinder;

.field public final statusCode:I


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dk;ILandroid/os/IBinder;Landroid/os/Bundle;)V
    .registers 6

    iput-object p1, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    iput p2, p0, Lcom/google/android/gms/internal/dk$f;->statusCode:I

    iput-object p3, p0, Lcom/google/android/gms/internal/dk$f;->mL:Landroid/os/IBinder;

    iput-object p4, p0, Lcom/google/android/gms/internal/dk$f;->mK:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method protected aQ()V
    .registers 1

    return-void
.end method

.method protected b(Ljava/lang/Boolean;)V
    .registers 7

    const/4 v1, 0x0

    if-nez p1, :cond_4

    :goto_3
    return-void

    :cond_4
    iget v0, p0, Lcom/google/android/gms/internal/dk$f;->statusCode:I

    sparse-switch v0, :sswitch_data_c6

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mK:Landroid/os/Bundle;

    if-eqz v0, :cond_c2

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mK:Landroid/os/Bundle;

    const-string v2, "pendingIntent"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :goto_17
    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v2}, Lcom/google/android/gms/internal/dk;->e(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dk$e;

    move-result-object v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v2}, Lcom/google/android/gms/internal/dk;->f(Lcom/google/android/gms/internal/dk;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/gms/internal/dm;->s(Landroid/content/Context;)Lcom/google/android/gms/internal/dm;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/dk;->am()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v4}, Lcom/google/android/gms/internal/dk;->e(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dk$e;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/google/android/gms/internal/dm;->b(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;Lcom/google/android/gms/internal/dk$e;)Lcom/google/android/gms/internal/dk$e;

    :cond_3d
    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;Landroid/os/IInterface;)Landroid/os/IInterface;

    iget-object v1, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dl;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/common/ConnectionResult;

    iget v3, p0, Lcom/google/android/gms/internal/dk$f;->statusCode:I

    invoke-direct {v2, v3, v0}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/dl;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    goto :goto_3

    :sswitch_53
    :try_start_53
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mL:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/dk;->an()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    iget-object v3, p0, Lcom/google/android/gms/internal/dk$f;->mL:Landroid/os/IBinder;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/dk;->p(Landroid/os/IBinder;)Landroid/os/IInterface;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;Landroid/os/IInterface;)Landroid/os/IInterface;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->d(Lcom/google/android/gms/internal/dk;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_85

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dl;->bF()V
    :try_end_83
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_83} :catch_84

    goto :goto_3

    :catch_84
    move-exception v0

    :cond_85
    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->f(Lcom/google/android/gms/internal/dk;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/dm;->s(Landroid/content/Context;)Lcom/google/android/gms/internal/dm;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/dk;->am()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v3}, Lcom/google/android/gms/internal/dk;->e(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dk$e;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/google/android/gms/internal/dm;->b(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;Lcom/google/android/gms/internal/dk$e;)Lcom/google/android/gms/internal/dk$e;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;Landroid/os/IInterface;)Landroid/os/IInterface;

    iget-object v0, p0, Lcom/google/android/gms/internal/dk$f;->mH:Lcom/google/android/gms/internal/dk;

    invoke-static {v0}, Lcom/google/android/gms/internal/dk;->a(Lcom/google/android/gms/internal/dk;)Lcom/google/android/gms/internal/dl;

    move-result-object v0

    new-instance v2, Lcom/google/android/gms/common/ConnectionResult;

    const/16 v3, 0x8

    invoke-direct {v2, v3, v1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/dl;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    goto/16 :goto_3

    :sswitch_ba
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "A fatal developer error has occurred. Check the logs for further information."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c2
    move-object v0, v1

    goto/16 :goto_17

    nop

    :sswitch_data_c6
    .sparse-switch
        0x0 -> :sswitch_53
        0xa -> :sswitch_ba
    .end sparse-switch
.end method

.method protected bridge synthetic b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/dk$f;->b(Ljava/lang/Boolean;)V

    return-void
.end method
