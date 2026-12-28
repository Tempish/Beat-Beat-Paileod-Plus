###### Class com.kestrel.BBVP.GameHelper (com.kestrel.BBVP.GameHelper)
.class public Lcom/kestrel/BBVP/GameHelper;
.super Ljava/lang/Object;
.source "GameHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
.implements Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kestrel/BBVP/GameHelper$GameHelperListener;,
        Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;
    }
.end annotation


# static fields
.field public static final CLIENT_ALL:I = 0x7

.field public static final CLIENT_APPSTATE:I = 0x4

.field public static final CLIENT_GAMES:I = 0x1

.field public static final CLIENT_NONE:I = 0x0

.field public static final CLIENT_PLUS:I = 0x2

.field static final RC_RESOLVE:I = 0x2329

.field static final RC_UNUSED:I = 0x232a

.field public static final STATE_CONNECTED:I = 0x3

.field public static final STATE_CONNECTING:I = 0x2

.field public static final STATE_DISCONNECTED:I = 0x1

.field public static final STATE_NAMES:[Ljava/lang/String;

.field public static final STATE_UNCONFIGURED:I = 0x0

.field private static final TYPE_DEVELOPER_ERROR:I = 0x3e9

.field private static final TYPE_GAMEHELPER_BUG:I = 0x3ea


# instance fields
.field mActivity:Landroid/app/Activity;

.field mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

.field mAutoSignIn:Z

.field mClientCurrentlyConnecting:I

.field mConnectedClients:I

.field mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

.field mDebugLog:Z

.field mDebugTag:Ljava/lang/String;

.field mExpectingResolution:Z

.field mGamesClient:Lcom/google/android/gms/games/GamesClient;

.field mInvitationId:Ljava/lang/String;

.field mListener:Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

.field mPlusClient:Lcom/google/android/gms/plus/PlusClient;

.field mRequestedClients:I

.field mScopes:[Ljava/lang/String;

.field mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

.field mState:I

.field mTurnBasedMatch:Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

.field mUserInitiatedSignIn:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 75
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 76
    const-string v2, "UNCONFIGURED"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "DISCONNECTED"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "CONNECTING"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "CONNECTED"

    aput-object v2, v0, v1

    .line 75
    sput-object v0, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    .line 47
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    .line 83
    iput-boolean v1, p0, Lcom/kestrel/BBVP/GameHelper;->mExpectingResolution:Z

    .line 90
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    .line 103
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    .line 104
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    .line 105
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    .line 115
    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mRequestedClients:I

    .line 118
    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 121
    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    .line 124
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAutoSignIn:Z

    .line 132
    iput-boolean v1, p0, Lcom/kestrel/BBVP/GameHelper;->mUserInitiatedSignIn:Z

    .line 135
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    .line 138
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 141
    iput-boolean v1, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugLog:Z

    .line 142
    const-string v0, "GameHelper"

    iput-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugTag:Ljava/lang/String;

    .line 157
    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mListener:Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

    .line 165
    iput-object p1, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    .line 166
    return-void
.end method

.method static activityResponseCodeToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "respCode"    # I

    .prologue
    .line 551
    sparse-switch p0, :sswitch_data_1e

    .line 567
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_7
    return-object v0

    .line 553
    :sswitch_8
    const-string v0, "RESULT_OK"

    goto :goto_7

    .line 555
    :sswitch_b
    const-string v0, "RESULT_CANCELED"

    goto :goto_7

    .line 557
    :sswitch_e
    const-string v0, "RESULT_APP_MISCONFIGURED"

    goto :goto_7

    .line 559
    :sswitch_11
    const-string v0, "RESULT_LEFT_ROOM"

    goto :goto_7

    .line 561
    :sswitch_14
    const-string v0, "RESULT_LICENSE_FAILED"

    goto :goto_7

    .line 563
    :sswitch_17
    const-string v0, "RESULT_RECONNECT_REQUIRED"

    goto :goto_7

    .line 565
    :sswitch_1a
    const-string v0, "SIGN_IN_FAILED"

    goto :goto_7

    .line 551
    nop

    :sswitch_data_1e
    .sparse-switch
        -0x1 -> :sswitch_8
        0x0 -> :sswitch_b
        0x2711 -> :sswitch_17
        0x2712 -> :sswitch_1a
        0x2713 -> :sswitch_14
        0x2714 -> :sswitch_e
        0x2715 -> :sswitch_11
    .end sparse-switch
.end method

.method static errorCodeToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "errorCode"    # I

    .prologue
    .line 1057
    packed-switch p0, :pswitch_data_122

    .line 1083
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown error code "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_12
    return-object v0

    .line 1059
    :pswitch_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DEVELOPER_ERROR("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    .line 1061
    :pswitch_29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "INTERNAL_ERROR("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    .line 1063
    :pswitch_3f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "INVALID_ACCOUNT("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    .line 1065
    :pswitch_55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LICENSE_CHECK_FAILED("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    .line 1067
    :pswitch_6b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NETWORK_ERROR("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    .line 1069
    :pswitch_81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RESOLUTION_REQUIRED("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1071
    :pswitch_98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SERVICE_DISABLED("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1073
    :pswitch_af
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SERVICE_INVALID("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1075
    :pswitch_c6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SERVICE_MISSING("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1077
    :pswitch_dd
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SERVICE_VERSION_UPDATE_REQUIRED("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1079
    :pswitch_f4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SIGN_IN_REQUIRED("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1081
    :pswitch_10b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SUCCESS("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_12

    .line 1057
    :pswitch_data_122
    .packed-switch 0x0
        :pswitch_10b
        :pswitch_c6
        :pswitch_dd
        :pswitch_98
        :pswitch_f4
        :pswitch_3f
        :pswitch_81
        :pswitch_6b
        :pswitch_29
        :pswitch_af
        :pswitch_13
        :pswitch_55
    .end packed-switch
.end method


# virtual methods
.method addToScope(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 4
    .param p1, "scopeStringBuilder"    # Ljava/lang/StringBuilder;
    .param p2, "scope"    # Ljava/lang/String;

    .prologue
    .line 694
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_f

    .line 695
    const-string v0, "oauth2:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 699
    :goto_b
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 700
    return-void

    .line 697
    :cond_f
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b
.end method

.method assertConfigured(Ljava/lang/String;)V
    .registers 5
    .param p1, "operation"    # Ljava/lang/String;

    .prologue
    .line 204
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    if-nez v1, :cond_22

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GameHelper error: Operation attempted without setup: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 206
    const-string v2, ". The setup() method must be called before attempting any other operation."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 205
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 207
    .local v0, "error":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->logError(Ljava/lang/String;)V

    .line 208
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 210
    .end local v0    # "error":Ljava/lang/String;
    :cond_22
    return-void
.end method

.method public beginUserInitiatedSignIn()V
    .registers 7

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 639
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_11

    .line 641
    const-string v1, "beginUserInitiatedSignIn() called when already connected. Calling listener directly to notify of success."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 643
    invoke-virtual {p0, v3}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    .line 687
    :goto_10
    return-void

    .line 645
    :cond_11
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    if-ne v1, v5, :cond_1b

    .line 646
    const-string v1, "beginUserInitiatedSignIn() called when already connecting. Be patient! You can only call this method after you get an onSignInSucceeded() or onSignInFailed() callback. Suggestion: disable the sign-in button on startup and also when it\'s clicked, and re-enable when you get the callback."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    goto :goto_10

    .line 655
    :cond_1b
    const-string v1, "Starting USER-INITIATED sign-in flow."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 658
    iput-boolean v3, p0, Lcom/kestrel/BBVP/GameHelper;->mAutoSignIn:Z

    .line 661
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0

    .line 662
    .local v0, "result":I
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isGooglePlayServicesAvailable returned "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 663
    if-eqz v0, :cond_51

    .line 665
    const-string v1, "Google Play services not available. Show error dialog."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 666
    new-instance v1, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    invoke-direct {v1, v0, v4}, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;-><init>(II)V

    iput-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 667
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->showFailureDialog()V

    .line 668
    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    goto :goto_10

    .line 674
    :cond_51
    iput-boolean v3, p0, Lcom/kestrel/BBVP/GameHelper;->mUserInitiatedSignIn:Z

    .line 676
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz v1, :cond_63

    .line 679
    const-string v1, "beginUserInitiatedSignIn: continuing pending sign-in flow."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 680
    invoke-virtual {p0, v5}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    .line 681
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->resolveConnectionResult()V

    goto :goto_10

    .line 684
    :cond_63
    const-string v1, "beginUserInitiatedSignIn: starting new sign-in flow."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 685
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->startConnections()V

    goto :goto_10
.end method

.method byteToString(Ljava/lang/StringBuilder;B)V
    .registers 8
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "b"    # B

    .prologue
    .line 1193
    if-gez p2, :cond_1f

    add-int/lit16 v2, p2, 0x100

    .line 1194
    .local v2, "unsigned_byte":I
    :goto_4
    div-int/lit8 v0, v2, 0x10

    .line 1195
    .local v0, "hi":I
    rem-int/lit8 v1, v2, 0x10

    .line 1196
    .local v1, "lo":I
    const-string v3, "0123456789ABCDEF"

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1197
    const-string v3, "0123456789ABCDEF"

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1198
    return-void

    .end local v0    # "hi":I
    .end local v1    # "lo":I
    .end local v2    # "unsigned_byte":I
    :cond_1f
    move v2, p2

    .line 1193
    goto :goto_4
.end method

.method varargs checkState(ILjava/lang/String;Ljava/lang/String;[I)Z
    .registers 12
    .param p1, "type"    # I
    .param p2, "operation"    # Ljava/lang/String;
    .param p3, "warning"    # Ljava/lang/String;
    .param p4, "expectedStates"    # [I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 172
    array-length v5, p4

    move v4, v3

    :goto_4
    if-lt v4, v5, :cond_62

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 178
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/16 v4, 0x3e9

    if-ne p1, v4, :cond_6b

    .line 179
    const-string v4, "GameHelper: you attempted an operation at an invalid. "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    :goto_14
    const-string v4, "Explanation: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    const-string v4, "Operation: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    const-string v4, "State: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v6, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    array-length v4, p4

    if-ne v4, v2, :cond_80

    .line 190
    const-string v2, "Expected state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    aget v5, p4, v3

    aget-object v4, v4, v5

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    :goto_59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    move v2, v3

    .line 200
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    :cond_61
    return v2

    .line 172
    :cond_62
    aget v0, p4, v4

    .line 173
    .local v0, "expectedState":I
    iget v6, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    if-eq v6, v0, :cond_61

    .line 172
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 181
    .end local v0    # "expectedState":I
    .restart local v1    # "sb":Ljava/lang/StringBuilder;
    :cond_6b
    const-string v4, "GameHelper: bug detected. Please report it at our bug tracker "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    const-string v4, "https://github.com/playgameservices/android-samples/issues. "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    const-string v4, "Please include the last couple hundred lines of logcat output "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    const-string v4, "and describe the operation that caused this. "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_14

    .line 192
    :cond_80
    const-string v2, "Expected states:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    array-length v4, p4

    move v2, v3

    :goto_87
    if-lt v2, v4, :cond_8f

    .line 196
    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_59

    .line 193
    :cond_8f
    aget v0, p4, v2

    .line 194
    .restart local v0    # "expectedState":I
    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    add-int/lit8 v2, v2, 0x1

    goto :goto_87
.end method

.method connectCurrentClient()V
    .registers 7

    .prologue
    const/4 v3, 0x1

    .line 764
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    if-ne v0, v3, :cond_b

    .line 766
    const-string v0, "GameHelper got disconnected during connection process. Aborting."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 785
    :cond_a
    :goto_a
    return-void

    .line 769
    :cond_b
    const/16 v0, 0x3ea

    const-string v1, "connectCurrentClient"

    const-string v2, "connectCurrentClient should only get called when connecting."

    new-array v3, v3, [I

    const/4 v4, 0x0

    .line 770
    const/4 v5, 0x2

    aput v5, v3, v4

    .line 769
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    move-result v0

    .line 770
    if-eqz v0, :cond_a

    .line 774
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    packed-switch v0, :pswitch_data_36

    :pswitch_22
    goto :goto_a

    .line 776
    :pswitch_23
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v0}, Lcom/google/android/gms/games/GamesClient;->connect()V

    goto :goto_a

    .line 779
    :pswitch_29
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-virtual {v0}, Lcom/google/android/gms/appstate/AppStateClient;->connect()V

    goto :goto_a

    .line 782
    :pswitch_2f
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v0}, Lcom/google/android/gms/plus/PlusClient;->connect()V

    goto :goto_a

    .line 774
    nop

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_23
        :pswitch_2f
        :pswitch_22
        :pswitch_29
    .end packed-switch
.end method

.method connectNextClient()V
    .registers 5

    .prologue
    .line 715
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "connectNextClient: requested clients: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/kestrel/BBVP/GameHelper;->mRequestedClients:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 716
    const-string v2, ", connected clients: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 715
    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 719
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v1}, Lcom/google/android/gms/games/GamesClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 720
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_3d

    .line 721
    const-string v1, "GamesClient was already connected. Fixing."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 722
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    or-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 724
    :cond_3d
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    if-eqz v1, :cond_5a

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v1}, Lcom/google/android/gms/plus/PlusClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 725
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_5a

    .line 726
    const-string v1, "PlusClient was already connected. Fixing."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 727
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    or-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 729
    :cond_5a
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    if-eqz v1, :cond_77

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-virtual {v1}, Lcom/google/android/gms/appstate/AppStateClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_77

    .line 730
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_77

    .line 731
    const-string v1, "AppStateClient was already connected. Fixing"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 732
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    or-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 735
    :cond_77
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mRequestedClients:I

    iget v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    xor-int/lit8 v2, v2, -0x1

    and-int v0, v1, v2

    .line 736
    .local v0, "pendingClients":I
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Pending clients: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 738
    if-nez v0, :cond_9c

    .line 739
    const-string v1, "All clients now connected. Sign-in successful!"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 740
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->succeedSignIn()V

    .line 761
    :goto_9b
    return-void

    .line 745
    :cond_9c
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    if-eqz v1, :cond_b0

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_b0

    .line 746
    const-string v1, "Connecting GamesClient."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 747
    const/4 v1, 0x1

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    .line 760
    :goto_ac
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->connectCurrentClient()V

    goto :goto_9b

    .line 748
    :cond_b0
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    if-eqz v1, :cond_c1

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_c1

    .line 749
    const-string v1, "Connecting PlusClient."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 750
    const/4 v1, 0x2

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    goto :goto_ac

    .line 751
    :cond_c1
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    if-eqz v1, :cond_d2

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_d2

    .line 752
    const-string v1, "Connecting AppStateClient."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 753
    const/4 v1, 0x4

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    goto :goto_ac

    .line 756
    :cond_d2
    new-instance v1, Ljava/lang/AssertionError;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Not all clients connected, yet no one is next. R="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 757
    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mRequestedClients:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", C="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 756
    invoke-direct {v1, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method debugLog(Ljava/lang/String;)V
    .registers 5
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 1043
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugLog:Z

    if-eqz v0, :cond_18

    .line 1044
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GameHelper: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1046
    :cond_18
    return-void
.end method

.method public enableDebugLog(ZLjava/lang/String;)V
    .registers 5
    .param p1, "enabled"    # Z
    .param p2, "tag"    # Ljava/lang/String;

    .prologue
    .line 464
    iput-boolean p1, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugLog:Z

    .line 465
    iput-object p2, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugTag:Ljava/lang/String;

    .line 466
    if-eqz p1, :cond_18

    .line 467
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Debug log enabled, tag: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 469
    :cond_18
    return-void
.end method

.method getAppIdFromResource()Ljava/lang/String;
    .registers 7

    .prologue
    .line 1154
    :try_start_0
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 1155
    .local v2, "res":Landroid/content/res/Resources;
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1156
    .local v1, "pkgName":Ljava/lang/String;
    const-string v4, "app_id"

    const-string v5, "string"

    invoke-virtual {v2, v4, v5, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 1157
    .local v3, "res_id":I
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1d

    move-result-object v4

    .line 1160
    .end local v1    # "pkgName":Ljava/lang/String;
    .end local v2    # "res":Landroid/content/res/Resources;
    .end local v3    # "res_id":I
    :goto_1c
    return-object v4

    .line 1158
    :catch_1d
    move-exception v0

    .line 1159
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1160
    const-string v4, "??? (failed to retrieve APP ID)"

    goto :goto_1c
.end method

.method public getAppStateClient()Lcom/google/android/gms/appstate/AppStateClient;
    .registers 3

    .prologue
    .line 323
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    if-nez v0, :cond_c

    .line 324
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No AppStateClient. Did you request it at setup?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 326
    :cond_c
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    return-object v0
.end method

.method getContext()Landroid/content/Context;
    .registers 2

    .prologue
    .line 690
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public getGamesClient()Lcom/google/android/gms/games/GamesClient;
    .registers 3

    .prologue
    .line 312
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    if-nez v0, :cond_c

    .line 313
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No GamesClient. Did you request it at setup?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 315
    :cond_c
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    return-object v0
.end method

.method public getInvitationId()Ljava/lang/String;
    .registers 7

    .prologue
    .line 437
    const/16 v0, 0x3e9

    const-string v1, "getInvitationId"

    .line 438
    const-string v2, "Invitation ID is only available when connected (after getting the onSignInSucceeded callback)."

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v4, 0x0

    .line 439
    const/4 v5, 0x3

    aput v5, v3, v4

    .line 437
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    move-result v0

    .line 439
    if-nez v0, :cond_15

    .line 440
    const/4 v0, 0x0

    .line 442
    :goto_14
    return-object v0

    :cond_15
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mInvitationId:Ljava/lang/String;

    goto :goto_14
.end method

.method public getPlusClient()Lcom/google/android/gms/plus/PlusClient;
    .registers 3

    .prologue
    .line 334
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    if-nez v0, :cond_c

    .line 335
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No PlusClient. Did you request it at setup?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 337
    :cond_c
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    return-object v0
.end method

.method getSHA1CertFingerprint()Ljava/lang/String;
    .registers 9

    .prologue
    .line 1166
    :try_start_0
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 1167
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x40

    .line 1166
    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    .line 1167
    iget-object v4, v5, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 1168
    .local v4, "sigs":[Landroid/content/pm/Signature;
    array-length v5, v4
    :try_end_19
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_19} :catch_53
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_19} :catch_5a

    if-nez v5, :cond_1e

    .line 1169
    const-string v5, "ERROR: NO SIGNATURE."

    .line 1188
    .end local v4    # "sigs":[Landroid/content/pm/Signature;
    :goto_1d
    return-object v5

    .line 1170
    .restart local v4    # "sigs":[Landroid/content/pm/Signature;
    :cond_1e
    :try_start_1e
    array-length v5, v4
    :try_end_1f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1e .. :try_end_1f} :catch_53
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1e .. :try_end_1f} :catch_5a

    const/4 v6, 0x1

    if-le v5, v6, :cond_25

    .line 1171
    const-string v5, "ERROR: MULTIPLE SIGNATURES"

    goto :goto_1d

    .line 1173
    :cond_25
    :try_start_25
    const-string v5, "SHA1"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v6, v4, v6

    invoke-virtual {v6}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 1174
    .local v0, "digest":[B
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1175
    .local v2, "hexString":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_3c
    array-length v5, v0

    if-lt v3, v5, :cond_44

    .line 1181
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1d

    .line 1176
    :cond_44
    if-lez v3, :cond_4b

    .line 1177
    const-string v5, ":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1179
    :cond_4b
    aget-byte v5, v0, v3

    invoke-virtual {p0, v2, v5}, Lcom/kestrel/BBVP/GameHelper;->byteToString(Ljava/lang/StringBuilder;B)V
    :try_end_50
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_25 .. :try_end_50} :catch_53
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_25 .. :try_end_50} :catch_5a

    .line 1175
    add-int/lit8 v3, v3, 0x1

    goto :goto_3c

    .line 1183
    .end local v0    # "digest":[B
    .end local v2    # "hexString":Ljava/lang/StringBuilder;
    .end local v3    # "i":I
    .end local v4    # "sigs":[Landroid/content/pm/Signature;
    :catch_53
    move-exception v1

    .line 1184
    .local v1, "ex":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 1185
    const-string v5, "(ERROR: package not found)"

    goto :goto_1d

    .line 1186
    .end local v1    # "ex":Landroid/content/pm/PackageManager$NameNotFoundException;
    :catch_5a
    move-exception v1

    .line 1187
    .local v1, "ex":Ljava/security/NoSuchAlgorithmException;
    invoke-virtual {v1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .line 1188
    const-string v5, "(ERROR: SHA1 algorithm not found)"

    goto :goto_1d
.end method

.method public getScopes()Ljava/lang/String;
    .registers 6

    .prologue
    .line 478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 479
    .local v1, "scopeStringBuilder":Ljava/lang/StringBuilder;
    iget-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    if-eqz v2, :cond_f

    .line 480
    iget-object v3, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    array-length v4, v3

    const/4 v2, 0x0

    :goto_d
    if-lt v2, v4, :cond_14

    .line 484
    :cond_f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 480
    :cond_14
    aget-object v0, v3, v2

    .line 481
    .local v0, "scope":Ljava/lang/String;
    invoke-virtual {p0, v1, v0}, Lcom/kestrel/BBVP/GameHelper;->addToScope(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 480
    add-int/lit8 v2, v2, 0x1

    goto :goto_d
.end method

.method public getScopesArray()[Ljava/lang/String;
    .registers 2

    .prologue
    .line 494
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    return-object v0
.end method

.method public getSignInError()Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;
    .registers 2

    .prologue
    .line 358
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    return-object v0
.end method

.method public getTurnBasedMatch()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;
    .registers 7

    .prologue
    .line 453
    const/16 v0, 0x3e9

    const-string v1, "getTurnBasedMatch"

    .line 454
    const-string v2, "TurnBasedMatch is only available when connected (after getting the onSignInSucceeded callback)."

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v4, 0x0

    .line 456
    const/4 v5, 0x3

    aput v5, v3, v4

    .line 453
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    move-result v0

    .line 456
    if-nez v0, :cond_15

    .line 457
    const/4 v0, 0x0

    .line 459
    :goto_14
    return-object v0

    :cond_15
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mTurnBasedMatch:Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    goto :goto_14
.end method

.method giveUp(Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;)V
    .registers 8
    .param p1, "reason"    # Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .prologue
    const/4 v5, 0x0

    .line 963
    const/16 v0, 0x3ea

    const-string v1, "giveUp"

    const-string v2, "giveUp should only be called when connecting. Proceeding anyway."

    const/4 v3, 0x1

    new-array v3, v3, [I

    .line 964
    const/4 v4, 0x2

    aput v4, v3, v5

    .line 963
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    .line 965
    iput-boolean v5, p0, Lcom/kestrel/BBVP/GameHelper;->mAutoSignIn:Z

    .line 966
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->killConnections()V

    .line 967
    iput-object p1, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 968
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->showFailureDialog()V

    .line 969
    invoke-virtual {p0, v5}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    .line 970
    return-void
.end method

.method public hasSignInError()Z
    .registers 2

    .prologue
    .line 350
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public isSignedIn()Z
    .registers 3

    .prologue
    .line 342
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method killConnections()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 524
    const/16 v0, 0x3ea

    const-string v1, "killConnections"

    const-string v2, "killConnections() should only get called while connected or connecting."

    const/4 v3, 0x2

    new-array v3, v3, [I

    fill-array-data v3, :array_6c

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    move-result v0

    .line 525
    if-nez v0, :cond_14

    .line 548
    :goto_13
    return-void

    .line 528
    :cond_14
    const-string v0, "killConnections: killing connections."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 530
    iput-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    .line 531
    iput-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 533
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v0}, Lcom/google/android/gms/games/GamesClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 534
    const-string v0, "Disconnecting GamesClient."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 535
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v0}, Lcom/google/android/gms/games/GamesClient;->disconnect()V

    .line 537
    :cond_33
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v0}, Lcom/google/android/gms/plus/PlusClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 538
    const-string v0, "Disconnecting PlusClient."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 539
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v0}, Lcom/google/android/gms/plus/PlusClient;->disconnect()V

    .line 541
    :cond_49
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-virtual {v0}, Lcom/google/android/gms/appstate/AppStateClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 542
    const-string v0, "Disconnecting AppStateClient."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 543
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-virtual {v0}, Lcom/google/android/gms/appstate/AppStateClient;->disconnect()V

    .line 545
    :cond_5f
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 546
    const-string v0, "killConnections: all clients disconnected."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 547
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    goto :goto_13

    .line 524
    :array_6c
    .array-data 4
        0x3
        0x2
    .end array-data
.end method

.method logError(Ljava/lang/String;)V
    .registers 5
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 1053
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "*** GameHelper ERROR: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1054
    return-void
.end method

.method logWarn(Ljava/lang/String;)V
    .registers 5
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 1049
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "!!! GameHelper WARNING: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    return-void
.end method

.method makeSimpleDialog(Ljava/lang/String;)Landroid/app/Dialog;
    .registers 5
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 1038
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1039
    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1038
    return-object v0
.end method

.method notifyListener(Z)V
    .registers 4
    .param p1, "success"    # Z

    .prologue
    .line 621
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "Notifying LISTENER of sign-in "

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_22

    const-string v0, "SUCCESS"

    .line 622
    :goto_b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 621
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 623
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mListener:Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

    if-eqz v0, :cond_21

    .line 624
    if-eqz p1, :cond_2c

    .line 625
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mListener:Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

    invoke-interface {v0}, Lcom/kestrel/BBVP/GameHelper$GameHelperListener;->onSignInSucceeded()V

    .line 630
    :cond_21
    :goto_21
    return-void

    .line 622
    :cond_22
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    if-eqz v0, :cond_29

    const-string v0, "FAILURE (error)"

    goto :goto_b

    :cond_29
    const-string v0, "FAILURE (no error)"

    goto :goto_b

    .line 627
    :cond_2c
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mListener:Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

    invoke-interface {v0}, Lcom/kestrel/BBVP/GameHelper$GameHelperListener;->onSignInFailed()V

    goto :goto_21
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 8
    .param p1, "requestCode"    # I
    .param p2, "responseCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    const/16 v3, 0x2329

    const/4 v2, 0x0

    .line 577
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "onActivityResult: req="

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-ne p1, v3, :cond_2f

    const-string v0, "RC_RESOLVE"

    .line 578
    :goto_e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 579
    invoke-static {p2}, Lcom/kestrel/BBVP/GameHelper;->activityResponseCodeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 577
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 580
    if-eq p1, v3, :cond_34

    .line 581
    const-string v0, "onActivityResult: request code not meant for us. Ignoring."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 618
    :goto_2e
    return-void

    .line 578
    :cond_2f
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 586
    :cond_34
    iput-boolean v2, p0, Lcom/kestrel/BBVP/GameHelper;->mExpectingResolution:Z

    .line 588
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5a

    .line 589
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResult: ignoring because state isn\'t STATE_CONNECTING (it\'s "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 590
    sget-object v1, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 589
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    goto :goto_2e

    .line 596
    :cond_5a
    const/4 v0, -0x1

    if-ne p2, v0, :cond_66

    .line 598
    const-string v0, "onAR: Resolution was RESULT_OK, so connecting current client again."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 599
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->connectCurrentClient()V

    goto :goto_2e

    .line 600
    :cond_66
    const/16 v0, 0x2711

    if-ne p2, v0, :cond_73

    .line 601
    const-string v0, "onAR: Resolution was RECONNECT_REQUIRED, so reconnecting."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 602
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->connectCurrentClient()V

    goto :goto_2e

    .line 603
    :cond_73
    if-nez p2, :cond_88

    .line 605
    const-string v0, "onAR: Got a cancellation result, so disconnecting."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 606
    iput-boolean v2, p0, Lcom/kestrel/BBVP/GameHelper;->mAutoSignIn:Z

    .line 607
    iput-boolean v2, p0, Lcom/kestrel/BBVP/GameHelper;->mUserInitiatedSignIn:Z

    .line 608
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 609
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->killConnections()V

    .line 610
    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    goto :goto_2e

    .line 614
    :cond_88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAR: responseCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/kestrel/BBVP/GameHelper;->activityResponseCodeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 615
    const-string v1, ", so giving up."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 614
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 616
    new-instance v0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->getErrorCode()I

    move-result v1

    invoke-direct {v0, v1, p2}, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->giveUp(Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;)V

    goto/16 :goto_2e
.end method

.method public onConnected(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "connectionHint"    # Landroid/os/Bundle;

    .prologue
    .line 832
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mTurnBasedMatch:Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    .line 834
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onConnected: connected! client="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 837
    iget v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    or-int/2addr v2, v3

    iput v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 838
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connected clients updated to: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 842
    iget v2, p0, Lcom/kestrel/BBVP/GameHelper;->mClientCurrentlyConnecting:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_7e

    .line 843
    if-eqz p1, :cond_7e

    .line 844
    const-string v2, "onConnected: connection hint provided. Checking for invite."

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 846
    const-string v2, "invitation"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/multiplayer/Invitation;

    .line 847
    .local v0, "inv":Lcom/google/android/gms/games/multiplayer/Invitation;
    if-eqz v0, :cond_6d

    invoke-interface {v0}, Lcom/google/android/gms/games/multiplayer/Invitation;->getInvitationId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6d

    .line 849
    const-string v2, "onConnected: connection hint has a room invite!"

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 850
    invoke-interface {v0}, Lcom/google/android/gms/games/multiplayer/Invitation;->getInvitationId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mInvitationId:Ljava/lang/String;

    .line 851
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invitation ID: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/kestrel/BBVP/GameHelper;->mInvitationId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 854
    :cond_6d
    const-string v2, "onConnected: connection hint provided. Checking for TBMP game."

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 857
    const-string v2, "turn_based_match"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    .line 859
    .local v1, "match":Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;
    if-eqz v1, :cond_7e

    .line 860
    iput-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mTurnBasedMatch:Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    .line 866
    .end local v0    # "inv":Lcom/google/android/gms/games/multiplayer/Invitation;
    .end local v1    # "match":Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;
    :cond_7e
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->connectNextClient()V

    .line 867
    return-void
.end method

.method public onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 4
    .param p1, "result"    # Lcom/google/android/gms/common/ConnectionResult;

    .prologue
    .line 885
    const-string v0, "onConnectionFailed"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 887
    iput-object p1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    .line 888
    const-string v0, "Connection failure:"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 889
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   - code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->getErrorCode()I

    move-result v1

    invoke-static {v1}, Lcom/kestrel/BBVP/GameHelper;->errorCodeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   - resolvable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 891
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   - details: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 893
    iget-boolean v0, p0, Lcom/kestrel/BBVP/GameHelper;->mUserInitiatedSignIn:Z

    if-nez v0, :cond_6c

    .line 900
    const-string v0, "onConnectionFailed: since user didn\'t initiate sign-in, failing now."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 901
    iput-object p1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    .line 902
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    .line 903
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    .line 913
    :goto_6b
    return-void

    .line 907
    :cond_6c
    const-string v0, "onConnectionFailed: since user initiated sign-in, resolving problem."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 912
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->resolveConnectionResult()V

    goto :goto_6b
.end method

.method public onDisconnected()V
    .registers 3

    .prologue
    .line 975
    const-string v0, "onDisconnected."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 976
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    .line 978
    const-string v0, "onDisconnected is expected, so no action taken."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 992
    :goto_f
    return-void

    .line 983
    :cond_10
    const-string v0, "Unexpectedly disconnected. Severing remaining connections."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 986
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->killConnections()V

    .line 987
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 990
    const-string v0, "Making extraordinary call to onSignInFailed callback"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 991
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    goto :goto_f
.end method

.method public onStart(Landroid/app/Activity;)V
    .registers 6
    .param p1, "act"    # Landroid/app/Activity;

    .prologue
    .line 363
    iput-object p1, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    .line 365
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStart, state = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 366
    const-string v1, "onStart"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->assertConfigured(Ljava/lang/String;)V

    .line 368
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    packed-switch v1, :pswitch_data_62

    .line 387
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStart: BUG: unexpected state "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 388
    .local v0, "msg":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->logError(Ljava/lang/String;)V

    .line 389
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 371
    .end local v0    # "msg":Ljava/lang/String;
    :pswitch_42
    iget-boolean v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAutoSignIn:Z

    if-eqz v1, :cond_4f

    .line 372
    const-string v1, "onStart: Now connecting clients."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 373
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->startConnections()V

    .line 391
    :goto_4e
    return-void

    .line 375
    :cond_4f
    const-string v1, "onStart: Not connecting (user specifically signed out)."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    goto :goto_4e

    .line 380
    :pswitch_55
    const-string v1, "onStart: connection process in progress, no action taken."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    goto :goto_4e

    .line 384
    :pswitch_5b
    const-string v1, "onStart: already connected (unusual, but ok)."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    goto :goto_4e

    .line 368
    nop

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_42
        :pswitch_55
        :pswitch_5b
    .end packed-switch
.end method

.method public onStop()V
    .registers 5

    .prologue
    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStop, state = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 396
    const-string v1, "onStop"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->assertConfigured(Ljava/lang/String;)V

    .line 397
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    packed-switch v1, :pswitch_data_52

    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStop: BUG: unexpected state "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 409
    .local v0, "msg":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->logError(Ljava/lang/String;)V

    .line 410
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 401
    .end local v0    # "msg":Ljava/lang/String;
    :pswitch_40
    const-string v1, "onStop: Killing connections"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 402
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->killConnections()V

    .line 414
    :goto_48
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    .line 415
    return-void

    .line 405
    :pswitch_4c
    const-string v1, "onStop: not connected, so no action taken."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    goto :goto_48

    .line 397
    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_4c
        :pswitch_40
        :pswitch_40
    .end packed-switch
.end method

.method printMisconfiguredDebugInfo()V
    .registers 4

    .prologue
    .line 1121
    const-string v1, "****"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1122
    const-string v1, "****"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1123
    const-string v1, "**** APP NOT CORRECTLY CONFIGURED TO USE GOOGLE PLAY GAME SERVICES"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1124
    const-string v1, "**** This is usually caused by one of these reasons:"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1125
    const-string v1, "**** (1) Your package name and certificate fingerprint do not match"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1126
    const-string v1, "****     the client ID you registered in Developer Console."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1127
    const-string v1, "**** (2) Your App ID was incorrectly entered."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1128
    const-string v1, "**** (3) Your game settings have not been published and you are "

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1129
    const-string v1, "****     trying to log in with an account that is not listed as"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1130
    const-string v1, "****     a test account."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1131
    const-string v1, "****"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1132
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1133
    .local v0, "ctx":Landroid/content/Context;
    if-nez v0, :cond_43

    .line 1134
    const-string v1, "*** (no Context, so can\'t print more debug info)"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1150
    :goto_42
    return-void

    .line 1138
    :cond_43
    const-string v1, "**** To help you debug, here is the information about this app"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1139
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "**** Package name         : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1140
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "**** Cert SHA1 fingerprint: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getSHA1CertFingerprint()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1141
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "**** App ID from          : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getAppIdFromResource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1142
    const-string v1, "****"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1143
    const-string v1, "**** Check that the above information matches your setup in "

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1144
    const-string v1, "**** Developer Console. Also, check that you\'re logging in with the"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1145
    const-string v1, "**** right account (it should be listed in the Testers section if"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1146
    const-string v1, "**** your project is not yet published)."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1147
    const-string v1, "****"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1148
    const-string v1, "**** For more information, refer to the troubleshooting guide:"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1149
    const-string v1, "****   http://developers.google.com/games/services/android/troubleshooting"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    goto :goto_42
.end method

.method public reconnectClients(I)V
    .registers 10
    .param p1, "whatClients"    # I

    .prologue
    const/4 v7, 0x1

    .line 792
    const/16 v1, 0x3e9

    const-string v2, "reconnectClients"

    const-string v3, "reconnectClients should only be called when connected. Proceeding anyway."

    new-array v4, v7, [I

    const/4 v5, 0x0

    .line 793
    const/4 v6, 0x3

    aput v6, v4, v5

    .line 792
    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    .line 794
    const/4 v0, 0x0

    .line 796
    .local v0, "actuallyReconnecting":Z
    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    if-eqz v1, :cond_32

    .line 797
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v1}, Lcom/google/android/gms/games/GamesClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 798
    const-string v1, "Reconnecting GamesClient."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 799
    const/4 v0, 0x1

    .line 800
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    and-int/lit8 v1, v1, -0x2

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 801
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v1}, Lcom/google/android/gms/games/GamesClient;->reconnect()V

    .line 803
    :cond_32
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    if-eqz v1, :cond_53

    .line 804
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-virtual {v1}, Lcom/google/android/gms/appstate/AppStateClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_53

    .line 805
    const-string v1, "Reconnecting AppStateClient."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 806
    const/4 v0, 0x1

    .line 807
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    and-int/lit8 v1, v1, -0x5

    iput v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectedClients:I

    .line 808
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    invoke-virtual {v1}, Lcom/google/android/gms/appstate/AppStateClient;->reconnect()V

    .line 810
    :cond_53
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_68

    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    if-eqz v1, :cond_68

    .line 811
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v1}, Lcom/google/android/gms/plus/PlusClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_68

    .line 813
    const-string v1, "GameHelper is ignoring your request to reconnect PlusClient because this is unnecessary."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->logWarn(Ljava/lang/String;)V

    .line 817
    :cond_68
    if-eqz v0, :cond_6f

    .line 818
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    .line 825
    :goto_6e
    return-void

    .line 822
    :cond_6f
    const-string v1, "No reconnections needed, so behaving as if sign in just succeeded"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 823
    invoke-virtual {p0, v7}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    goto :goto_6e
.end method

.method resolveConnectionResult()V
    .registers 8

    .prologue
    const/4 v4, 0x1

    .line 922
    .line 923
    const/16 v1, 0x3ea

    .line 924
    const-string v2, "resolveConnectionResult"

    .line 925
    const-string v3, "resolveConnectionResult should only be called when connecting. Proceeding anyway."

    new-array v4, v4, [I

    const/4 v5, 0x0

    .line 926
    const/4 v6, 0x2

    aput v6, v4, v5

    .line 922
    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    .line 928
    iget-boolean v1, p0, Lcom/kestrel/BBVP/GameHelper;->mExpectingResolution:Z

    if-eqz v1, :cond_1a

    .line 929
    const-string v1, "We\'re already expecting the result of a previous resolution."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 953
    :goto_19
    return-void

    .line 933
    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resolveConnectionResult: trying to resolve result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 934
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result v1

    if-eqz v1, :cond_52

    .line 936
    const-string v1, "Result has resolution. Starting it."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 940
    const/4 v1, 0x1

    :try_start_3c
    iput-boolean v1, p0, Lcom/kestrel/BBVP/GameHelper;->mExpectingResolution:Z

    .line 941
    iget-object v1, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    iget-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    const/16 v3, 0x2329

    invoke-virtual {v1, v2, v3}, Lcom/google/android/gms/common/ConnectionResult;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_47
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_3c .. :try_end_47} :catch_48

    goto :goto_19

    .line 942
    :catch_48
    move-exception v0

    .line 944
    .local v0, "e":Landroid/content/IntentSender$SendIntentException;
    const-string v1, "SendIntentException, so connecting again."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 945
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->connectCurrentClient()V

    goto :goto_19

    .line 950
    .end local v0    # "e":Landroid/content/IntentSender$SendIntentException;
    :cond_52
    const-string v1, "resolveConnectionResult: result has no resolution. Giving up."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 951
    new-instance v1, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    iget-object v2, p0, Lcom/kestrel/BBVP/GameHelper;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v2}, Lcom/google/android/gms/common/ConnectionResult;->getErrorCode()I

    move-result v2

    invoke-direct {v1, v2}, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;-><init>(I)V

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/GameHelper;->giveUp(Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;)V

    goto :goto_19
.end method

.method setState(I)V
    .registers 6
    .param p1, "newState"    # I

    .prologue
    .line 301
    sget-object v2, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    aget-object v1, v2, v3

    .line 302
    .local v1, "oldStateName":Ljava/lang/String;
    sget-object v2, Lcom/kestrel/BBVP/GameHelper;->STATE_NAMES:[Ljava/lang/String;

    aget-object v0, v2, p1

    .line 303
    .local v0, "newStateName":Ljava/lang/String;
    iput p1, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "State change "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 305
    return-void
.end method

.method public setup(Lcom/kestrel/BBVP/GameHelper$GameHelperListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

    .prologue
    .line 217
    const/4 v0, 0x1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v1}, Lcom/kestrel/BBVP/GameHelper;->setup(Lcom/kestrel/BBVP/GameHelper$GameHelperListener;I[Ljava/lang/String;)V

    .line 218
    return-void
.end method

.method public varargs setup(Lcom/kestrel/BBVP/GameHelper$GameHelperListener;I[Ljava/lang/String;)V
    .registers 13
    .param p1, "listener"    # Lcom/kestrel/BBVP/GameHelper$GameHelperListener;
    .param p2, "clientsToUse"    # I
    .param p3, "additionalScopes"    # [Ljava/lang/String;

    .prologue
    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 236
    iget v4, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    if-eqz v4, :cond_11

    .line 237
    const-string v0, "GameHelper: you called GameHelper.setup() twice. You can only call it once."

    .line 239
    .local v0, "error":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->logError(Ljava/lang/String;)V

    .line 240
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 242
    .end local v0    # "error":Ljava/lang/String;
    :cond_11
    iput-object p1, p0, Lcom/kestrel/BBVP/GameHelper;->mListener:Lcom/kestrel/BBVP/GameHelper$GameHelperListener;

    .line 243
    iput p2, p0, Lcom/kestrel/BBVP/GameHelper;->mRequestedClients:I

    .line 245
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Setup: requested clients: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/kestrel/BBVP/GameHelper;->mRequestedClients:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 247
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 248
    .local v2, "scopesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    and-int/lit8 v4, p2, 0x1

    if-eqz v4, :cond_37

    .line 249
    const-string v4, "https://www.googleapis.com/auth/games"

    invoke-virtual {v2, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 251
    :cond_37
    and-int/lit8 v4, p2, 0x2

    if-eqz v4, :cond_40

    .line 252
    const-string v4, "https://www.googleapis.com/auth/plus.login"

    invoke-virtual {v2, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 254
    :cond_40
    and-int/lit8 v4, p2, 0x4

    if-eqz v4, :cond_49

    .line 255
    const-string v4, "https://www.googleapis.com/auth/appstate"

    invoke-virtual {v2, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 258
    :cond_49
    if-eqz p3, :cond_4f

    .line 259
    array-length v5, p3

    move v4, v3

    :goto_4d
    if-lt v4, v5, :cond_ce

    .line 264
    :cond_4f
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    .line 265
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    .line 267
    const-string v4, "setup: scopes:"

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 268
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    array-length v5, v4

    :goto_64
    if-lt v3, v5, :cond_d7

    .line 272
    and-int/lit8 v3, p2, 0x1

    if-eqz v3, :cond_8e

    .line 273
    const-string v3, "setup: creating GamesClient"

    invoke-virtual {p0, v3}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 276
    new-instance v3, Lcom/google/android/gms/games/GamesClient$Builder;

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, p0, p0}, Lcom/google/android/gms/games/GamesClient$Builder;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    .line 277
    const/16 v4, 0x31

    invoke-virtual {v3, v4}, Lcom/google/android/gms/games/GamesClient$Builder;->setGravityForPopups(I)Lcom/google/android/gms/games/GamesClient$Builder;

    move-result-object v3

    .line 278
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/google/android/gms/games/GamesClient$Builder;->setScopes([Ljava/lang/String;)Lcom/google/android/gms/games/GamesClient$Builder;

    move-result-object v3

    .line 279
    invoke-virtual {v3, v8}, Lcom/google/android/gms/games/GamesClient$Builder;->setShowConnectingPopup(Z)Lcom/google/android/gms/games/GamesClient$Builder;

    move-result-object v3

    .line 280
    invoke-virtual {v3}, Lcom/google/android/gms/games/GamesClient$Builder;->create()Lcom/google/android/gms/games/GamesClient;

    move-result-object v3

    .line 276
    iput-object v3, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    .line 284
    :cond_8e
    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_ac

    .line 285
    const-string v3, "setup: creating GamesPlusClient"

    invoke-virtual {p0, v3}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 286
    new-instance v3, Lcom/google/android/gms/plus/PlusClient$Builder;

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, p0, p0}, Lcom/google/android/gms/plus/PlusClient$Builder;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    .line 287
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/google/android/gms/plus/PlusClient$Builder;->setScopes([Ljava/lang/String;)Lcom/google/android/gms/plus/PlusClient$Builder;

    move-result-object v3

    .line 288
    invoke-virtual {v3}, Lcom/google/android/gms/plus/PlusClient$Builder;->build()Lcom/google/android/gms/plus/PlusClient;

    move-result-object v3

    .line 286
    iput-object v3, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    .line 291
    :cond_ac
    and-int/lit8 v3, p2, 0x4

    if-eqz v3, :cond_ca

    .line 292
    const-string v3, "setup: creating AppStateClient"

    invoke-virtual {p0, v3}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 293
    new-instance v3, Lcom/google/android/gms/appstate/AppStateClient$Builder;

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, p0, p0}, Lcom/google/android/gms/appstate/AppStateClient$Builder;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    .line 294
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mScopes:[Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/google/android/gms/appstate/AppStateClient$Builder;->setScopes([Ljava/lang/String;)Lcom/google/android/gms/appstate/AppStateClient$Builder;

    move-result-object v3

    .line 295
    invoke-virtual {v3}, Lcom/google/android/gms/appstate/AppStateClient$Builder;->create()Lcom/google/android/gms/appstate/AppStateClient;

    move-result-object v3

    .line 293
    iput-object v3, p0, Lcom/kestrel/BBVP/GameHelper;->mAppStateClient:Lcom/google/android/gms/appstate/AppStateClient;

    .line 297
    :cond_ca
    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    .line 298
    return-void

    .line 259
    :cond_ce
    aget-object v1, p3, v4

    .line 260
    .local v1, "scope":Ljava/lang/String;
    invoke-virtual {v2, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 259
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4d

    .line 268
    .end local v1    # "scope":Ljava/lang/String;
    :cond_d7
    aget-object v1, v4, v3

    .line 269
    .restart local v1    # "scope":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "  - "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 268
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_64
.end method

.method public showAlert(Ljava/lang/String;)V
    .registers 5
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 425
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 426
    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 427
    return-void
.end method

.method public showAlert(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 419
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 420
    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 421
    return-void
.end method

.method showFailureDialog()V
    .registers 8

    .prologue
    .line 996
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 997
    .local v1, "ctx":Landroid/content/Context;
    if-nez v1, :cond_c

    .line 998
    const-string v4, "*** No context. Can\'t show failure dialog."

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1035
    :goto_b
    return-void

    .line 1001
    :cond_c
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Making error dialog for failure: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1002
    const/4 v3, 0x0

    .line 1003
    .local v3, "errorDialog":Landroid/app/Dialog;
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    invoke-virtual {v4}, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->getServiceErrorCode()I

    move-result v2

    .line 1004
    .local v2, "errorCode":I
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    invoke-virtual {v4}, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->getActivityResultCode()I

    move-result v0

    .line 1006
    .local v0, "actResp":I
    packed-switch v0, :pswitch_data_96

    .line 1023
    iget-object v4, p0, Lcom/kestrel/BBVP/GameHelper;->mActivity:Landroid/app/Activity;

    .line 1024
    const/16 v5, 0x232a

    const/4 v6, 0x0

    .line 1023
    invoke-static {v2, v4, v5, v6}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->getErrorDialog(ILandroid/app/Activity;ILandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object v3

    .line 1025
    if-nez v3, :cond_66

    .line 1027
    const-string v4, "No standard error dialog available. Making fallback dialog."

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1028
    new-instance v4, Ljava/lang/StringBuilder;

    const v5, 0x7f07001d

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1029
    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v2}, Lcom/kestrel/BBVP/GameHelper;->errorCodeToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1028
    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->makeSimpleDialog(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v3

    .line 1033
    :cond_66
    :goto_66
    const-string v4, "Showing error dialog."

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 1034
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    goto :goto_b

    .line 1009
    :pswitch_6f
    const v4, 0x7f07001b

    .line 1008
    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->makeSimpleDialog(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v3

    .line 1010
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->printMisconfiguredDebugInfo()V

    goto :goto_66

    .line 1014
    :pswitch_7e
    const v4, 0x7f07001a

    .line 1013
    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->makeSimpleDialog(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v3

    .line 1015
    goto :goto_66

    .line 1018
    :pswitch_8a
    const v4, 0x7f07001c

    .line 1017
    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->makeSimpleDialog(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v3

    .line 1019
    goto :goto_66

    .line 1006
    :pswitch_data_96
    .packed-switch 0x2712
        :pswitch_7e
        :pswitch_8a
        :pswitch_6f
    .end packed-switch
.end method

.method public signOut()V
    .registers 3

    .prologue
    .line 499
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    .line 501
    const-string v0, "signOut: state was already DISCONNECTED, ignoring."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 521
    :goto_a
    return-void

    .line 507
    :cond_b
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v0}, Lcom/google/android/gms/plus/PlusClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 508
    const-string v0, "Clearing default account on PlusClient."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 509
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mPlusClient:Lcom/google/android/gms/plus/PlusClient;

    invoke-virtual {v0}, Lcom/google/android/gms/plus/PlusClient;->clearDefaultAccount()V

    .line 513
    :cond_21
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v0}, Lcom/google/android/gms/games/GamesClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 514
    const-string v0, "Signing out from GamesClient."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mGamesClient:Lcom/google/android/gms/games/GamesClient;

    invoke-virtual {v0}, Lcom/google/android/gms/games/GamesClient;->signOut()V

    .line 519
    :cond_37
    const-string v0, "Proceeding with disconnection."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 520
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->killConnections()V

    goto :goto_a
.end method

.method startConnections()V
    .registers 7

    .prologue
    const/4 v5, 0x1

    .line 703
    const/16 v0, 0x3ea

    const-string v1, "startConnections"

    const-string v2, "startConnections should only get called when disconnected."

    new-array v3, v5, [I

    const/4 v4, 0x0

    .line 704
    aput v5, v3, v4

    .line 703
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    move-result v0

    .line 704
    if-nez v0, :cond_13

    .line 711
    :goto_12
    return-void

    .line 707
    :cond_13
    const-string v0, "Starting connections."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 708
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    .line 709
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mInvitationId:Ljava/lang/String;

    .line 710
    invoke-virtual {p0}, Lcom/kestrel/BBVP/GameHelper;->connectNextClient()V

    goto :goto_12
.end method

.method succeedSignIn()V
    .registers 6

    .prologue
    const/4 v4, 0x1

    .line 870
    const/16 v0, 0x3ea

    const-string v1, "succeedSignIn"

    const-string v2, "succeedSignIn should only get called in the connecting or connected state. Proceeding anyway."

    const/4 v3, 0x2

    new-array v3, v3, [I

    fill-array-data v3, :array_26

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kestrel/BBVP/GameHelper;->checkState(ILjava/lang/String;Ljava/lang/String;[I)Z

    .line 873
    const-string v0, "All requested clients connected. Sign-in succeeded!"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->debugLog(Ljava/lang/String;)V

    .line 874
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/GameHelper;->setState(I)V

    .line 875
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kestrel/BBVP/GameHelper;->mSignInFailureReason:Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;

    .line 876
    iput-boolean v4, p0, Lcom/kestrel/BBVP/GameHelper;->mAutoSignIn:Z

    .line 877
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kestrel/BBVP/GameHelper;->mUserInitiatedSignIn:Z

    .line 878
    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/GameHelper;->notifyListener(Z)V

    .line 879
    return-void

    .line 870
    nop

    :array_26
    .array-data 4
        0x2
        0x3
    .end array-data
.end method

###### Class com.kestrel.BBVP.GameHelper.GameHelperListener (com.kestrel.BBVP.GameHelper$GameHelperListener)
.class public interface abstract Lcom/kestrel/BBVP/GameHelper$GameHelperListener;
.super Ljava/lang/Object;
.source "GameHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/GameHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "GameHelperListener"
.end annotation


# virtual methods
.method public abstract onSignInFailed()V
.end method

.method public abstract onSignInSucceeded()V
.end method

###### Class com.kestrel.BBVP.GameHelper.SignInFailureReason (com.kestrel.BBVP.GameHelper$SignInFailureReason)
.class public Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;
.super Ljava/lang/Object;
.source "GameHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/GameHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SignInFailureReason"
.end annotation


# static fields
.field public static final NO_ACTIVITY_RESULT_CODE:I = -0x64


# instance fields
.field mActivityResultCode:I

.field mServiceErrorCode:I


# direct methods
.method public constructor <init>(I)V
    .registers 3
    .param p1, "serviceErrorCode"    # I

    .prologue
    .line 1107
    const/16 v0, -0x64

    invoke-direct {p0, p1, v0}, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;-><init>(II)V

    .line 1108
    return-void
.end method

.method public constructor <init>(II)V
    .registers 4
    .param p1, "serviceErrorCode"    # I
    .param p2, "activityResultCode"    # I

    .prologue
    .line 1101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1090
    const/4 v0, 0x0

    iput v0, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mServiceErrorCode:I

    .line 1091
    const/16 v0, -0x64

    iput v0, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mActivityResultCode:I

    .line 1102
    iput p1, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mServiceErrorCode:I

    .line 1103
    iput p2, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mActivityResultCode:I

    .line 1104
    return-void
.end method


# virtual methods
.method public getActivityResultCode()I
    .registers 2

    .prologue
    .line 1098
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mActivityResultCode:I

    return v0
.end method

.method public getServiceErrorCode()I
    .registers 2

    .prologue
    .line 1094
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mServiceErrorCode:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .prologue
    .line 1112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SignInFailureReason(serviceErrorCode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1113
    iget v1, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mServiceErrorCode:I

    invoke-static {v1}, Lcom/kestrel/BBVP/GameHelper;->errorCodeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1114
    iget v0, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mActivityResultCode:I

    const/16 v2, -0x64

    if-ne v0, v2, :cond_22

    const-string v0, ")"

    :goto_19
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1112
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1115
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, ",activityResultCode:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1116
    iget v2, p0, Lcom/kestrel/BBVP/GameHelper$SignInFailureReason;->mActivityResultCode:I

    invoke-static {v2}, Lcom/kestrel/BBVP/GameHelper;->activityResponseCodeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1115
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_19
.end method
