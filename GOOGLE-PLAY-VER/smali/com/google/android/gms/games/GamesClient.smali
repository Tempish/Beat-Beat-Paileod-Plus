###### Class com.google.android.gms.games.GamesClient (com.google.android.gms.games.GamesClient)
.class public final Lcom/google/android/gms/games/GamesClient;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/GooglePlayServicesClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/games/GamesClient$Builder;
    }
.end annotation


# static fields
.field public static final EXTRA_EXCLUSIVE_BIT_MASK:Ljava/lang/String; = "exclusive_bit_mask"

.field public static final EXTRA_INVITATION:Ljava/lang/String; = "invitation"

.field public static final EXTRA_MAX_AUTOMATCH_PLAYERS:Ljava/lang/String; = "max_automatch_players"

.field public static final EXTRA_MIN_AUTOMATCH_PLAYERS:Ljava/lang/String; = "min_automatch_players"

.field public static final EXTRA_PLAYERS:Ljava/lang/String; = "players"

.field public static final EXTRA_PLAYER_SEARCH_RESULTS:Ljava/lang/String; = "player_search_results"

.field public static final EXTRA_ROOM:Ljava/lang/String; = "room"

.field public static final EXTRA_TURN_BASED_MATCH:Ljava/lang/String; = "turn_based_match"

.field public static final MAX_RELIABLE_MESSAGE_LEN:I = 0x578

.field public static final MAX_UNRELIABLE_MESSAGE_LEN:I = 0x490

.field public static final NOTIFICATION_TYPES_ALL:I = -0x1

.field public static final NOTIFICATION_TYPES_MULTIPLAYER:I = 0x3

.field public static final NOTIFICATION_TYPE_INVITATION:I = 0x1

.field public static final NOTIFICATION_TYPE_MATCH_UPDATE:I = 0x2

.field public static final STATUS_ACHIEVEMENT_NOT_INCREMENTAL:I = 0xbba

.field public static final STATUS_ACHIEVEMENT_UNKNOWN:I = 0xbb9

.field public static final STATUS_ACHIEVEMENT_UNLOCKED:I = 0xbbb

.field public static final STATUS_ACHIEVEMENT_UNLOCK_FAILURE:I = 0xbb8

.field public static final STATUS_APP_MISCONFIGURED:I = 0x8

.field public static final STATUS_CLIENT_RECONNECT_REQUIRED:I = 0x2

.field public static final STATUS_GAME_NOT_FOUND:I = 0x9

.field public static final STATUS_INTERNAL_ERROR:I = 0x1

.field public static final STATUS_INVALID_REAL_TIME_ROOM_ID:I = 0x1b5a

.field public static final STATUS_LICENSE_CHECK_FAILED:I = 0x7

.field public static final STATUS_MATCH_ERROR_ALREADY_REMATCHED:I = 0x1969

.field public static final STATUS_MATCH_ERROR_INACTIVE_MATCH:I = 0x1965

.field public static final STATUS_MATCH_ERROR_INVALID_MATCH_RESULTS:I = 0x1968

.field public static final STATUS_MATCH_ERROR_INVALID_MATCH_STATE:I = 0x1966

.field public static final STATUS_MATCH_ERROR_INVALID_PARTICIPANT_STATE:I = 0x1964

.field public static final STATUS_MATCH_ERROR_LOCALLY_MODIFIED:I = 0x196b

.field public static final STATUS_MATCH_ERROR_OUT_OF_DATE_VERSION:I = 0x1967

.field public static final STATUS_MATCH_NOT_FOUND:I = 0x196a

.field public static final STATUS_MULTIPLAYER_DISABLED:I = 0x1773

.field public static final STATUS_MULTIPLAYER_ERROR_CREATION_NOT_ALLOWED:I = 0x1770

.field public static final STATUS_MULTIPLAYER_ERROR_INVALID_MULTIPLAYER_TYPE:I = 0x1772

.field public static final STATUS_MULTIPLAYER_ERROR_INVALID_OPERATION:I = 0x1774

.field public static final STATUS_MULTIPLAYER_ERROR_NOT_TRUSTED_TESTER:I = 0x1771

.field public static final STATUS_NETWORK_ERROR_NO_DATA:I = 0x4

.field public static final STATUS_NETWORK_ERROR_OPERATION_DEFERRED:I = 0x5

.field public static final STATUS_NETWORK_ERROR_OPERATION_FAILED:I = 0x6

.field public static final STATUS_NETWORK_ERROR_STALE_DATA:I = 0x3

.field public static final STATUS_OK:I = 0x0

.field public static final STATUS_OPERATION_IN_FLIGHT:I = 0x1b5f

.field public static final STATUS_PARTICIPANT_NOT_CONNECTED:I = 0x1b5b

.field public static final STATUS_REAL_TIME_CONNECTION_FAILED:I = 0x1b58

.field public static final STATUS_REAL_TIME_INACTIVE_ROOM:I = 0x1b5d

.field public static final STATUS_REAL_TIME_MESSAGE_FAILED:I = -0x1

.field public static final STATUS_REAL_TIME_MESSAGE_SEND_FAILED:I = 0x1b59

.field public static final STATUS_REAL_TIME_ROOM_NOT_JOINED:I = 0x1b5c


