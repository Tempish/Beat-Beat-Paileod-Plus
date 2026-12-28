###### Class com.google.android.gms.internal.cw (com.google.android.gms.internal.cw)
.class public Lcom/google/android/gms/internal/cw;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/cw$a;
    }
.end annotation


# instance fields
.field private fm:Lcom/google/android/gms/internal/al;

.field private final fx:Ljava/lang/Object;

.field protected final gu:Lcom/google/android/gms/internal/cv;

.field private final iR:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/an;",
            ">;"
        }
    .end annotation
.end field

.field private iS:Lcom/google/android/gms/internal/q;

.field private iT:Lcom/google/android/gms/internal/bn;

.field private iU:Lcom/google/android/gms/internal/cw$a;

.field private iV:Z

.field private iW:Z

.field private iX:Lcom/google/android/gms/internal/bq;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cv;Z)V
    .registers 4

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->iR:Ljava/util/HashMap;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->fx:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cw;->iV:Z

    iput-object p1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    iput-boolean p2, p0, Lcom/google/android/gms/internal/cw;->iW:Z

    return-void
.end method

.method private a(Lcom/google/android/gms/internal/bm;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cv;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/bk;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method private static b(Landroid/net/Uri;)Z
    .registers 3

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "https"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method private c(Landroid/net/Uri;)V
    .registers 8

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->iR:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/an;

    if-eqz v0, :cond_a4

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Landroid/net/UrlQuerySanitizer;

    invoke-direct {v1}, Landroid/net/UrlQuerySanitizer;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/net/UrlQuerySanitizer;->setAllowUnregisteredParamaters(Z)V

    invoke-static {}, Landroid/net/UrlQuerySanitizer;->getAllButNulLegal()Landroid/net/UrlQuerySanitizer$ValueSanitizer;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/net/UrlQuerySanitizer;->setUnregisteredParameterValueSanitizer(Landroid/net/UrlQuerySanitizer$ValueSanitizer;)V

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/net/UrlQuerySanitizer;->parseUrl(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/UrlQuerySanitizer;->getParameterList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_32
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/UrlQuerySanitizer$ParameterValuePair;

    iget-object v5, v1, Landroid/net/UrlQuerySanitizer$ParameterValuePair;->mParameter:Ljava/lang/String;

    iget-object v1, v1, Landroid/net/UrlQuerySanitizer$ParameterValuePair;->mValue:Ljava/lang/String;

    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_32

    :cond_46
    const/4 v1, 0x2

    invoke-static {v1}, Lcom/google/android/gms/internal/cs;->n(I)Z

    move-result v1

    if-eqz v1, :cond_9e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Received GMSG: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cs;->u(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cs;->u(Ljava/lang/String;)V

    goto :goto_6b

    :cond_9e
    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-interface {v0, v1, v3}, Lcom/google/android/gms/internal/an;->a(Lcom/google/android/gms/internal/cv;Ljava/util/Map;)V

    :goto_a3
    return-void

    :cond_a4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No GMSG handler found for GMSG: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    goto :goto_a3
.end method


# virtual methods
.method public final Y()V
    .registers 5

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->fx:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_4
    iput-boolean v0, p0, Lcom/google/android/gms/internal/cw;->iV:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cw;->iW:Z

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cv;->aA()Lcom/google/android/gms/internal/bk;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/google/android/gms/internal/cr;->ax()Z

    move-result v2

    if-nez v2, :cond_23

    sget-object v2, Lcom/google/android/gms/internal/cr;->iE:Landroid/os/Handler;

    new-instance v3, Lcom/google/android/gms/internal/cw$1;

    invoke-direct {v3, p0, v0}, Lcom/google/android/gms/internal/cw$1;-><init>(Lcom/google/android/gms/internal/cw;Lcom/google/android/gms/internal/bk;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_21
    :goto_21
    monitor-exit v1

    return-void

    :cond_23
    invoke-virtual {v0}, Lcom/google/android/gms/internal/bk;->Y()V

    goto :goto_21

    :catchall_27
    move-exception v0

    monitor-exit v1
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_27

    throw v0
.end method

.method public final a(Lcom/google/android/gms/internal/bj;)V
    .registers 8

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cv;->aE()Z

    move-result v1

    new-instance v0, Lcom/google/android/gms/internal/bm;

    if-eqz v1, :cond_28

    iget-object v2, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/cv;->y()Lcom/google/android/gms/internal/x;

    move-result-object v2

    iget-boolean v2, v2, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v2, :cond_28

    move-object v2, v3

    :goto_16
    if-eqz v1, :cond_2b

    :goto_18
    iget-object v4, p0, Lcom/google/android/gms/internal/cw;->iX:Lcom/google/android/gms/internal/bq;

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cv;->aD()Lcom/google/android/gms/internal/ct;

    move-result-object v5

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/bj;Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/ct;)V

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/bm;)V

    return-void

    :cond_28
    iget-object v2, p0, Lcom/google/android/gms/internal/cw;->iS:Lcom/google/android/gms/internal/q;

    goto :goto_16

    :cond_2b
    iget-object v3, p0, Lcom/google/android/gms/internal/cw;->iT:Lcom/google/android/gms/internal/bn;

    goto :goto_18
.end method

.method public final a(Lcom/google/android/gms/internal/cw$a;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cw;->iU:Lcom/google/android/gms/internal/cw$a;

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Z)V
    .registers 8

    const-string v0, "/appEvent"

    new-instance v1, Lcom/google/android/gms/internal/ak;

    invoke-direct {v1, p3}, Lcom/google/android/gms/internal/ak;-><init>(Lcom/google/android/gms/internal/al;)V

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/canOpenURLs"

    sget-object v1, Lcom/google/android/gms/internal/am;->fn:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/click"

    sget-object v1, Lcom/google/android/gms/internal/am;->fo:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/close"

    sget-object v1, Lcom/google/android/gms/internal/am;->fp:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/customClose"

    sget-object v1, Lcom/google/android/gms/internal/am;->fq:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/httpTrack"

    sget-object v1, Lcom/google/android/gms/internal/am;->fr:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/log"

    sget-object v1, Lcom/google/android/gms/internal/am;->fs:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/open"

    sget-object v1, Lcom/google/android/gms/internal/am;->ft:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/touch"

    sget-object v1, Lcom/google/android/gms/internal/am;->fu:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/video"

    sget-object v1, Lcom/google/android/gms/internal/am;->fv:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cw;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cw;->iS:Lcom/google/android/gms/internal/q;

    iput-object p2, p0, Lcom/google/android/gms/internal/cw;->iT:Lcom/google/android/gms/internal/bn;

    iput-object p3, p0, Lcom/google/android/gms/internal/cw;->fm:Lcom/google/android/gms/internal/al;

    iput-object p4, p0, Lcom/google/android/gms/internal/cw;->iX:Lcom/google/android/gms/internal/bq;

    invoke-virtual {p0, p5}, Lcom/google/android/gms/internal/cw;->m(Z)V

    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->iR:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(ZI)V
    .registers 11

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cv;->aE()Z

    move-result v1

    new-instance v0, Lcom/google/android/gms/internal/bm;

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cv;->y()Lcom/google/android/gms/internal/x;

    move-result-object v1

    iget-boolean v1, v1, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v1, :cond_2a

    const/4 v1, 0x0

    :goto_15
    iget-object v2, p0, Lcom/google/android/gms/internal/cw;->iT:Lcom/google/android/gms/internal/bn;

    iget-object v3, p0, Lcom/google/android/gms/internal/cw;->iX:Lcom/google/android/gms/internal/bq;

    iget-object v4, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    iget-object v5, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/cv;->aD()Lcom/google/android/gms/internal/ct;

    move-result-object v7

    move v5, p1

    move v6, p2

    invoke-direct/range {v0 .. v7}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cv;ZILcom/google/android/gms/internal/ct;)V

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/bm;)V

    return-void

    :cond_2a
    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->iS:Lcom/google/android/gms/internal/q;

    goto :goto_15
