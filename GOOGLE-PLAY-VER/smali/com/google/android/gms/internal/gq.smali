###### Class com.google.android.gms.internal.gq (com.google.android.gms.internal.gq)
.class public Lcom/google/android/gms/internal/gq;
.super Lcom/google/android/gms/internal/dk;

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/gq$e;,
        Lcom/google/android/gms/internal/gq$c;,
        Lcom/google/android/gms/internal/gq$a;,
        Lcom/google/android/gms/internal/gq$f;,
        Lcom/google/android/gms/internal/gq$d;,
        Lcom/google/android/gms/internal/gq$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gp;",
        ">;",
        "Lcom/google/android/gms/common/GooglePlayServicesClient;"
    }
.end annotation


# instance fields
.field private zx:Lcom/google/android/gms/plus/model/people/Person;

.field private zy:Lcom/google/android/gms/internal/gs;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/gs;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 6

    invoke-virtual {p2}, Lcom/google/android/gms/internal/gs;->ew()[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p3, p4, v0}, Lcom/google/android/gms/internal/dk;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;)V

    iput-object p2, p0, Lcom/google/android/gms/internal/gq;->zy:Lcom/google/android/gms/internal/gs;

    return-void
.end method


# virtual methods
.method protected a(ILandroid/os/IBinder;Landroid/os/Bundle;)V
    .registers 5

    if-nez p1, :cond_18

    if-eqz p3, :cond_18

    const-string v0, "loaded_person"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "loaded_person"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ha;->g([B)Lcom/google/android/gms/internal/ha;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/gq;->zx:Lcom/google/android/gms/plus/model/people/Person;

    :cond_18
    invoke-super {p0, p1, p2, p3}, Lcom/google/android/gms/internal/dk;->a(ILandroid/os/IBinder;Landroid/os/Bundle;)V

    return-void
.end method

.method protected a(Lcom/google/android/gms/internal/dq;Lcom/google/android/gms/internal/dk$d;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    const-string v0, "request_visible_actions"

    iget-object v1, p0, Lcom/google/android/gms/internal/gq;->zy:Lcom/google/android/gms/internal/gs;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/gs;->ex()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    const v2, 0x3f0e94

    iget-object v0, p0, Lcom/google/android/gms/internal/gq;->zy:Lcom/google/android/gms/internal/gs;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gs;->eA()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/google/android/gms/internal/gq;->zy:Lcom/google/android/gms/internal/gs;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gs;->ez()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bA()[Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/google/android/gms/internal/gq;->zy:Lcom/google/android/gms/internal/gs;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gs;->getAccountName()Ljava/lang/String;

    move-result-object v6

    move-object v0, p1

    move-object v1, p2

    invoke-interface/range {v0 .. v7}, Lcom/google/android/gms/internal/dq;->a(Lcom/google/android/gms/internal/dp;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    new-instance v1, Lcom/google/android/gms/internal/gq$c;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/internal/gq$c;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;)V

    :try_start_8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/internal/gp;->a(Lcom/google/android/gms/internal/gm;Ljava/util/List;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_16} :catch_17

    :goto_16
    return-void

    :catch_17
    move-exception v0

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/google/android/gms/common/data/DataHolder;->empty(I)Lcom/google/android/gms/common/data/DataHolder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/internal/gq$c;->a(Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;)V

    goto :goto_16
.end method

.method public a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;[Ljava/lang/String;)V
    .registers 4

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/gq;->a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/util/Collection;)V

    return-void
.end method

.method public aj(Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bA()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected am()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.plus.service.START"

    return-object v0
.end method

.method protected an()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.plus.internal.IPlusService"

    return-object v0
.end method

.method protected av(Landroid/os/IBinder;)Lcom/google/android/gms/internal/gp;
    .registers 3

    invoke-static {p1}, Lcom/google/android/gms/internal/gp$a;->au(Landroid/os/IBinder;)Lcom/google/android/gms/internal/gp;

    move-result-object v0

    return-object v0
.end method

.method public clearDefaultAccount()V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    const/4 v0, 0x0

    :try_start_4
    iput-object v0, p0, Lcom/google/android/gms/internal/gq;->zx:Lcom/google/android/gms/plus/model/people/Person;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/gp;->clearDefaultAccount()V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getAccountName()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    :try_start_3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/gp;->getAccountName()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_c} :catch_e

    move-result-object v0

    return-object v0

    :catch_e
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getCurrentPerson()Lcom/google/android/gms/plus/model/people/Person;
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    iget-object v0, p0, Lcom/google/android/gms/internal/gq;->zx:Lcom/google/android/gms/plus/model/people/Person;

    return-object v0
.end method

.method public loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;)V
    .registers 9
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;

    .prologue
    const/4 v3, 0x0

    const/16 v2, 0x14

    const-string v6, "me"

    move-object v0, p0

    move-object v1, p1

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/gq;->loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;ILjava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;ILjava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;
    .param p2, "maxResults"    # I
    .param p3, "pageToken"    # Ljava/lang/String;
    .param p4, "targetUrl"    # Landroid/net/Uri;
    .param p5, "type"    # Ljava/lang/String;
    .param p6, "userId"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    if-eqz p1, :cond_1a

    new-instance v1, Lcom/google/android/gms/internal/gq$a;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/internal/gq$a;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;)V

    :goto_b
    :try_start_b
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/google/android/gms/internal/gp;->a(Lcom/google/android/gms/internal/gm;ILjava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_19} :catch_1c

    :goto_19
    return-void

    :cond_1a
    move-object v1, v7

    goto :goto_b

    :catch_1c
    move-exception v0

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/google/android/gms/common/data/DataHolder;->empty(I)Lcom/google/android/gms/common/data/DataHolder;

    move-result-object v0

    invoke-virtual {v1, v0, v7, v7}, Lcom/google/android/gms/internal/gq$a;->a(Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19
.end method

.method public loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;ILjava/lang/String;)V
    .registers 10
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
    .param p2, "orderBy"    # I
    .param p3, "pageToken"    # Ljava/lang/String;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    new-instance v1, Lcom/google/android/gms/internal/gq$c;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/internal/gq$c;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;)V

    :try_start_8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    const/4 v2, 0x1

    const/4 v4, -0x1

    move v3, p2

    move-object v5, p3

    invoke-interface/range {v0 .. v5}, Lcom/google/android/gms/internal/gp;->a(Lcom/google/android/gms/internal/gm;IIILjava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_15} :catch_16

    :goto_15
    return-void

    :catch_16
    move-exception v0

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/google/android/gms/common/data/DataHolder;->empty(I)Lcom/google/android/gms/common/data/DataHolder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/internal/gq$c;->a(Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;)V

    goto :goto_15