# instance fields
.field private final qm:Lcom/google/android/gms/internal/ex;


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;ILandroid/view/View;ZI)V
    .registers 23
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "gamePackageName"    # Ljava/lang/String;
    .param p3, "accountName"    # Ljava/lang/String;
    .param p4, "connectedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p5, "connectionFailedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;
    .param p6, "scopes"    # [Ljava/lang/String;
    .param p7, "gravity"    # I
    .param p8, "gamesContentView"    # Landroid/view/View;
    .param p9, "showConnectingPopup"    # Z
    .param p10, "connectingPopupGravity"    # I

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/ex;

    const/4 v9, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/google/android/gms/internal/ex;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;ILandroid/view/View;ZZI)V

    iput-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;ILandroid/view/View;ZILcom/google/android/gms/games/GamesClient$1;)V
    .registers 12
    .param p1, "x0"    # Landroid/content/Context;
    .param p2, "x1"    # Ljava/lang/String;
    .param p3, "x2"    # Ljava/lang/String;
    .param p4, "x3"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p5, "x4"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;
    .param p6, "x5"    # [Ljava/lang/String;
    .param p7, "x6"    # I
    .param p8, "x7"    # Landroid/view/View;
    .param p9, "x8"    # Z
    .param p10, "x9"    # I
    .param p11, "x10"    # Lcom/google/android/gms/games/GamesClient$1;

    .prologue
    invoke-direct/range {p0 .. p10}, Lcom/google/android/gms/games/GamesClient;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;ILandroid/view/View;ZI)V

    return-void
.end method


# virtual methods
.method public acceptTurnBasedInvitation(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;
    .param p2, "invitationId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$18;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$18;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->e(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public cancelTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;
    .param p2, "matchId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$27;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$27;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->g(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public cancelTurnBasedMatch(Ljava/lang/String;)V
    .registers 4
    .param p1, "matchId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$28;

    invoke-direct {v1, p0}, Lcom/google/android/gms/games/GamesClient$28;-><init>(Lcom/google/android/gms/games/GamesClient;)V

    invoke-virtual {v0, v1, p1}, Lcom/google/android/gms/internal/ex;->g(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public clearAllNotifications()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ex;->clearNotifications(I)V

    return-void
.end method

.method public clearNotifications(I)V
    .registers 3
    .param p1, "notificationTypes"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->clearNotifications(I)V

    return-void
.end method

.method public connect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->connect()V

    return-void
.end method

.method public createRoom(Lcom/google/android/gms/games/multiplayer/realtime/RoomConfig;)V
    .registers 3
    .param p1, "config"    # Lcom/google/android/gms/games/multiplayer/realtime/RoomConfig;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->createRoom(Lcom/google/android/gms/games/multiplayer/realtime/RoomConfig;)V

    return-void
.end method

.method public createTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatchConfig;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;
    .param p2, "config"    # Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatchConfig;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$16;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$16;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatchConfig;)V

    return-void
.end method

.method public declineRoomInvitation(Ljava/lang/String;)V
    .registers 4
    .param p1, "invitationId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/internal/ex;->i(Ljava/lang/String;I)V

    return-void
.end method

.method public declineTurnBasedInvitation(Ljava/lang/String;)V
    .registers 4
    .param p1, "invitationId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/internal/ex;->i(Ljava/lang/String;I)V

    return-void
.end method

.method public disconnect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->disconnect()V

    return-void
.end method

.method public dismissRoomInvitation(Ljava/lang/String;)V
    .registers 4
    .param p1, "invitationId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/internal/ex;->h(Ljava/lang/String;I)V

    return-void
.end method

.method public dismissTurnBasedInvitation(Ljava/lang/String;)V
    .registers 4
    .param p1, "invitationId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/internal/ex;->h(Ljava/lang/String;I)V

    return-void
.end method

.method public dismissTurnBasedMatch(Ljava/lang/String;)V
    .registers 3
    .param p1, "matchId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->dismissTurnBasedMatch(Ljava/lang/String;)V

    return-void
.end method

.method public finishTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;
    .param p2, "matchId"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$22;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$22;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V

    invoke-virtual {v0, v1, p2, v2, v2}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;[B[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V

    return-void
.end method

.method public finishTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/util/List;)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;
    .param p2, "matchId"    # Ljava/lang/String;
    .param p3, "matchData"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/List",
            "<",
            "Lcom/google/android/gms/games/multiplayer/ParticipantResult;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p4, "results":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/games/multiplayer/ParticipantResult;>;"
    if-nez p4, :cond_7

    const/4 v0, 0x0

    :goto_3
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/google/android/gms/games/GamesClient;->finishTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[B[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V

    return-void

    :cond_7
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/google/android/gms/games/multiplayer/ParticipantResult;

    invoke-interface {p4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/games/multiplayer/ParticipantResult;

    goto :goto_3
.end method

.method public varargs finishTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[B[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V
    .registers 7
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;
    .param p2, "matchId"    # Ljava/lang/String;
    .param p3, "matchData"    # [B
    .param p4, "results"    # [Lcom/google/android/gms/games/multiplayer/ParticipantResult;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$24;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$24;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;[B[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V

    return-void
.end method

.method public getAchievementsIntent()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getAchievementsIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getAllLeaderboardsIntent()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getAllLeaderboardsIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getAppId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getAppId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentAccountName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getCurrentAccountName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentGame()Lcom/google/android/gms/games/Game;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getCurrentGame()Lcom/google/android/gms/games/Game;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPlayer()Lcom/google/android/gms/games/Player;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getCurrentPlayer()Lcom/google/android/gms/games/Player;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPlayerId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getCurrentPlayerId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInvitationInboxIntent()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getInvitationInboxIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getLeaderboardIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 3
    .param p1, "leaderboardId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->getLeaderboardIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getMatchInboxIntent()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getMatchInboxIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getMaxTurnBasedMatchDataSize()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getMaxTurnBasedMatchDataSize()I

    move-result v0

    return v0
.end method

.method public getPlayerSearchIntent()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getPlayerSearchIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getRealTimeSocketForParticipant(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/games/multiplayer/realtime/RealTimeSocket;
    .registers 4
    .param p1, "roomId"    # Ljava/lang/String;
    .param p2, "participantId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/ex;->getRealTimeSocketForParticipant(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/games/multiplayer/realtime/RealTimeSocket;

    move-result-object v0

    return-object v0
.end method

.method public getRealTimeWaitingRoomIntent(Lcom/google/android/gms/games/multiplayer/realtime/Room;I)Landroid/content/Intent;
    .registers 4
    .param p1, "room"    # Lcom/google/android/gms/games/multiplayer/realtime/Room;
    .param p2, "minParticipantsToStart"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/ex;->getRealTimeWaitingRoomIntent(Lcom/google/android/gms/games/multiplayer/realtime/Room;I)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getSelectPlayersIntent(II)Landroid/content/Intent;
    .registers 5
    .param p1, "minPlayers"    # I
    .param p2, "maxPlayers"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lcom/google/android/gms/internal/ex;->getSelectPlayersIntent(IIZ)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getSelectPlayersIntent(IIZ)Landroid/content/Intent;
    .registers 5
    .param p1, "minPlayers"    # I
    .param p2, "maxPlayers"    # I
    .param p3, "allowAutomatch"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/ex;->getSelectPlayersIntent(IIZ)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getSettingsIntent()Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->getSettingsIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public getTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;
    .param p2, "matchId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$32;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$32;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->h(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public incrementAchievement(Ljava/lang/String;I)V
    .registers 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "numSteps"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, p2}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;I)V

    return-void
.end method

.method public incrementAchievementImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;I)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "numSteps"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$10;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$10;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;I)V

    return-void
.end method

.method public isConnected()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->isConnected()Z

    move-result v0

    return v0
.end method

.method public isConnecting()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->isConnecting()Z

    move-result v0

    return v0
.end method

.method public isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z

    move-result v0

    return v0
.end method

.method public isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z

    move-result v0

    return v0
.end method

.method public joinRoom(Lcom/google/android/gms/games/multiplayer/realtime/RoomConfig;)V
    .registers 3
    .param p1, "config"    # Lcom/google/android/gms/games/multiplayer/realtime/RoomConfig;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->joinRoom(Lcom/google/android/gms/games/multiplayer/realtime/RoomConfig;)V

    return-void
.end method

.method public leaveRoom(Lcom/google/android/gms/games/multiplayer/realtime/RoomUpdateListener;Ljava/lang/String;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/realtime/RoomUpdateListener;
    .param p2, "roomId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/ex;->leaveRoom(Lcom/google/android/gms/games/multiplayer/realtime/RoomUpdateListener;Ljava/lang/String;)V

    return-void
.end method

.method public leaveTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;
    .param p2, "matchId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$25;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$25;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->f(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public leaveTurnBasedMatchDuringTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;
    .param p2, "matchId"    # Ljava/lang/String;
    .param p3, "pendingParticipantId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$26;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$26;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public loadAchievements(Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;Z)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;
    .param p2, "forceReload"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$7;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$7;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Z)V

    return-void
.end method

.method public loadCurrentPlayerLeaderboardScore(Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;Ljava/lang/String;II)V
    .registers 11
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "span"    # I
    .param p4, "leaderboardCollection"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$35;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$35;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;)V

    const/4 v2, 0x0

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public loadGame(Lcom/google/android/gms/games/OnGamesLoadedListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/games/OnGamesLoadedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$13;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$13;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnGamesLoadedListener;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ex;->d(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public loadInvitablePlayers(Lcom/google/android/gms/games/OnPlayersLoadedListener;IZ)V
    .registers 7
    .param p1, "listener"    # Lcom/google/android/gms/games/OnPlayersLoadedListener;
    .param p2, "pageSize"    # I
    .param p3, "forceReload"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$12;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$12;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnPlayersLoadedListener;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p3}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;IZZ)V

    return-void
.end method

.method public loadInvitations(Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$30;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$30;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ex;->e(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public loadLeaderboardMetadata(Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;Ljava/lang/String;Z)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "forceReload"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$34;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$34;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;Z)V

    return-void
.end method

.method public loadLeaderboardMetadata(Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;Z)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;
    .param p2, "forceReload"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$33;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$33;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Z)V

    return-void
.end method

.method public loadMoreInvitablePlayers(Lcom/google/android/gms/games/OnPlayersLoadedListener;I)V
    .registers 7
    .param p1, "listener"    # Lcom/google/android/gms/games/OnPlayersLoadedListener;
    .param p2, "pageSize"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$23;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$23;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnPlayersLoadedListener;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p2, v2, v3}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;IZZ)V

    return-void
.end method

.method public loadMoreScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;II)V
    .registers 7
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;
    .param p2, "buffer"    # Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;
    .param p3, "maxResults"    # I
    .param p4, "pageDirection"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$4;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$4;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;II)V

    return-void
