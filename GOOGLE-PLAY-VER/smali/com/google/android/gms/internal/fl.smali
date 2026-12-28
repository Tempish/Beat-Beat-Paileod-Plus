###### Class com.google.android.gms.internal.fl (com.google.android.gms.internal.fl)
.class public Lcom/google/android/gms/internal/fl;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/fl$a;,
        Lcom/google/android/gms/internal/fl$b;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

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

.field private tN:Landroid/content/ContentProviderClient;

.field private tO:Z

.field private tP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Lcom/google/android/gms/location/LocationListener;",
            "Lcom/google/android/gms/internal/fl$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/fp;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/google/android/gms/internal/fp",
            "<",
            "Lcom/google/android/gms/internal/fk;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fl;->tN:Landroid/content/ContentProviderClient;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/fl;->tO:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/google/android/gms/internal/fl;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    return-void
.end method


# virtual methods
.method public dq()V
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/fl;->tO:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/fl;->setMockMode(Z)V

    :cond_8
    return-void
.end method

.method public getLastLocation()Landroid/location/Location;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    :try_start_5
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fk;->dp()Landroid/location/Location;
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_12

    move-result-object v0

    return-object v0

    :catch_12
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeAllListeners()V
    .registers 5

    :try_start_0
    iget-object v2, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    monitor-enter v2
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_2a

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fl$b;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v1}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/fk;

    invoke-interface {v1, v0}, Lcom/google/android/gms/internal/fk;->a(Lcom/google/android/gms/location/a;)V

    goto :goto_d

    :catchall_27
    move-exception v0

    monitor-exit v2
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    :try_start_29
    throw v0
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2a} :catch_2a

    :catch_2a
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_31
    :try_start_31
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    monitor-exit v2
    :try_end_37
    .catchall {:try_start_31 .. :try_end_37} :catchall_27

    return-void
.end method

.method public removeLocationUpdates(Landroid/app/PendingIntent;)V
    .registers 4
    .param p1, "callbackIntent"    # Landroid/app/PendingIntent;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    :try_start_5
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/fk;->a(Landroid/app/PendingIntent;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeLocationUpdates(Lcom/google/android/gms/location/LocationListener;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/location/LocationListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    const-string v0, "Invalid null listener"

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    monitor-enter v2

    :try_start_d
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fl$b;

    iget-object v1, p0, Lcom/google/android/gms/internal/fl;->tN:Landroid/content/ContentProviderClient;

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/google/android/gms/internal/fl;->tN:Landroid/content/ContentProviderClient;

    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/android/gms/internal/fl;->tN:Landroid/content/ContentProviderClient;

    :cond_29
    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fl$b;->release()V
    :try_end_2e
    .catchall {:try_start_d .. :try_end_2e} :catchall_42

    :try_start_2e
    iget-object v1, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v1}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/fk;

    invoke-interface {v1, v0}, Lcom/google/android/gms/internal/fk;->a(Lcom/google/android/gms/location/a;)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_39} :catch_3b
    .catchall {:try_start_2e .. :try_end_39} :catchall_42

    :cond_39
    :try_start_39
    monitor-exit v2

    return-void

    :catch_3b
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_42
    move-exception v0

    monitor-exit v2
    :try_end_44
    .catchall {:try_start_39 .. :try_end_44} :catchall_42

    throw v0
.end method

