###### Class com.google.android.gms.drive.internal.m (com.google.android.gms.drive.internal.m)
.class public Lcom/google/android/gms/drive/internal/m;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/drive/DriveResource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/drive/internal/m$b;,
        Lcom/google/android/gms/drive/internal/m$c;,
        Lcom/google/android/gms/drive/internal/m$d;,
        Lcom/google/android/gms/drive/internal/m$a;
    }
.end annotation


# instance fields
.field private final nV:Lcom/google/android/gms/drive/DriveId;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/drive/DriveId;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m;->nV:Lcom/google/android/gms/drive/DriveId;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/drive/internal/m;)Lcom/google/android/gms/drive/DriveId;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/m;->nV:Lcom/google/android/gms/drive/DriveId;

    return-object v0
.end method


# virtual methods
.method public getDriveId()Lcom/google/android/gms/drive/DriveId;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/m;->nV:Lcom/google/android/gms/drive/DriveId;

    return-object v0
.end method

.method public getMetadata(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;
    .registers 3
    .param p1, "apiClient"    # Lcom/google/android/gms/common/api/GoogleApiClient;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveResource$MetadataResult;",
            "Lcom/google/android/gms/drive/DriveResource$OnMetadataRetrievedCallback;",
            ">;"
        }
    .end annotation

    .prologue
    new-instance v0, Lcom/google/android/gms/drive/internal/m$1;

    invoke-direct {v0, p0}, Lcom/google/android/gms/drive/internal/m$1;-><init>(Lcom/google/android/gms/drive/internal/m;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->a(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;

    move-result-object v0

    return-object v0
.end method

.method public updateMetadata(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/MetadataChangeSet;)Lcom/google/android/gms/common/api/PendingResult;
    .registers 5
    .param p1, "apiClient"    # Lcom/google/android/gms/common/api/GoogleApiClient;
    .param p2, "changeSet"    # Lcom/google/android/gms/drive/MetadataChangeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "Lcom/google/android/gms/drive/MetadataChangeSet;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveResource$MetadataResult;",
            "Lcom/google/android/gms/drive/DriveResource$OnMetadataUpdatedCallback;",
            ">;"
        }
    .end annotation

    .prologue
    if-nez p2, :cond_a

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ChangeSet must be provided."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    new-instance v0, Lcom/google/android/gms/drive/internal/m$2;

    invoke-direct {v0, p0, p2}, Lcom/google/android/gms/drive/internal/m$2;-><init>(Lcom/google/android/gms/drive/internal/m;Lcom/google/android/gms/drive/MetadataChangeSet;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->b(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.android.gms.drive.internal.m.AnonymousClass1 (com.google.android.gms.drive.internal.m$1)
.class Lcom/google/android/gms/drive/internal/m$1;
.super Lcom/google/android/gms/drive/internal/m$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/drive/internal/m;->getMetadata(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic oD:Lcom/google/android/gms/drive/internal/m;


# direct methods
.method constructor <init>(Lcom/google/android/gms/drive/internal/m;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m$1;->oD:Lcom/google/android/gms/drive/internal/m;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/drive/internal/m$a;-><init>(Lcom/google/android/gms/drive/internal/m;Lcom/google/android/gms/drive/internal/m$1;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/internal/j;)V
    .registers 7

    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/j;->cu()Lcom/google/android/gms/drive/internal/o;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/drive/internal/GetMetadataRequest;

    iget-object v2, p0, Lcom/google/android/gms/drive/internal/m$1;->oD:Lcom/google/android/gms/drive/internal/m;

    invoke-static {v2}, Lcom/google/android/gms/drive/internal/m;->a(Lcom/google/android/gms/drive/internal/m;)Lcom/google/android/gms/drive/DriveId;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/google/android/gms/drive/internal/GetMetadataRequest;-><init>(Lcom/google/android/gms/drive/DriveId;)V

    new-instance v2, Lcom/google/android/gms/drive/internal/m$b;

    invoke-direct {v2, p0}, Lcom/google/android/gms/drive/internal/m$b;-><init>(Lcom/google/android/gms/common/api/a$c;)V

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/drive/internal/o;->a(Lcom/google/android/gms/drive/internal/GetMetadataRequest;Lcom/google/android/gms/drive/internal/p;)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_18} :catch_19

    :goto_18
    return-void

    :catch_19
    move-exception v0

    new-instance v1, Lcom/google/android/gms/drive/internal/m$c;

    new-instance v2, Lcom/google/android/gms/common/api/Status;

    const/16 v3, 0x8

    invoke-virtual {v0}, Landroid/os/RemoteException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0, v4}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-direct {v1, v2, v4}, Lcom/google/android/gms/drive/internal/m$c;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/drive/internal/m$1;->a(Lcom/google/android/gms/common/api/Result;)V

    goto :goto_18
.end method

.method protected synthetic b(Lcom/google/android/gms/common/api/Api$a;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/drive/internal/j;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/m$1;->a(Lcom/google/android/gms/drive/internal/j;)V

    return-void
.end method

###### Class com.google.android.gms.drive.internal.m.AnonymousClass2 (com.google.android.gms.drive.internal.m$2)
.class Lcom/google/android/gms/drive/internal/m$2;
.super Lcom/google/android/gms/drive/internal/m$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/drive/internal/m;->updateMetadata(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/MetadataChangeSet;)Lcom/google/android/gms/common/api/PendingResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic oD:Lcom/google/android/gms/drive/internal/m;

.field final synthetic oz:Lcom/google/android/gms/drive/MetadataChangeSet;


# direct methods
.method constructor <init>(Lcom/google/android/gms/drive/internal/m;Lcom/google/android/gms/drive/MetadataChangeSet;)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m$2;->oD:Lcom/google/android/gms/drive/internal/m;

    iput-object p2, p0, Lcom/google/android/gms/drive/internal/m$2;->oz:Lcom/google/android/gms/drive/MetadataChangeSet;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/drive/internal/m$d;-><init>(Lcom/google/android/gms/drive/internal/m;Lcom/google/android/gms/drive/internal/m$1;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/internal/j;)V
    .registers 7

    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/j;->cu()Lcom/google/android/gms/drive/internal/o;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/drive/internal/UpdateMetadataRequest;

    iget-object v2, p0, Lcom/google/android/gms/drive/internal/m$2;->oD:Lcom/google/android/gms/drive/internal/m;

    invoke-static {v2}, Lcom/google/android/gms/drive/internal/m;->a(Lcom/google/android/gms/drive/internal/m;)Lcom/google/android/gms/drive/DriveId;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/drive/internal/m$2;->oz:Lcom/google/android/gms/drive/MetadataChangeSet;

    invoke-virtual {v3}, Lcom/google/android/gms/drive/MetadataChangeSet;->ct()Lcom/google/android/gms/drive/metadata/internal/MetadataBundle;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/drive/internal/UpdateMetadataRequest;-><init>(Lcom/google/android/gms/drive/DriveId;Lcom/google/android/gms/drive/metadata/internal/MetadataBundle;)V

    new-instance v2, Lcom/google/android/gms/drive/internal/m$b;

    invoke-direct {v2, p0}, Lcom/google/android/gms/drive/internal/m$b;-><init>(Lcom/google/android/gms/common/api/a$c;)V

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/drive/internal/o;->a(Lcom/google/android/gms/drive/internal/UpdateMetadataRequest;Lcom/google/android/gms/drive/internal/p;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1e} :catch_1f

    :goto_1e
    return-void

    :catch_1f
    move-exception v0

    new-instance v1, Lcom/google/android/gms/drive/internal/m$c;

    new-instance v2, Lcom/google/android/gms/common/api/Status;

    const/16 v3, 0x8

    invoke-virtual {v0}, Landroid/os/RemoteException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0, v4}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-direct {v1, v2, v4}, Lcom/google/android/gms/drive/internal/m$c;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/drive/internal/m$2;->a(Lcom/google/android/gms/common/api/Result;)V

    goto :goto_1e
.end method

.method protected synthetic b(Lcom/google/android/gms/common/api/Api$a;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/drive/internal/j;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/m$2;->a(Lcom/google/android/gms/drive/internal/j;)V

    return-void
.end method

###### Class com.google.android.gms.drive.internal.m.a (com.google.android.gms.drive.internal.m$a)
.class abstract Lcom/google/android/gms/drive/internal/m$a;
.super Lcom/google/android/gms/drive/internal/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/drive/internal/i",
        "<",
        "Lcom/google/android/gms/drive/DriveResource$MetadataResult;",
        "Lcom/google/android/gms/drive/DriveResource$OnMetadataRetrievedCallback;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic oD:Lcom/google/android/gms/drive/internal/m;


# direct methods
.method private constructor <init>(Lcom/google/android/gms/drive/internal/m;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m$a;->oD:Lcom/google/android/gms/drive/internal/m;

    invoke-direct {p0}, Lcom/google/android/gms/drive/internal/i;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/drive/internal/m;Lcom/google/android/gms/drive/internal/m$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/google/android/gms/drive/internal/m$a;-><init>(Lcom/google/android/gms/drive/internal/m;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/DriveResource$OnMetadataRetrievedCallback;Lcom/google/android/gms/drive/DriveResource$MetadataResult;)V
    .registers 3

    invoke-interface {p1, p2}, Lcom/google/android/gms/drive/DriveResource$OnMetadataRetrievedCallback;->onMetadataRetrieved(Lcom/google/android/gms/drive/DriveResource$MetadataResult;)V

    return-void
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/drive/DriveResource$OnMetadataRetrievedCallback;

    check-cast p2, Lcom/google/android/gms/drive/DriveResource$MetadataResult;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/drive/internal/m$a;->a(Lcom/google/android/gms/drive/DriveResource$OnMetadataRetrievedCallback;Lcom/google/android/gms/drive/DriveResource$MetadataResult;)V

    return-void
.end method

.method public synthetic b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/m$a;->j(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/drive/DriveResource$MetadataResult;

    move-result-object v0

    return-object v0
.end method

.method public j(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/drive/DriveResource$MetadataResult;
    .registers 4

    new-instance v0, Lcom/google/android/gms/drive/internal/m$c;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/gms/drive/internal/m$c;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V

    return-object v0
.end method

###### Class com.google.android.gms.drive.internal.m.b (com.google.android.gms.drive.internal.m$b)
.class Lcom/google/android/gms/drive/internal/m$b;
.super Lcom/google/android/gms/drive/internal/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private final jN:Lcom/google/android/gms/common/api/a$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/drive/DriveResource$MetadataResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/a$c;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/drive/DriveResource$MetadataResult;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/drive/internal/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m$b;->jN:Lcom/google/android/gms/common/api/a$c;

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/drive/internal/OnMetadataResponse;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/m$b;->jN:Lcom/google/android/gms/common/api/a$c;

    new-instance v1, Lcom/google/android/gms/drive/internal/m$c;

    sget-object v2, Lcom/google/android/gms/common/api/Status;->kW:Lcom/google/android/gms/common/api/Status;

    new-instance v3, Lcom/google/android/gms/drive/internal/g;

    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/OnMetadataResponse;->cB()Lcom/google/android/gms/drive/metadata/internal/MetadataBundle;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/google/android/gms/drive/internal/g;-><init>(Lcom/google/android/gms/drive/metadata/internal/MetadataBundle;)V

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/drive/internal/m$c;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/a$c;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public d(Lcom/google/android/gms/common/api/Status;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/m$b;->jN:Lcom/google/android/gms/common/api/a$c;

    new-instance v1, Lcom/google/android/gms/drive/internal/m$c;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/google/android/gms/drive/internal/m$c;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/a$c;->a(Ljava/lang/Object;)V

    return-void
.end method

###### Class com.google.android.gms.drive.internal.m.c (com.google.android.gms.drive.internal.m$c)
.class Lcom/google/android/gms/drive/internal/m$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/drive/DriveResource$MetadataResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private final jP:Lcom/google/android/gms/common/api/Status;

.field private final oE:Lcom/google/android/gms/drive/Metadata;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m$c;->jP:Lcom/google/android/gms/common/api/Status;

    iput-object p2, p0, Lcom/google/android/gms/drive/internal/m$c;->oE:Lcom/google/android/gms/drive/Metadata;

    return-void
.end method


# virtual methods
.method public getMetadata()Lcom/google/android/gms/drive/Metadata;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/m$c;->oE:Lcom/google/android/gms/drive/Metadata;

    return-object v0
.end method

.method public getStatus()Lcom/google/android/gms/common/api/Status;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/m$c;->jP:Lcom/google/android/gms/common/api/Status;

    return-object v0
.end method

###### Class com.google.android.gms.drive.internal.m.d (com.google.android.gms.drive.internal.m$d)
.class abstract Lcom/google/android/gms/drive/internal/m$d;
.super Lcom/google/android/gms/drive/internal/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/drive/internal/i",
        "<",
        "Lcom/google/android/gms/drive/DriveResource$MetadataResult;",
        "Lcom/google/android/gms/drive/DriveResource$OnMetadataUpdatedCallback;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic oD:Lcom/google/android/gms/drive/internal/m;


# direct methods
.method private constructor <init>(Lcom/google/android/gms/drive/internal/m;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/m$d;->oD:Lcom/google/android/gms/drive/internal/m;

    invoke-direct {p0}, Lcom/google/android/gms/drive/internal/i;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/drive/internal/m;Lcom/google/android/gms/drive/internal/m$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/google/android/gms/drive/internal/m$d;-><init>(Lcom/google/android/gms/drive/internal/m;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/DriveResource$OnMetadataUpdatedCallback;Lcom/google/android/gms/drive/DriveResource$MetadataResult;)V
    .registers 3

    invoke-interface {p1, p2}, Lcom/google/android/gms/drive/DriveResource$OnMetadataUpdatedCallback;->onMetadataUpdated(Lcom/google/android/gms/drive/DriveResource$MetadataResult;)V

    return-void
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/drive/DriveResource$OnMetadataUpdatedCallback;

    check-cast p2, Lcom/google/android/gms/drive/DriveResource$MetadataResult;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/drive/internal/m$d;->a(Lcom/google/android/gms/drive/DriveResource$OnMetadataUpdatedCallback;Lcom/google/android/gms/drive/DriveResource$MetadataResult;)V

    return-void
.end method

.method public synthetic b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/m$d;->j(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/drive/DriveResource$MetadataResult;

    move-result-object v0

    return-object v0
.end method

.method public j(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/drive/DriveResource$MetadataResult;
    .registers 4

    new-instance v0, Lcom/google/android/gms/drive/internal/m$c;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/gms/drive/internal/m$c;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Metadata;)V

    return-object v0
.end method