.end method

.method public loadPlayer(Lcom/google/android/gms/games/OnPlayersLoadedListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/OnPlayersLoadedListener;
    .param p2, "playerId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$1;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$1;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnPlayersLoadedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public loadPlayerCenteredScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;III)V
    .registers 13
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "span"    # I
    .param p4, "leaderboardCollection"    # I
    .param p5, "maxResults"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$2;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$2;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V

    const/4 v6, 0x0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;IIIZ)V

    return-void
.end method

.method public loadPlayerCenteredScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;IIIZ)V
    .registers 14
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "span"    # I
    .param p4, "leaderboardCollection"    # I
    .param p5, "maxResults"    # I
    .param p6, "forceReload"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$3;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$3;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;IIIZ)V

    return-void
.end method

.method public loadTopScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;III)V
    .registers 13
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "span"    # I
    .param p4, "leaderboardCollection"    # I
    .param p5, "maxResults"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$36;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$36;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V

    const/4 v6, 0x0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;IIIZ)V

    return-void
.end method

.method public loadTopScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;IIIZ)V
    .registers 14
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "span"    # I
    .param p4, "leaderboardCollection"    # I
    .param p5, "maxResults"    # I
    .param p6, "forceReload"    # Z

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$37;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$37;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;IIIZ)V

    return-void