.method public requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Landroid/app/PendingIntent;)V
    .registers 5
    .param p1, "request"    # Lcom/google/android/gms/location/LocationRequest;
    .param p2, "callbackIntent"    # Landroid/app/PendingIntent;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    :try_start_5
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-interface {v0, p1, p2}, Lcom/google/android/gms/internal/fk;->a(Lcom/google/android/gms/location/LocationRequest;Landroid/app/PendingIntent;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V
    .registers 8
    .param p1, "request"    # Lcom/google/android/gms/location/LocationRequest;
    .param p2, "listener"    # Lcom/google/android/gms/location/LocationListener;
    .param p3, "looper"    # Landroid/os/Looper;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    if-nez p3, :cond_10

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    const-string v1, "Can\'t create handler inside thread that has not called Looper.prepare()"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    iget-object v2, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    monitor-enter v2

    :try_start_13
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fl$b;

    if-nez v0, :cond_45

    new-instance v0, Lcom/google/android/gms/internal/fl$b;

    invoke-direct {v0, p2, p3}, Lcom/google/android/gms/internal/fl$b;-><init>(Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V

    move-object v1, v0

    :goto_23
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tP:Ljava/util/HashMap;

    invoke-virtual {v0, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catchall {:try_start_13 .. :try_end_28} :catchall_42

    :try_start_28
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    iget-object v3, p0, Lcom/google/android/gms/internal/fl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, p1, v1, v3}, Lcom/google/android/gms/internal/fk;->a(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/a;Ljava/lang/String;)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_39} :catch_3b
    .catchall {:try_start_28 .. :try_end_39} :catchall_42

    :try_start_39
    monitor-exit v2

    return-void

    :catch_3b
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_42
    move-exception v0

    monitor-exit v2
    :try_end_44
    .catchall {:try_start_39 .. :try_end_44} :catchall_42

    throw v0

    :cond_45
    move-object v1, v0

    goto :goto_23
.end method

.method public setMockLocation(Landroid/location/Location;)V
    .registers 4
    .param p1, "mockLocation"    # Landroid/location/Location;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    :try_start_5
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/fk;->setMockLocation(Landroid/location/Location;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setMockMode(Z)V
    .registers 4
    .param p1, "isMockMode"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bB()V

    :try_start_5
    iget-object v0, p0, Lcom/google/android/gms/internal/fl;->tM:Lcom/google/android/gms/internal/fp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fp;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fk;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/fk;->setMockMode(Z)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_13

    iput-boolean p1, p0, Lcom/google/android/gms/internal/fl;->tO:Z

    return-void

    :catch_13
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

###### Class com.google.android.gms.internal.fl.a (com.google.android.gms.internal.fl$a)
.class Lcom/google/android/gms/internal/fl$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final tQ:Lcom/google/android/gms/location/LocationListener;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/location/LocationListener;)V
    .registers 2

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/fl$a;->tQ:Lcom/google/android/gms/location/LocationListener;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V
    .registers 3

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/fl$a;->tQ:Lcom/google/android/gms/location/LocationListener;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1c

    const-string v0, "LocationClientHelper"

    const-string v1, "unknown message in LocationHandler.handleMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_c
    return-void

    :pswitch_d
    new-instance v1, Landroid/location/Location;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/location/Location;

    invoke-direct {v1, v0}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/fl$a;->tQ:Lcom/google/android/gms/location/LocationListener;

    invoke-interface {v0, v1}, Lcom/google/android/gms/location/LocationListener;->onLocationChanged(Landroid/location/Location;)V

    goto :goto_c

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_d
    .end packed-switch
.end method

###### Class com.google.android.gms.internal.fl.b (com.google.android.gms.internal.fl$b)
.class Lcom/google/android/gms/internal/fl$b;
.super Lcom/google/android/gms/location/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/fl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private tR:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V
    .registers 4

    invoke-direct {p0}, Lcom/google/android/gms/location/a$a;-><init>()V

    if-nez p2, :cond_d

    new-instance v0, Lcom/google/android/gms/internal/fl$a;

    invoke-direct {v0, p1}, Lcom/google/android/gms/internal/fl$a;-><init>(Lcom/google/android/gms/location/LocationListener;)V

    :goto_a
    iput-object v0, p0, Lcom/google/android/gms/internal/fl$b;->tR:Landroid/os/Handler;

    return-void

    :cond_d
    new-instance v0, Lcom/google/android/gms/internal/fl$a;

    invoke-direct {v0, p1, p2}, Lcom/google/android/gms/internal/fl$a;-><init>(Lcom/google/android/gms/location/LocationListener;Landroid/os/Looper;)V

    goto :goto_a
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 4
    .param p1, "location"    # Landroid/location/Location;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/fl$b;->tR:Landroid/os/Handler;

    if-nez v0, :cond_c

    const-string v0, "LocationClientHelper"

    const-string v1, "Received a location in client after calling removeLocationUpdates."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_b
    return-void

    :cond_c
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/google/android/gms/internal/fl$b;->tR:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_b
.end method

.method public release()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fl$b;->tR:Landroid/os/Handler;

    return-void
.end method
