###### Class com.kestrel.BBVP.BBVPBaseGameActivity (com.kestrel.BBVP.BBVPBaseGameActivity)
.class public abstract Lcom/kestrel/BBVP/BBVPBaseGameActivity;
.super Lorg/anddev/andengine/ui/activity/LayoutGameActivity;
.source "BBVPBaseGameActivity.java"

# interfaces
.implements Lcom/kestrel/BBVP/GameHelper$GameHelperListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;
    }
.end annotation


# static fields
.field public static final CLIENT_ALL:I = 0x7

.field public static final CLIENT_APPSTATE:I = 0x4

.field public static final CLIENT_GAMES:I = 0x1

.field public static final CLIENT_PLUS:I = 0x2


# instance fields
.field private mAdditionalScopes:[Ljava/lang/String;

.field protected mDebugLog:Z

.field protected mDebugTag:Ljava/lang/String;

.field protected mHelper:Lcom/kestrel/BBVP/GameHelper;

.field protected mRequestedClients:I


# direct methods
.method protected constructor <init>()V
    .registers 2

    .prologue
    .line 74
    invoke-direct {p0}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;-><init>()V

    .line 64
    const/4 v0, 0x1

    iput v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mRequestedClients:I

    .line 69
    const-string v0, "BaseGameActivity"

    iput-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugTag:Ljava/lang/String;

    .line 70
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugLog:Z

    .line 75
    new-instance v0, Lcom/kestrel/BBVP/GameHelper;

    invoke-direct {v0, p0}, Lcom/kestrel/BBVP/GameHelper;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    .line 76
    return-void
.end method

.method protected constructor <init>(I)V
    .registers 4
    .param p1, "requestedClients"    # I

    .prologue
    const/4 v1, 0x0

    .line 84
    invoke-direct {p0}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;-><init>()V

    .line 64
    const/4 v0, 0x1

    iput v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mRequestedClients:I

    .line 69
    const-string v0, "BaseGameActivity"

    iput-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugTag:Ljava/lang/String;

    .line 70
    iput-boolean v1, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugLog:Z

    .line 85
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->setRequestedClients(I[Ljava/lang/String;)V

    .line 86
    return-void
.end method


# virtual methods
.method protected beginUserInitiatedSignIn()V
    .registers 2

    .prologue
    .line 149
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->beginUserInitiatedSignIn()V

    .line 150
    return-void
.end method

.method protected enableDebugLog(ZLjava/lang/String;)V
    .registers 4
    .param p1, "enabled"    # Z
    .param p2, "tag"    # Ljava/lang/String;

    .prologue
    .line 165
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugLog:Z

    .line 166
    iput-object p2, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugTag:Ljava/lang/String;

    .line 167
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    if-eqz v0, :cond_e

    .line 168
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0, p1, p2}, Lcom/kestrel/BBVP/GameHelper;->enableDebugLog(ZLjava/lang/String;)V

    .line 170
    :cond_e
    return-void
.end method

.method protected getAppStateClient()Lcom/google/android/gms/appstate/AppStateClient;
    .registers 2

    .prologue
    .line 137
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getAppStateClient()Lcom/google/android/gms/appstate/AppStateClient;

    move-result-object v0

    return-object v0
.end method

.method protected getGamesClient()Lcom/google/android/gms/games/GamesClient;
    .registers 2

    .prologue
    .line 133
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v0

    return-object v0
.end method

.method protected getInvitationId()Ljava/lang/String;
    .registers 2

    .prologue
    .line 173
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getInvitationId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getPlusClient()Lcom/google/android/gms/plus/PlusClient;
    .registers 2

    .prologue
    .line 141
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getPlusClient()Lcom/google/android/gms/plus/PlusClient;

    move-result-object v0

    return-object v0
.end method

.method protected getScopes()Ljava/lang/String;
    .registers 2

    .prologue
    .line 181
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getScopes()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getScopesArray()[Ljava/lang/String;
    .registers 2

    .prologue
    .line 185
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getScopesArray()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getSignInError()Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;
    .registers 2

    .prologue
    .line 193
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->getSignInError()Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    move-result-object v0

    return-object v0
.end method

.method protected hasSignInError()Z
    .registers 2

    .prologue
    .line 189
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->hasSignInError()Z

    move-result v0

    return v0
.end method

.method protected isSignedIn()Z
    .registers 2

    .prologue
    .line 145
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->isSignedIn()Z

    move-result v0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5
    .param p1, "request"    # I
    .param p2, "response"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 128
    invoke-super {p0, p1, p2, p3}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 129
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/kestrel/BBVP/GameHelper;->onActivityResult(IILandroid/content/Intent;)V

    .line 130
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "b"    # Landroid/os/Bundle;

    .prologue
    .line 106
    invoke-super {p0, p1}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;->onCreate(Landroid/os/Bundle;)V

    .line 107
    new-instance v0, Lcom/kestrel/BBVP/GameHelper;

    invoke-direct {v0, p0}, Lcom/kestrel/BBVP/GameHelper;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    .line 108
    iget-boolean v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugLog:Z

    if-eqz v0, :cond_17

    .line 109
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    iget-boolean v1, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugLog:Z

    iget-object v2, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mDebugTag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/kestrel/BBVP/GameHelper;->enableDebugLog(ZLjava/lang/String;)V

    .line 111
    :cond_17
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    iget v1, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mRequestedClients:I

    iget-object v2, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mAdditionalScopes:[Ljava/lang/String;

    invoke-virtual {v0, p0, v1, v2}, Lcom/kestrel/BBVP/GameHelper;->setup(Lcom/kestrel/BBVP/GameHelper$GameHelperListener;I[Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method protected onStart()V
    .registers 2

    .prologue
    .line 116
    invoke-super {p0}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;->onStart()V

    .line 117
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0, p0}, Lcom/kestrel/BBVP/GameHelper;->onStart(Landroid/app/Activity;)V

    .line 118
    return-void
.end method

.method protected onStop()V
    .registers 2

    .prologue
    .line 122
    invoke-super {p0}, Lorg/anddev/andengine/ui/activity/LayoutGameActivity;->onStop()V

    .line 123
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->onStop()V

    .line 124
    return-void
.end method

.method protected reconnectClients(I)V
    .registers 3
    .param p1, "whichClients"    # I

    .prologue
    .line 177
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0, p1}, Lcom/kestrel/BBVP/GameHelper;->reconnectClients(I)V

    .line 178
    return-void
.end method

.method public resetAchievements()V
    .registers 7

    .prologue
    .line 198
    invoke-virtual {p0}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->isSignedIn()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 200
    invoke-virtual {p0}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/games/GamesClient;->getCurrentAccountName()Ljava/lang/String;

    move-result-object v0

    .line 201
    .local v0, "accountName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->getScopes()Ljava/lang/String;

    move-result-object v1

    .line 203
    .local v1, "scopes":Ljava/lang/String;
    new-instance v2, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;

    invoke-direct {v2, p0, p0, v0, v1}, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;-><init>(Lcom/kestrel/BBVP/BBVPBaseGameActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Void;

    const/4 v4, 0x0

    const/4 v5, 0x0

    aput-object v5, v3, v4

    invoke-virtual {v2, v3}, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 205
    .end local v0    # "accountName":Ljava/lang/String;
    .end local v1    # "scopes":Ljava/lang/String;
    :cond_21
    return-void
.end method

.method protected varargs setRequestedClients(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "requestedClients"    # I
    .param p2, "additionalScopes"    # [Ljava/lang/String;

    .prologue
    .line 100
    iput p1, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mRequestedClients:I

    .line 101
    iput-object p2, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mAdditionalScopes:[Ljava/lang/String;

    .line 102
    return-void
.end method

.method protected showAlert(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 161
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0, p1}, Lcom/kestrel/BBVP/GameHelper;->showAlert(Ljava/lang/String;)V

    .line 162
    return-void
.end method

.method protected showAlert(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 157
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0, p1, p2}, Lcom/kestrel/BBVP/GameHelper;->showAlert(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    return-void
.end method

.method protected signOut()V
    .registers 2

    .prologue
    .line 153
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->mHelper:Lcom/kestrel/BBVP/GameHelper;

    invoke-virtual {v0}, Lcom/kestrel/BBVP/GameHelper;->signOut()V

    .line 154
    return-void
.end method

###### Class com.kestrel.BBVP.BBVPBaseGameActivity.ResetterTask (com.kestrel.BBVP.BBVPBaseGameActivity$ResetterTask)
.class Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;
.super Landroid/os/AsyncTask;
.source "BBVPBaseGameActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/BBVPBaseGameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ResetterTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field public mAccountName:Ljava/lang/String;

.field public mContext:Landroid/content/Context;

.field public mScope:Ljava/lang/String;

.field final synthetic this$0:Lcom/kestrel/BBVP/BBVPBaseGameActivity;


# direct methods
.method public constructor <init>(Lcom/kestrel/BBVP/BBVPBaseGameActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p2, "con"    # Landroid/content/Context;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "sc"    # Ljava/lang/String;

    .prologue
    .line 214
    iput-object p1, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->this$0:Lcom/kestrel/BBVP/BBVPBaseGameActivity;

    .line 213
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 215
    iput-object p2, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->mContext:Landroid/content/Context;

    .line 216
    iput-object p3, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->mAccountName:Ljava/lang/String;

    .line 217
    iput-object p4, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->mScope:Ljava/lang/String;

    .line 218
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 8
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 225
    :try_start_0
    iget-object v3, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->mAccountName:Ljava/lang/String;

    iget-object v5, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->mScope:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/google/android/gms/auth/GoogleAuthUtil;->getToken(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 227
    .local v0, "accesstoken":Ljava/lang/String;
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    .line 252
    .local v1, "client":Lorg/apache/http/client/HttpClient;
    new-instance v2, Lorg/apache/http/client/methods/HttpPost;

    .line 254
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://www.googleapis.com/games/v1management/achievements/reset?access_token="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 257
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 254
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 252
    invoke-direct {v2, v3}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 261
    .local v2, "post":Lorg/apache/http/client/methods/HttpPost;
    invoke-interface {v1, v2}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_26} :catch_28

    .line 269
    .end local v0    # "accesstoken":Ljava/lang/String;
    .end local v1    # "client":Lorg/apache/http/client/HttpClient;
    .end local v2    # "post":Lorg/apache/http/client/methods/HttpPost;
    :goto_26
    const/4 v3, 0x0

    return-object v3

    .line 264
    :catch_28
    move-exception v3

    goto :goto_26
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .registers 5
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 279
    iget-object v0, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->this$0:Lcom/kestrel/BBVP/BBVPBaseGameActivity;

    iget-object v1, p0, Lcom/kestrel/BBVP/BBVPBaseGameActivity$ResetterTask;->this$0:Lcom/kestrel/BBVP/BBVPBaseGameActivity;

    invoke-virtual {v1}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->getGamesClient()Lcom/google/android/gms/games/GamesClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/games/GamesClient;->getAchievementsIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/kestrel/BBVP/BBVPBaseGameActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 280
    return-void
.end method
