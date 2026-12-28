###### Class com.google.android.gms.internal.dm (com.google.android.gms.internal.dm)
.class public final Lcom/google/android/gms/internal/dm;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/dm$a;
    }
.end annotation


# static fields
.field private static final mT:Ljava/lang/Object;

.field private static mU:Lcom/google/android/gms/internal/dm;


# instance fields
.field private final iQ:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mV:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/dm$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/dm;->mT:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dm;->mHandler:Landroid/os/Handler;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/dm;->iQ:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dm;)Ljava/util/HashMap;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    return-object v0
.end method

.method public static s(Landroid/content/Context;)Lcom/google/android/gms/internal/dm;
    .registers 4

    sget-object v1, Lcom/google/android/gms/internal/dm;->mT:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/google/android/gms/internal/dm;->mU:Lcom/google/android/gms/internal/dm;

    if-nez v0, :cond_12

    new-instance v0, Lcom/google/android/gms/internal/dm;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/dm;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/google/android/gms/internal/dm;->mU:Lcom/google/android/gms/internal/dm;

    :cond_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_16

    sget-object v0, Lcom/google/android/gms/internal/dm;->mU:Lcom/google/android/gms/internal/dm;

    return-object v0

    :catchall_16
    move-exception v0

    :try_start_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v0
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/dk",
            "<*>.e;)Z"
        }
    .end annotation

    iget-object v1, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/dm$a;

    if-nez v0, :cond_3a

    new-instance v0, Lcom/google/android/gms/internal/dm$a;

    invoke-direct {v0, p0, p1}, Lcom/google/android/gms/internal/dm$a;-><init>(Lcom/google/android/gms/internal/dm;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dk$e;)V

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.google.android.gms"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/internal/dm;->iQ:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->bH()Lcom/google/android/gms/internal/dm$a$a;

    move-result-object v4

    const/16 v5, 0x81

    invoke-virtual {v3, v2, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/dm$a;->o(Z)V

    iget-object v2, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_34
    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->isBound()Z

    move-result v0

    monitor-exit v1

    return v0

    :cond_3a
    iget-object v2, p0, Lcom/google/android/gms/internal/dm;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/dm$a;->c(Lcom/google/android/gms/internal/dk$e;)Z

    move-result v2

    if-eqz v2, :cond_62

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trying to bind a GmsServiceConnection that was already connected before.  startServiceAction="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_5f
    move-exception v0

    monitor-exit v1
    :try_end_61
    .catchall {:try_start_3 .. :try_end_61} :catchall_5f

    throw v0

    :cond_62
    :try_start_62
    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dk$e;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->getState()I

    move-result v2

    packed-switch v2, :pswitch_data_94

    goto :goto_34

    :pswitch_6d
    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->getBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Lcom/google/android/gms/internal/dk$e;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    goto :goto_34

    :pswitch_79
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.google.android.gms"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/internal/dm;->iQ:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->bH()Lcom/google/android/gms/internal/dm$a$a;

    move-result-object v4

    const/16 v5, 0x81

    invoke-virtual {v3, v2, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/dm$a;->o(Z)V
    :try_end_93
    .catchall {:try_start_62 .. :try_end_93} :catchall_5f

    goto :goto_34

    :pswitch_data_94
    .packed-switch 0x1
        :pswitch_6d
        :pswitch_79
    .end packed-switch
.end method

.method public b(Ljava/lang/String;Lcom/google/android/gms/internal/dk$e;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/dk",
            "<*>.e;)V"
        }
    .end annotation

    iget-object v1, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/dm$a;

    if-nez v0, :cond_29

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Nonexistent connection status for service action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_26
    move-exception v0

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw v0

    :cond_29
    :try_start_29
    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/dm$a;->c(Lcom/google/android/gms/internal/dk$e;)Z

    move-result v2

    if-nez v2, :cond_48

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trying to unbind a GmsServiceConnection  that was not bound before.  startServiceAction="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_48
    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/dm$a;->b(Lcom/google/android/gms/internal/dk$e;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->bJ()Z

    move-result v2

    if-eqz v2, :cond_5f

    iget-object v2, p0, Lcom/google/android/gms/internal/dm;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/dm;->mHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x1388

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_5f
    monitor-exit v1
    :try_end_60
    .catchall {:try_start_29 .. :try_end_60} :catchall_26

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_2c

    const/4 v0, 0x0

    :goto_6
    return v0

    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/dm$a;

    iget-object v1, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    monitor-enter v1

    :try_start_e
    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->bJ()Z

    move-result v2

    if-eqz v2, :cond_26

    iget-object v2, p0, Lcom/google/android/gms/internal/dm;->iQ:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->bH()Lcom/google/android/gms/internal/dm$a$a;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/dm;->mV:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dm$a;->bI()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    monitor-exit v1

    const/4 v0, 0x1

    goto :goto_6

    :catchall_29
    move-exception v0

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_e .. :try_end_2b} :catchall_29

    throw v0

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch
.end method

###### Class com.google.android.gms.internal.dm.a (com.google.android.gms.internal.dm$a)
.class final Lcom/google/android/gms/internal/dm$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/dm$a$a;
    }
.end annotation


# instance fields
.field private mState:I

.field private final mW:Ljava/lang/String;

.field private final mX:Lcom/google/android/gms/internal/dm$a$a;

.field private final mY:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Lcom/google/android/gms/internal/dk",
            "<*>.e;>;"
        }
    .end annotation
