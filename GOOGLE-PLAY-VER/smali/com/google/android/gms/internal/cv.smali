###### Class com.google.android.gms.internal.cv (com.google.android.gms.internal.cv)
.class public final Lcom/google/android/gms/internal/cv;
.super Landroid/webkit/WebView;

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/cv$a;
    }
.end annotation


# instance fields
.field private fU:Lcom/google/android/gms/internal/x;

.field private final fx:Ljava/lang/Object;

.field private final hc:Lcom/google/android/gms/internal/h;

.field private final iJ:Lcom/google/android/gms/internal/cw;

.field private final iK:Lcom/google/android/gms/internal/cv$a;

.field private final iL:Lcom/google/android/gms/internal/ct;

.field private iM:Lcom/google/android/gms/internal/bk;

.field private iN:Z

.field private iO:Z


# direct methods
.method private constructor <init>(Lcom/google/android/gms/internal/cv$a;Lcom/google/android/gms/internal/x;ZZLcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/ct;)V
    .registers 11

    const/4 v2, 0x0

    const/16 v3, 0xb

    const/4 v1, 0x1

    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/cv;->iK:Lcom/google/android/gms/internal/cv$a;

    iput-object p2, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iput-boolean p3, p0, Lcom/google/android/gms/internal/cv;->iN:Z

    iput-object p5, p0, Lcom/google/android/gms/internal/cv;->hc:Lcom/google/android/gms/internal/h;

    iput-object p6, p0, Lcom/google/android/gms/internal/cv;->iL:Lcom/google/android/gms/internal/ct;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cv;->setBackgroundColor(I)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    iget-object v1, p6, Lcom/google/android/gms/internal/ct;->iF:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Lcom/google/android/gms/internal/cn;->a(Landroid/content/Context;Ljava/lang/String;Landroid/webkit/WebSettings;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_62

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cp;->a(Landroid/content/Context;Landroid/webkit/WebSettings;)V

    :cond_3d
    :goto_3d
    invoke-virtual {p0, p0}, Lcom/google/android/gms/internal/cv;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_6e

    new-instance v0, Lcom/google/android/gms/internal/cy;

    invoke-direct {v0, p0, p4}, Lcom/google/android/gms/internal/cy;-><init>(Lcom/google/android/gms/internal/cv;Z)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cv;->iJ:Lcom/google/android/gms/internal/cw;

    :goto_4b
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_76

    new-instance v0, Lcom/google/android/gms/internal/cz;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cz;-><init>(Lcom/google/android/gms/internal/cv;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    :cond_5e
    :goto_5e
    invoke-direct {p0}, Lcom/google/android/gms/internal/cv;->aF()V

    return-void

    :cond_62
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_3d

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/co;->a(Landroid/content/Context;Landroid/webkit/WebSettings;)V

    goto :goto_3d

    :cond_6e
    new-instance v0, Lcom/google/android/gms/internal/cw;

    invoke-direct {v0, p0, p4}, Lcom/google/android/gms/internal/cw;-><init>(Lcom/google/android/gms/internal/cv;Z)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cv;->iJ:Lcom/google/android/gms/internal/cw;

    goto :goto_4b

    :cond_76
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_5e

    new-instance v0, Lcom/google/android/gms/internal/cx;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cx;-><init>(Lcom/google/android/gms/internal/cv;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    goto :goto_5e
.end method

.method public static a(Landroid/content/Context;Lcom/google/android/gms/internal/x;ZZLcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/ct;)Lcom/google/android/gms/internal/cv;
    .registers 13

    new-instance v1, Lcom/google/android/gms/internal/cv$a;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/cv$a;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/google/android/gms/internal/cv;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/cv;-><init>(Lcom/google/android/gms/internal/cv$a;Lcom/google/android/gms/internal/x;ZZLcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/ct;)V

    return-object v0
.end method

.method private aF()V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iN:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_29

    :cond_d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xe

    if-ge v0, v2, :cond_1d

    const-string v0, "Disabling hardware acceleration on an overlay."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/cv;->aG()V

    :goto_1b
    monitor-exit v1

    return-void

    :cond_1d
    const-string v0, "Enabling hardware acceleration on an overlay."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/cv;->aH()V

    goto :goto_1b

    :catchall_26
    move-exception v0

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw v0

    :cond_29
    :try_start_29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x12

    if-ge v0, v2, :cond_38

    const-string v0, "Disabling hardware acceleration on an AdView."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/cv;->aG()V

    goto :goto_1b

    :cond_38
    const-string v0, "Enabling hardware acceleration on an AdView."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/cv;->aH()V
    :try_end_40
    .catchall {:try_start_29 .. :try_end_40} :catchall_26

    goto :goto_1b
.end method

.method private aG()V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iO:Z

    if-nez v0, :cond_10

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v0, v2, :cond_10

    invoke-static {p0}, Lcom/google/android/gms/internal/co;->c(Landroid/view/View;)V

    :cond_10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iO:Z

    monitor-exit v1

    return-void

    :catchall_15
    move-exception v0

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v0
.end method

.method private aH()V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iO:Z

    if-eqz v0, :cond_10

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v0, v2, :cond_10

    invoke-static {p0}, Lcom/google/android/gms/internal/co;->d(Landroid/view/View;)V

    :cond_10
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iO:Z

    monitor-exit v1

    return-void

    :catchall_15
    move-exception v0

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v0
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/google/android/gms/internal/x;)V
    .registers 5

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iK:Lcom/google/android/gms/internal/cv$a;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cv$a;->setBaseContext(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cv;->iM:Lcom/google/android/gms/internal/bk;

    iput-object p2, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iN:Z

    invoke-static {p0}, Lcom/google/android/gms/internal/cn;->b(Landroid/webkit/WebView;)V

    const-string v0, "about:blank"

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->loadUrl(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->reset()V

    monitor-exit v1

    return-void

    :catchall_1f
    move-exception v0

    monitor-exit v1
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v0
.end method

.method public a(Lcom/google/android/gms/internal/bk;)V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iput-object p1, p0, Lcom/google/android/gms/internal/cv;->iM:Lcom/google/android/gms/internal/bk;

    monitor-exit v1

    return-void

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public a(Lcom/google/android/gms/internal/x;)V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iput-object p1, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->requestLayout()V

    monitor-exit v1

    return-void

    :catchall_a
    move-exception v0

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public a(Ljava/lang/String;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "*>;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "javascript:AFMA_ReceiveMessage(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_24

    :try_start_14
    invoke-static {p2}, Lcom/google/android/gms/internal/cn;->m(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_24} :catch_47

    :cond_24
    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dispatching AFMA event: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cs;->u(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->loadUrl(Ljava/lang/String;)V

    :goto_46
    return-void

    :catch_47
    move-exception v0

    const-string v0, "Could not convert AFMA event parameters to JSON."

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    goto :goto_46
.end method

.method public aA()Lcom/google/android/gms/internal/bk;
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iM:Lcom/google/android/gms/internal/bk;

    monitor-exit v1

    return-object v0

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public aB()Lcom/google/android/gms/internal/cw;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iJ:Lcom/google/android/gms/internal/cw;

    return-object v0
.end method

.method public aC()Lcom/google/android/gms/internal/h;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->hc:Lcom/google/android/gms/internal/h;

    return-object v0
.end method

.method public aD()Lcom/google/android/gms/internal/ct;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iL:Lcom/google/android/gms/internal/ct;

    return-object v0
.end method

.method public aE()Z
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lcom/google/android/gms/internal/cv;->iN:Z

    monitor-exit v1

    return v0

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public ay()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "version"

    iget-object v2, p0, Lcom/google/android/gms/internal/cv;->iL:Lcom/google/android/gms/internal/ct;

    iget-object v2, v2, Lcom/google/android/gms/internal/ct;->iF:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "onhide"

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/cv;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public az()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "version"

    iget-object v2, p0, Lcom/google/android/gms/internal/cv;->iL:Lcom/google/android/gms/internal/ct;

    iget-object v2, v2, Lcom/google/android/gms/internal/ct;->iF:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "onshow"

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/cv;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public l(Z)V
    .registers 4

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iput-boolean p1, p0, Lcom/google/android/gms/internal/cv;->iN:Z

    invoke-direct {p0}, Lcom/google/android/gms/internal/cv;->aF()V

    monitor-exit v1

    return-void

    :catchall_a
    move-exception v0

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 9
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "userAgent"    # Ljava/lang/String;
    .param p3, "contentDisposition"    # Ljava/lang/String;
    .param p4, "mimeType"    # Ljava/lang/String;
    .param p5, "size"    # J

    .prologue
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_15
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_15} :catch_16

    :goto_15
    return-void

    :catch_16
    move-exception v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Couldn\'t find an Activity to view url/mimetype: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->r(Ljava/lang/String;)V

    goto :goto_15
.end method

.method protected onMeasure(II)V
    .registers 12
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    const v0, 0x7fffffff

    const/high16 v8, 0x40000000    # 2.0f

    const/16 v7, 0x8

    const/high16 v6, -0x80000000

    iget-object v4, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v4

    :try_start_c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_16

    iget-boolean v1, p0, Lcom/google/android/gms/internal/cv;->iN:Z

    if-eqz v1, :cond_1b

    :cond_16
    invoke-super {p0, p1, p2}, Landroid/webkit/WebView;->onMeasure(II)V

    monitor-exit v4

    :goto_1a
    return-void

    :cond_1b
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    if-eq v2, v6, :cond_2f

    if-ne v2, v8, :cond_ad

    :cond_2f
    move v2, v3

    :goto_30
    if-eq v5, v6, :cond_34

    if-ne v5, v8, :cond_35

    :cond_34
    move v0, v1

    :cond_35
    iget-object v5, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget v5, v5, Lcom/google/android/gms/internal/x;->widthPixels:I

    if-gt v5, v2, :cond_41

    iget-object v2, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget v2, v2, Lcom/google/android/gms/internal/x;->heightPixels:I

    if-le v2, v0, :cond_97

    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not enough space to show ad. Needs "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget v2, v2, Lcom/google/android/gms/internal/x;->widthPixels:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget v2, v2, Lcom/google/android/gms/internal/x;->heightPixels:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pixels, but only has "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pixels."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cs;->v(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->getVisibility()I

    move-result v0

    if-eq v0, v7, :cond_8d

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->setVisibility(I)V

    :cond_8d
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cv;->setMeasuredDimension(II)V

    :goto_92
    monitor-exit v4

    goto :goto_1a

    :catchall_94
    move-exception v0

    monitor-exit v4
    :try_end_96
    .catchall {:try_start_c .. :try_end_96} :catchall_94

    throw v0

    :cond_97
    :try_start_97
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cv;->getVisibility()I

    move-result v0

    if-eq v0, v7, :cond_a1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cv;->setVisibility(I)V

    :cond_a1
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget v0, v0, Lcom/google/android/gms/internal/x;->widthPixels:I

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    iget v1, v1, Lcom/google/android/gms/internal/x;->heightPixels:I

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cv;->setMeasuredDimension(II)V
    :try_end_ac
    .catchall {:try_start_97 .. :try_end_ac} :catchall_94

    goto :goto_92

    :cond_ad
    move v2, v0

    goto :goto_30
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->hc:Lcom/google/android/gms/internal/h;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->hc:Lcom/google/android/gms/internal/h;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/h;->a(Landroid/view/MotionEvent;)V

    :cond_9
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public setContext(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->iK:Lcom/google/android/gms/internal/cv$a;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cv$a;->setBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public y()Lcom/google/android/gms/internal/x;
    .registers 3

    iget-object v1, p0, Lcom/google/android/gms/internal/cv;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/google/android/gms/internal/cv;->fU:Lcom/google/android/gms/internal/x;

    monitor-exit v1

    return-object v0

    :catchall_7
    move-exception v0

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v0
.end method

###### Class com.google.android.gms.internal.cv.a (com.google.android.gms.internal.cv$a)
.class Lcom/google/android/gms/internal/cv$a;
.super Landroid/content/MutableContextWrapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/cv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private iP:Landroid/app/Activity;

.field private iQ:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/content/MutableContextWrapper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cv$a;->setBaseContext(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setBaseContext(Landroid/content/Context;)V
    .registers 3
    .param p1, "base"    # Landroid/content/Context;

    .prologue
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/cv$a;->iQ:Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_14

    check-cast p1, Landroid/app/Activity;

    .end local p1    # "base":Landroid/content/Context;
    :goto_c
    iput-object p1, p0, Lcom/google/android/gms/internal/cv$a;->iP:Landroid/app/Activity;

    iget-object v0, p0, Lcom/google/android/gms/internal/cv$a;->iQ:Landroid/content/Context;

    invoke-super {p0, v0}, Landroid/content/MutableContextWrapper;->setBaseContext(Landroid/content/Context;)V

    return-void

    .restart local p1    # "base":Landroid/content/Context;
    :cond_14
    const/4 p1, 0x0

    goto :goto_c
.end method

.method public startActivity(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/cv$a;->iP:Landroid/app/Activity;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/google/android/gms/internal/cv$a;->iP:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_9
    return-void

    :cond_a
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/google/android/gms/internal/cv$a;->iQ:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_9
.end method
