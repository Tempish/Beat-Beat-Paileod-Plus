###### Class com.google.android.gms.drive.internal.k (com.google.android.gms.drive.internal.k)
.class public Lcom/google/android/gms/drive/internal/k;
.super Lcom/google/android/gms/drive/internal/m;

# interfaces
.implements Lcom/google/android/gms/drive/DriveFile;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/drive/internal/k$a;,
        Lcom/google/android/gms/drive/internal/k$b;,
        Lcom/google/android/gms/drive/internal/k$c;
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/google/android/gms/drive/DriveId;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/google/android/gms/drive/internal/m;-><init>(Lcom/google/android/gms/drive/DriveId;)V

    return-void
.end method


# virtual methods
.method public commitAndCloseContents(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;
    .registers 5
    .param p1, "apiClient"    # Lcom/google/android/gms/common/api/GoogleApiClient;
    .param p2, "contents"    # Lcom/google/android/gms/drive/Contents;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "Lcom/google/android/gms/drive/Contents;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/common/api/Status;",
            "Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;",
            ">;"
        }
    .end annotation

    .prologue
    if-nez p2, :cond_a

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Contents must be provided."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    new-instance v0, Lcom/google/android/gms/drive/internal/k$2;

    invoke-direct {v0, p0, p2}, Lcom/google/android/gms/drive/internal/k$2;-><init>(Lcom/google/android/gms/drive/internal/k;Lcom/google/android/gms/drive/Contents;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->b(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;

    move-result-object v0

    return-object v0
.end method

.method public discardContents(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;
    .registers 4
    .param p1, "apiClient"    # Lcom/google/android/gms/common/api/GoogleApiClient;
    .param p2, "contents"    # Lcom/google/android/gms/drive/Contents;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "Lcom/google/android/gms/drive/Contents;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/common/api/Status;",
            "Lcom/google/android/gms/drive/DriveApi$OnContentsDiscardedCallback;",
            ">;"
        }
    .end annotation

    .prologue
    sget-object v0, Lcom/google/android/gms/drive/Drive;->DriveApi:Lcom/google/android/gms/drive/DriveApi;

    invoke-interface {v0, p1, p2}, Lcom/google/android/gms/drive/DriveApi;->discardContents(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v0

    return-object v0
.end method

.method public openContents(Lcom/google/android/gms/common/api/GoogleApiClient;ILcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)Lcom/google/android/gms/common/api/PendingResult;
    .registers 6
    .param p1, "apiClient"    # Lcom/google/android/gms/common/api/GoogleApiClient;
    .param p2, "mode"    # I
    .param p3, "listener"    # Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "I",
            "Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveApi$ContentsResult;",
            "Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;",
            ">;"
        }
    .end annotation

    .prologue
    const/high16 v0, 0x10000000

    if-eq p2, v0, :cond_14

    const/high16 v0, 0x20000000

    if-eq p2, v0, :cond_14

    const/high16 v0, 0x30000000

    if-eq p2, v0, :cond_14

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid mode provided."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    new-instance v0, Lcom/google/android/gms/drive/internal/k$1;

    invoke-direct {v0, p0, p2, p3}, Lcom/google/android/gms/drive/internal/k$1;-><init>(Lcom/google/android/gms/drive/internal/k;ILcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->a(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.android.gms.drive.internal.k.AnonymousClass1 (com.google.android.gms.drive.internal.k$1)
.class Lcom/google/android/gms/drive/internal/k$1;
.super Lcom/google/android/gms/drive/internal/k$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/drive/internal/k;->openContents(Lcom/google/android/gms/common/api/GoogleApiClient;ILcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)Lcom/google/android/gms/common/api/PendingResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ov:I

.field final synthetic ow:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;

.field final synthetic ox:Lcom/google/android/gms/drive/internal/k;


# direct methods
.method constructor <init>(Lcom/google/android/gms/drive/internal/k;ILcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)V
    .registers 5

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/k$1;->ox:Lcom/google/android/gms/drive/internal/k;

    iput p2, p0, Lcom/google/android/gms/drive/internal/k$1;->ov:I

    iput-object p3, p0, Lcom/google/android/gms/drive/internal/k$1;->ow:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/drive/internal/k$c;-><init>(Lcom/google/android/gms/drive/internal/k;Lcom/google/android/gms/drive/internal/k$1;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/internal/j;)V
    .registers 7

    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/j;->cu()Lcom/google/android/gms/drive/internal/o;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/drive/internal/OpenContentsRequest;

    iget-object v2, p0, Lcom/google/android/gms/drive/internal/k$1;->ox:Lcom/google/android/gms/drive/internal/k;

    invoke-virtual {v2}, Lcom/google/android/gms/drive/internal/k;->getDriveId()Lcom/google/android/gms/drive/DriveId;

    move-result-object v2

    iget v3, p0, Lcom/google/android/gms/drive/internal/k$1;->ov:I

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/drive/internal/OpenContentsRequest;-><init>(Lcom/google/android/gms/drive/DriveId;I)V

    new-instance v2, Lcom/google/android/gms/drive/internal/k$b;

    iget-object v3, p0, Lcom/google/android/gms/drive/internal/k$1;->ow:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;

    invoke-direct {v2, p0, v3}, Lcom/google/android/gms/drive/internal/k$b;-><init>(Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)V

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/drive/internal/o;->a(Lcom/google/android/gms/drive/internal/OpenContentsRequest;Lcom/google/android/gms/drive/internal/p;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1c} :catch_1d

    :goto_1c
    return-void

    :catch_1d
    move-exception v0

    new-instance v1, Lcom/google/android/gms/drive/internal/h$a;

    new-instance v2, Lcom/google/android/gms/common/api/Status;

    const/16 v3, 0x8

    invoke-virtual {v0}, Landroid/os/RemoteException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0, v4}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-direct {v1, v2, v4}, Lcom/google/android/gms/drive/internal/h$a;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Contents;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/drive/internal/k$1;->a(Lcom/google/android/gms/common/api/Result;)V

    goto :goto_1c
.end method

.method protected synthetic b(Lcom/google/android/gms/common/api/Api$a;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/drive/internal/j;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/k$1;->a(Lcom/google/android/gms/drive/internal/j;)V

    return-void
.end method

###### Class com.google.android.gms.drive.internal.k.AnonymousClass2 (com.google.android.gms.drive.internal.k$2)
.class Lcom/google/android/gms/drive/internal/k$2;
.super Lcom/google/android/gms/drive/internal/k$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/drive/internal/k;->commitAndCloseContents(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic os:Lcom/google/android/gms/drive/Contents;

.field final synthetic ox:Lcom/google/android/gms/drive/internal/k;


# direct methods
.method constructor <init>(Lcom/google/android/gms/drive/internal/k;Lcom/google/android/gms/drive/Contents;)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/k$2;->ox:Lcom/google/android/gms/drive/internal/k;

    iput-object p2, p0, Lcom/google/android/gms/drive/internal/k$2;->os:Lcom/google/android/gms/drive/Contents;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/drive/internal/k$a;-><init>(Lcom/google/android/gms/drive/internal/k;Lcom/google/android/gms/drive/internal/k$1;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/internal/j;)V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/drive/internal/k$2;->os:Lcom/google/android/gms/drive/Contents;

    invoke-virtual {v0}, Lcom/google/android/gms/drive/Contents;->close()V

    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/j;->cu()Lcom/google/android/gms/drive/internal/o;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/drive/internal/CloseContentsRequest;

    iget-object v2, p0, Lcom/google/android/gms/drive/internal/k$2;->os:Lcom/google/android/gms/drive/Contents;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/drive/internal/CloseContentsRequest;-><init>(Lcom/google/android/gms/drive/Contents;Z)V

    new-instance v2, Lcom/google/android/gms/drive/internal/z;

    invoke-direct {v2, p0}, Lcom/google/android/gms/drive/internal/z;-><init>(Lcom/google/android/gms/common/api/a$c;)V

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/drive/internal/o;->a(Lcom/google/android/gms/drive/internal/CloseContentsRequest;Lcom/google/android/gms/drive/internal/p;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_19} :catch_1a

    :goto_19
    return-void

    :catch_1a
    move-exception v0

    new-instance v1, Lcom/google/android/gms/common/api/Status;

    const/16 v2, 0x8

    invoke-virtual {v0}, Landroid/os/RemoteException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/drive/internal/k$2;->a(Lcom/google/android/gms/common/api/Result;)V

    goto :goto_19
.end method

.method protected synthetic b(Lcom/google/android/gms/common/api/Api$a;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/drive/internal/j;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/k$2;->a(Lcom/google/android/gms/drive/internal/j;)V

    return-void
.end method

###### Class com.google.android.gms.drive.internal.k.a (com.google.android.gms.drive.internal.k$a)
.class abstract Lcom/google/android/gms/drive/internal/k$a;
.super Lcom/google/android/gms/drive/internal/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/drive/internal/i",
        "<",
        "Lcom/google/android/gms/common/api/Status;",
        "Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic ox:Lcom/google/android/gms/drive/internal/k;


# direct methods
.method private constructor <init>(Lcom/google/android/gms/drive/internal/k;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/k$a;->ox:Lcom/google/android/gms/drive/internal/k;

    invoke-direct {p0}, Lcom/google/android/gms/drive/internal/i;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/drive/internal/k;Lcom/google/android/gms/drive/internal/k$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/google/android/gms/drive/internal/k$a;-><init>(Lcom/google/android/gms/drive/internal/k;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;Lcom/google/android/gms/common/api/Status;)V
    .registers 3

    invoke-interface {p1, p2}, Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;->onClose(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;

    check-cast p2, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/drive/internal/k$a;->a(Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

.method public synthetic b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/k$a;->e(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    return-object v0
.end method

.method public e(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Status;
    .registers 2

    return-object p1
.end method

###### Class com.google.android.gms.drive.internal.k.b (com.google.android.gms.drive.internal.k$b)
.class Lcom/google/android/gms/drive/internal/k$b;
.super Lcom/google/android/gms/drive/internal/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/k;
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
            "Lcom/google/android/gms/drive/DriveApi$ContentsResult;",
            ">;"
        }
    .end annotation
.end field

.field private final oy:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/a$c",
            "<",
            "Lcom/google/android/gms/drive/DriveApi$ContentsResult;",
            ">;",
            "Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/drive/internal/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/k$b;->jN:Lcom/google/android/gms/common/api/a$c;

    iput-object p2, p0, Lcom/google/android/gms/drive/internal/k$b;->oy:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/drive/internal/OnContentsResponse;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/k$b;->jN:Lcom/google/android/gms/common/api/a$c;

    new-instance v1, Lcom/google/android/gms/drive/internal/h$a;

    sget-object v2, Lcom/google/android/gms/common/api/Status;->kW:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/OnContentsResponse;->cx()Lcom/google/android/gms/drive/Contents;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/drive/internal/h$a;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Contents;)V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/a$c;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public a(Lcom/google/android/gms/drive/internal/OnDownloadProgressResponse;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/k$b;->oy:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/k$b;->oy:Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;

    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/OnDownloadProgressResponse;->cy()J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/google/android/gms/drive/internal/OnDownloadProgressResponse;->cz()J

    move-result-wide v3

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;->onProgress(JJ)V

    :cond_11
    return-void
.end method

.method public d(Lcom/google/android/gms/common/api/Status;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/drive/internal/k$b;->jN:Lcom/google/android/gms/common/api/a$c;

    new-instance v1, Lcom/google/android/gms/drive/internal/h$a;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/google/android/gms/drive/internal/h$a;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Contents;)V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/a$c;->a(Ljava/lang/Object;)V

    return-void
.end method

###### Class com.google.android.gms.drive.internal.k.c (com.google.android.gms.drive.internal.k$c)
.class abstract Lcom/google/android/gms/drive/internal/k$c;
.super Lcom/google/android/gms/drive/internal/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/internal/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/drive/internal/i",
        "<",
        "Lcom/google/android/gms/drive/DriveApi$ContentsResult;",
        "Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic ox:Lcom/google/android/gms/drive/internal/k;


# direct methods
.method private constructor <init>(Lcom/google/android/gms/drive/internal/k;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/drive/internal/k$c;->ox:Lcom/google/android/gms/drive/internal/k;

    invoke-direct {p0}, Lcom/google/android/gms/drive/internal/i;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/drive/internal/k;Lcom/google/android/gms/drive/internal/k$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/google/android/gms/drive/internal/k$c;-><init>(Lcom/google/android/gms/drive/internal/k;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;Lcom/google/android/gms/drive/DriveApi$ContentsResult;)V
    .registers 3

    invoke-interface {p1, p2}, Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;->onOpen(Lcom/google/android/gms/drive/DriveApi$ContentsResult;)V

    return-void
.end method

.method protected bridge synthetic a(Ljava/lang/Object;Lcom/google/android/gms/common/api/Result;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;

    check-cast p2, Lcom/google/android/gms/drive/DriveApi$ContentsResult;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/drive/internal/k$c;->a(Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;Lcom/google/android/gms/drive/DriveApi$ContentsResult;)V

    return-void
.end method

.method public synthetic b(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/common/api/Result;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/drive/internal/k$c;->f(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/drive/DriveApi$ContentsResult;

    move-result-object v0

    return-object v0
.end method

.method public f(Lcom/google/android/gms/common/api/Status;)Lcom/google/android/gms/drive/DriveApi$ContentsResult;
    .registers 4

    new-instance v0, Lcom/google/android/gms/drive/internal/h$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/gms/drive/internal/h$a;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/drive/Contents;)V

    return-object v0
.end method
