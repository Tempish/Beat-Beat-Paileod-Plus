###### Class com.google.android.gms.internal.gk (com.google.android.gms.internal.gk)
.class public Lcom/google/android/gms/internal/gk;
.super Lcom/google/android/gms/internal/dk;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/gk$b;,
        Lcom/google/android/gms/internal/gk$c;,
        Lcom/google/android/gms/internal/gk$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gj;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 5

    const/4 v0, 0x0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/google/android/gms/internal/dk;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/api/a$c;Landroid/net/Uri;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$b;",
            ">;",
            "Landroid/net/Uri;",
            "Z)V"
        }
    .end annotation

    const/4 v1, 0x0

    new-instance v2, Lcom/google/android/gms/internal/gk$b;

    if-eqz p3, :cond_d

    move-object v0, p2

    :goto_6
    invoke-direct {v2, p0, v1, p1, v0}, Lcom/google/android/gms/internal/gk$b;-><init>(Lcom/google/android/gms/internal/gk;Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/common/api/a$c;Landroid/net/Uri;)V

    invoke-virtual {p0, v2, p2, v1, p3}, Lcom/google/android/gms/internal/gk;->a(Lcom/google/android/gms/internal/gk$b;Landroid/net/Uri;Landroid/os/Bundle;Z)V

    return-void

    :cond_d
    move-object v0, v1

    goto :goto_6
.end method

.method protected a(Lcom/google/android/gms/internal/dq;Lcom/google/android/gms/internal/dk$d;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const v1, 0x3f0e94

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gk;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, p2, v1, v2, v0}, Lcom/google/android/gms/internal/dq;->a(Lcom/google/android/gms/internal/dp;ILjava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/gk$b;Landroid/net/Uri;Landroid/os/Bundle;Z)V
    .registers 9

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gk;->bB()V

    if-eqz p4, :cond_10

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gk;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.google.android.gms"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p2, v2}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    :cond_10
    :try_start_10
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gk;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gj;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/gj;->a(Lcom/google/android/gms/internal/gi;Landroid/net/Uri;Landroid/os/Bundle;Z)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_1a

    :goto_19
    return-void

    :catch_1a
    move-exception v0

    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v3, v1, v3}, Lcom/google/android/gms/internal/gk$b;->a(ILandroid/os/Bundle;ILandroid/content/Intent;)V

    goto :goto_19
.end method

.method protected am()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.panorama.service.START"

    return-object v0
.end method

.method protected an()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.panorama.internal.IPanoramaService"

    return-object v0
.end method

.method public aq(Landroid/os/IBinder;)Lcom/google/android/gms/internal/gj;
    .registers 3

    invoke-static {p1}, Lcom/google/android/gms/internal/gj$a;->ap(Landroid/os/IBinder;)Lcom/google/android/gms/internal/gj;

    move-result-object v0

    return-object v0
.end method

.method public synthetic p(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/gk;->aq(Landroid/os/IBinder;)Lcom/google/android/gms/internal/gj;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.android.gms.internal.gk.a (com.google.android.gms.internal.gk$a)
.class final Lcom/google/android/gms/internal/gk$a;
.super Lcom/google/android/gms/internal/dk$b;

# interfaces
.implements Lcom/google/android/gms/panorama/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gj;",
        ">.b<",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/panorama/a$a;",
        ">;>;",
        "Lcom/google/android/gms/panorama/a$a;"
    }
.end annotation


# instance fields
.field public final type:I

.field public final zf:Lcom/google/android/gms/common/api/Status;

.field public final zg:Landroid/content/Intent;

.field final synthetic zh:Lcom/google/android/gms/internal/gk;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gk;Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/common/api/Status;ILandroid/content/Intent;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$a;",
            ">;",
            "Lcom/google/android/gms/common/api/Status;",
            "I",
            "Landroid/content/Intent;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/gms/internal/gk$a;->zh:Lcom/google/android/gms/internal/gk;

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/gk$a;->zf:Lcom/google/android/gms/common/api/Status;

    iput p4, p0, Lcom/google/android/gms/internal/gk$a;->type:I

    iput-object p5, p0, Lcom/google/android/gms/internal/gk$a;->zg:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method protected aQ()V
    .registers 1

    return-void
.end method

.method protected synthetic b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/a$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/gk$a;->c(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method protected c(Lcom/google/android/gms/common/api/a$c;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$a;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1, p0}, Lcom/google/android/gms/common/api/a$c;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public eo()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$a;->zg:Landroid/content/Intent;

    return-object v0
.end method

.method public getStatus()Lcom/google/android/gms/common/api/Status;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$a;->zf:Lcom/google/android/gms/common/api/Status;

    return-object v0
.end method

###### Class com.google.android.gms.internal.gk.b (com.google.android.gms.internal.gk$b)
.class final Lcom/google/android/gms/internal/gk$b;
.super Lcom/google/android/gms/internal/gi$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "b"
.end annotation


# instance fields
.field final synthetic zh:Lcom/google/android/gms/internal/gk;

.field private final zi:Lcom/google/android/gms/common/api/a$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private final zj:Lcom/google/android/gms/common/api/a$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$b;",
            ">;"
        }
    .end annotation
