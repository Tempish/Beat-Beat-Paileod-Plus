###### Class com.google.android.gms.drive.DriveFile (com.google.android.gms.drive.DriveFile)
.class public interface abstract Lcom/google/android/gms/drive/DriveFile;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/drive/DriveResource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;,
        Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;,
        Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;
    }
.end annotation


# static fields
.field public static final MODE_READ_ONLY:I = 0x10000000

.field public static final MODE_READ_WRITE:I = 0x30000000

.field public static final MODE_WRITE_ONLY:I = 0x20000000


# virtual methods
.method public abstract commitAndCloseContents(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;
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
.end method

.method public abstract discardContents(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;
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
.end method

.method public abstract openContents(Lcom/google/android/gms/common/api/GoogleApiClient;ILcom/google/android/gms/drive/DriveFile$DownloadProgressListener;)Lcom/google/android/gms/common/api/PendingResult;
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
.end method

###### Class com.google.android.gms.drive.DriveFile.DownloadProgressListener (com.google.android.gms.drive.DriveFile$DownloadProgressListener)
.class public interface abstract Lcom/google/android/gms/drive/DriveFile$DownloadProgressListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DownloadProgressListener"
.end annotation


# virtual methods
.method public abstract onProgress(JJ)V
.end method

###### Class com.google.android.gms.drive.DriveFile.OnContentsClosedCallback (com.google.android.gms.drive.DriveFile$OnContentsClosedCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveFile$OnContentsClosedCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnContentsClosedCallback"
.end annotation


# virtual methods
.method public abstract onClose(Lcom/google/android/gms/common/api/Status;)V
.end method

###### Class com.google.android.gms.drive.DriveFile.OnContentsOpenedCallback (com.google.android.gms.drive.DriveFile$OnContentsOpenedCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveFile$OnContentsOpenedCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnContentsOpenedCallback"
.end annotation


# virtual methods
.method public abstract onOpen(Lcom/google/android/gms/drive/DriveApi$ContentsResult;)V
.end method