.end method

.method public final a(ZILjava/lang/String;)V
    .registers 14

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cv;->aE()Z

    move-result v3

    new-instance v0, Lcom/google/android/gms/internal/bm;

    if-eqz v3, :cond_2e

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cv;->y()Lcom/google/android/gms/internal/x;

    move-result-object v1

    iget-boolean v1, v1, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v1, :cond_2e

    move-object v1, v2

    :goto_16
    if-eqz v3, :cond_31

    :goto_18
    iget-object v3, p0, Lcom/google/android/gms/internal/cw;->fm:Lcom/google/android/gms/internal/al;

    iget-object v4, p0, Lcom/google/android/gms/internal/cw;->iX:Lcom/google/android/gms/internal/bq;

    iget-object v5, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    iget-object v6, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/cv;->aD()Lcom/google/android/gms/internal/ct;

    move-result-object v9

    move v6, p1

    move v7, p2

    move-object v8, p3

    invoke-direct/range {v0 .. v9}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cv;ZILjava/lang/String;Lcom/google/android/gms/internal/ct;)V

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/bm;)V

    return-void

    :cond_2e
    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->iS:Lcom/google/android/gms/internal/q;

    goto :goto_16

    :cond_31
    iget-object v2, p0, Lcom/google/android/gms/internal/cw;->iT:Lcom/google/android/gms/internal/bn;

    goto :goto_18
.end method

