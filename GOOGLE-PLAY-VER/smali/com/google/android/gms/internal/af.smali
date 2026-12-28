###### Class com.google.android.gms.internal.af (com.google.android.gms.internal.af)
.class public final Lcom/google/android/gms/internal/af;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/af$a;
    }
.end annotation


# static fields
.field public static final DEVICE_ID_EMULATOR:Ljava/lang/String;


# instance fields
.field private final d:Ljava/util/Date;

.field private final eL:I

.field private final eM:Landroid/location/Location;

.field private final eN:Z

.field private final eO:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<+",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">;",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">;"
        }
    .end annotation
.end field

.field private final eP:Ljava/lang/String;

.field private final eQ:Lcom/google/android/gms/ads/search/SearchAdRequest;

.field private final eR:I

.field private final eS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final f:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "emulator"

    invoke-static {v0}, Lcom/google/android/gms/internal/cr;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/af;->DEVICE_ID_EMULATOR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/af$a;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/af;-><init>(Lcom/google/android/gms/internal/af$a;Lcom/google/android/gms/ads/search/SearchAdRequest;)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/af$a;Lcom/google/android/gms/ads/search/SearchAdRequest;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->a(Lcom/google/android/gms/internal/af$a;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/af;->d:Ljava/util/Date;

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->b(Lcom/google/android/gms/internal/af$a;)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/af;->eL:I

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->c(Lcom/google/android/gms/internal/af$a;)Ljava/util/HashSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/af;->f:Ljava/util/Set;

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->d(Lcom/google/android/gms/internal/af$a;)Landroid/location/Location;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/af;->eM:Landroid/location/Location;

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->e(Lcom/google/android/gms/internal/af$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/af;->eN:Z

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->f(Lcom/google/android/gms/internal/af$a;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/af;->eO:Ljava/util/Map;

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->g(Lcom/google/android/gms/internal/af$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/af;->eP:Ljava/lang/String;

    iput-object p2, p0, Lcom/google/android/gms/internal/af;->eQ:Lcom/google/android/gms/ads/search/SearchAdRequest;

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->h(Lcom/google/android/gms/internal/af$a;)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/af;->eR:I

    invoke-static {p1}, Lcom/google/android/gms/internal/af$a;->i(Lcom/google/android/gms/internal/af$a;)Ljava/util/HashSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/af;->eS:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public Q()Lcom/google/android/gms/ads/search/SearchAdRequest;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af;->eQ:Lcom/google/android/gms/ads/search/SearchAdRequest;

    return-object v0
.end method

.method public R()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<+",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">;",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/af;->eO:Ljava/util/Map;

    return-object v0
.end method

.method public S()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/af;->eR:I

    return v0
.end method

.method public getBirthday()Ljava/util/Date;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af;->d:Ljava/util/Date;

    return-object v0
.end method

.method public getGender()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/af;->eL:I

    return v0
.end method

.method public getKeywords()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/af;->f:Ljava/util/Set;

    return-object v0
.end method

.method public getLocation()Landroid/location/Location;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af;->eM:Landroid/location/Location;

    return-object v0
.end method

.method public getManualImpressionsEnabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/af;->eN:Z

    return v0
.end method

.method public getNetworkExtras(Ljava/lang/Class;)Lcom/google/android/gms/ads/mediation/NetworkExtras;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">(",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .prologue
    .local p1, "networkExtrasClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    iget-object v0, p0, Lcom/google/android/gms/internal/af;->eO:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/ads/mediation/NetworkExtras;

    return-object v0
.end method

.method public getPublisherProvidedId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af;->eP:Ljava/lang/String;

    return-object v0
.end method

.method public isTestDevice(Landroid/content/Context;)Z
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/af;->eS:Ljava/util/Set;

    invoke-static {p1}, Lcom/google/android/gms/internal/cr;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

###### Class com.google.android.gms.internal.af.a (com.google.android.gms.internal.af$a)
.class public final Lcom/google/android/gms/internal/af$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/af;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private d:Ljava/util/Date;

.field private eL:I

.field private eM:Landroid/location/Location;

.field private eN:Z

.field private eP:Ljava/lang/String;

.field private eR:I

.field private final eT:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final eU:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Class",
            "<+",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">;",
            "Lcom/google/android/gms/ads/mediation/NetworkExtras;",
            ">;"
        }
    .end annotation
.end field

.field private final eV:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v1, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/af$a;->eT:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/af$a;->eU:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/af$a;->eV:Ljava/util/HashSet;

    iput v1, p0, Lcom/google/android/gms/internal/af$a;->eL:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/af$a;->eN:Z

    iput v1, p0, Lcom/google/android/gms/internal/af$a;->eR:I

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/af$a;)Ljava/util/Date;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->d:Ljava/util/Date;

    return-object v0
.end method

.method static synthetic b(Lcom/google/android/gms/internal/af$a;)I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/af$a;->eL:I

    return v0
.end method

.method static synthetic c(Lcom/google/android/gms/internal/af$a;)Ljava/util/HashSet;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eT:Ljava/util/HashSet;

    return-object v0
.end method

.method static synthetic d(Lcom/google/android/gms/internal/af$a;)Landroid/location/Location;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eM:Landroid/location/Location;

    return-object v0
.end method

.method static synthetic e(Lcom/google/android/gms/internal/af$a;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/af$a;->eN:Z

    return v0
.end method

.method static synthetic f(Lcom/google/android/gms/internal/af$a;)Ljava/util/HashMap;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eU:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic g(Lcom/google/android/gms/internal/af$a;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eP:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic h(Lcom/google/android/gms/internal/af$a;)I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/af$a;->eR:I

    return v0
.end method

.method static synthetic i(Lcom/google/android/gms/internal/af$a;)Ljava/util/HashSet;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eV:Ljava/util/HashSet;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/location/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/af$a;->eM:Landroid/location/Location;

    return-void
.end method

.method public a(Lcom/google/android/gms/ads/mediation/NetworkExtras;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eU:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/util/Date;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/af$a;->d:Ljava/util/Date;

    return-void
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/gms/internal/af$a;->eL:I

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/gms/internal/af$a;->eN:Z

    return-void
.end method

.method public e(Z)V
    .registers 3

    if-eqz p1, :cond_6

    const/4 v0, 0x1

    :goto_3
    iput v0, p0, Lcom/google/android/gms/internal/af$a;->eR:I

    return-void

    :cond_6
    const/4 v0, 0x0

    goto :goto_3
.end method

.method public g(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eT:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/af$a;->eV:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/af$a;->eP:Ljava/lang/String;

    return-void
.end method
