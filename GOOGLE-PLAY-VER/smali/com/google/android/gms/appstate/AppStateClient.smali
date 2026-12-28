###### Class com.google.android.gms.appstate.AppStateClient (com.google.android.gms.appstate.AppStateClient)
.class public final Lcom/google/android/gms/appstate/AppStateClient;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/appstate/AppStateClient$a;,
        Lcom/google/android/gms/appstate/AppStateClient$Builder;
    }
.end annotation


# static fields
.field public static final STATUS_CLIENT_RECONNECT_REQUIRED:I = 0x2

.field public static final STATUS_DEVELOPER_ERROR:I = 0x7

.field public static final STATUS_INTERNAL_ERROR:I = 0x1

.field public static final STATUS_NETWORK_ERROR_NO_DATA:I = 0x4

.field public static final STATUS_NETWORK_ERROR_OPERATION_DEFERRED:I = 0x5

.field public static final STATUS_NETWORK_ERROR_OPERATION_FAILED:I = 0x6

.field public static final STATUS_NETWORK_ERROR_STALE_DATA:I = 0x3

.field public static final STATUS_OK:I = 0x0

.field public static final STATUS_STATE_KEY_LIMIT_EXCEEDED:I = 0x7d3

.field public static final STATUS_STATE_KEY_NOT_FOUND:I = 0x7d2

.field public static final STATUS_WRITE_OUT_OF_DATE_VERSION:I = 0x7d0

.field public static final STATUS_WRITE_SIZE_EXCEEDED:I = 0x7d1


# instance fields
.field private final ju:Lcom/google/android/gms/internal/db;


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "connectedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p3, "connectionFailedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;
    .param p4, "accountName"    # Ljava/lang/String;
    .param p5, "scopes"    # [Ljava/lang/String;

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/db;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/db;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;[Ljava/lang/String;Lcom/google/android/gms/appstate/AppStateClient$1;)V
    .registers 7
    .param p1, "x0"    # Landroid/content/Context;
    .param p2, "x1"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p3, "x2"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;
    .param p4, "x3"    # Ljava/lang/String;
    .param p5, "x4"    # [Ljava/lang/String;
    .param p6, "x5"    # Lcom/google/android/gms/appstate/AppStateClient$1;

    .prologue
    invoke-direct/range {p0 .. p5}, Lcom/google/android/gms/appstate/AppStateClient;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public connect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->connect()V

    return-void
.end method

