###### Class com.google.android.gms.plus.PlusClient (com.google.android.gms.plus.PlusClient)
.class public Lcom/google/android/gms/plus/PlusClient;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/plus/PlusClient$Builder;,
        Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;,
        Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;,
        Lcom/google/android/gms/plus/PlusClient$OrderBy;,
        Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;
    }
.end annotation


# instance fields
.field final zl:Lcom/google/android/gms/internal/gq;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/gq;)V
    .registers 2
    .param p1, "plusClientImpl"    # Lcom/google/android/gms/internal/gq;

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    return-void
.end method


# virtual methods
.method public clearDefaultAccount()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->clearDefaultAccount()V

    return-void
.end method

.method public connect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->connect()V

    return-void
.end method

.method public disconnect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->disconnect()V

    return-void
.end method

.method ep()Lcom/google/android/gms/internal/gq;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    return-object v0
.end method

.method public getAccountName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->getAccountName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPerson()Lcom/google/android/gms/plus/model/people/Person;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->getCurrentPerson()Lcom/google/android/gms/plus/model/people/Person;

    move-result-object v0

    return-object v0
.end method

.method public isConnected()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->isConnected()Z

    move-result v0

    return v0
.end method

.method public isConnecting()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gq;->isConnecting()Z

    move-result v0

    return v0
.end method

.method public isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z

    move-result v0

    return v0
.end method

.method public isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z

    move-result v0

    return v0
.end method

.method public loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;)V

    return-void
.end method

.method public loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;ILjava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;
    .param p2, "maxResults"    # I
    .param p3, "pageToken"    # Ljava/lang/String;
    .param p4, "targetUrl"    # Landroid/net/Uri;
    .param p5, "type"    # Ljava/lang/String;
    .param p6, "userId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/gq;->loadMoments(Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;ILjava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public loadPeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/util/Collection;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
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

    .prologue
    .local p2, "personIds":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/gq;->a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/util/Collection;)V

    return-void
.end method

.method public varargs loadPeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;[Ljava/lang/String;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
    .param p2, "personIds"    # [Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/gq;->a(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;[Ljava/lang/String;)V

    return-void
.end method

.method public loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;ILjava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
    .param p2, "orderBy"    # I
    .param p3, "pageToken"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/gq;->loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;ILjava/lang/String;)V

    return-void
.end method

.method public loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/lang/String;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
    .param p2, "pageToken"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/gq;->loadVisiblePeople(Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;Ljava/lang/String;)V

    return-void
.end method

.method public registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public removeMoment(Ljava/lang/String;)V
    .registers 3
    .param p1, "momentId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->removeMoment(Ljava/lang/String;)V

    return-void
.end method

.method public revokeAccessAndDisconnect(Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->revokeAccessAndDisconnect(Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;)V

    return-void
.end method

.method public unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public writeMoment(Lcom/google/android/gms/plus/model/moments/Moment;)V
    .registers 3
    .param p1, "moment"    # Lcom/google/android/gms/plus/model/moments/Moment;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient;->zl:Lcom/google/android/gms/internal/gq;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gq;->writeMoment(Lcom/google/android/gms/plus/model/moments/Moment;)V

    return-void
.end method

###### Class com.google.android.gms.plus.PlusClient.Builder (com.google.android.gms.plus.PlusClient$Builder)
.class public Lcom/google/android/gms/plus/PlusClient$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/plus/PlusClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

.field private final mContext:Landroid/content/Context;

.field private final zm:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

.field private final zn:Lcom/google/android/gms/internal/gt;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "connectionCallbacks"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p3, "connectionFailedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zm:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iput-object p3, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    new-instance v0, Lcom/google/android/gms/internal/gt;

    iget-object v1, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/gt;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zn:Lcom/google/android/gms/internal/gt;

    return-void
.end method


# virtual methods
.method public build()Lcom/google/android/gms/plus/PlusClient;
    .registers 7

    new-instance v0, Lcom/google/android/gms/plus/PlusClient;

    new-instance v1, Lcom/google/android/gms/internal/gq;

    iget-object v2, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zn:Lcom/google/android/gms/internal/gt;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/gt;->eE()Lcom/google/android/gms/internal/gs;

    move-result-object v3

    iget-object v4, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zm:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iget-object v5, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/google/android/gms/internal/gq;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/gs;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    invoke-direct {v0, v1}, Lcom/google/android/gms/plus/PlusClient;-><init>(Lcom/google/android/gms/internal/gq;)V

    return-object v0
.end method

.method public clearScopes()Lcom/google/android/gms/plus/PlusClient$Builder;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zn:Lcom/google/android/gms/internal/gt;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/gt;->eD()Lcom/google/android/gms/internal/gt;

    return-object p0
.end method

.method public setAccountName(Ljava/lang/String;)Lcom/google/android/gms/plus/PlusClient$Builder;
    .registers 3
    .param p1, "accountName"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zn:Lcom/google/android/gms/internal/gt;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gt;->ak(Ljava/lang/String;)Lcom/google/android/gms/internal/gt;

    return-object p0
.end method

.method public varargs setActions([Ljava/lang/String;)Lcom/google/android/gms/plus/PlusClient$Builder;
    .registers 3
    .param p1, "actions"    # [Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zn:Lcom/google/android/gms/internal/gt;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gt;->e([Ljava/lang/String;)Lcom/google/android/gms/internal/gt;

    return-object p0
.end method

.method public varargs setScopes([Ljava/lang/String;)Lcom/google/android/gms/plus/PlusClient$Builder;
    .registers 3
    .param p1, "scopes"    # [Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/plus/PlusClient$Builder;->zn:Lcom/google/android/gms/internal/gt;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/gt;->d([Ljava/lang/String;)Lcom/google/android/gms/internal/gt;

    return-object p0
.end method

###### Class com.google.android.gms.plus.PlusClient.OnAccessRevokedListener (com.google.android.gms.plus.PlusClient$OnAccessRevokedListener)
.class public interface abstract Lcom/google/android/gms/plus/PlusClient$OnAccessRevokedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/plus/PlusClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnAccessRevokedListener"
.end annotation


# virtual methods
.method public abstract onAccessRevoked(Lcom/google/android/gms/common/ConnectionResult;)V
.end method

###### Class com.google.android.gms.plus.PlusClient.OnMomentsLoadedListener (com.google.android.gms.plus.PlusClient$OnMomentsLoadedListener)
.class public interface abstract Lcom/google/android/gms/plus/PlusClient$OnMomentsLoadedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/plus/PlusClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnMomentsLoadedListener"
.end annotation


# virtual methods
.method public abstract onMomentsLoaded(Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/plus/model/moments/MomentBuffer;Ljava/lang/String;Ljava/lang/String;)V
.end method

###### Class com.google.android.gms.plus.PlusClient.OnPeopleLoadedListener (com.google.android.gms.plus.PlusClient$OnPeopleLoadedListener)
.class public interface abstract Lcom/google/android/gms/plus/PlusClient$OnPeopleLoadedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/plus/PlusClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnPeopleLoadedListener"
.end annotation


# virtual methods
.method public abstract onPeopleLoaded(Lcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/plus/model/people/PersonBuffer;Ljava/lang/String;)V
.end method

###### Class com.google.android.gms.plus.PlusClient.OrderBy (com.google.android.gms.plus.PlusClient$OrderBy)
.class public interface abstract Lcom/google/android/gms/plus/PlusClient$OrderBy;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/plus/PlusClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OrderBy"
.end annotation


# static fields
.field public static final ALPHABETICAL:I = 0x0

.field public static final BEST:I = 0x1