.method public final a(ZILjava/lang/String;Ljava/lang/String;)V
    .registers 16

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cv;->aE()Z

    move-result v3

    new-instance v0, Lcom/google/android/gms/internal/bm;

    if-eqz v3, :cond_2f

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cv;->y()Lcom/google/android/gms/internal/x;

    move-result-object v1

    iget-boolean v1, v1, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v1, :cond_2f

    move-object v1, v2

    :goto_16
    if-eqz v3, :cond_32

    :goto_18
    iget-object v3, p0, Lcom/google/android/gms/internal/cw;->fm:Lcom/google/android/gms/internal/al;

    iget-object v4, p0, Lcom/google/android/gms/internal/cw;->iX:Lcom/google/android/gms/internal/bq;

    iget-object v5, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    iget-object v6, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/cv;->aD()Lcom/google/android/gms/internal/ct;

    move-result-object v10

    move v6, p1

    move v7, p2

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v0 .. v10}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cv;ZILjava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ct;)V

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/bm;)V

    return-void

    :cond_2f
    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->iS:Lcom/google/android/gms/internal/q;

    goto :goto_16

    :cond_32
    iget-object v2, p0, Lcom/google/android/gms/internal/cw;->iT:Lcom/google/android/gms/internal/bn;

    goto :goto_18
.end method

.method public aI()Z
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/cw;->iW:Z

    monitor-exit v1

    return v0

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public final m(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/gms/internal/cw;->iV:Z

    return-void
.end method

.method public final onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5
    .param p1, "webView"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->iU:Lcom/google/android/gms/internal/cw$a;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->iU:Lcom/google/android/gms/internal/cw$a;

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/cw$a;->a(Lcom/google/android/gms/internal/cv;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->iU:Lcom/google/android/gms/internal/cw$a;

    :cond_e
    return-void
.end method

.method public final reset()V
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/cw;->iR:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->iS:Lcom/google/android/gms/internal/q;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->iT:Lcom/google/android/gms/internal/bn;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->iU:Lcom/google/android/gms/internal/cw$a;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->fm:Lcom/google/android/gms/internal/al;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cw;->iV:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cw;->iW:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cw;->iX:Lcom/google/android/gms/internal/bq;

    monitor-exit v1

    return-void

    :catchall_1f
    move-exception v0

    monitor-exit v1
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v0
.end method

.method public final shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 11
    .param p1, "webView"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AdWebView shouldOverrideUrlLoading: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->u(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "gmsg"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v1, "mobileads.google.com"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cw;->c(Landroid/net/Uri;)V

    :goto_36
    const/4 v0, 0x1

    :goto_37
    return v0

    :cond_38
    iget-boolean v1, p0, Lcom/google/android/gms/internal/cw;->iV:Z

    if-eqz v1, :cond_4b

    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    if-ne p1, v1, :cond_4b

    invoke-static {v0}, Lcom/google/android/gms/internal/cw;->b(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result v0

    goto :goto_37

    :cond_4b
    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cv;->willNotDraw()Z

    move-result v1

    if-nez v1, :cond_98

    :try_start_53
    iget-object v1, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cv;->aC()Lcom/google/android/gms/internal/h;

    move-result-object v1

    if-eqz v1, :cond_6b

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/h;->a(Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget-object v2, p0, Lcom/google/android/gms/internal/cw;->gu:Lcom/google/android/gms/internal/cv;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/cv;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/internal/h;->a(Landroid/net/Uri;Landroid/content/Context;)Landroid/net/Uri;
    :try_end_6a
    .catch Lcom/google/android/gms/internal/i; {:try_start_53 .. :try_end_6a} :catch_7f

    move-result-object v0

    :cond_6b
    move-object v2, v0

    :goto_6c
    new-instance v0, Lcom/google/android/gms/internal/bj;

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    move-object v7, v3

    invoke-direct/range {v0 .. v7}, Lcom/google/android/gms/internal/bj;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/bj;)V

    goto :goto_36

    :catch_7f
    move-exception v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to append parameter to URL: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    move-object v2, v0

    goto :goto_6c

    :cond_98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AdWebView unable to handle URL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    goto :goto_36
.end method

###### Class com.google.android.gms.internal.cw.AnonymousClass1 (com.google.android.gms.internal.cw$1)
.class Lcom/google/android/gms/internal/cw$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/internal/cw;->Y()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic iY:Lcom/google/android/gms/internal/bk;

.field final synthetic iZ:Lcom/google/android/gms/internal/cw;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/cw;Lcom/google/android/gms/internal/bk;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/cw$1;->iZ:Lcom/google/android/gms/internal/cw;

    iput-object p2, p0, Lcom/google/android/gms/internal/cw$1;->iY:Lcom/google/android/gms/internal/bk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cw$1;->iY:Lcom/google/android/gms/internal/bk;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bk;->Y()V

    return-void
.end method

###### Class com.google.android.gms.internal.cw.a (com.google.android.gms.internal.cw$a)
.class public interface abstract Lcom/google/android/gms/internal/cw$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/cw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/google/android/gms/internal/cv;)V
.end method