.method public deleteState(Lcom/google/android/gms/appstate/OnStateDeletedListener;I)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/appstate/OnStateDeletedListener;
    .param p2, "stateKey"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$1;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$1;-><init>(Lcom/google/android/gms/appstate/AppStateClient;Lcom/google/android/gms/appstate/OnStateDeletedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/db;->a(Lcom/google/android/gms/common/api/a$c;I)V

    return-void
.end method

.method public disconnect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->disconnect()V

    return-void
.end method

.method public getMaxNumKeys()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->getMaxNumKeys()I

    move-result v0

    return v0
.end method

.method public getMaxStateSize()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->getMaxStateSize()I

    move-result v0

    return v0
.end method

.method public isConnected()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->isConnected()Z

    move-result v0

    return v0
.end method

.method public isConnecting()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->isConnecting()Z

    move-result v0

    return v0
.end method

.method public isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/db;->isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z

    move-result v0

    return v0
.end method

.method public isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/db;->isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z

    move-result v0

    return v0
.end method

.method public listStates(Lcom/google/android/gms/appstate/OnStateListLoadedListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/appstate/OnStateListLoadedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$2;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$2;-><init>(Lcom/google/android/gms/appstate/AppStateClient;Lcom/google/android/gms/appstate/OnStateListLoadedListener;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/db;->a(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public loadState(Lcom/google/android/gms/appstate/OnStateLoadedListener;I)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/appstate/OnStateLoadedListener;
    .param p2, "stateKey"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$a;

    invoke-direct {v1, p1}, Lcom/google/android/gms/appstate/AppStateClient$a;-><init>(Lcom/google/android/gms/appstate/OnStateLoadedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/db;->b(Lcom/google/android/gms/common/api/a$c;I)V

    return-void
.end method

.method public reconnect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->disconnect()V

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/db;->connect()V

    return-void
.end method

.method public registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/db;->registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/db;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public resolveState(Lcom/google/android/gms/appstate/OnStateLoadedListener;ILjava/lang/String;[B)V
    .registers 7
    .param p1, "listener"    # Lcom/google/android/gms/appstate/OnStateLoadedListener;
    .param p2, "stateKey"    # I
    .param p3, "resolvedVersion"    # Ljava/lang/String;
    .param p4, "resolvedData"    # [B

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$a;

    invoke-direct {v1, p1}, Lcom/google/android/gms/appstate/AppStateClient$a;-><init>(Lcom/google/android/gms/appstate/OnStateLoadedListener;)V

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/google/android/gms/internal/db;->a(Lcom/google/android/gms/common/api/a$c;ILjava/lang/String;[B)V

    return-void
.end method

.method public signOut()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$3;

    invoke-direct {v1, p0}, Lcom/google/android/gms/appstate/AppStateClient$3;-><init>(Lcom/google/android/gms/appstate/AppStateClient;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/db;->b(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public signOut(Lcom/google/android/gms/appstate/OnSignOutCompleteListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/appstate/OnSignOutCompleteListener;

    .prologue
    const-string v0, "Must provide a valid listener"

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$4;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$4;-><init>(Lcom/google/android/gms/appstate/AppStateClient;Lcom/google/android/gms/appstate/OnSignOutCompleteListener;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/db;->b(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/db;->unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/db;->unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public updateState(I[B)V
    .registers 6
    .param p1, "stateKey"    # I
    .param p2, "data"    # [B

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/android/gms/appstate/AppStateClient$a;-><init>(Lcom/google/android/gms/appstate/OnStateLoadedListener;)V

    invoke-virtual {v0, v1, p1, p2}, Lcom/google/android/gms/internal/db;->a(Lcom/google/android/gms/common/api/a$c;I[B)V

    return-void
.end method

.method public updateStateImmediate(Lcom/google/android/gms/appstate/OnStateLoadedListener;I[B)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/appstate/OnStateLoadedListener;
    .param p2, "stateKey"    # I
    .param p3, "data"    # [B

    .prologue
    const-string v0, "Must provide a valid listener"

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/du;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient;->ju:Lcom/google/android/gms/internal/db;

    new-instance v1, Lcom/google/android/gms/appstate/AppStateClient$a;

    invoke-direct {v1, p1}, Lcom/google/android/gms/appstate/AppStateClient$a;-><init>(Lcom/google/android/gms/appstate/OnStateLoadedListener;)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/google/android/gms/internal/db;->a(Lcom/google/android/gms/common/api/a$c;I[B)V

    return-void
.end method

###### Class com.google.android.gms.appstate.AppStateClient.AnonymousClass1 (com.google.android.gms.appstate.AppStateClient$1)
.class Lcom/google/android/gms/appstate/AppStateClient$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/appstate/AppStateClient;->deleteState(Lcom/google/android/gms/appstate/OnStateDeletedListener;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/appstate/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic jv:Lcom/google/android/gms/appstate/OnStateDeletedListener;

.field final synthetic jw:Lcom/google/android/gms/appstate/AppStateClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/appstate/AppStateClient;Lcom/google/android/gms/appstate/OnStateDeletedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$1;->jw:Lcom/google/android/gms/appstate/AppStateClient;

    iput-object p2, p0, Lcom/google/android/gms/appstate/AppStateClient$1;->jv:Lcom/google/android/gms/appstate/OnStateDeletedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/appstate/b$b;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$1;->jv:Lcom/google/android/gms/appstate/OnStateDeletedListener;

    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$b;->aK()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/appstate/OnStateDeletedListener;->onStateDeleted(II)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/appstate/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$1;->a(Lcom/google/android/gms/appstate/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.appstate.AppStateClient.AnonymousClass2 (com.google.android.gms.appstate.AppStateClient$2)
.class Lcom/google/android/gms/appstate/AppStateClient$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/appstate/AppStateClient;->listStates(Lcom/google/android/gms/appstate/OnStateListLoadedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/appstate/b$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic jw:Lcom/google/android/gms/appstate/AppStateClient;

.field final synthetic jx:Lcom/google/android/gms/appstate/OnStateListLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/appstate/AppStateClient;Lcom/google/android/gms/appstate/OnStateListLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$2;->jw:Lcom/google/android/gms/appstate/AppStateClient;

    iput-object p2, p0, Lcom/google/android/gms/appstate/AppStateClient$2;->jx:Lcom/google/android/gms/appstate/OnStateListLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/appstate/b$c;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$2;->jx:Lcom/google/android/gms/appstate/OnStateListLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$c;->aN()Lcom/google/android/gms/appstate/AppStateBuffer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/appstate/OnStateListLoadedListener;->onStateListLoaded(ILcom/google/android/gms/appstate/AppStateBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/appstate/b$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$2;->a(Lcom/google/android/gms/appstate/b$c;)V

    return-void
.end method

###### Class com.google.android.gms.appstate.AppStateClient.AnonymousClass3 (com.google.android.gms.appstate.AppStateClient$3)
.class Lcom/google/android/gms/appstate/AppStateClient$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/appstate/AppStateClient;->signOut()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/common/api/Status;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic jw:Lcom/google/android/gms/appstate/AppStateClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/appstate/AppStateClient;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$3;->jw:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/api/Status;)V
    .registers 2

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$3;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

###### Class com.google.android.gms.appstate.AppStateClient.AnonymousClass4 (com.google.android.gms.appstate.AppStateClient$4)
.class Lcom/google/android/gms/appstate/AppStateClient$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/appstate/AppStateClient;->signOut(Lcom/google/android/gms/appstate/OnSignOutCompleteListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/common/api/Status;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic jw:Lcom/google/android/gms/appstate/AppStateClient;

.field final synthetic jy:Lcom/google/android/gms/appstate/OnSignOutCompleteListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/appstate/AppStateClient;Lcom/google/android/gms/appstate/OnSignOutCompleteListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$4;->jw:Lcom/google/android/gms/appstate/AppStateClient;

    iput-object p2, p0, Lcom/google/android/gms/appstate/AppStateClient$4;->jy:Lcom/google/android/gms/appstate/OnSignOutCompleteListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/api/Status;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$4;->jy:Lcom/google/android/gms/appstate/OnSignOutCompleteListener;

    invoke-interface {v0}, Lcom/google/android/gms/appstate/OnSignOutCompleteListener;->onSignOutComplete()V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$4;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

###### Class com.google.android.gms.appstate.AppStateClient.Builder (com.google.android.gms.appstate.AppStateClient$Builder)
.class public final Lcom/google/android/gms/appstate/AppStateClient$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/appstate/AppStateClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final jz:[Ljava/lang/String;


# instance fields
.field private jA:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

.field private jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

.field private jC:[Ljava/lang/String;

.field private jD:Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "https://www.googleapis.com/auth/appstate"

    aput-object v2, v0, v1

    sput-object v0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jz:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "connectedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p3, "connectionFailedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jA:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iput-object p3, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    sget-object v0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jz:[Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jC:[Ljava/lang/String;

    const-string v0, "<<default account>>"

    iput-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jD:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public create()Lcom/google/android/gms/appstate/AppStateClient;
    .registers 8

    new-instance v0, Lcom/google/android/gms/appstate/AppStateClient;

    iget-object v1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jA:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iget-object v3, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    iget-object v4, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jD:Ljava/lang/String;

    iget-object v5, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jC:[Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/appstate/AppStateClient;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;[Ljava/lang/String;Lcom/google/android/gms/appstate/AppStateClient$1;)V

    return-object v0
.end method

.method public setAccountName(Ljava/lang/String;)Lcom/google/android/gms/appstate/AppStateClient$Builder;
    .registers 3
    .param p1, "accountName"    # Ljava/lang/String;

    .prologue
    invoke-static {p1}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jD:Ljava/lang/String;

    return-object p0
.end method

.method public varargs setScopes([Ljava/lang/String;)Lcom/google/android/gms/appstate/AppStateClient$Builder;
    .registers 2
    .param p1, "scopes"    # [Ljava/lang/String;

    .prologue
    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jC:[Ljava/lang/String;

    return-object p0
.end method

###### Class com.google.android.gms.appstate.AppStateClient.a (com.google.android.gms.appstate.AppStateClient$a)
.class final Lcom/google/android/gms/appstate/AppStateClient$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/appstate/AppStateClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/appstate/b$e;",
        ">;"
    }
.end annotation


# instance fields
.field private final jE:Lcom/google/android/gms/appstate/OnStateLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/appstate/OnStateLoadedListener;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$a;->jE:Lcom/google/android/gms/appstate/OnStateLoadedListener;

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/appstate/b$e;)V
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/appstate/AppStateClient$a;->jE:Lcom/google/android/gms/appstate/OnStateLoadedListener;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$e;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_2e

    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$e;->aP()Lcom/google/android/gms/appstate/b$a;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/dg;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/google/android/gms/appstate/AppStateClient$a;->jE:Lcom/google/android/gms/appstate/OnStateLoadedListener;

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$a;->aK()I

    move-result v2

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$a;->aL()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$a;->getLocalData()[B

    move-result-object v4

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$a;->aM()[B

    move-result-object v0

    invoke-interface {v1, v2, v3, v4, v0}, Lcom/google/android/gms/appstate/OnStateLoadedListener;->onStateConflict(ILjava/lang/String;[B[B)V

    goto :goto_4

    :cond_2e
    invoke-interface {p1}, Lcom/google/android/gms/appstate/b$e;->aO()Lcom/google/android/gms/appstate/b$d;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/dg;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/google/android/gms/appstate/AppStateClient$a;->jE:Lcom/google/android/gms/appstate/OnStateLoadedListener;

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$d;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v2

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$d;->aK()I

    move-result v3

    invoke-interface {v0}, Lcom/google/android/gms/appstate/b$d;->getLocalData()[B

    move-result-object v0

    invoke-interface {v1, v2, v3, v0}, Lcom/google/android/gms/appstate/OnStateLoadedListener;->onStateLoaded(II[B)V

    goto :goto_4
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/appstate/b$e;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/appstate/AppStateClient$a;->a(Lcom/google/android/gms/appstate/b$e;)V

    return-void
.end method