.end method

.method public loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/lang/String;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
    .param p2, "pageToken"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/internal/gq;->loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;ILjava/lang/String;)V

    return-void
.end method

.method protected synthetic p(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/gq;->av(Landroid/os/IBinder;)Lcom/google/android/gms/internal/gp;

    move-result-object v0

    return-object v0
.end method

.method public removeMoment(Ljava/lang/String;)V
    .registers 4
    .param p1, "momentId"    # Ljava/lang/String;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    :try_start_3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/gp;->removeMoment(Ljava/lang/String;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public revokeAccessAndDisconnect(Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->clearDefaultAccount()V

    new-instance v1, Lcom/google/android/gms/internal/gq$e;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/internal/gq$e;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V

    :try_start_b
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/gp;->b(Lcom/google/android/gms/internal/gm;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    :goto_14
    return-void

    :catch_15
    move-exception v0

    const/16 v0, 0x8

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/internal/gq$e;->b(ILandroid/os/Bundle;)V

    goto :goto_14
.end method

.method public writeMoment(Lcom/google/android/gms/plus/model/moments/Moment;)V
    .registers 4
    .param p1, "moment"    # Lcom/google/android/gms/plus/model/moments/Moment;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bB()V

    :try_start_3
    check-cast p1, Lcom/google/android/gms/internal/gx;

    .end local p1    # "moment":Lcom/google/android/gms/plus/model/moments/Moment;
    invoke-static {p1}, Lcom/google/android/gms/internal/ek;->a(Lcom/google/android/gms/internal/ee;)Lcom/google/android/gms/internal/ek;

    move-result-object v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/gq;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/gp;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/gp;->a(Lcom/google/android/gms/internal/ek;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

###### Class com.google.android.gms.internal.gq.a (com.google.android.gms.internal.gq$a)
.class final Lcom/google/android/gms/internal/gq$a;
.super Lcom/google/android/gms/internal/gl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation


# instance fields
.field final synthetic zA:Lcom/google/android/gms/internal/gq;

.field private final zz:Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/gq$a;->zA:Lcom/google/android/gms/internal/gq;

    invoke-direct {p0}, Lcom/google/android/gms/internal/gl;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/gq$a;->zz:Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getMetadata()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_41

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getMetadata()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "pendingIntent"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :goto_13
    new-instance v3, Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getStatusCode()I

    move-result v2

    invoke-direct {v3, v2, v0}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v3}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result v0

    if-nez v0, :cond_3f

    if-eqz p1, :cond_3f

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->isClosed()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    :cond_2d
    move-object v4, v1

    :goto_2e
    iget-object v7, p0, Lcom/google/android/gms/internal/gq$a;->zA:Lcom/google/android/gms/internal/gq;

    new-instance v0, Lcom/google/android/gms/internal/gq$b;

    iget-object v1, p0, Lcom/google/android/gms/internal/gq$a;->zA:Lcom/google/android/gms/internal/gq;

    iget-object v2, p0, Lcom/google/android/gms/internal/gq$a;->zz:Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/gq$b;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/gq;->a(Lcom/google/android/gms/internal/dk$b;)V

    return-void

    :cond_3f
    move-object v4, p1

    goto :goto_2e

    :cond_41
    move-object v0, v1

    goto :goto_13
.end method

###### Class com.google.android.gms.internal.gq.b (com.google.android.gms.internal.gq$b)
.class final Lcom/google/android/gms/internal/gq$b;
.super Lcom/google/android/gms/internal/dk$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gp;",
        ">.c<",
        "Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;",
        ">;"
    }
.end annotation


# instance fields
.field private final oi:Ljava/lang/String;

.field final synthetic zA:Lcom/google/android/gms/internal/gq;

.field private final zB:Lcom/google/android/gms/common/ConnectionResult;

.field private final zC:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/google/android/gms/internal/gq$b;->zA:Lcom/google/android/gms/internal/gq;

    invoke-direct {p0, p1, p2, p4}, Lcom/google/android/gms/internal/dk$c;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/gq$b;->zB:Lcom/google/android/gms/common/ConnectionResult;

    iput-object p5, p0, Lcom/google/android/gms/internal/gq$b;->oi:Ljava/lang/String;

    iput-object p6, p0, Lcom/google/android/gms/internal/gq$b;->zC:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;Lcom/google/android/gms/common/data/DataHolder;)V
    .registers 7

    iget-object v1, p0, Lcom/google/android/gms/internal/gq$b;->zB:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz p2, :cond_11

    new-instance v0, Lcom/google/android/gms/plus/model/moments/MomentBuffer;

    invoke-direct {v0, p2}, Lcom/google/android/gms/plus/model/moments/MomentBuffer;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    :goto_9
    iget-object v2, p0, Lcom/google/android/gms/internal/gq$b;->oi:Ljava/lang/String;

    iget-object v3, p0, Lcom/google/android/gms/internal/gq$b;->zC:Ljava/lang/String;

    invoke-interface {p1, v1, v0, v2, v3}, Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;->onMomentsLoaded(Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/plus/model/moments/MomentBuffer;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    const/4 v0, 0x0

    goto :goto_9
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/gq$b;->a(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;Lcom/google/android/gms/common/data/DataHolder;)V

    return-void
.end method

###### Class com.google.android.gms.internal.gq.c (com.google.android.gms.internal.gq$c)
.class final Lcom/google/android/gms/internal/gq$c;
.super Lcom/google/android/gms/internal/gl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "c"
.end annotation


# instance fields
.field final synthetic zA:Lcom/google/android/gms/internal/gq;

.field private final zD:Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/gq$c;->zA:Lcom/google/android/gms/internal/gq;

    invoke-direct {p0}, Lcom/google/android/gms/internal/gl;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/gq$c;->zD:Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;)V
    .registers 10

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getMetadata()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_40

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getMetadata()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "pendingIntent"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :goto_13
    new-instance v3, Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getStatusCode()I

    move-result v2

    invoke-direct {v3, v2, v0}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v3}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result v0

    if-nez v0, :cond_3e

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->isClosed()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    :cond_2d
    move-object v4, v1

    :goto_2e
    iget-object v6, p0, Lcom/google/android/gms/internal/gq$c;->zA:Lcom/google/android/gms/internal/gq;

    new-instance v0, Lcom/google/android/gms/internal/gq$d;

    iget-object v1, p0, Lcom/google/android/gms/internal/gq$c;->zA:Lcom/google/android/gms/internal/gq;

    iget-object v2, p0, Lcom/google/android/gms/internal/gq$c;->zD:Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/gq$d;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Lcom/google/android/gms/internal/gq;->a(Lcom/google/android/gms/internal/dk$b;)V

    return-void

    :cond_3e
    move-object v4, p1

    goto :goto_2e

    :cond_40
    move-object v0, v1

    goto :goto_13