.end field

.field private final zk:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gk;Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/common/api/a$c;Landroid/net/Uri;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$a;",
            ">;",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$b;",
            ">;",
            "Landroid/net/Uri;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/gms/internal/gk$b;->zh:Lcom/google/android/gms/internal/gk;

    invoke-direct {p0}, Lcom/google/android/gms/internal/gi$a;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/gk$b;->zi:Lcom/google/android/gms/common/api/a$c;

    iput-object p3, p0, Lcom/google/android/gms/internal/gk$b;->zj:Lcom/google/android/gms/common/api/a$c;

    iput-object p4, p0, Lcom/google/android/gms/internal/gk$b;->zk:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public a(ILandroid/os/Bundle;ILandroid/content/Intent;)V
    .registers 12

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$b;->zk:Landroid/net/Uri;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$b;->zh:Lcom/google/android/gms/internal/gk;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gk;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/gk$b;->zk:Landroid/net/Uri;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->revokeUriPermission(Landroid/net/Uri;I)V

    :cond_11
    if-eqz p2, :cond_48

    const-string v0, "pendingIntent"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :goto_1b
    new-instance v3, Lcom/google/android/gms/common/api/Status;

    invoke-direct {v3, p1, v1, v0}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$b;->zj:Lcom/google/android/gms/common/api/a$c;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$b;->zh:Lcom/google/android/gms/internal/gk;

    new-instance v1, Lcom/google/android/gms/internal/gk$c;

    iget-object v2, p0, Lcom/google/android/gms/internal/gk$b;->zh:Lcom/google/android/gms/internal/gk;

    iget-object v4, p0, Lcom/google/android/gms/internal/gk$b;->zj:Lcom/google/android/gms/common/api/a$c;

    invoke-direct {v1, v2, v4, v3, p4}, Lcom/google/android/gms/internal/gk$c;-><init>(Lcom/google/android/gms/internal/gk;Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/common/api/Status;Landroid/content/Intent;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/gk;->a(Lcom/google/android/gms/internal/dk$b;)V

    :cond_32
    :goto_32
    return-void

    :cond_33
    iget-object v0, p0, Lcom/google/android/gms/internal/gk$b;->zi:Lcom/google/android/gms/common/api/a$c;

    if-eqz v0, :cond_32

    iget-object v6, p0, Lcom/google/android/gms/internal/gk$b;->zh:Lcom/google/android/gms/internal/gk;

    new-instance v0, Lcom/google/android/gms/internal/gk$a;

    iget-object v1, p0, Lcom/google/android/gms/internal/gk$b;->zh:Lcom/google/android/gms/internal/gk;

    iget-object v2, p0, Lcom/google/android/gms/internal/gk$b;->zi:Lcom/google/android/gms/common/api/a$c;

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/gk$a;-><init>(Lcom/google/android/gms/internal/gk;Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/common/api/Status;ILandroid/content/Intent;)V

    invoke-virtual {v6, v0}, Lcom/google/android/gms/internal/gk;->a(Lcom/google/android/gms/internal/dk$b;)V

    goto :goto_32

    :cond_48
    move-object v0, v1

    goto :goto_1b
.end method

###### Class com.google.android.gms.internal.gk.c (com.google.android.gms.internal.gk$c)
.class final Lcom/google/android/gms/internal/gk$c;
.super Lcom/google/android/gms/internal/dk$b;

# interfaces
.implements Lcom/google/android/gms/panorama/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gj;",
        ">.b<",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/panorama/a$b;",
        ">;>;",
        "Lcom/google/android/gms/panorama/a$b;"
    }
.end annotation


# instance fields
.field private final zf:Lcom/google/android/gms/common/api/Status;

.field private final zg:Landroid/content/Intent;

.field final synthetic zh:Lcom/google/android/gms/internal/gk;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gk;Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/common/api/Status;Landroid/content/Intent;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$b;",
            ">;",
            "Lcom/google/android/gms/common/api/Status;",
            "Landroid/content/Intent;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/gms/internal/gk$c;->zh:Lcom/google/android/gms/internal/gk;

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/gk$c;->zf:Lcom/google/android/gms/common/api/Status;

    iput-object p4, p0, Lcom/google/android/gms/internal/gk$c;->zg:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method protected aQ()V
    .registers 1

    return-void
.end method

.method protected synthetic b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/a$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/gk$c;->c(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method protected c(Lcom/google/android/gms/common/api/a$c;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/panorama/a$b;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1, p0}, Lcom/google/android/gms/common/api/a$c;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public eo()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$c;->zg:Landroid/content/Intent;

    return-object v0
.end method

.method public getStatus()Lcom/google/android/gms/common/api/Status;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/gk$c;->zf:Lcom/google/android/gms/common/api/Status;

    return-object v0
.end method