.end field

.field private mZ:Z

.field private na:Landroid/os/IBinder;

.field private nb:Landroid/content/ComponentName;

.field final synthetic nc:Lcom/google/android/gms/internal/dm;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dm;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/internal/dm$a;->nc:Lcom/google/android/gms/internal/dm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/dm$a;->mW:Ljava/lang/String;

    new-instance v0, Lcom/google/android/gms/internal/dm$a$a;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/dm$a$a;-><init>(Lcom/google/android/gms/internal/dm$a;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mX:Lcom/google/android/gms/internal/dm$a$a;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mY:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/dm$a;->mState:I

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dm$a;I)I
    .registers 2

    iput p1, p0, Lcom/google/android/gms/internal/dm$a;->mState:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dm$a;Landroid/content/ComponentName;)Landroid/content/ComponentName;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/dm$a;->nb:Landroid/content/ComponentName;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dm$a;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/dm$a;->na:Landroid/os/IBinder;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dm$a;)Ljava/util/HashSet;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mY:Ljava/util/HashSet;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/google/android/gms/internal/dk$e;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/dk",
            "<*>.e;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mY:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/google/android/gms/internal/dk$e;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/dk",
            "<*>.e;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mY:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public bH()Lcom/google/android/gms/internal/dm$a$a;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mX:Lcom/google/android/gms/internal/dm$a$a;

    return-object v0
.end method

.method public bI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mW:Ljava/lang/String;

    return-object v0
.end method

.method public bJ()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mY:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public c(Lcom/google/android/gms/internal/dk$e;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/dk",
            "<*>.e;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->mY:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->na:Landroid/os/IBinder;

    return-object v0
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a;->nb:Landroid/content/ComponentName;

    return-object v0
.end method

.method public getState()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/dm$a;->mState:I

    return v0
.end method

.method public isBound()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/dm$a;->mZ:Z

    return v0
.end method

.method public o(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/gms/internal/dm$a;->mZ:Z

    return-void
.end method

###### Class com.google.android.gms.internal.dm.a.ServiceConnectionC0027a (com.google.android.gms.internal.dm$a$a)
.class public Lcom/google/android/gms/internal/dm$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dm$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic nd:Lcom/google/android/gms/internal/dm$a;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dm$a;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "component"    # Landroid/content/ComponentName;
    .param p2, "binder"    # Landroid/os/IBinder;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/dm$a;->nc:Lcom/google/android/gms/internal/dm;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm;->a(Lcom/google/android/gms/internal/dm;)Ljava/util/HashMap;

    move-result-object v1

    monitor-enter v1

    :try_start_9
    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    invoke-static {v0, p2}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/dk$e;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/dk$e;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    goto :goto_1d

    :catchall_2d
    move-exception v0

    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_9 .. :try_end_2f} :catchall_2d

    throw v0

    :cond_30
    :try_start_30
    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;I)I

    monitor-exit v1
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_2d

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5
    .param p1, "component"    # Landroid/content/ComponentName;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/dm$a;->nc:Lcom/google/android/gms/internal/dm;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm;->a(Lcom/google/android/gms/internal/dm;)Ljava/util/HashMap;

    move-result-object v1

    monitor-enter v1

    :try_start_9
    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    invoke-static {v0}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/dk$e;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dk$e;->onServiceDisconnected(Landroid/content/ComponentName;)V

    goto :goto_1e

    :catchall_2e
    move-exception v0

    monitor-exit v1
    :try_end_30
    .catchall {:try_start_9 .. :try_end_30} :catchall_2e

    throw v0

    :cond_31
    :try_start_31
    iget-object v0, p0, Lcom/google/android/gms/internal/dm$a$a;->nd:Lcom/google/android/gms/internal/dm$a;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/dm$a;->a(Lcom/google/android/gms/internal/dm$a;I)I

    monitor-exit v1
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_2e

    return-void
.end method