.end method

###### Class com.google.android.gms.internal.gq.d (com.google.android.gms.internal.gq$d)
.class final Lcom/google/android/gms/internal/gq$d;
.super Lcom/google/android/gms/internal/dk$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gp;",
        ">.c<",
        "Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;",
        ">;"
    }
.end annotation


# instance fields
.field private final oi:Ljava/lang/String;

.field final synthetic zA:Lcom/google/android/gms/internal/gq;

.field private final zB:Lcom/google/android/gms/common/ConnectionResult;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/common/data/DataHolder;Ljava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/google/android/gms/internal/gq$d;->zA:Lcom/google/android/gms/internal/gq;

    invoke-direct {p0, p1, p2, p4}, Lcom/google/android/gms/internal/dk$c;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/gq$d;->zB:Lcom/google/android/gms/common/ConnectionResult;

    iput-object p5, p0, Lcom/google/android/gms/internal/gq$d;->oi:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Lcom/google/android/gms/common/data/DataHolder;)V
    .registers 6

    iget-object v1, p0, Lcom/google/android/gms/internal/gq$d;->zB:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz p2, :cond_f

    new-instance v0, Lcom/google/android/gms/plus/model/people/PersonBuffer;

    invoke-direct {v0, p2}, Lcom/google/android/gms/plus/model/people/PersonBuffer;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    :goto_9
    iget-object v2, p0, Lcom/google/android/gms/internal/gq$d;->oi:Ljava/lang/String;

    invoke-interface {p1, v1, v0, v2}, Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;->onPeopleLoaded(Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/plus/model/people/PersonBuffer;Ljava/lang/String;)V

    return-void

    :cond_f
    const/4 v0, 0x0

    goto :goto_9
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Lcom/google/android/gms/common/data/DataHolder;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/gq$d;->a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Lcom/google/android/gms/common/data/DataHolder;)V

    return-void
