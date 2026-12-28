###### Class com.google.android.gms.internal.bw (com.google.android.gms.internal.bw)
.class public final Lcom/google/android/gms/internal/bw;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/bw$a;
    }
.end annotation


# direct methods
.method public static a(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)Lcom/google/android/gms/internal/cl;
    .registers 4

    iget-object v0, p1, Lcom/google/android/gms/internal/bz;->ej:Lcom/google/android/gms/internal/ct;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/ct;->iI:Z

    if-eqz v0, :cond_b

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/bw;->b(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)Lcom/google/android/gms/internal/cl;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/bw;->c(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)Lcom/google/android/gms/internal/cl;

    move-result-object v0

    goto :goto_a
.end method

.method private static b(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)Lcom/google/android/gms/internal/cl;
    .registers 4

    const-string v0, "Fetching ad response from local ad request service."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    new-instance v0, Lcom/google/android/gms/internal/bx$a;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/gms/internal/bx$a;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bx$a;->start()V

    return-object v0
.end method

.method private static c(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)Lcom/google/android/gms/internal/cl;
    .registers 4

    const-string v0, "Fetching ad response from remote ad request service."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "Failed to connect to remote ad request service."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_11
    return-object v0

    :cond_12
    new-instance v0, Lcom/google/android/gms/internal/bx$b;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/gms/internal/bx$b;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)V

    goto :goto_11
.end method

###### Class com.google.android.gms.internal.bw.a (com.google.android.gms.internal.bw$a)
.class public interface abstract Lcom/google/android/gms/internal/bw$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/bw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/google/android/gms/internal/cb;)V
.end method
