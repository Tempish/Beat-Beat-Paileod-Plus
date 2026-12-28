###### Class com.google.android.gms.internal.s (com.google.android.gms.internal.s)
.class public final Lcom/google/android/gms/internal/s;
.super Ljava/lang/Object;


# instance fields
.field private final ep:Ljava/lang/Runnable;

.field private eq:Lcom/google/android/gms/internal/v;

.field private er:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/r;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/s;->er:Z

    new-instance v0, Lcom/google/android/gms/internal/s$1;

    invoke-direct {v0, p0, p1}, Lcom/google/android/gms/internal/s$1;-><init>(Lcom/google/android/gms/internal/s;Lcom/google/android/gms/internal/r;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/s;->ep:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/s;)Lcom/google/android/gms/internal/v;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/s;->eq:Lcom/google/android/gms/internal/v;

    return-object v0
.end method

.method static synthetic a(Lcom/google/android/gms/internal/s;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/gms/internal/s;->er:Z

    return p1
.end method


# virtual methods
.method public a(Lcom/google/android/gms/internal/v;J)V
    .registers 6

    iget-boolean v0, p0, Lcom/google/android/gms/internal/s;->er:Z

    if-eqz v0, :cond_a

    const-string v0, "An ad refresh is already scheduled."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    :goto_9
    return-void

    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Scheduling ad refresh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " milliseconds from now."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->t(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/s;->eq:Lcom/google/android/gms/internal/v;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/s;->er:Z

    sget-object v0, Lcom/google/android/gms/internal/cr;->iE:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/s;->ep:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_9
.end method

.method public cancel()V
    .registers 3

    sget-object v0, Lcom/google/android/gms/internal/cr;->iE:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/s;->ep:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public d(Lcom/google/android/gms/internal/v;)V
    .registers 4

    const-wide/32 v0, 0xea60

    invoke-virtual {p0, p1, v0, v1}, Lcom/google/android/gms/internal/s;->a(Lcom/google/android/gms/internal/v;J)V

    return-void
.end method

###### Class com.google.android.gms.internal.s.AnonymousClass1 (com.google.android.gms.internal.s$1)
.class Lcom/google/android/gms/internal/s$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/internal/s;-><init>(Lcom/google/android/gms/internal/r;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final es:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/google/android/gms/internal/r;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic et:Lcom/google/android/gms/internal/r;

.field final synthetic eu:Lcom/google/android/gms/internal/s;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/s;Lcom/google/android/gms/internal/r;)V
    .registers 5

    iput-object p1, p0, Lcom/google/android/gms/internal/s$1;->eu:Lcom/google/android/gms/internal/s;

    iput-object p2, p0, Lcom/google/android/gms/internal/s$1;->et:Lcom/google/android/gms/internal/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/google/android/gms/internal/s$1;->et:Lcom/google/android/gms/internal/r;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/s$1;->es:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/s$1;->eu:Lcom/google/android/gms/internal/s;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/s;->a(Lcom/google/android/gms/internal/s;Z)Z

    iget-object v0, p0, Lcom/google/android/gms/internal/s$1;->es:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/r;

    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/google/android/gms/internal/s$1;->eu:Lcom/google/android/gms/internal/s;

    invoke-static {v1}, Lcom/google/android/gms/internal/s;->a(Lcom/google/android/gms/internal/s;)Lcom/google/android/gms/internal/v;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/r;->b(Lcom/google/android/gms/internal/v;)V

    :cond_19
    return-void
.end method