.end method

.method public varargs loadTurnBasedMatches(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;[I)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;
    .param p2, "matchTurnStatuses"    # [I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$31;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$31;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;[I)V

    return-void
.end method

.method public reconnect()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->disconnect()V

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->connect()V

    return-void
.end method

.method public registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public registerInvitationListener(Lcom/google/android/gms/games/multiplayer/OnInvitationReceivedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/OnInvitationReceivedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->registerInvitationListener(Lcom/google/android/gms/games/multiplayer/OnInvitationReceivedListener;)V

    return-void
.end method

.method public registerMatchUpdateListener(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdateReceivedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdateReceivedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->registerMatchUpdateListener(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdateReceivedListener;)V

    return-void
.end method

.method public rematchTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;
    .param p2, "matchId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$17;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$17;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->d(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public revealAchievement(Ljava/lang/String;)V
    .registers 4
    .param p1, "id"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public revealAchievementImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;
    .param p2, "id"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$8;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$8;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public sendReliableRealTimeMessage(Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;[BLjava/lang/String;Ljava/lang/String;)I
    .registers 7
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;
    .param p2, "messageData"    # [B
    .param p3, "roomId"    # Ljava/lang/String;
    .param p4, "recipientParticipantId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$29;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$29;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;)V

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/games/multiplayer/realtime/a$a;[BLjava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public sendUnreliableRealTimeMessage([BLjava/lang/String;Ljava/lang/String;)I
    .registers 7
    .param p1, "messageData"    # [B
    .param p2, "roomId"    # Ljava/lang/String;
    .param p3, "recipientParticipantId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    invoke-virtual {v0, p1, p2, v1}, Lcom/google/android/gms/internal/ex;->a([BLjava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public sendUnreliableRealTimeMessage([BLjava/lang/String;Ljava/util/List;)I
    .registers 6
    .param p1, "messageData"    # [B
    .param p2, "roomId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .prologue
    .local p3, "recipientParticipantIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p3, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v1, p1, p2, v0}, Lcom/google/android/gms/internal/ex;->a([BLjava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public sendUnreliableRealTimeMessageToAll([BLjava/lang/String;)I
    .registers 4
    .param p1, "messageData"    # [B
    .param p2, "roomId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/ex;->sendUnreliableRealTimeMessageToAll([BLjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public setAchievementSteps(Ljava/lang/String;I)V
    .registers 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "numSteps"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, p2}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;I)V

    return-void
.end method

.method public setAchievementStepsImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;I)V
    .registers 6
    .param p1, "listener"    # Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "numSteps"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$11;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$11;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;I)V

    return-void
.end method

.method public setGravityForPopups(I)V
    .registers 3
    .param p1, "gravity"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->setGravityForPopups(I)V

    return-void
.end method

.method public setViewForPopups(Landroid/view/View;)V
    .registers 3
    .param p1, "gamesContentView"    # Landroid/view/View;

    .prologue
    invoke-static {p1}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->setViewForPopups(Landroid/view/View;)V

    return-void
.end method

.method public signOut()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$14;

    invoke-direct {v1, p0}, Lcom/google/android/gms/games/GamesClient$14;-><init>(Lcom/google/android/gms/games/GamesClient;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public signOut(Lcom/google/android/gms/games/OnSignOutCompleteListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/google/android/gms/games/OnSignOutCompleteListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$15;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$15;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnSignOutCompleteListener;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ex;->b(Lcom/google/android/gms/common/api/a$c;)V

    return-void
.end method

.method public submitScore(Ljava/lang/String;J)V
    .registers 10
    .param p1, "leaderboardId"    # Ljava/lang/String;
    .param p2, "score"    # J

    .prologue
    const/4 v1, 0x0

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, v1

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public submitScore(Ljava/lang/String;JLjava/lang/String;)V
    .registers 11
    .param p1, "leaderboardId"    # Ljava/lang/String;
    .param p2, "score"    # J
    .param p4, "scoreTag"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public submitScoreImmediate(Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;Ljava/lang/String;J)V
    .registers 11
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "score"    # J

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$5;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$5;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;)V

    const/4 v5, 0x0

    move-object v2, p2

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public submitScoreImmediate(Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;Ljava/lang/String;JLjava/lang/String;)V
    .registers 12
    .param p1, "listener"    # Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;
    .param p2, "leaderboardId"    # Ljava/lang/String;
    .param p3, "score"    # J
    .param p5, "scoreTag"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$6;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$6;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;)V

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public takeTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/lang/String;)V
    .registers 11
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;
    .param p2, "matchId"    # Ljava/lang/String;
    .param p3, "matchData"    # [B
    .param p4, "pendingParticipantId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$19;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$19;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V

    const/4 v5, 0x0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;[BLjava/lang/String;[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V

    return-void
.end method

.method public takeTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/lang/String;Ljava/util/List;)V
    .registers 12
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;
    .param p2, "matchId"    # Ljava/lang/String;
    .param p3, "matchData"    # [B
    .param p4, "pendingParticipantId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/google/android/gms/games/multiplayer/ParticipantResult;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p5, "results":Ljava/util/List;, "Ljava/util/List<Lcom/google/android/gms/games/multiplayer/ParticipantResult;>;"
    if-nez p5, :cond_11

    const/4 v5, 0x0

    :goto_3
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$21;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$21;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;[BLjava/lang/String;[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V

    return-void

    :cond_11
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/google/android/gms/games/multiplayer/ParticipantResult;

    invoke-interface {p5, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/games/multiplayer/ParticipantResult;

    move-object v5, v0

    goto :goto_3
.end method

.method public varargs takeTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/lang/String;[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V
    .registers 12
    .param p1, "listener"    # Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;
    .param p2, "matchId"    # Ljava/lang/String;
    .param p3, "matchData"    # [B
    .param p4, "pendingParticipantId"    # Ljava/lang/String;
    .param p5, "results"    # [Lcom/google/android/gms/games/multiplayer/ParticipantResult;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$20;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$20;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ex;->a(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;[BLjava/lang/String;[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V

    return-void
.end method

.method public unlockAchievement(Ljava/lang/String;)V
    .registers 4
    .param p1, "id"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/google/android/gms/internal/ex;->c(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public unlockAchievementImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;)V
    .registers 5
    .param p1, "listener"    # Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;
    .param p2, "id"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    new-instance v1, Lcom/google/android/gms/games/GamesClient$9;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/GamesClient$9;-><init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V

    invoke-virtual {v0, v1, p2}, Lcom/google/android/gms/internal/ex;->c(Lcom/google/android/gms/common/api/a$c;Ljava/lang/String;)V

    return-void
.end method

.method public unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V

    return-void
.end method

.method public unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ex;->unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public unregisterInvitationListener()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->unregisterInvitationListener()V

    return-void
.end method

.method public unregisterMatchUpdateListener()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient;->qm:Lcom/google/android/gms/internal/ex;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ex;->unregisterMatchUpdateListener()V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass1 (com.google.android.gms.games.GamesClient$1)
.class Lcom/google/android/gms/games/GamesClient$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadPlayer(Lcom/google/android/gms/games/OnPlayersLoadedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/f$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnPlayersLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$1;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$1;->qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/f$a;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient$1;->qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/f$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    invoke-interface {p1}, Lcom/google/android/gms/games/f$a;->cJ()Lcom/google/android/gms/games/PlayerBuffer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/games/OnPlayersLoadedListener;->onPlayersLoaded(ILcom/google/android/gms/games/PlayerBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/f$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$1;->a(Lcom/google/android/gms/games/f$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass10 (com.google.android.gms.games.GamesClient$10)
.class Lcom/google/android/gms/games/GamesClient$10;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->incrementAchievementImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/achievement/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$10;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$10;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/achievement/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$10;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getAchievementId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;->onAchievementUpdated(ILjava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/achievement/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$10;->a(Lcom/google/android/gms/games/achievement/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass11 (com.google.android.gms.games.GamesClient$11)
.class Lcom/google/android/gms/games/GamesClient$11;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->setAchievementStepsImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/achievement/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$11;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$11;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/achievement/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$11;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getAchievementId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;->onAchievementUpdated(ILjava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/achievement/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$11;->a(Lcom/google/android/gms/games/achievement/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass12 (com.google.android.gms.games.GamesClient$12)
.class Lcom/google/android/gms/games/GamesClient$12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadInvitablePlayers(Lcom/google/android/gms/games/OnPlayersLoadedListener;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/f$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnPlayersLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$12;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$12;->qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/f$a;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient$12;->qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/f$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    invoke-interface {p1}, Lcom/google/android/gms/games/f$a;->cJ()Lcom/google/android/gms/games/PlayerBuffer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/games/OnPlayersLoadedListener;->onPlayersLoaded(ILcom/google/android/gms/games/PlayerBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/f$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$12;->a(Lcom/google/android/gms/games/f$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass13 (com.google.android.gms.games.GamesClient$13)
.class Lcom/google/android/gms/games/GamesClient$13;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadGame(Lcom/google/android/gms/games/OnGamesLoadedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/c$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qt:Lcom/google/android/gms/games/OnGamesLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnGamesLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$13;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$13;->qt:Lcom/google/android/gms/games/OnGamesLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/c$a;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient$13;->qt:Lcom/google/android/gms/games/OnGamesLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/c$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    invoke-interface {p1}, Lcom/google/android/gms/games/c$a;->cI()Lcom/google/android/gms/games/GameBuffer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/games/OnGamesLoadedListener;->onGamesLoaded(ILcom/google/android/gms/games/GameBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/c$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$13;->a(Lcom/google/android/gms/games/c$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass14 (com.google.android.gms.games.GamesClient$14)
.class Lcom/google/android/gms/games/GamesClient$14;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->signOut()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/common/api/Status;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$14;->qo:Lcom/google/android/gms/games/GamesClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/api/Status;)V
    .registers 2

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$14;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass15 (com.google.android.gms.games.GamesClient$15)
.class Lcom/google/android/gms/games/GamesClient$15;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->signOut(Lcom/google/android/gms/games/OnSignOutCompleteListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/common/api/Status;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qu:Lcom/google/android/gms/games/OnSignOutCompleteListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnSignOutCompleteListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$15;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$15;->qu:Lcom/google/android/gms/games/OnSignOutCompleteListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/api/Status;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient$15;->qu:Lcom/google/android/gms/games/OnSignOutCompleteListener;

    invoke-interface {v0}, Lcom/google/android/gms/games/OnSignOutCompleteListener;->onSignOutComplete()V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$15;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass16 (com.google.android.gms.games.GamesClient$16)
.class Lcom/google/android/gms/games/GamesClient$16;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->createTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatchConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$16;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$16;->qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$16;->qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;->onTurnBasedMatchInitiated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$16;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass17 (com.google.android.gms.games.GamesClient$17)
.class Lcom/google/android/gms/games/GamesClient$17;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->rematchTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$17;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$17;->qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$17;->qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;->onTurnBasedMatchInitiated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$17;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass18 (com.google.android.gms.games.GamesClient$18)
.class Lcom/google/android/gms/games/GamesClient$18;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->acceptTurnBasedInvitation(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$18;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$18;->qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$18;->qv:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchInitiatedListener;->onTurnBasedMatchInitiated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$18;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass19 (com.google.android.gms.games.GamesClient$19)
.class Lcom/google/android/gms/games/GamesClient$19;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->takeTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$19;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$19;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$19;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;->onTurnBasedMatchUpdated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$19;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass2 (com.google.android.gms.games.GamesClient$2)
.class Lcom/google/android/gms/games/GamesClient$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadPlayerCenteredScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$2;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$2;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$c;)V
    .registers 6

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$2;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cO()Lcom/google/android/gms/games/leaderboard/Leaderboard;

    move-result-object v2

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cP()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object v3

    invoke-interface {v1, v0, v2, v3}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;->onLeaderboardScoresLoaded(ILcom/google/android/gms/games/leaderboard/Leaderboard;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$2;->a(Lcom/google/android/gms/games/leaderboard/h$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass20 (com.google.android.gms.games.GamesClient$20)
.class Lcom/google/android/gms/games/GamesClient$20;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->takeTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/lang/String;[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$20;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$20;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$20;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;->onTurnBasedMatchUpdated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$20;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass21 (com.google.android.gms.games.GamesClient$21)
.class Lcom/google/android/gms/games/GamesClient$21;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->takeTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[BLjava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$21;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$21;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$21;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;->onTurnBasedMatchUpdated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$21;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass22 (com.google.android.gms.games.GamesClient$22)
.class Lcom/google/android/gms/games/GamesClient$22;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->finishTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$22;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$22;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$22;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;->onTurnBasedMatchUpdated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$22;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass23 (com.google.android.gms.games.GamesClient$23)
.class Lcom/google/android/gms/games/GamesClient$23;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadMoreInvitablePlayers(Lcom/google/android/gms/games/OnPlayersLoadedListener;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/f$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/OnPlayersLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$23;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$23;->qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/f$a;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient$23;->qn:Lcom/google/android/gms/games/OnPlayersLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/f$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    invoke-interface {p1}, Lcom/google/android/gms/games/f$a;->cJ()Lcom/google/android/gms/games/PlayerBuffer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/games/OnPlayersLoadedListener;->onPlayersLoaded(ILcom/google/android/gms/games/PlayerBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/f$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$23;->a(Lcom/google/android/gms/games/f$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass24 (com.google.android.gms.games.GamesClient$24)
.class Lcom/google/android/gms/games/GamesClient$24;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->finishTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;Ljava/lang/String;[B[Lcom/google/android/gms/games/multiplayer/ParticipantResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$24;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$24;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$24;->qw:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchUpdatedListener;->onTurnBasedMatchUpdated(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$f;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$24;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$f;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass25 (com.google.android.gms.games.GamesClient$25)
.class Lcom/google/android/gms/games/GamesClient$25;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->leaveTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qx:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$25;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$25;->qx:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$c;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$25;->qx:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$c;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;->onTurnBasedMatchLeft(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$25;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass26 (com.google.android.gms.games.GamesClient$26)
.class Lcom/google/android/gms/games/GamesClient$26;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->leaveTurnBasedMatchDuringTurn(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qx:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$26;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$26;->qx:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$c;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$26;->qx:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$c;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLeftListener;->onTurnBasedMatchLeft(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$26;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass27 (com.google.android.gms.games.GamesClient$27)
.class Lcom/google/android/gms/games/GamesClient$27;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->cancelTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qy:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$27;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$27;->qy:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$a;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$27;->qy:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$a;->getMatchId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchCanceledListener;->onTurnBasedMatchCanceled(ILjava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$27;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass28 (com.google.android.gms.games.GamesClient$28)
.class Lcom/google/android/gms/games/GamesClient$28;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->cancelTurnBasedMatch(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$28;->qo:Lcom/google/android/gms/games/GamesClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$a;)V
    .registers 2

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$28;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass29 (com.google.android.gms.games.GamesClient$29)
.class Lcom/google/android/gms/games/GamesClient$29;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/games/multiplayer/realtime/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->sendReliableRealTimeMessage(Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;[BLjava/lang/String;Ljava/lang/String;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qz:Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$29;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$29;->qz:Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRealTimeMessageSent(IILjava/lang/String;)V
    .registers 5
    .param p1, "statusCode"    # I
    .param p2, "tokenId"    # I
    .param p3, "recipientParticipantId"    # Ljava/lang/String;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/games/GamesClient$29;->qz:Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;

    invoke-interface {v0, p1, p2, p3}, Lcom/google/android/gms/games/multiplayer/realtime/RealTimeReliableMessageSentListener;->onRealTimeMessageSent(IILjava/lang/String;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass3 (com.google.android.gms.games.GamesClient$3)
.class Lcom/google/android/gms/games/GamesClient$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadPlayerCenteredScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;IIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$3;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$3;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$c;)V
    .registers 6

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$3;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cO()Lcom/google/android/gms/games/leaderboard/Leaderboard;

    move-result-object v2

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cP()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object v3

    invoke-interface {v1, v0, v2, v3}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;->onLeaderboardScoresLoaded(ILcom/google/android/gms/games/leaderboard/Leaderboard;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$3;->a(Lcom/google/android/gms/games/leaderboard/h$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass30 (com.google.android.gms.games.GamesClient$30)
.class Lcom/google/android/gms/games/GamesClient$30;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadInvitations(Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/c$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qA:Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$30;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$30;->qA:Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/c$a;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/c$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$30;->qA:Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/c$a;->getInvitations()Lcom/google/android/gms/games/multiplayer/InvitationBuffer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/OnInvitationsLoadedListener;->onInvitationsLoaded(ILcom/google/android/gms/games/multiplayer/InvitationBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/c$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$30;->a(Lcom/google/android/gms/games/multiplayer/c$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass31 (com.google.android.gms.games.GamesClient$31)
.class Lcom/google/android/gms/games/GamesClient$31;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadTurnBasedMatches(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$e;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qB:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$31;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$31;->qB:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$e;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$e;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$31;->qB:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$e;->cU()Lcom/google/android/gms/games/multiplayer/turnbased/LoadMatchesResponse;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchesLoadedListener;->onTurnBasedMatchesLoaded(ILcom/google/android/gms/games/multiplayer/turnbased/LoadMatchesResponse;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$e;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$31;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$e;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass32 (com.google.android.gms.games.GamesClient$32)
.class Lcom/google/android/gms/games/GamesClient$32;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->getTurnBasedMatch(Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/multiplayer/turnbased/b$d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qC:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$32;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$32;->qC:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/multiplayer/turnbased/b$d;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$d;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$32;->qC:Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/multiplayer/turnbased/b$d;->cT()Lcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/multiplayer/turnbased/OnTurnBasedMatchLoadedListener;->onTurnBasedMatchLoaded(ILcom/google/android/gms/games/multiplayer/turnbased/TurnBasedMatch;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/multiplayer/turnbased/b$d;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$32;->a(Lcom/google/android/gms/games/multiplayer/turnbased/b$d;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass33 (com.google.android.gms.games.GamesClient$33)
.class Lcom/google/android/gms/games/GamesClient$33;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadLeaderboardMetadata(Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qD:Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$33;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$33;->qD:Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$a;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$33;->qD:Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$a;->cQ()Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;->onLeaderboardMetadataLoaded(ILcom/google/android/gms/games/leaderboard/LeaderboardBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$33;->a(Lcom/google/android/gms/games/leaderboard/h$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass34 (com.google.android.gms.games.GamesClient$34)
.class Lcom/google/android/gms/games/GamesClient$34;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadLeaderboardMetadata(Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qD:Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$34;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$34;->qD:Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$a;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$34;->qD:Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$a;->cQ()Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardMetadataLoadedListener;->onLeaderboardMetadataLoaded(ILcom/google/android/gms/games/leaderboard/LeaderboardBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$34;->a(Lcom/google/android/gms/games/leaderboard/h$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass35 (com.google.android.gms.games.GamesClient$35)
.class Lcom/google/android/gms/games/GamesClient$35;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadCurrentPlayerLeaderboardScore(Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qE:Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;

.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$35;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$35;->qE:Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$35;->qE:Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$b;->cR()Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/leaderboard/OnPlayerLeaderboardScoreLoadedListener;->onPlayerLeaderboardScoreLoaded(ILcom/google/android/gms/games/leaderboard/LeaderboardScore;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$35;->a(Lcom/google/android/gms/games/leaderboard/h$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass36 (com.google.android.gms.games.GamesClient$36)
.class Lcom/google/android/gms/games/GamesClient$36;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadTopScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$36;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$36;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$c;)V
    .registers 6

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$36;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cO()Lcom/google/android/gms/games/leaderboard/Leaderboard;

    move-result-object v2

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cP()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object v3

    invoke-interface {v1, v0, v2, v3}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;->onLeaderboardScoresLoaded(ILcom/google/android/gms/games/leaderboard/Leaderboard;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$36;->a(Lcom/google/android/gms/games/leaderboard/h$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass37 (com.google.android.gms.games.GamesClient$37)
.class Lcom/google/android/gms/games/GamesClient$37;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadTopScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Ljava/lang/String;IIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$37;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$37;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$c;)V
    .registers 6

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$37;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cO()Lcom/google/android/gms/games/leaderboard/Leaderboard;

    move-result-object v2

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cP()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object v3

    invoke-interface {v1, v0, v2, v3}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;->onLeaderboardScoresLoaded(ILcom/google/android/gms/games/leaderboard/Leaderboard;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$37;->a(Lcom/google/android/gms/games/leaderboard/h$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass4 (com.google.android.gms.games.GamesClient$4)
.class Lcom/google/android/gms/games/GamesClient$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadMoreScores(Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$4;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$4;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$c;)V
    .registers 6

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$4;->qp:Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cO()Lcom/google/android/gms/games/leaderboard/Leaderboard;

    move-result-object v2

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$c;->cP()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object v3

    invoke-interface {v1, v0, v2, v3}, Lcom/google/android/gms/games/leaderboard/OnLeaderboardScoresLoadedListener;->onLeaderboardScoresLoaded(ILcom/google/android/gms/games/leaderboard/Leaderboard;Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$4;->a(Lcom/google/android/gms/games/leaderboard/h$c;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass5 (com.google.android.gms.games.GamesClient$5)
.class Lcom/google/android/gms/games/GamesClient$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->submitScoreImmediate(Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qq:Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$5;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$5;->qq:Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$d;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$d;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$d;->cS()Lcom/google/android/gms/games/leaderboard/i;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/games/leaderboard/i;->dl()Lcom/google/android/gms/common/data/DataHolder;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/games/leaderboard/SubmitScoreResult;

    invoke-direct {v2, v1}, Lcom/google/android/gms/games/leaderboard/SubmitScoreResult;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$5;->qq:Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;->onScoreSubmitted(ILcom/google/android/gms/games/leaderboard/SubmitScoreResult;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$d;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$5;->a(Lcom/google/android/gms/games/leaderboard/h$d;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass6 (com.google.android.gms.games.GamesClient$6)
.class Lcom/google/android/gms/games/GamesClient$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->submitScoreImmediate(Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;Ljava/lang/String;JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/leaderboard/h$d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qq:Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$6;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$6;->qq:Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/leaderboard/h$d;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$d;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/h$d;->cS()Lcom/google/android/gms/games/leaderboard/i;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/games/leaderboard/i;->dl()Lcom/google/android/gms/common/data/DataHolder;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/games/leaderboard/SubmitScoreResult;

    invoke-direct {v2, v1}, Lcom/google/android/gms/games/leaderboard/SubmitScoreResult;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$6;->qq:Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/leaderboard/OnScoreSubmittedListener;->onScoreSubmitted(ILcom/google/android/gms/games/leaderboard/SubmitScoreResult;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/leaderboard/h$d;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$6;->a(Lcom/google/android/gms/games/leaderboard/h$d;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass7 (com.google.android.gms.games.GamesClient$7)
.class Lcom/google/android/gms/games/GamesClient$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->loadAchievements(Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/achievement/b$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qr:Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$7;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$7;->qr:Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/achievement/b$a;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$a;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$7;->qr:Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$a;->cK()Lcom/google/android/gms/games/achievement/AchievementBuffer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/achievement/OnAchievementsLoadedListener;->onAchievementsLoaded(ILcom/google/android/gms/games/achievement/AchievementBuffer;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/achievement/b$a;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$7;->a(Lcom/google/android/gms/games/achievement/b$a;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass8 (com.google.android.gms.games.GamesClient$8)
.class Lcom/google/android/gms/games/GamesClient$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->revealAchievementImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/achievement/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$8;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$8;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/achievement/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$8;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getAchievementId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;->onAchievementUpdated(ILjava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/achievement/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$8;->a(Lcom/google/android/gms/games/achievement/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.AnonymousClass9 (com.google.android.gms.games.GamesClient$9)
.class Lcom/google/android/gms/games/GamesClient$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/games/GamesClient;->unlockAchievementImmediate(Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/a$c",
        "<",
        "Lcom/google/android/gms/games/achievement/b$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic qo:Lcom/google/android/gms/games/GamesClient;

.field final synthetic qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;


# direct methods
.method constructor <init>(Lcom/google/android/gms/games/GamesClient;Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$9;->qo:Lcom/google/android/gms/games/GamesClient;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$9;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/games/achievement/b$b;)V
    .registers 5

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$9;->qs:Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;

    invoke-interface {p1}, Lcom/google/android/gms/games/achievement/b$b;->getAchievementId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/google/android/gms/games/achievement/OnAchievementUpdatedListener;->onAchievementUpdated(ILjava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/games/achievement/b$b;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/games/GamesClient$9;->a(Lcom/google/android/gms/games/achievement/b$b;)V

    return-void
.end method

###### Class com.google.android.gms.games.GamesClient.Builder (com.google.android.gms.games.GamesClient$Builder)
.class public final Lcom/google/android/gms/games/GamesClient$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/games/GamesClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final jA:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

.field private final jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

.field private jC:[Ljava/lang/String;

.field private jD:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private qF:Ljava/lang/String;

.field private qG:I

.field private qH:Landroid/view/View;

.field private qI:Z

.field private qJ:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "connectedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    .param p3, "connectionFailedListener"    # Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    .prologue
    const/4 v3, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "<<default account>>"

    iput-object v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jD:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "https://www.googleapis.com/auth/games"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jC:[Ljava/lang/String;

    const/16 v0, 0x31

    iput v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qG:I

    iput-boolean v3, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qI:Z

    const/16 v0, 0x11

    iput v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qJ:I

    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$Builder;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qF:Ljava/lang/String;

    iput-object p2, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jA:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iput-object p3, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    return-void
.end method


# virtual methods
.method public create()Lcom/google/android/gms/games/GamesClient;
    .registers 13

    new-instance v0, Lcom/google/android/gms/games/GamesClient;

    iget-object v1, p0, Lcom/google/android/gms/games/GamesClient$Builder;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qF:Ljava/lang/String;

    iget-object v3, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jD:Ljava/lang/String;

    iget-object v4, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jA:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iget-object v5, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jB:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    iget-object v6, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jC:[Ljava/lang/String;

    iget v7, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qG:I

    iget-object v8, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qH:Landroid/view/View;

    iget-boolean v9, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qI:Z

    iget v10, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qJ:I

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v11}, Lcom/google/android/gms/games/GamesClient;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;ILandroid/view/View;ZILcom/google/android/gms/games/GamesClient$1;)V

    return-object v0
.end method

.method public setAccountName(Ljava/lang/String;)Lcom/google/android/gms/games/GamesClient$Builder;
    .registers 3
    .param p1, "accountName"    # Ljava/lang/String;

    .prologue
    invoke-static {p1}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jD:Ljava/lang/String;

    return-object p0
.end method

.method public setGravityForPopups(I)Lcom/google/android/gms/games/GamesClient$Builder;
    .registers 2
    .param p1, "gravity"    # I

    .prologue
    iput p1, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qG:I

    return-object p0
.end method

.method public varargs setScopes([Ljava/lang/String;)Lcom/google/android/gms/games/GamesClient$Builder;
    .registers 2
    .param p1, "scopes"    # [Ljava/lang/String;

    .prologue
    iput-object p1, p0, Lcom/google/android/gms/games/GamesClient$Builder;->jC:[Ljava/lang/String;

    return-object p0
.end method

.method public setShowConnectingPopup(Z)Lcom/google/android/gms/games/GamesClient$Builder;
    .registers 3
    .param p1, "showConnectingPopup"    # Z

    .prologue
    iput-boolean p1, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qI:Z

    const/16 v0, 0x11

    iput v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qJ:I

    return-object p0
.end method

.method public setShowConnectingPopup(ZI)Lcom/google/android/gms/games/GamesClient$Builder;
    .registers 3
    .param p1, "showConnectingPopup"    # Z
    .param p2, "gravity"    # I

    .prologue
    iput-boolean p1, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qI:Z

    iput p2, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qJ:I

    return-object p0
.end method

.method public setViewForPopups(Landroid/view/View;)Lcom/google/android/gms/games/GamesClient$Builder;
    .registers 3
    .param p1, "gamesContentView"    # Landroid/view/View;

    .prologue
    invoke-static {p1}, Lcom/google/android/gms/internal/du;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lcom/google/android/gms/games/GamesClient$Builder;->qH:Landroid/view/View;

    return-object p0
.end method
