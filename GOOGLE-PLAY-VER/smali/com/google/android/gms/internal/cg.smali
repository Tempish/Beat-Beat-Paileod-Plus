###### Class com.google.android.gms.internal.cg (com.google.android.gms.internal.cg)
.class public final Lcom/google/android/gms/internal/cg;
.super Ljava/lang/Object;


# instance fields
.field private final fx:Ljava/lang/Object;

.field private gu:Lcom/google/android/gms/internal/cv;

.field private hI:Ljava/lang/String;

.field public final hJ:Lcom/google/android/gms/internal/an;

.field public final hK:Lcom/google/android/gms/internal/an;

.field private hk:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cg;->fx:Ljava/lang/Object;

    const/4 v0, -0x2

    iput v0, p0, Lcom/google/android/gms/internal/cg;->hk:I

    new-instance v0, Lcom/google/android/gms/internal/cg$1;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cg$1;-><init>(Lcom/google/android/gms/internal/cg;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cg;->hJ:Lcom/google/android/gms/internal/an;

    new-instance v0, Lcom/google/android/gms/internal/cg$2;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cg$2;-><init>(Lcom/google/android/gms/internal/cg;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cg;->hK:Lcom/google/android/gms/internal/an;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/cg;I)I
    .registers 2

    iput p1, p0, Lcom/google/android/gms/internal/cg;->hk:I

    return p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/cg;)Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cg;->fx:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic a(Lcom/google/android/gms/internal/cg;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cg;->hI:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public ap()Ljava/lang/String;
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cg;->fx:Ljava/lang/Object;

    monitor-enter v1

    :goto_3
    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/cg;->hI:Ljava/lang/String;

    if-nez v0, :cond_1b

    iget v0, p0, Lcom/google/android/gms/internal/cg;->hk:I
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_1f

    const/4 v2, -0x2

    if-ne v0, v2, :cond_1b

    :try_start_c
    iget-object v0, p0, Lcom/google/android/gms/internal/cg;->fx:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_11} :catch_12
    .catchall {:try_start_c .. :try_end_11} :catchall_1f

    goto :goto_3

    :catch_12
    move-exception v0

    :try_start_13
    const-string v0, "Ad request service was interrupted."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    const/4 v0, 0x0

    monitor-exit v1

    :goto_1a
    return-object v0

    :cond_1b
    iget-object v0, p0, Lcom/google/android/gms/internal/cg;->hI:Ljava/lang/String;

    monitor-exit v1

    goto :goto_1a

    :catchall_1f
    move-exception v0

    monitor-exit v1
    :try_end_21
    .catchall {:try_start_13 .. :try_end_21} :catchall_1f

    throw v0
.end method

.method public b(Lcom/google/android/gms/internal/cv;)V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cg;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iput-object p1, p0, Lcom/google/android/gms/internal/cg;->gu:Lcom/google/android/gms/internal/cv;

    monitor-exit v1

    return-void

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public getErrorCode()I
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/cg;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget v0, p0, Lcom/google/android/gms/internal/cg;->hk:I

    monitor-exit v1

    return v0

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

###### Class com.google.android.gms.internal.cg.AnonymousClass1 (com.google.android.gms.internal.cg$1)
.class Lcom/google/android/gms/internal/cg$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/an;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/cg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic hL:Lcom/google/android/gms/internal/cg;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/cg;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cg$1;->hL:Lcom/google/android/gms/internal/cg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/internal/cv;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cv;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cg$1;->hL:Lcom/google/android/gms/internal/cg;

    invoke-static {v0}, Lcom/google/android/gms/internal/cg;->a(Lcom/google/android/gms/internal/cg;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_7
    const-string v0, "type"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errors"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " request error: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cg$1;->hL:Lcom/google/android/gms/internal/cg;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/cg;->a(Lcom/google/android/gms/internal/cg;I)I

    iget-object v0, p0, Lcom/google/android/gms/internal/cg$1;->hL:Lcom/google/android/gms/internal/cg;

    invoke-static {v0}, Lcom/google/android/gms/internal/cg;->a(Lcom/google/android/gms/internal/cg;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v2

    return-void

    :catchall_48
    move-exception v0

    monitor-exit v2
    :try_end_4a
    .catchall {:try_start_7 .. :try_end_4a} :catchall_48

    throw v0
.end method

###### Class com.google.android.gms.internal.cg.AnonymousClass2 (com.google.android.gms.internal.cg$2)
.class Lcom/google/android/gms/internal/cg$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/an;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/cg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic hL:Lcom/google/android/gms/internal/cg;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/cg;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cg$2;->hL:Lcom/google/android/gms/internal/cg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/internal/cv;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cv;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cg$2;->hL:Lcom/google/android/gms/internal/cg;

    invoke-static {v0}, Lcom/google/android/gms/internal/cg;->a(Lcom/google/android/gms/internal/cg;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_7
    const-string v0, "url"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_18

    const-string v0, "URL missing in loadAdUrl GMSG."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    monitor-exit v1

    :goto_17
    return-void

    :cond_18
    iget-object v2, p0, Lcom/google/android/gms/internal/cg$2;->hL:Lcom/google/android/gms/internal/cg;

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/cg;->a(Lcom/google/android/gms/internal/cg;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/cg$2;->hL:Lcom/google/android/gms/internal/cg;

    invoke-static {v0}, Lcom/google/android/gms/internal/cg;->a(Lcom/google/android/gms/internal/cg;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1

    goto :goto_17

    :catchall_28
    move-exception v0

    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_28

    throw v0
.end method
