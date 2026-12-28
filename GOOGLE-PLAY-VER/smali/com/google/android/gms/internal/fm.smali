###### Class com.google.android.gms.internal.fm (com.google.android.gms.internal.fm)
.class public Lcom/google/android/gms/internal/fm;
.super Lcom/google/android/gms/internal/dk;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/fm$1;,
        Lcom/google/android/gms/internal/fm$d;,
        Lcom/google/android/gms/internal/fm$a;,
        Lcom/google/android/gms/internal/fm$b;,
        Lcom/google/android/gms/internal/fm$c;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/fk;",
        ">;"
    }
.end annotation


# instance fields
.field private final tM:Lcom/google/android/gms/internal/fp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/fp",
            "<",
            "Lcom/google/android/gms/internal/fk;",
            ">;"
        }
    .end annotation
.end field

.field private final tS:Lcom/google/android/gms/internal/fl;

.field private final tT:Ljava/util/HashMap;

.field private final tU:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/google/android/gms/internal/dk;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;)V

    new-instance v0, Lcom/google/android/gms/internal/fm$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/fm$c;-><init>(Lcom/google/android/gms/internal/fm;Lcom/google/android/gms/internal/fm$1;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/fm;->tM:Lcom/google/android/gms/internal/fp;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/fm;->tT:Ljava/util/HashMap;

    new-instance v0, Lcom/google/android/gms/internal/fl;

    iget-object v1, p0, Lcom/google/android/gms/internal/fm;->tM:Lcom/google/android/gms/internal/fp;

    invoke-direct {v0, p1, v1}, Lcom/google/android/gms/internal/fl;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/fp;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    iput-object p4, p0, Lcom/google/android/gms/internal/fm;->tU:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/fm;)V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bB()V

    return-void
.end method

.method static synthetic b(Lcom/google/android/gms/internal/fm;)Landroid/os/IInterface;
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bC()Landroid/os/IInterface;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected J(Landroid/os/IBinder;)Lcom/google/android/gms/internal/fk;
    .registers 3

    invoke-static {p1}, Lcom/google/android/gms/internal/fk$a;->I(Landroid/os/IBinder;)Lcom/google/android/gms/internal/fk;

    move-result-object v0

    return-object v0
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

    const-string v1, "client_name"

    iget-object v2, p0, Lcom/google/android/gms/internal/fm;->tU:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0x3f0e94

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, p2, v1, v2, v0}, Lcom/google/android/gms/internal/dq;->e(Lcom/google/android/gms/internal/dp;ILjava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public addGeofences(Ljava/util/List;Landroid/app/PendingIntent;Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;)V
    .registers 7
    .param p2, "pendingIntent"    # Landroid/app/PendingIntent;
    .param p3, "listener"    # Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/android/gms/internal/fn;",
            ">;",
            "Landroid/app/PendingIntent;",
            "Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;",
            ")V"
        }
    .end annotation

    .prologue
    .local p1, "geofences":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/internal/fn;>;"
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bB()V

    if-eqz p1, :cond_31

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_31

    const/4 v0, 0x1

    :goto_c
    const-string v1, "At least one geofence must be specified."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->b(ZLjava/lang/Object;)V

    const-string v0, "PendingIntent must be specified."

    invoke-static {p2, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "OnAddGeofencesResultListener not provided."

    invoke-static {p3, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p3, :cond_33

    const/4 v0, 0x0

    move-object v1, v0

    :goto_1f
    :try_start_1f
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, p2, v1, v2}, Lcom/google/android/gms/internal/fk;->a(Ljava/util/List;Landroid/app/PendingIntent;Lcom/google/android/gms/internal/fj;Ljava/lang/String;)V

    return-void

    :cond_31
    const/4 v0, 0x0

    goto :goto_c

    :cond_33
    new-instance v0, Lcom/google/android/gms/internal/fm$b;

    invoke-direct {v0, p3, p0}, Lcom/google/android/gms/internal/fm$b;-><init>(Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;Lcom/google/android/gms/internal/fm;)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_38} :catch_3a

    move-object v1, v0

    goto :goto_1f

    :catch_3a
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected am()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.location.internal.GoogleLocationManagerService.START"

    return-object v0
