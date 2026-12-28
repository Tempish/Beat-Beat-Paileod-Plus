###### Class com.google.android.gms.drive.DriveApi (com.google.android.gms.drive.DriveApi)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/drive/DriveApi$OnSyncFinishCallback;,
        Lcom/google/android/gms/drive/DriveApi$IntentSenderResult;,
        Lcom/google/android/gms/drive/DriveApi$OnContentsDiscardedCallback;,
        Lcom/google/android/gms/drive/DriveApi$OnNewContentsCallback;,
        Lcom/google/android/gms/drive/DriveApi$ContentsResult;,
        Lcom/google/android/gms/drive/DriveApi$MetadataBufferResult;
    }
.end annotation


# virtual methods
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

.method public abstract getFile(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/DriveId;)Lcom/google/android/gms/drive/DriveFile;
.end method

.method public abstract getFolder(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/DriveId;)Lcom/google/android/gms/drive/DriveFolder;
.end method

.method public abstract getRootFolder(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/drive/DriveFolder;
.end method

.method public abstract newContents(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveApi$ContentsResult;",
            "Lcom/google/android/gms/drive/DriveApi$OnNewContentsCallback;",
            ">;"
        }
    .end annotation
.end method

.method public abstract newCreateFileActivityBuilder()Lcom/google/android/gms/drive/CreateFileActivityBuilder;
.end method

.method public abstract newOpenFileActivityBuilder()Lcom/google/android/gms/drive/OpenFileActivityBuilder;
.end method

.method public abstract query(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/query/Query;)Lcom/google/android/gms/common/api/PendingResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "Lcom/google/android/gms/drive/query/Query;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveApi$MetadataBufferResult;",
            "Lcom/google/android/gms/drive/DriveFolder$OnChildrenRetrievedCallback;",
            ">;"
        }
    .end annotation
.end method

.method public abstract requestSync(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/common/api/Status;",
            "Lcom/google/android/gms/drive/DriveApi$OnSyncFinishCallback;",
            ">;"
        }
    .end annotation
.end method

###### Class com.google.android.gms.drive.DriveApi.ContentsResult (com.google.android.gms.drive.DriveApi$ContentsResult)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi$ContentsResult;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ContentsResult"
.end annotation


# virtual methods
.method public abstract getContents()Lcom/google/android/gms/drive/Contents;
.end method

###### Class com.google.android.gms.drive.DriveApi.IntentSenderResult (com.google.android.gms.drive.DriveApi$IntentSenderResult)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi$IntentSenderResult;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IntentSenderResult"
.end annotation


# virtual methods
.method public abstract getIntentSender()Landroid/content/IntentSender;
.end method

###### Class com.google.android.gms.drive.DriveApi.MetadataBufferResult (com.google.android.gms.drive.DriveApi$MetadataBufferResult)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi$MetadataBufferResult;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MetadataBufferResult"
.end annotation


# virtual methods
.method public abstract getMetadataBuffer()Lcom/google/android/gms/drive/MetadataBuffer;
.end method

###### Class com.google.android.gms.drive.DriveApi.OnContentsDiscardedCallback (com.google.android.gms.drive.DriveApi$OnContentsDiscardedCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi$OnContentsDiscardedCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnContentsDiscardedCallback"
.end annotation


# virtual methods
.method public abstract onContentsDiscarded(Lcom/google/android/gms/common/api/Status;)V
.end method

###### Class com.google.android.gms.drive.DriveApi.OnNewContentsCallback (com.google.android.gms.drive.DriveApi$OnNewContentsCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi$OnNewContentsCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnNewContentsCallback"
.end annotation


# virtual methods
.method public abstract onNewContents(Lcom/google/android/gms/drive/DriveApi$ContentsResult;)V
.end method

###### Class com.google.android.gms.drive.DriveApi.OnSyncFinishCallback (com.google.android.gms.drive.DriveApi$OnSyncFinishCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveApi$OnSyncFinishCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSyncFinishCallback"
.end annotation


# virtual methods
.method public abstract onSyncFinish(Lcom/google/android/gms/common/api/Status;)V
.end method
