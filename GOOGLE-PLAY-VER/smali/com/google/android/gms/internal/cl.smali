###### Class com.google.android.gms.internal.cl (com.google.android.gms.internal.cl)
.class public abstract Lcom/google/android/gms/internal/cl;
.super Ljava/lang/Object;


# instance fields
.field private final ep:Ljava/lang/Runnable;

.field private volatile it:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/cl$1;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cl$1;-><init>(Lcom/google/android/gms/internal/cl;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cl;->ep:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/cl;Ljava/lang/Thread;)Ljava/lang/Thread;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cl;->it:Ljava/lang/Thread;

    return-object p1
.end method


# virtual methods
.method public abstract ai()V
.end method

.method public final cancel()V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cl;->onStop()V

    iget-object v0, p0, Lcom/google/android/gms/internal/cl;->it:Ljava/lang/Thread;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/google/android/gms/internal/cl;->it:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_c
    return-void
.end method

.method public abstract onStop()V
.end method

.method public final start()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cl;->ep:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/google/android/gms/internal/cm;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.google.android.gms.internal.cl.AnonymousClass1 (com.google.android.gms.internal.cl$1)
.class Lcom/google/android/gms/internal/cl$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/cl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic iu:Lcom/google/android/gms/internal/cl;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/cl;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cl$1;->iu:Lcom/google/android/gms/internal/cl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cl$1;->iu:Lcom/google/android/gms/internal/cl;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/cl;->a(Lcom/google/android/gms/internal/cl;Ljava/lang/Thread;)Ljava/lang/Thread;

    iget-object v0, p0, Lcom/google/android/gms/internal/cl$1;->iu:Lcom/google/android/gms/internal/cl;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cl;->ai()V

    return-void
.end method