.end method

.method protected an()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.location.internal.IGoogleLocationManagerService"

    return-object v0
.end method

.method public disconnect()V
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    monitor-enter v1

    :try_start_3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fl;->removeAllListeners()V

    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fl;->dq()V

    :cond_13
    invoke-super {p0}, Lcom/google/android/gms/internal/dk;->disconnect()V

    monitor-exit v1

    return-void

    :catchall_18
    move-exception v0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw v0
.end method

.method public getLastLocation()Landroid/location/Location;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fl;->getLastLocation()Landroid/location/Location;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic p(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fm;->J(Landroid/os/IBinder;)Lcom/google/android/gms/internal/fk;

    move-result-object v0

    return-object v0
.end method

.method public removeActivityUpdates(Landroid/app/PendingIntent;)V
    .registers 4
    .param p1, "callbackIntent"    # Landroid/app/PendingIntent;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bB()V

    invoke-static {p1}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_6
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/fk;->removeActivityUpdates(Landroid/app/PendingIntent;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeGeofences(Landroid/app/PendingIntent;Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;)V
    .registers 6
    .param p1, "pendingIntent"    # Landroid/app/PendingIntent;
    .param p2, "listener"    # Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    .prologue
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bB()V

    const-string v0, "PendingIntent must be specified."

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "OnRemoveGeofencesResultListener not provided."

    invoke-static {p2, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p2, :cond_23

    const/4 v0, 0x0

    move-object v1, v0

    :goto_11
    :try_start_11
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/internal/fk;->a(Landroid/app/PendingIntent;Lcom/google/android/gms/internal/fj;Ljava/lang/String;)V

    return-void

    :cond_23
    new-instance v0, Lcom/google/android/gms/internal/fm$b;

    invoke-direct {v0, p2, p0}, Lcom/google/android/gms/internal/fm$b;-><init>(Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;Lcom/google/android/gms/internal/fm;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_28} :catch_2a

    move-object v1, v0

    goto :goto_11

    :catch_2a
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeGeofences(Ljava/util/List;Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;)V
    .registers 7
    .param p2, "listener"    # Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;",
            ")V"
        }
    .end annotation

    .prologue
    .local p1, "geofenceRequestIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bB()V

    if-eqz p1, :cond_35

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_35

    const/4 v0, 0x1

    :goto_d
    const-string v2, "geofenceRequestIds can\'t be null nor empty."

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/du;->b(ZLjava/lang/Object;)V

    const-string v0, "OnRemoveGeofencesResultListener not provided."

    invoke-static {p2, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-array v0, v1, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    if-nez p2, :cond_37

    const/4 v1, 0x0

    move-object v2, v1

    :goto_23
    :try_start_23
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bC()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/fk;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v0, v2, v3}, Lcom/google/android/gms/internal/fk;->a([Ljava/lang/String;Lcom/google/android/gms/internal/fj;Ljava/lang/String;)V

    return-void

    :cond_35
    move v0, v1

    goto :goto_d

    :cond_37
    new-instance v1, Lcom/google/android/gms/internal/fm$b;

    invoke-direct {v1, p2, p0}, Lcom/google/android/gms/internal/fm$b;-><init>(Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;Lcom/google/android/gms/internal/fm;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_3c} :catch_3e

    move-object v2, v1

    goto :goto_23

    :catch_3e
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeLocationUpdates(Landroid/app/PendingIntent;)V
    .registers 3
    .param p1, "callbackIntent"    # Landroid/app/PendingIntent;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fl;->removeLocationUpdates(Landroid/app/PendingIntent;)V

    return-void
.end method

.method public removeLocationUpdates(Lcom/google/android/gms/location/LocationListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/location/LocationListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fl;->removeLocationUpdates(Lcom/google/android/gms/location/LocationListener;)V

    return-void
.end method

.method public requestActivityUpdates(JLandroid/app/PendingIntent;)V
    .registers 7
    .param p1, "detectionIntervalMillis"    # J
    .param p3, "callbackIntent"    # Landroid/app/PendingIntent;

    .prologue
    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bB()V

    invoke-static {p3}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-ltz v1, :cond_1d

    :goto_d
    const-string v1, "detectionIntervalMillis must be >= 0"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->b(ZLjava/lang/Object;)V

    :try_start_12
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1, p3}, Lcom/google/android/gms/internal/fk;->a(JZLandroid/app/PendingIntent;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1c} :catch_1f

    return-void

    :cond_1d
    const/4 v0, 0x0

    goto :goto_d

    :catch_1f
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Landroid/app/PendingIntent;)V
    .registers 4
    .param p1, "request"    # Lcom/google/android/gms/location/LocationRequest;
    .param p2, "callbackIntent"    # Landroid/app/PendingIntent;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/fl;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationListener;)V
    .registers 4
    .param p1, "request"    # Lcom/google/android/gms/location/LocationRequest;
    .param p2, "listener"    # Lcom/google/android/gms/location/LocationListener;

    .prologue
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/google/android/gms/internal/fm;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V

    return-void
.end method

.method public requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V
    .registers 6
    .param p1, "request"    # Lcom/google/android/gms/location/LocationRequest;
    .param p2, "listener"    # Lcom/google/android/gms/location/LocationListener;
    .param p3, "looper"    # Landroid/os/Looper;

    .prologue
    iget-object v1, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/fl;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V

    monitor-exit v1

    return-void

    :catchall_a
    move-exception v0

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public setMockLocation(Landroid/location/Location;)V
    .registers 3
    .param p1, "mockLocation"    # Landroid/location/Location;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fl;->setMockLocation(Landroid/location/Location;)V

    return-void
.end method

.method public setMockMode(Z)V
    .registers 3
    .param p1, "isMockMode"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fm;->tS:Lcom/google/android/gms/internal/fl;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fl;->setMockMode(Z)V

    return-void
.end method

###### Class com.google.android.gms.internal.fm.AnonymousClass1 (com.google.android.gms.internal.fm$1)
.class synthetic Lcom/google/android/gms/internal/fm$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.google.android.gms.internal.fm.a (com.google.android.gms.internal.fm$a)
.class final Lcom/google/android/gms/internal/fm$a;
.super Lcom/google/android/gms/internal/dk$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/fk;",
        ">.b<",
        "Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;",
        ">;"
    }
.end annotation


# instance fields
.field private final ka:I

.field private final tV:[Ljava/lang/String;

.field final synthetic tW:Lcom/google/android/gms/internal/fm;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/fm;Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;I[Ljava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/google/android/gms/internal/fm$a;->tW:Lcom/google/android/gms/internal/fm;

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    invoke-static {p3}, Lcom/google/android/gms/location/LocationStatusCodes;->aD(I)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/fm$a;->ka:I

    iput-object p4, p0, Lcom/google/android/gms/internal/fm$a;->tV:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;)V
    .registers 4

    if-eqz p1, :cond_9

    iget v0, p0, Lcom/google/android/gms/internal/fm$a;->ka:I

    iget-object v1, p0, Lcom/google/android/gms/internal/fm$a;->tV:[Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;->onAddGeofencesResult(I[Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method protected aQ()V
    .registers 1

    return-void
.end method

.method protected synthetic b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fm$a;->a(Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;)V

    return-void
.end method

###### Class com.google.android.gms.internal.fm.b (com.google.android.gms.internal.fm$b)
.class final Lcom/google/android/gms/internal/fm$b;
.super Lcom/google/android/gms/internal/fj$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# instance fields
.field private tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

.field private tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

.field private tZ:Lcom/google/android/gms/internal/fm;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;Lcom/google/android/gms/internal/fm;)V
    .registers 4

    invoke-direct {p0}, Lcom/google/android/gms/internal/fj$a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/fm$b;->tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    iput-object p2, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;Lcom/google/android/gms/internal/fm;)V
    .registers 4

    invoke-direct {p0}, Lcom/google/android/gms/internal/fj$a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fm$b;->tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object p2, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    return-void
.end method


# virtual methods
.method public onAddGeofencesResult(I[Ljava/lang/String;)V
    .registers 8
    .param p1, "statusCode"    # I
    .param p2, "geofenceRequestIds"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    if-nez v0, :cond_d

    const-string v0, "LocationClientImpl"

    const-string v1, "onAddGeofenceResult called multiple times"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :goto_c
    return-void

    :cond_d
    iget-object v0, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    new-instance v1, Lcom/google/android/gms/internal/fm$a;

    iget-object v2, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lcom/google/android/gms/internal/fm$b;->tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/google/android/gms/internal/fm$a;-><init>(Lcom/google/android/gms/internal/fm;Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;I[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/fm;->a(Lcom/google/android/gms/internal/dk$b;)V

    iput-object v4, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    iput-object v4, p0, Lcom/google/android/gms/internal/fm$b;->tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object v4, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    goto :goto_c
.end method

.method public onRemoveGeofencesByPendingIntentResult(ILandroid/app/PendingIntent;)V
    .registers 11
    .param p1, "statusCode"    # I
    .param p2, "pendingIntent"    # Landroid/app/PendingIntent;

    .prologue
    const/4 v7, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    if-nez v0, :cond_d

    const-string v0, "LocationClientImpl"

    const-string v1, "onRemoveGeofencesByPendingIntentResult called multiple times"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :goto_c
    return-void

    :cond_d
    iget-object v6, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    new-instance v0, Lcom/google/android/gms/internal/fm$d;

    iget-object v1, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/fm$d;-><init>(Lcom/google/android/gms/internal/fm;ILcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;ILandroid/app/PendingIntent;)V

    invoke-virtual {v6, v0}, Lcom/google/android/gms/internal/fm;->a(Lcom/google/android/gms/internal/dk$b;)V

    iput-object v7, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    iput-object v7, p0, Lcom/google/android/gms/internal/fm$b;->tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object v7, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    goto :goto_c
.end method

.method public onRemoveGeofencesByRequestIdsResult(I[Ljava/lang/String;)V
    .registers 11
    .param p1, "statusCode"    # I
    .param p2, "geofenceRequestIds"    # [Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    if-nez v0, :cond_d

    const-string v0, "LocationClientImpl"

    const-string v1, "onRemoveGeofencesByRequestIdsResult called multiple times"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :goto_c
    return-void

    :cond_d
    iget-object v6, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    new-instance v0, Lcom/google/android/gms/internal/fm$d;

    iget-object v1, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/fm$d;-><init>(Lcom/google/android/gms/internal/fm;ILcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;I[Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Lcom/google/android/gms/internal/fm;->a(Lcom/google/android/gms/internal/dk$b;)V

    iput-object v7, p0, Lcom/google/android/gms/internal/fm$b;->tZ:Lcom/google/android/gms/internal/fm;

    iput-object v7, p0, Lcom/google/android/gms/internal/fm$b;->tX:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object v7, p0, Lcom/google/android/gms/internal/fm$b;->tY:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    goto :goto_c
.end method

###### Class com.google.android.gms.internal.fm.c (com.google.android.gms.internal.fm$c)
.class final Lcom/google/android/gms/internal/fm$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/fp;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/internal/fp",
        "<",
        "Lcom/google/android/gms/internal/fk;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic tW:Lcom/google/android/gms/internal/fm;


# direct methods
.method private constructor <init>(Lcom/google/android/gms/internal/fm;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/fm$c;->tW:Lcom/google/android/gms/internal/fm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/internal/fm;Lcom/google/android/gms/internal/fm$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fm$c;-><init>(Lcom/google/android/gms/internal/fm;)V

    return-void
.end method


# virtual methods
.method public bB()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/fm$c;->tW:Lcom/google/android/gms/internal/fm;

    invoke-static {v0}, Lcom/google/android/gms/internal/fm;->a(Lcom/google/android/gms/internal/fm;)V

    return-void
.end method

.method public synthetic bC()Landroid/os/IInterface;
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fm$c;->dr()Lcom/google/android/gms/internal/fk;

    move-result-object v0

    return-object v0
.end method

.method public dr()Lcom/google/android/gms/internal/fk;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/fm$c;->tW:Lcom/google/android/gms/internal/fm;

    invoke-static {v0}, Lcom/google/android/gms/internal/fm;->b(Lcom/google/android/gms/internal/fm;)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    return-object v0
.end method

###### Class com.google.android.gms.internal.fm.d (com.google.android.gms.internal.fm$d)
.class final Lcom/google/android/gms/internal/fm$d;
.super Lcom/google/android/gms/internal/dk$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/fk;",
        ">.b<",
        "Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;",
        ">;"
    }
.end annotation


# instance fields
.field private final ka:I

.field private final mPendingIntent:Landroid/app/PendingIntent;

.field private final tV:[Ljava/lang/String;

.field final synthetic tW:Lcom/google/android/gms/internal/fm;

.field private final ua:I


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/fm;ILcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;ILandroid/app/PendingIntent;)V
    .registers 7

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/google/android/gms/internal/fm$d;->tW:Lcom/google/android/gms/internal/fm;

    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    if-ne p2, v0, :cond_19

    :goto_8
    invoke-static {v0}, Lcom/google/android/gms/internal/dg;->n(Z)V

    iput p2, p0, Lcom/google/android/gms/internal/fm$d;->ua:I

    invoke-static {p4}, Lcom/google/android/gms/location/LocationStatusCodes;->aD(I)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/fm$d;->ka:I

    iput-object p5, p0, Lcom/google/android/gms/internal/fm$d;->mPendingIntent:Landroid/app/PendingIntent;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fm$d;->tV:[Ljava/lang/String;

    return-void

    :cond_19
    const/4 v0, 0x0

    goto :goto_8
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/fm;ILcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;I[Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/google/android/gms/internal/fm$d;->tW:Lcom/google/android/gms/internal/fm;

    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/dk$b;-><init>(Lcom/google/android/gms/internal/dk;Ljava/lang/Object;)V

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1a

    const/4 v0, 0x1

    :goto_9
    invoke-static {v0}, Lcom/google/android/gms/internal/dg;->n(Z)V

    iput p2, p0, Lcom/google/android/gms/internal/fm$d;->ua:I

    invoke-static {p4}, Lcom/google/android/gms/location/LocationStatusCodes;->aD(I)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/fm$d;->ka:I

    iput-object p5, p0, Lcom/google/android/gms/internal/fm$d;->tV:[Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fm$d;->mPendingIntent:Landroid/app/PendingIntent;

    return-void

    :cond_1a
    const/4 v0, 0x0

    goto :goto_9
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;)V
    .registers 5

    if-eqz p1, :cond_21

    iget v0, p0, Lcom/google/android/gms/internal/fm$d;->ua:I

    packed-switch v0, :pswitch_data_32

    const-string v0, "LocationClientImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/fm$d;->ua:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    :goto_21
    return-void

    :pswitch_22
    iget v0, p0, Lcom/google/android/gms/internal/fm$d;->ka:I

    iget-object v1, p0, Lcom/google/android/gms/internal/fm$d;->mPendingIntent:Landroid/app/PendingIntent;

    invoke-interface {p1, v0, v1}, Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;->onRemoveGeofencesByPendingIntentResult(ILandroid/app/PendingIntent;)V

    goto :goto_21

    :pswitch_2a
    iget v0, p0, Lcom/google/android/gms/internal/fm$d;->ka:I

    iget-object v1, p0, Lcom/google/android/gms/internal/fm$d;->tV:[Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;->onRemoveGeofencesByRequestIdsResult(I[Ljava/lang/String;)V

    goto :goto_21

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_22
        :pswitch_2a
    .end packed-switch
.end method

.method protected aQ()V
    .registers 1

    return-void
.end method

.method protected synthetic b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fm$d;->a(Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;)V

    return-void
.end method
