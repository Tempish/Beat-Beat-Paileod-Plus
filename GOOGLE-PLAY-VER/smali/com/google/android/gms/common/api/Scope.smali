###### Class com.google.android.gms.common.api.Scope (com.google.android.gms.common.api.Scope)
.class public final Lcom/google/android/gms/common/api/Scope;
.super Ljava/lang/Object;


# instance fields
.field private final kV:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "scopeUri"    # Ljava/lang/String;

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/Scope;->kV:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public be()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/common/api/Scope;->kV:Ljava/lang/String;

    return-object v0
.end method
