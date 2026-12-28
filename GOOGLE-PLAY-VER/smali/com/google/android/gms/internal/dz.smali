###### Class com.google.android.gms.internal.dz (com.google.android.gms.internal.dz)
.class public Lcom/google/android/gms/internal/dz;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# static fields
.field public static final CREATOR:Lcom/google/android/gms/internal/ea;


# instance fields
.field private final kZ:I

.field private final nr:Lcom/google/android/gms/internal/eb;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/ea;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ea;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/dz;->CREATOR:Lcom/google/android/gms/internal/ea;

    return-void
.end method

.method constructor <init>(ILcom/google/android/gms/internal/eb;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/dz;->kZ:I

    iput-object p2, p0, Lcom/google/android/gms/internal/dz;->nr:Lcom/google/android/gms/internal/eb;

    return-void
.end method

.method private constructor <init>(Lcom/google/android/gms/internal/eb;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/dz;->kZ:I

    iput-object p1, p0, Lcom/google/android/gms/internal/dz;->nr:Lcom/google/android/gms/internal/eb;

    return-void
.end method

.method public static a(Lcom/google/android/gms/internal/ee$b;)Lcom/google/android/gms/internal/dz;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/ee$b",
            "<**>;)",
            "Lcom/google/android/gms/internal/dz;"
        }
    .end annotation

    instance-of v0, p0, Lcom/google/android/gms/internal/eb;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/google/android/gms/internal/dz;

    check-cast p0, Lcom/google/android/gms/internal/eb;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/dz;-><init>(Lcom/google/android/gms/internal/eb;)V

    return-object v0

    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported safe parcelable field converter class."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method bL()Lcom/google/android/gms/internal/eb;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/dz;->nr:Lcom/google/android/gms/internal/eb;

    return-object v0
.end method

.method public bM()Lcom/google/android/gms/internal/ee$b;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/internal/ee$b",
            "<**>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dz;->nr:Lcom/google/android/gms/internal/eb;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/google/android/gms/internal/dz;->nr:Lcom/google/android/gms/internal/eb;

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "There was no converter wrapped in this ConverterWrapper."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public describeContents()I
    .registers 2

    sget-object v0, Lcom/google/android/gms/internal/dz;->CREATOR:Lcom/google/android/gms/internal/ea;

    const/4 v0, 0x0

    return v0
.end method

.method getVersionCode()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/dz;->kZ:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .prologue
    sget-object v0, Lcom/google/android/gms/internal/dz;->CREATOR:Lcom/google/android/gms/internal/ea;

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ea;->a(Lcom/google/android/gms/internal/dz;Landroid/os/Parcel;I)V

    return-void
.end method
