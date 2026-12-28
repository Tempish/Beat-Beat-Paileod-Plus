###### Class org.anddev.andengine.util.levelstats.LevelStatsDBConnector (org.anddev.andengine.util.levelstats.LevelStatsDBConnector)
.class public Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;
.super Ljava/lang/Object;
.source "LevelStatsDBConnector.java"


# static fields
.field private static final PREFERENCES_LEVELSTATSDBCONNECTOR_PLAYERID_ID:Ljava/lang/String; = "preferences.levelstatsdbconnector.playerid"


# instance fields
.field private final mPlayerID:I

.field private final mSecret:Ljava/lang/String;

.field private final mSubmitURL:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "pContext"    # Landroid/content/Context;
    .param p2, "pSecret"    # Ljava/lang/String;
    .param p3, "pSubmitURL"    # Ljava/lang/String;

    .prologue
    const/4 v3, -0x1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p2, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mSecret:Ljava/lang/String;

    .line 52
    iput-object p3, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mSubmitURL:Ljava/lang/String;

    .line 54
    invoke-static {p1}, Lorg/anddev/andengine/util/SimplePreferences;->getInstance(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 55
    .local v1, "simplePreferences":Landroid/content/SharedPreferences;
    const-string v2, "preferences.levelstatsdbconnector.playerid"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 56
    .local v0, "playerID":I
    if-eq v0, v3, :cond_17

    .line 57
    iput v0, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mPlayerID:I

    .line 62
    :goto_16
    return-void

    .line 59
    :cond_17
    const v2, 0x3b9aca00

    const v3, 0x7fffffff

    invoke-static {v2, v3}, Lorg/anddev/andengine/util/MathUtils;->random(II)I

    move-result v2

    iput v2, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mPlayerID:I

    .line 60
    invoke-static {p1}, Lorg/anddev/andengine/util/SimplePreferences;->getEditorInstance(Landroid/content/Context;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "preferences.levelstatsdbconnector.playerid"

    iget v4, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mPlayerID:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_16
.end method

.method static synthetic access$0(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 43
    iget-object v0, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mSubmitURL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;)I
    .registers 2

    .prologue
    .line 44
    iget v0, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mPlayerID:I

    return v0
.end method

.method static synthetic access$2(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 42
    iget-object v0, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->mSecret:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public submitAsync(IZI)V
    .registers 5
    .param p1, "pLevelID"    # I
    .param p2, "pSolved"    # Z
    .param p3, "pSecondsElapsed"    # I

    .prologue
    .line 73
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->submitAsync(IZILorg/anddev/andengine/util/Callback;)V

    .line 74
    return-void
.end method

.method public submitAsync(IZILorg/anddev/andengine/util/Callback;)V
    .registers 12
    .param p1, "pLevelID"    # I
    .param p2, "pSolved"    # Z
    .param p3, "pSecondsElapsed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZI",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 77
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Boolean;>;"
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;-><init>(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;IZILorg/anddev/andengine/util/Callback;)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 124
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 125
    return-void
.end method

###### Class org.anddev.andengine.util.levelstats.LevelStatsDBConnector.AnonymousClass1 (org.anddev.andengine.util.levelstats.LevelStatsDBConnector$1)
.class Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;
.super Ljava/lang/Object;
.source "LevelStatsDBConnector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->submitAsync(IZILorg/anddev/andengine/util/Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;

.field private final synthetic val$pCallback:Lorg/anddev/andengine/util/Callback;

.field private final synthetic val$pLevelID:I

.field private final synthetic val$pSecondsElapsed:I

.field private final synthetic val$pSolved:Z


# direct methods
.method constructor <init>(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;IZILorg/anddev/andengine/util/Callback;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->this$0:Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;

    iput p2, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pLevelID:I

    iput-boolean p3, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pSolved:Z

    iput p4, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pSecondsElapsed:I

    iput-object p5, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .prologue
    const/4 v10, 0x0

    .line 82
    :try_start_1
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    .line 83
    .local v1, "httpClient":Lorg/apache/http/client/HttpClient;
    new-instance v2, Lorg/apache/http/client/methods/HttpPost;

    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->this$0:Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;

    invoke-static {v7}, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->access$0(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 86
    .local v2, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    new-instance v4, Ljava/util/ArrayList;

    const/4 v7, 0x5

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 88
    .local v4, "nameValuePairs":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    new-instance v7, Lorg/apache/http/message/BasicNameValuePair;

    const-string v8, "level_id"

    iget v9, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pLevelID:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    new-instance v8, Lorg/apache/http/message/BasicNameValuePair;

    const-string v9, "solved"

    iget-boolean v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pSolved:Z

    if-eqz v7, :cond_aa

    const-string v7, "1"

    :goto_31
    invoke-direct {v8, v9, v7}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    new-instance v7, Lorg/apache/http/message/BasicNameValuePair;

    const-string v8, "secondsplayed"

    iget v9, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pSecondsElapsed:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 91
    new-instance v7, Lorg/apache/http/message/BasicNameValuePair;

    const-string v8, "player_id"

    iget-object v9, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->this$0:Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;

    invoke-static {v9}, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->access$1(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    new-instance v7, Lorg/apache/http/message/BasicNameValuePair;

    const-string v8, "secret"

    iget-object v9, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->this$0:Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;

    invoke-static {v9}, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;->access$2(Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    new-instance v7, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    invoke-direct {v7, v4}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;)V

    invoke-virtual {v2, v7}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 97
    invoke-interface {v1, v2}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v3

    .line 99
    .local v3, "httpResponse":Lorg/apache/http/HttpResponse;
    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v7

    invoke-interface {v7}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v6

    .line 100
    .local v6, "statusCode":I
    const/16 v7, 0xc8

    if-ne v6, v7, :cond_ce

    .line 101
    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v7

    invoke-interface {v7}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v7}, Lorg/anddev/andengine/util/StreamUtils;->readFully(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v5

    .line 103
    .local v5, "response":Ljava/lang/String;
    const-string v7, "<success/>"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ad

    .line 104
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    if-eqz v7, :cond_a9

    .line 105
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    .line 123
    .end local v1    # "httpClient":Lorg/apache/http/client/HttpClient;
    .end local v2    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v3    # "httpResponse":Lorg/apache/http/HttpResponse;
    .end local v4    # "nameValuePairs":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .end local v5    # "response":Ljava/lang/String;
    .end local v6    # "statusCode":I
    :cond_a9
    :goto_a9
    return-void

    .line 89
    .restart local v1    # "httpClient":Lorg/apache/http/client/HttpClient;
    .restart local v2    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v4    # "nameValuePairs":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    :cond_aa
    const-string v7, "0"

    goto :goto_31

    .line 108
    .restart local v3    # "httpResponse":Lorg/apache/http/HttpResponse;
    .restart local v5    # "response":Ljava/lang/String;
    .restart local v6    # "statusCode":I
    :cond_ad
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    if-eqz v7, :cond_a9

    .line 109
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V
    :try_end_bb
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_bb} :catch_bc

    goto :goto_a9

    .line 117
    .end local v1    # "httpClient":Lorg/apache/http/client/HttpClient;
    .end local v2    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v3    # "httpResponse":Lorg/apache/http/HttpResponse;
    .end local v4    # "nameValuePairs":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .end local v5    # "response":Ljava/lang/String;
    .end local v6    # "statusCode":I
    :catch_bc
    move-exception v0

    .line 118
    .local v0, "e":Ljava/io/IOException;
    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/Throwable;)V

    .line 119
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    if-eqz v7, :cond_a9

    .line 120
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    goto :goto_a9

    .line 113
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v1    # "httpClient":Lorg/apache/http/client/HttpClient;
    .restart local v2    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v3    # "httpResponse":Lorg/apache/http/HttpResponse;
    .restart local v4    # "nameValuePairs":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .restart local v6    # "statusCode":I
    :cond_ce
    :try_start_ce
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    if-eqz v7, :cond_a9

    .line 114
    iget-object v7, p0, Lorg/anddev/andengine/util/levelstats/LevelStatsDBConnector$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V
    :try_end_dc
    .catch Ljava/io/IOException; {:try_start_ce .. :try_end_dc} :catch_bc

    goto :goto_a9
.end method
