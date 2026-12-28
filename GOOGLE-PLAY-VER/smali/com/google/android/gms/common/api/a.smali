###### Class com.google.android.gms.common.api.a (com.google.android.gms.common.api.a)
.class public Lcom/google/android/gms/common/api/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/common/api/a$b;,
        Lcom/google/android/gms/common/api/a$a;,
        Lcom/google/android/gms/common/api/a$c;
    }
.end annotation

###### Class com.google.android.gms.common.api.a.AbstractC0002a (com.google.android.gms.common.api.a$a)
.class public abstract Lcom/google/android/gms/common/api/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$a;
.implements Lcom/google/android/gms/common/api/PendingResult;
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/common/api/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R::",
        "Lcom/google/android/gms/common/api/Result;",
        "C:",
        "Ljava/lang/Object;",
        "A::",
        "Lcom/google/android/gms/common/api/Api$a;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/GoogleApiClient$a",
        "<TA;>;",
        "Lcom/google/android/gms/common/api/PendingResult",
        "<TR;TC;>;",
        "Lcom/google/android/gms/common/api/a$c",
        "<TR;>;"
    }
.end annotation


# instance fields
.field private final ks:Lcom/google/android/gms/common/api/Api$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/Api$b",
            "<TA;>;"
        }
    .end annotation
.end field

.field private final kt:Ljava/lang/Object;

.field private final ku:Lcom/google/android/gms/common/api/a$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/a$b",
            "<TR;TC;>;"
        }
    .end annotation
.end field

.field private final kv:Ljava/util/concurrent/CountDownLatch;

.field private final kw:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/google/android/gms/common/api/PendingResult$a;",
            ">;"
        }
    .end annotation
.end field

.field private final kx:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<TC;>;"
        }
    .end annotation
.end field

.field private ky:Lcom/google/android/gms/common/api/Result;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
        }
    .end annotation
.end field

.field private kz:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/Api$b;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/Api$b",
            "<TA;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kt:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kv:Ljava/util/concurrent/CountDownLatch;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kw:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kx:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/google/android/gms/common/api/a$a;->ks:Lcom/google/android/gms/common/api/Api$b;

    new-instance v0, Lcom/google/android/gms/common/api/a$a$1;

    invoke-direct {v0, p0}, Lcom/google/android/gms/common/api/a$a$1;-><init>(Lcom/google/android/gms/common/api/a$a;)V

    iput-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ku:Lcom/google/android/gms/common/api/a$b;

    return-void
.end method

.method private aX()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    instance-of v0, v0, Lcom/google/android/gms/common/api/Releasable;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    check-cast v0, Lcom/google/android/gms/common/api/Releasable;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/Releasable;->release()V

    :cond_11
    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Api$a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/a$a;->b(Lcom/google/android/gms/common/api/Api$a;)V

    return-void
.end method

.method public final a(Lcom/google/android/gms/common/api/Result;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/a$a;->isReady()Z

    move-result v0

    if-nez v0, :cond_35

    const/4 v0, 0x1

    :goto_7
    const-string v1, "Results have already been reported."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->a(ZLjava/lang/Object;)V

    iget-object v1, p0, Lcom/google/android/gms/common/api/a$a;->kt:Ljava/lang/Object;

    monitor-enter v1

    :try_start_f
    iput-object p1, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kv:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    iget-boolean v0, p0, Lcom/google/android/gms/common/api/a$a;->kz:Z

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/common/api/a$a;->ku:Lcom/google/android/gms/common/api/a$b;

    iget-object v4, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    invoke-virtual {v3, v2, v4}, Lcom/google/android/gms/common/api/a$b;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_20

    :catchall_32
    move-exception v0

    monitor-exit v1
    :try_end_34
    .catchall {:try_start_f .. :try_end_34} :catchall_32

    throw v0

    :cond_35
    const/4 v0, 0x0

    goto :goto_7

    :cond_37
    :try_start_37
    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/PendingResult$a;

    iget-object v3, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    invoke-interface {v3}, Lcom/google/android/gms/common/api/Result;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/google/android/gms/common/api/PendingResult$a;->c(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_3d

    :cond_53
    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kx:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-boolean v0, p0, Lcom/google/android/gms/common/api/a$a;->kz:Z

    if-eqz v0, :cond_64

    invoke-direct {p0}, Lcom/google/android/gms/common/api/a$a;->aX()V

    :cond_64
    monitor-exit v1
    :try_end_65
    .catchall {:try_start_37 .. :try_end_65} :catchall_32

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/Result;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/a$a;->a(Lcom/google/android/gms/common/api/Result;)V

    return-void
.end method

.method protected abstract a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;TR;)V"
        }
    .end annotation
.end method

.method public final aV()Lcom/google/android/gms/common/api/Api$b;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/common/api/Api$b",
            "<TA;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ks:Lcom/google/android/gms/common/api/Api$b;

    return-object v0
.end method

