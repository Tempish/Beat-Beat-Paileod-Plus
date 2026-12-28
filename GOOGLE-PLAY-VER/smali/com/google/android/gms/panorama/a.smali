###### Class com.google.android.gms.panorama.a (com.google.android.gms.panorama.a)
.class public final Lcom/google/android/gms/panorama/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/panorama/a$b;,
        Lcom/google/android/gms/panorama/a$a;
    }
.end annotation


# static fields
.field public static final API:Lcom/google/android/gms/common/api/Api;

.field static final jL:Lcom/google/android/gms/common/api/Api$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/Api$b",
            "<",
            "Lcom/google/android/gms/internal/gk;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/google/android/gms/panorama/a$1;

    invoke-direct {v0}, Lcom/google/android/gms/panorama/a$1;-><init>()V

    sput-object v0, Lcom/google/android/gms/panorama/a;->jL:Lcom/google/android/gms/common/api/Api$b;

    new-instance v0, Lcom/google/android/gms/common/api/Api;

    sget-object v1, Lcom/google/android/gms/panorama/a;->jL:Lcom/google/android/gms/common/api/Api$b;

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/google/android/gms/common/api/Scope;

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/api/Api;-><init>(Lcom/google/android/gms/common/api/Api$b;[Lcom/google/android/gms/common/api/Scope;)V

    sput-object v0, Lcom/google/android/gms/panorama/a;->API:Lcom/google/android/gms/common/api/Api;

    return-void
.end method

###### Class com.google.android.gms.panorama.a.AnonymousClass1 (com.google.android.gms.panorama.a$1)
.class final Lcom/google/android/gms/panorama/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Api$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/panorama/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/Api$b",
        "<",
        "Lcom/google/android/gms/internal/gk;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic b(Landroid/content/Context;Lcom/google/android/gms/internal/dh;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/common/api/Api$a;
    .registers 7

    invoke-virtual/range {p0 .. p5}, Lcom/google/android/gms/panorama/a$1;->d(Landroid/content/Context;Lcom/google/android/gms/internal/dh;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/internal/gk;

    move-result-object v0

    return-object v0
.end method

.method public d(Landroid/content/Context;Lcom/google/android/gms/internal/dh;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/internal/gk;
    .registers 7

    new-instance v0, Lcom/google/android/gms/internal/gk;

    invoke-direct {v0, p1, p4, p5}, Lcom/google/android/gms/internal/gk;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-object v0
.end method

.method public getPriority()I
    .registers 2

    const v0, 0x7fffffff

    return v0
.end method

###### Class com.google.android.gms.panorama.a.InterfaceC0080a (com.google.android.gms.panorama.a$a)
.class public interface abstract Lcom/google/android/gms/panorama/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/panorama/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/panorama/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class com.google.android.gms.panorama.a.b (com.google.android.gms.panorama.a$b)
.class public interface abstract Lcom/google/android/gms/panorama/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/panorama/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract eo()Landroid/content/Intent;
.end method
