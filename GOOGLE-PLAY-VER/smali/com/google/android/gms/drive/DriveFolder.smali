###### Class com.google.android.gms.drive.DriveFolder (com.google.android.gms.drive.DriveFolder)
.class public interface abstract Lcom/google/android/gms/drive/DriveFolder;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/drive/DriveResource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/drive/DriveFolder$OnCreateFolderCallback;,
        Lcom/google/android/gms/drive/DriveFolder$OnCreateFileCallback;,
        Lcom/google/android/gms/drive/DriveFolder$OnChildrenRetrievedCallback;,
        Lcom/google/android/gms/drive/DriveFolder$DriveFolderResult;,
        Lcom/google/android/gms/drive/DriveFolder$DriveFileResult;
    }
.end annotation


# static fields
.field public static final MIME_TYPE:Ljava/lang/String; = "application/vnd.google-apps.folder"


# virtual methods
.method public abstract createFile(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/MetadataChangeSet;Lcom/google/android/gms/drive/Contents;)Lcom/google/android/gms/common/api/PendingResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "Lcom/google/android/gms/drive/MetadataChangeSet;",
            "Lcom/google/android/gms/drive/Contents;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveFolder$DriveFileResult;",
            "Lcom/google/android/gms/drive/DriveFolder$OnCreateFileCallback;",
            ">;"
        }
    .end annotation
.end method

.method public abstract createFolder(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/MetadataChangeSet;)Lcom/google/android/gms/common/api/PendingResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            "Lcom/google/android/gms/drive/MetadataChangeSet;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveFolder$DriveFolderResult;",
            "Lcom/google/android/gms/drive/DriveFolder$OnCreateFolderCallback;",
            ">;"
        }
    .end annotation
.end method

.method public abstract listChildren(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/GoogleApiClient;",
            ")",
            "Lcom/google/android/gms/common/api/PendingResult",
            "<",
            "Lcom/google/android/gms/drive/DriveApi$MetadataBufferResult;",
            "Lcom/google/android/gms/drive/DriveFolder$OnChildrenRetrievedCallback;",
            ">;"
        }
    .end annotation
.end method

.method public abstract queryChildren(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/drive/query/Query;)Lcom/google/android/gms/common/api/PendingResult;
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

###### Class com.google.android.gms.drive.DriveFolder.DriveFileResult (com.google.android.gms.drive.DriveFolder$DriveFileResult)
.class public interface abstract Lcom/google/android/gms/drive/DriveFolder$DriveFileResult;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DriveFileResult"
.end annotation


# virtual methods
.method public abstract getDriveFile()Lcom/google/android/gms/drive/DriveFile;
.end method

###### Class com.google.android.gms.drive.DriveFolder.DriveFolderResult (com.google.android.gms.drive.DriveFolder$DriveFolderResult)
.class public interface abstract Lcom/google/android/gms/drive/DriveFolder$DriveFolderResult;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DriveFolderResult"
.end annotation


# virtual methods
.method public abstract getDriveFolder()Lcom/google/android/gms/drive/DriveFolder;
.end method

###### Class com.google.android.gms.drive.DriveFolder.OnChildrenRetrievedCallback (com.google.android.gms.drive.DriveFolder$OnChildrenRetrievedCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveFolder$OnChildrenRetrievedCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnChildrenRetrievedCallback"
.end annotation


# virtual methods
.method public abstract onChildrenRetrieved(Lcom/google/android/gms/drive/DriveApi$MetadataBufferResult;)V
.end method

###### Class com.google.android.gms.drive.DriveFolder.OnCreateFileCallback (com.google.android.gms.drive.DriveFolder$OnCreateFileCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveFolder$OnCreateFileCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCreateFileCallback"
.end annotation


# virtual methods
.method public abstract onCreateFile(Lcom/google/android/gms/drive/DriveFolder$DriveFileResult;)V
.end method

###### Class com.google.android.gms.drive.DriveFolder.OnCreateFolderCallback (com.google.android.gms.drive.DriveFolder$OnCreateFolderCallback)
.class public interface abstract Lcom/google/android/gms/drive/DriveFolder$OnCreateFolderCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/drive/DriveFolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCreateFolderCallback"
.end annotation


# virtual methods
.method public abstract onCreateFolder(Lcom/google/android/gms/drive/DriveFolder$DriveFolderResult;)V
.end method
