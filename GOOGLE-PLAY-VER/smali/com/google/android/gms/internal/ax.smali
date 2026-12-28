###### Class com.google.android.gms.internal.ax (com.google.android.gms.internal.ax)
.class public final Lcom/google/android/gms/internal/ax;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/ay$a;


# instance fields
.field private final ed:Lcom/google/android/gms/internal/bb;

.field private final eq:Lcom/google/android/gms/internal/v;

.field private final fR:Ljava/lang/String;

.field private final fS:J

.field private final fT:Lcom/google/android/gms/internal/at;

.field private final fU:Lcom/google/android/gms/internal/x;

.field private fV:Lcom/google/android/gms/internal/bc;

.field private fW:I

.field private final fx:Ljava/lang/Object;

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/au;Lcom/google/android/gms/internal/at;Lcom/google/android/gms/internal/v;Lcom/google/android/gms/internal/x;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    const/4 v0, -0x2

    iput v0, p0, Lcom/google/android/gms/internal/ax;->fW:I

    iput-object p1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    iput-object p3, p0, Lcom/google/android/gms/internal/ax;->ed:Lcom/google/android/gms/internal/bb;

    iget-wide v0, p4, Lcom/google/android/gms/internal/au;->fJ:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_26

    iget-wide v0, p4, Lcom/google/android/gms/internal/au;->fJ:J

    :goto_1d
    iput-wide v0, p0, Lcom/google/android/gms/internal/ax;->fS:J

    iput-object p5, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iput-object p6, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iput-object p7, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    return-void

    :cond_26
    const-wide/16 v0, 0x2710

    goto :goto_1d
.end method

.method private V()Lcom/google/android/gms/internal/bc;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Instantiating mediation adapter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->t(Ljava/lang/String;)V

    :try_start_18
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->ed:Lcom/google/android/gms/internal/bb;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/bb;->l(Ljava/lang/String;)Lcom/google/android/gms/internal/bc;
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1f} :catch_21

    move-result-object v0

    :goto_20
    return-object v0

    :catch_21
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not instantiate mediation adapter: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cs;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    goto :goto_20
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/bc;)Lcom/google/android/gms/internal/bc;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ax;)Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    return-object v0
.end method

.method private a(JJJJ)V
    .registers 11

    :goto_0
    iget v0, p0, Lcom/google/android/gms/internal/ax;->fW:I

    const/4 v1, -0x2

    if-eq v0, v1, :cond_6

    return-void

    :cond_6
    invoke-direct/range {p0 .. p8}, Lcom/google/android/gms/internal/ax;->b(JJJJ)V

    goto :goto_0
.end method

.method private a(Lcom/google/android/gms/internal/aw;)V
    .registers 9

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iget-object v3, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v3, v3, Lcom/google/android/gms/internal/at;->fH:Ljava/lang/String;

    iget-object v4, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v4, v4, Lcom/google/android/gms/internal/at;->adJson:Ljava/lang/String;

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Lcom/google/android/gms/internal/bc;->a(Lcom/google/android/gms/dynamic/b;Lcom/google/android/gms/internal/v;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/bd;)V

    :goto_1c
    return-void

    :cond_1d
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iget-object v3, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iget-object v4, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v4, v4, Lcom/google/android/gms/internal/at;->fH:Ljava/lang/String;

    iget-object v5, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v5, v5, Lcom/google/android/gms/internal/at;->adJson:Ljava/lang/String;

    move-object v6, p1

    invoke-interface/range {v0 .. v6}, Lcom/google/android/gms/internal/bc;->a(Lcom/google/android/gms/dynamic/b;Lcom/google/android/gms/internal/x;Lcom/google/android/gms/internal/v;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/bd;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_35} :catch_36

    goto :goto_1c

    :catch_36
    move-exception v0

    const-string v1, "Could not request ad from mediation adapter."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cs;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ax;->f(I)V

    goto :goto_1c
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/aw;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ax;->a(Lcom/google/android/gms/internal/aw;)V

    return-void
.end method

.method static synthetic b(Lcom/google/android/gms/internal/ax;)I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/ax;->fW:I

    return v0
.end method

.method private b(JJJJ)V
    .registers 16

    const-wide/16 v5, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long v2, v0, p1

    sub-long v2, p3, v2

    sub-long/2addr v0, p5

    sub-long v0, p7, v0

    cmp-long v4, v2, v5

    if-lez v4, :cond_15

    cmp-long v4, v0, v5

    if-gtz v4, :cond_1e

    :cond_15
    const-string v0, "Timed out waiting for adapter."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->t(Ljava/lang/String;)V

    const/4 v0, 0x3

    iput v0, p0, Lcom/google/android/gms/internal/ax;->fW:I

    :goto_1d
    return-void

    :cond_1e
    :try_start_1e
    iget-object v4, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_27} :catch_28

    goto :goto_1d

    :catch_28
    move-exception v0

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/ax;->fW:I

    goto :goto_1d