.end method

###### Class com.google.android.gms.internal.gq.e (com.google.android.gms.internal.gq$e)
.class final Lcom/google/android/gms/internal/gq$e;
.super Lcom/google/android/gms/internal/gl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "e"
.end annotation


# instance fields
.field final synthetic zA:Lcom/google/android/gms/internal/gq;

.field private final zE:Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/gq$e;->zA:Lcom/google/android/gms/internal/gq;

    invoke-direct {p0}, Lcom/google/android/gms/internal/gl;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/gq$e;->zE:Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;

    return-void
.end method


# virtual methods
.method public b(ILandroid/os/Bundle;)V
    .registers 8

    const/4 v0, 0x0

    if-eqz p2, :cond_b

    const-string v0, "pendingIntent"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :cond_b
    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/gq$e;->zA:Lcom/google/android/gms/internal/gq;

    new-instance v2, Lcom/google/android/gms/internal/gq$f;

    iget-object v3, p0, Lcom/google/android/gms/internal/gq$e;->zA:Lcom/google/android/gms/internal/gq;

    iget-object v4, p0, Lcom/google/android/gms/internal/gq$e;->zE:Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;

    invoke-direct {v2, v3, v4, v1}, Lcom/google/android/gms/internal/gq$f;-><init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;Lcom/google/android/gms/common/ConnectionResult;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/gq;->a(Lcom/google/android/gms/internal/dk$b;)V

    return-void
.end method

###### Class com.google.android.gms.internal.gq.f (com.google.android.gms.internal.gq$f)
.class final Lcom/google/android/gms/internal/gq$f;
.super Lcom/google/android/gms/internal/dk$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/gp;",
        ">.b<",
        "Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic zA:Lcom/google/android/gms/internal/gq;

.field private final zB:Lcom/google/android/gms/common/ConnectionResult;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/gq;Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/internal/gq$f;->zA:Lcom/google/android/gms/internal/gq;

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/gq$f;->zB:Lcom/google/android/gms/common/ConnectionResult;

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/gq$f;->zA:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->disconnect()V

    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/google/android/gms/internal/gq$f;->zB:Lcom/google/android/gms/common/ConnectionResult;

    invoke-interface {p1, v0}, Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;->onAccessRevoked(Lcom/google/android/gms/common/ConnectionResult;)V

    :cond_c
    return-void
.end method

.method protected aQ()V
    .registers 1

    return-void
.end method

.method protected synthetic b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/gq$f;->a(Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V

    return-void
.end method
