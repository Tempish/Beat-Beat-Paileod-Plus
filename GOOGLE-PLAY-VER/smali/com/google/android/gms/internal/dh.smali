###### Class com.google.android.gms.internal.dh (com.google.android.gms.internal.dh)
.class public final Lcom/google/android/gms/internal/dh;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/dh$a;
    }
.end annotation


# instance fields
.field private final kQ:Landroid/view/View;

.field private final mt:Lcom/google/android/gms/internal/dh$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Collection;ILandroid/view/View;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;I",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/dh$a;

    invoke-direct {v0, p1, p2, p3, p5}, Lcom/google/android/gms/internal/dh$a;-><init>(Ljava/lang/String;Ljava/util/Collection;ILjava/lang/String;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dh;->mt:Lcom/google/android/gms/internal/dh$a;

    iput-object p4, p0, Lcom/google/android/gms/internal/dh;->kQ:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public bt()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dh;->mt:Lcom/google/android/gms/internal/dh$a;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dh$a;->bt()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bu()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dh;->mt:Lcom/google/android/gms/internal/dh$a;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/dh$a;->bu()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.android.gms.internal.dh.a (com.google.android.gms.internal.dh$a)
.class public final Lcom/google/android/gms/internal/dh$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final CREATOR:Lcom/google/android/gms/internal/dt;


# instance fields
.field private final jD:Ljava/lang/String;

.field private final kP:I

.field private final kR:Ljava/lang/String;

.field private final kZ:I

.field private final mu:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/dt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/dt;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/dh$a;->CREATOR:Lcom/google/android/gms/internal/dt;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/util/List;ILjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/dh$a;->mu:Ljava/util/List;

    iput p1, p0, Lcom/google/android/gms/internal/dh$a;->kZ:I

    iput-object p2, p0, Lcom/google/android/gms/internal/dh$a;->jD:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/dh$a;->mu:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iput p4, p0, Lcom/google/android/gms/internal/dh$a;->kP:I

    iput-object p5, p0, Lcom/google/android/gms/internal/dh$a;->kR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Collection;ILjava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v1, 0x3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, p0

    move-object v2, p1

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/dh$a;-><init>(ILjava/lang/String;Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bt()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dh$a;->jD:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/google/android/gms/internal/dh$a;->jD:Ljava/lang/String;

    :goto_6
    return-object v0

    :cond_7
    const-string v0, "<<default account>>"

    goto :goto_6
.end method

.method public bu()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/gms/internal/dh$a;->mu:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public bv()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/dh$a;->kP:I

    return v0
.end method

.method public bw()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dh$a;->kR:Ljava/lang/String;

    return-object v0
.end method

.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getAccountName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dh$a;->jD:Ljava/lang/String;

    return-object v0
.end method

.method public getVersionCode()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/dh$a;->kZ:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .prologue
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/dt;->a(Lcom/google/android/gms/internal/dh$a;Landroid/os/Parcel;I)V

    return-void
.end method