.end method

.method static synthetic c(Lcom/google/android/gms/internal/ax;)Lcom/google/android/gms/internal/bc;
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/ax;->V()Lcom/google/android/gms/internal/bc;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d(Lcom/google/android/gms/internal/ax;)Lcom/google/android/gms/internal/bc;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    return-object v0
.end method


# virtual methods
.method public b(JJ)Lcom/google/android/gms/internal/ay;
    .registers 16

    iget-object v9, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    monitor-enter v9

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    new-instance v10, Lcom/google/android/gms/internal/aw;

    invoke-direct {v10}, Lcom/google/android/gms/internal/aw;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/cr;->iE:Landroid/os/Handler;

    new-instance v3, Lcom/google/android/gms/internal/ax$1;

    invoke-direct {v3, p0, v10}, Lcom/google/android/gms/internal/ax$1;-><init>(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/aw;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-wide v3, p0, Lcom/google/android/gms/internal/ax;->fS:J

    move-object v0, p0

    move-wide v5, p1

    move-wide v7, p3

    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ax;->a(JJJJ)V

    new-instance v0, Lcom/google/android/gms/internal/ay;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    iget-object v3, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    iget v5, p0, Lcom/google/android/gms/internal/ax;->fW:I

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ay;-><init>(Lcom/google/android/gms/internal/at;Lcom/google/android/gms/internal/bc;Ljava/lang/String;Lcom/google/android/gms/internal/aw;I)V

    monitor-exit v9

    return-object v0

    :catchall_2e
    move-exception v0

    monitor-exit v9
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_2e

    throw v0
.end method

.method public cancel()V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/bc;

    invoke-interface {v0}, Lcom/google/android/gms/internal/bc;->destroy()V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_c} :catch_16
    .catchall {:try_start_3 .. :try_end_c} :catchall_1d

    :cond_c
    :goto_c
    const/4 v0, -0x1

    :try_start_d
    iput v0, p0, Lcom/google/android/gms/internal/ax;->fW:I

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1

    return-void

    :catch_16
    move-exception v0

    const-string v2, "Could not destroy mediation adapter."

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/cs;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    :catchall_1d
    move-exception v0

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method public f(I)V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iput p1, p0, Lcom/google/android/gms/internal/ax;->fW:I

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1

    return-void

    :catchall_c
    move-exception v0

    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v0
.end method

###### Class com.google.android.gms.internal.ax.AnonymousClass1 (com.google.android.gms.internal.ax$1)
.class Lcom/google/android/gms/internal/ax$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/internal/ax;->b(JJ)Lcom/google/android/gms/internal/ay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic fX:Lcom/google/android/gms/internal/aw;

.field final synthetic fY:Lcom/google/android/gms/internal/ax;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/aw;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    iput-object p2, p0, Lcom/google/android/gms/internal/ax$1;->fX:Lcom/google/android/gms/internal/aw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    invoke-static {v0}, Lcom/google/android/gms/internal/ax;->a(Lcom/google/android/gms/internal/ax;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_7
    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    invoke-static {v0}, Lcom/google/android/gms/internal/ax;->b(Lcom/google/android/gms/internal/ax;)I

    move-result v0

    const/4 v2, -0x2

    if-eq v0, v2, :cond_12

    monitor-exit v1

    :goto_11
    return-void

    :cond_12
    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    iget-object v2, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    invoke-static {v2}, Lcom/google/android/gms/internal/ax;->c(Lcom/google/android/gms/internal/ax;)Lcom/google/android/gms/internal/bc;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ax;->a(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/bc;)Lcom/google/android/gms/internal/bc;

    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    invoke-static {v0}, Lcom/google/android/gms/internal/ax;->d(Lcom/google/android/gms/internal/ax;)Lcom/google/android/gms/internal/bc;

    move-result-object v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ax;->f(I)V

    monitor-exit v1

    goto :goto_11

    :catchall_2d
    move-exception v0

    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_2d

    throw v0

    :cond_30
    :try_start_30
    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fX:Lcom/google/android/gms/internal/aw;

    iget-object v2, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/aw;->a(Lcom/google/android/gms/internal/ay$a;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/ax$1;->fY:Lcom/google/android/gms/internal/ax;

    iget-object v2, p0, Lcom/google/android/gms/internal/ax$1;->fX:Lcom/google/android/gms/internal/aw;

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ax;->a(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/aw;)V

    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_30 .. :try_end_3f} :catchall_2d

    goto :goto_11
.end method