.method public final addResultCallback(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;)V"
        }
    .end annotation

    .prologue
    .local p0, "this":Lcom/google/android/gms/common/api/a$a;, "Lcom/google/android/gms/common/api/a$a<TR;TC;TA;>;"
    .local p1, "callback":Ljava/lang/Object;, "TC;"
    iget-object v1, p0, Lcom/google/android/gms/common/api/a$a;->kt:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/a$a;->isReady()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-boolean v0, p0, Lcom/google/android/gms/common/api/a$a;->kz:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ku:Lcom/google/android/gms/common/api/a$b;

    iget-object v2, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    invoke-virtual {v0, p1, v2}, Lcom/google/android/gms/common/api/a$b;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_14
    :goto_14
    monitor-exit v1

    return-void

    :cond_16
    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kx:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :catchall_1c
    move-exception v0

    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw v0
.end method

.method public final await()Lcom/google/android/gms/common/api/Result;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/gms/common/api/a$a;->kz:Z

    if-nez v0, :cond_1b

    const/4 v0, 0x1

    :goto_5
    const-string v1, "Results have already been released."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->a(ZLjava/lang/Object;)V

    :try_start_a
    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kv:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_f} :catch_1d

    :goto_f
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/a$a;->isReady()Z

    move-result v0

    const-string v1, "Result is not ready."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->a(ZLjava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    return-object v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_5

    :catch_1d
    move-exception v0

    sget-object v0, Lcom/google/android/gms/common/api/Status;->kX:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$a;->b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$a;->a(Lcom/google/android/gms/common/api/Result;)V

    goto :goto_f
.end method

.method public final await(JLjava/util/concurrent/TimeUnit;)Lcom/google/android/gms/common/api/Result;
    .registers 6
    .param p1, "time"    # J
    .param p3, "units"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TR;"
        }
    .end annotation

    .prologue
    .local p0, "this":Lcom/google/android/gms/common/api/a$a;, "Lcom/google/android/gms/common/api/a$a<TR;TC;TA;>;"
    iget-boolean v0, p0, Lcom/google/android/gms/common/api/a$a;->kz:Z

    if-nez v0, :cond_27

    const/4 v0, 0x1

    :goto_5
    const-string v1, "Results have already been released."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->a(ZLjava/lang/Object;)V

    :try_start_a
    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kv:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lcom/google/android/gms/common/api/Status;->kY:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$a;->b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$a;->a(Lcom/google/android/gms/common/api/Result;)V
    :try_end_1b
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_1b} :catch_29

    :cond_1b
    :goto_1b
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/a$a;->isReady()Z

    move-result v0

    const-string v1, "Result is not ready."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->a(ZLjava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->ky:Lcom/google/android/gms/common/api/Result;

    return-object v0

    :cond_27
    const/4 v0, 0x0

    goto :goto_5

    :catch_29
    move-exception v0

    sget-object v0, Lcom/google/android/gms/common/api/Status;->kX:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$a;->b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$a;->a(Lcom/google/android/gms/common/api/Result;)V

    goto :goto_1b
.end method

.method protected abstract b(Lcom/google/android/gms/common/api/Api$a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;)V"
        }
    .end annotation
.end method

.method public final isReady()Z
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a;->kv:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public final release()V
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/common/api/a$a;->kt:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_4
    iput-boolean v0, p0, Lcom/google/android/gms/common/api/a$a;->kz:Z

    invoke-direct {p0}, Lcom/google/android/gms/common/api/a$a;->aX()V

    monitor-exit v1

    return-void

    :catchall_b
    move-exception v0

    monitor-exit v1
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_b

    throw v0
.end method

###### Class com.google.android.gms.common.api.a.AbstractC0002a.AnonymousClass1 (com.google.android.gms.common.api.a$a$1)
.class Lcom/google/android/gms/common/api/a$a$1;
.super Lcom/google/android/gms/common/api/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/common/api/a$a;-><init>(Lcom/google/android/gms/common/api/Api$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/common/api/a$b",
        "<TR;TC;>;"
    }
.end annotation


# instance fields
.field final synthetic kA:Lcom/google/android/gms/common/api/a$a;


# direct methods
.method constructor <init>(Lcom/google/android/gms/common/api/a$a;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/common/api/a$a$1;->kA:Lcom/google/android/gms/common/api/a$a;

    invoke-direct {p0}, Lcom/google/android/gms/common/api/a$b;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;TR;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/a$a$1;->kA:Lcom/google/android/gms/common/api/a$a;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/common/api/a$a;->a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V

    return-void
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    check-cast p2, Lcom/google/android/gms/common/api/Result;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/common/api/a$a$1;->a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V

    return-void
.end method

###### Class com.google.android.gms.common.api.a.b (com.google.android.gms.common.api.a$b)
.class abstract Lcom/google/android/gms/common/api/a$b;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/common/api/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        "C:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/os/Handler;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/android/gms/common/api/a$b;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method protected abstract a(Ljava/lang/Object;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;TR;)V"
        }
    .end annotation
.end method

.method public b(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;TR;)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/common/api/a$b;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/a$b;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .local p0, "this":Lcom/google/android/gms/common/api/a$b;, "Lcom/google/android/gms/common/api/a$b<TR;TC;>;"
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1a

    const-string v0, "GoogleApi"

    const-string v1, "Don\'t know how to handle this message."

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :goto_c
    return-void

    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/common/api/a$b;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_c

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_d
    .end packed-switch
.end method

###### Class com.google.android.gms.common.api.a.c (com.google.android.gms.common.api.a$c)
.class public interface abstract Lcom/google/android/gms/common/api/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/common/api/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation
.end method
