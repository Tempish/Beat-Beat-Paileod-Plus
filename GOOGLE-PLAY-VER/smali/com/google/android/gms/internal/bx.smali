###### Class com.google.android.gms.internal.bx (com.google.android.gms.internal.bx)
.class public abstract Lcom/google/android/gms/internal/bx;
.super Lcom/google/android/gms/internal/cl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/bx$b;,
        Lcom/google/android/gms/internal/bx$a;
    }
.end annotation


# instance fields
.field private final fw:Lcom/google/android/gms/internal/bz;

.field private final hl:Lcom/google/android/gms/internal/bw$a;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V
    .registers 3

    invoke-direct {p0}, Lcom/google/android/gms/internal/cl;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/bx;->fw:Lcom/google/android/gms/internal/bz;

    iput-object p2, p0, Lcom/google/android/gms/internal/bx;->hl:Lcom/google/android/gms/internal/bw$a;

    return-void
.end method

.method private static a(Lcom/google/android/gms/internal/cd;Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/cb;
    .registers 4

    :try_start_0
    invoke-interface {p0, p1}, Lcom/google/android/gms/internal/cd;->b(Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/cb;
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    :goto_4
    return-object v0

    :catch_5
    move-exception v0

    const-string v1, "Could not fetch ad response from ad request service."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cs;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    goto :goto_4
.end method


# virtual methods
.method public final ai()V
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/bx;->al()Lcom/google/android/gms/internal/cd;

    move-result-object v0

    if-nez v0, :cond_15

    new-instance v0, Lcom/google/android/gms/internal/cb;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cb;-><init>(I)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_24

    :cond_c
    :goto_c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/bx;->ak()V

    iget-object v1, p0, Lcom/google/android/gms/internal/bx;->hl:Lcom/google/android/gms/internal/bw$a;

    invoke-interface {v1, v0}, Lcom/google/android/gms/internal/bw$a;->a(Lcom/google/android/gms/internal/cb;)V

    return-void

    :cond_15
    :try_start_15
    iget-object v1, p0, Lcom/google/android/gms/internal/bx;->fw:Lcom/google/android/gms/internal/bz;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/bx;->a(Lcom/google/android/gms/internal/cd;Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/cb;

    move-result-object v0

    if-nez v0, :cond_c

    new-instance v0, Lcom/google/android/gms/internal/cb;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cb;-><init>(I)V
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_24

    goto :goto_c

    :catchall_24
    move-exception v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/bx;->ak()V

    throw v0
.end method

.method public abstract ak()V
.end method

.method public abstract al()Lcom/google/android/gms/internal/cd;
.end method

.method public final onStop()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/bx;->ak()V

    return-void
.end method

###### Class com.google.android.gms.internal.bx.a (com.google.android.gms.internal.bx$a)
.class public final Lcom/google/android/gms/internal/bx$a;
.super Lcom/google/android/gms/internal/bx;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/bx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/bx;-><init>(Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/bx$a;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public ak()V
    .registers 1

    return-void
.end method

.method public al()Lcom/google/android/gms/internal/cd;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/bx$a;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/google/android/gms/internal/ar;

    invoke-direct {v1}, Lcom/google/android/gms/internal/ar;-><init>()V

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ce;->a(Landroid/content/Context;Lcom/google/android/gms/internal/aq;)Lcom/google/android/gms/internal/ce;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.android.gms.internal.bx.b (com.google.android.gms.internal.bx$b)
.class public final Lcom/google/android/gms/internal/bx$b;
.super Lcom/google/android/gms/internal/bx;

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
.implements Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/bx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field private final fx:Ljava/lang/Object;

.field private final hl:Lcom/google/android/gms/internal/bw$a;

.field private final hm:Lcom/google/android/gms/internal/by;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V
    .registers 6

    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/bx;-><init>(Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/bx$b;->fx:Ljava/lang/Object;

    iput-object p3, p0, Lcom/google/android/gms/internal/bx$b;->hl:Lcom/google/android/gms/internal/bw$a;

    new-instance v0, Lcom/google/android/gms/internal/by;

    iget-object v1, p2, Lcom/google/android/gms/internal/bz;->ej:Lcom/google/android/gms/internal/ct;

    iget v1, v1, Lcom/google/android/gms/internal/ct;->iH:I

    invoke-direct {v0, p1, p0, p0, v1}, Lcom/google/android/gms/internal/by;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;I)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hm:Lcom/google/android/gms/internal/by;

    iget-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hm:Lcom/google/android/gms/internal/by;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/by;->connect()V

    return-void
.end method


# virtual methods
.method public ak()V
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/bx$b;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hm:Lcom/google/android/gms/internal/by;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/by;->isConnected()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hm:Lcom/google/android/gms/internal/by;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/by;->isConnecting()Z

    move-result v0

    if-eqz v0, :cond_18

    :cond_13
    iget-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hm:Lcom/google/android/gms/internal/by;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/by;->disconnect()V

    :cond_18
    monitor-exit v1

    return-void

    :catchall_1a
    move-exception v0

    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw v0
.end method

.method public al()Lcom/google/android/gms/internal/cd;
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/bx$b;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hm:Lcom/google/android/gms/internal/by;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/by;->ao()Lcom/google/android/gms/internal/cd;
    :try_end_8
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_8} :catch_b
    .catchall {:try_start_3 .. :try_end_8} :catchall_f

    move-result-object v0

    :try_start_9
    monitor-exit v1

    :goto_a
    return-object v0

    :catch_b
    move-exception v0

    const/4 v0, 0x0

    monitor-exit v1

    goto :goto_a

    :catchall_f
    move-exception v0

    monitor-exit v1
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public onConnected(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "connectionHint"    # Landroid/os/Bundle;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/bx$b;->start()V

    return-void
.end method

.method public onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 5
    .param p1, "result"    # Lcom/google/android/gms/common/ConnectionResult;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/bx$b;->hl:Lcom/google/android/gms/internal/bw$a;

    new-instance v1, Lcom/google/android/gms/internal/cb;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/bw$a;->a(Lcom/google/android/gms/internal/cb;)V

    return-void
.end method

.method public onDisconnected()V
    .registers 2

    const-string v0, "Disconnected from remote ad request service."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    return-void
.end method
