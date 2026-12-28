package com.kestrel.BBVP;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentSender;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.res.Resources;
import android.os.Bundle;
import android.util.Log;
import com.google.android.gms.appstate.AppStateClient;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.GooglePlayServicesClient;
import com.google.android.gms.common.GooglePlayServicesUtil;
import com.google.android.gms.common.Scopes;
import com.google.android.gms.games.GamesActivityResultCodes;
import com.google.android.gms.games.GamesClient;
import com.google.android.gms.games.multiplayer.Invitation;
import com.google.android.gms.games.multiplayer.turnbased.TurnBasedMatch;
import com.google.android.gms.plus.PlusClient;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class GameHelper implements GooglePlayServicesClient.ConnectionCallbacks, GooglePlayServicesClient.OnConnectionFailedListener {
    public static final int CLIENT_ALL = 7;
    public static final int CLIENT_APPSTATE = 4;
    public static final int CLIENT_GAMES = 1;
    public static final int CLIENT_NONE = 0;
    public static final int CLIENT_PLUS = 2;
    static final int RC_RESOLVE = 9001;
    static final int RC_UNUSED = 9002;
    public static final int STATE_CONNECTED = 3;
    public static final int STATE_CONNECTING = 2;
    public static final int STATE_DISCONNECTED = 1;
    public static final String[] STATE_NAMES = {"UNCONFIGURED", "DISCONNECTED", "CONNECTING", "CONNECTED"};
    public static final int STATE_UNCONFIGURED = 0;
    private static final int TYPE_DEVELOPER_ERROR = 1001;
    private static final int TYPE_GAMEHELPER_BUG = 1002;
    Activity mActivity;
    String mInvitationId;
    String[] mScopes;
    TurnBasedMatch mTurnBasedMatch;
    int mState = 0;
    boolean mExpectingResolution = false;
    GamesClient mGamesClient = null;
    PlusClient mPlusClient = null;
    AppStateClient mAppStateClient = null;
    int mRequestedClients = 0;
    int mConnectedClients = 0;
    int mClientCurrentlyConnecting = 0;
    boolean mAutoSignIn = true;
    boolean mUserInitiatedSignIn = false;
    ConnectionResult mConnectionResult = null;
    SignInFailureReason mSignInFailureReason = null;
    boolean mDebugLog = false;
    String mDebugTag = "GameHelper";
    GameHelperListener mListener = null;

    public interface GameHelperListener {
        void onSignInFailed();

        void onSignInSucceeded();
    }

    public GameHelper(Activity activity) {
        this.mActivity = null;
        this.mActivity = activity;
    }

    boolean checkState(int type, String operation, String warning, int... expectedStates) {
        for (int expectedState : expectedStates) {
            if (this.mState == expectedState) {
                return true;
            }
        }
        StringBuilder sb = new StringBuilder();
        if (type == 1001) {
            sb.append("GameHelper: you attempted an operation at an invalid. ");
        } else {
            sb.append("GameHelper: bug detected. Please report it at our bug tracker ");
            sb.append("https://github.com/playgameservices/android-samples/issues. ");
            sb.append("Please include the last couple hundred lines of logcat output ");
            sb.append("and describe the operation that caused this. ");
        }
        sb.append("Explanation: ").append(warning);
        sb.append("Operation: ").append(operation).append(". ");
        sb.append("State: ").append(STATE_NAMES[this.mState]).append(". ");
        if (expectedStates.length == 1) {
            sb.append("Expected state: ").append(STATE_NAMES[expectedStates[0]]).append(".");
        } else {
            sb.append("Expected states:");
            for (int expectedState2 : expectedStates) {
                sb.append(" ").append(STATE_NAMES[expectedState2]);
            }
            sb.append(".");
        }
        logWarn(sb.toString());
        return false;
    }

    void assertConfigured(String operation) {
        if (this.mState == 0) {
            String error = "GameHelper error: Operation attempted without setup: " + operation + ". The setup() method must be called before attempting any other operation.";
            logError(error);
            throw new IllegalStateException(error);
        }
    }

    public void setup(GameHelperListener listener) {
        setup(listener, 1, new String[0]);
    }

    public void setup(GameHelperListener listener, int clientsToUse, String... additionalScopes) {
        if (this.mState != 0) {
            logError("GameHelper: you called GameHelper.setup() twice. You can only call it once.");
            throw new IllegalStateException("GameHelper: you called GameHelper.setup() twice. You can only call it once.");
        }
        this.mListener = listener;
        this.mRequestedClients = clientsToUse;
        debugLog("Setup: requested clients: " + this.mRequestedClients);
        Vector<String> scopesVector = new Vector<>();
        if ((clientsToUse & 1) != 0) {
            scopesVector.add(Scopes.GAMES);
        }
        if ((clientsToUse & 2) != 0) {
            scopesVector.add(Scopes.PLUS_LOGIN);
        }
        if ((clientsToUse & 4) != 0) {
            scopesVector.add(Scopes.APP_STATE);
        }
        if (additionalScopes != null) {
            for (String scope : additionalScopes) {
                scopesVector.add(scope);
            }
        }
        this.mScopes = new String[scopesVector.size()];
        scopesVector.copyInto(this.mScopes);
        debugLog("setup: scopes:");
        for (String scope2 : this.mScopes) {
            debugLog("  - " + scope2);
        }
        if ((clientsToUse & 1) != 0) {
            debugLog("setup: creating GamesClient");
            this.mGamesClient = new GamesClient.Builder(getContext(), this, this).setGravityForPopups(49).setScopes(this.mScopes).setShowConnectingPopup(true).create();
        }
        if ((clientsToUse & 2) != 0) {
            debugLog("setup: creating GamesPlusClient");
            this.mPlusClient = new PlusClient.Builder(getContext(), this, this).setScopes(this.mScopes).build();
        }
        if ((clientsToUse & 4) != 0) {
            debugLog("setup: creating AppStateClient");
            this.mAppStateClient = new AppStateClient.Builder(getContext(), this, this).setScopes(this.mScopes).create();
        }
        setState(1);
    }

    void setState(int newState) {
        String oldStateName = STATE_NAMES[this.mState];
        String newStateName = STATE_NAMES[newState];
        this.mState = newState;
        debugLog("State change " + oldStateName + " -> " + newStateName);
    }

    public GamesClient getGamesClient() {
        if (this.mGamesClient == null) {
            throw new IllegalStateException("No GamesClient. Did you request it at setup?");
        }
        return this.mGamesClient;
    }

    public AppStateClient getAppStateClient() {
        if (this.mAppStateClient == null) {
            throw new IllegalStateException("No AppStateClient. Did you request it at setup?");
        }
        return this.mAppStateClient;
    }

    public PlusClient getPlusClient() {
        if (this.mPlusClient == null) {
            throw new IllegalStateException("No PlusClient. Did you request it at setup?");
        }
        return this.mPlusClient;
    }

    public boolean isSignedIn() {
        return this.mState == 3;
    }

    public boolean hasSignInError() {
        return this.mSignInFailureReason != null;
    }

    public SignInFailureReason getSignInError() {
        return this.mSignInFailureReason;
    }

    public void onStart(Activity act) {
        this.mActivity = act;
        debugLog("onStart, state = " + STATE_NAMES[this.mState]);
        assertConfigured("onStart");
        switch (this.mState) {
            case 1:
                if (this.mAutoSignIn) {
                    debugLog("onStart: Now connecting clients.");
                    startConnections();
                    return;
                } else {
                    debugLog("onStart: Not connecting (user specifically signed out).");
                    return;
                }
            case 2:
                debugLog("onStart: connection process in progress, no action taken.");
                return;
            case 3:
                debugLog("onStart: already connected (unusual, but ok).");
                return;
            default:
                String msg = "onStart: BUG: unexpected state " + STATE_NAMES[this.mState];
                logError(msg);
                throw new IllegalStateException(msg);
        }
    }

    public void onStop() {
        debugLog("onStop, state = " + STATE_NAMES[this.mState]);
        assertConfigured("onStop");
        switch (this.mState) {
            case 1:
                debugLog("onStop: not connected, so no action taken.");
                break;
            case 2:
            case 3:
                debugLog("onStop: Killing connections");
                killConnections();
                break;
            default:
                String msg = "onStop: BUG: unexpected state " + STATE_NAMES[this.mState];
                logError(msg);
                throw new IllegalStateException(msg);
        }
        this.mActivity = null;
    }

    public void showAlert(String title, String message) {
        new AlertDialog.Builder(getContext()).setTitle(title).setMessage(message).setNeutralButton(android.R.string.ok, (DialogInterface.OnClickListener) null).create().show();
    }

    public void showAlert(String message) {
        new AlertDialog.Builder(getContext()).setMessage(message).setNeutralButton(android.R.string.ok, (DialogInterface.OnClickListener) null).create().show();
    }

    public String getInvitationId() {
        if (checkState(1001, "getInvitationId", "Invitation ID is only available when connected (after getting the onSignInSucceeded callback).", 3)) {
            return this.mInvitationId;
        }
        return null;
    }

    public TurnBasedMatch getTurnBasedMatch() {
        if (checkState(1001, "getTurnBasedMatch", "TurnBasedMatch is only available when connected (after getting the onSignInSucceeded callback).", 3)) {
            return this.mTurnBasedMatch;
        }
        return null;
    }

    public void enableDebugLog(boolean enabled, String tag) {
        this.mDebugLog = enabled;
        this.mDebugTag = tag;
        if (enabled) {
            debugLog("Debug log enabled, tag: " + tag);
        }
    }

    public String getScopes() {
        StringBuilder scopeStringBuilder = new StringBuilder();
        if (this.mScopes != null) {
            for (String scope : this.mScopes) {
                addToScope(scopeStringBuilder, scope);
            }
        }
        return scopeStringBuilder.toString();
    }

    public String[] getScopesArray() {
        return this.mScopes;
    }

    public void signOut() {
        if (this.mState == 1) {
            debugLog("signOut: state was already DISCONNECTED, ignoring.");
            return;
        }
        if (this.mPlusClient != null && this.mPlusClient.isConnected()) {
            debugLog("Clearing default account on PlusClient.");
            this.mPlusClient.clearDefaultAccount();
        }
        if (this.mGamesClient != null && this.mGamesClient.isConnected()) {
            debugLog("Signing out from GamesClient.");
            this.mGamesClient.signOut();
        }
        debugLog("Proceeding with disconnection.");
        killConnections();
    }

    void killConnections() {
        if (checkState(1002, "killConnections", "killConnections() should only get called while connected or connecting.", 3, 2)) {
            debugLog("killConnections: killing connections.");
            this.mConnectionResult = null;
            this.mSignInFailureReason = null;
            if (this.mGamesClient != null && this.mGamesClient.isConnected()) {
                debugLog("Disconnecting GamesClient.");
                this.mGamesClient.disconnect();
            }
            if (this.mPlusClient != null && this.mPlusClient.isConnected()) {
                debugLog("Disconnecting PlusClient.");
                this.mPlusClient.disconnect();
            }
            if (this.mAppStateClient != null && this.mAppStateClient.isConnected()) {
                debugLog("Disconnecting AppStateClient.");
                this.mAppStateClient.disconnect();
            }
            this.mConnectedClients = 0;
            debugLog("killConnections: all clients disconnected.");
            setState(1);
        }
    }

    static String activityResponseCodeToString(int respCode) {
        switch (respCode) {
            case -1:
                return "RESULT_OK";
            case 0:
                return "RESULT_CANCELED";
            case GamesActivityResultCodes.RESULT_RECONNECT_REQUIRED /* 10001 */:
                return "RESULT_RECONNECT_REQUIRED";
            case GamesActivityResultCodes.RESULT_SIGN_IN_FAILED /* 10002 */:
                return "SIGN_IN_FAILED";
            case GamesActivityResultCodes.RESULT_LICENSE_FAILED /* 10003 */:
                return "RESULT_LICENSE_FAILED";
            case GamesActivityResultCodes.RESULT_APP_MISCONFIGURED /* 10004 */:
                return "RESULT_APP_MISCONFIGURED";
            case GamesActivityResultCodes.RESULT_LEFT_ROOM /* 10005 */:
                return "RESULT_LEFT_ROOM";
            default:
                return String.valueOf(respCode);
        }
    }

    public void onActivityResult(int requestCode, int responseCode, Intent intent) {
        debugLog("onActivityResult: req=" + (requestCode == RC_RESOLVE ? "RC_RESOLVE" : String.valueOf(requestCode)) + ", resp=" + activityResponseCodeToString(responseCode));
        if (requestCode != RC_RESOLVE) {
            debugLog("onActivityResult: request code not meant for us. Ignoring.");
            return;
        }
        this.mExpectingResolution = false;
        if (this.mState != 2) {
            debugLog("onActivityResult: ignoring because state isn't STATE_CONNECTING (it's " + STATE_NAMES[this.mState] + ")");
            return;
        }
        if (responseCode == -1) {
            debugLog("onAR: Resolution was RESULT_OK, so connecting current client again.");
            connectCurrentClient();
            return;
        }
        if (responseCode == 10001) {
            debugLog("onAR: Resolution was RECONNECT_REQUIRED, so reconnecting.");
            connectCurrentClient();
        } else {
            if (responseCode == 0) {
                debugLog("onAR: Got a cancellation result, so disconnecting.");
                this.mAutoSignIn = false;
                this.mUserInitiatedSignIn = false;
                this.mSignInFailureReason = null;
                killConnections();
                notifyListener(false);
                return;
            }
            debugLog("onAR: responseCode=" + activityResponseCodeToString(responseCode) + ", so giving up.");
            giveUp(new SignInFailureReason(this.mConnectionResult.getErrorCode(), responseCode));
        }
    }

    void notifyListener(boolean success) {
        String str;
        StringBuilder sb = new StringBuilder("Notifying LISTENER of sign-in ");
        if (success) {
            str = "SUCCESS";
        } else {
            str = this.mSignInFailureReason != null ? "FAILURE (error)" : "FAILURE (no error)";
        }
        debugLog(sb.append(str).toString());
        if (this.mListener != null) {
            if (success) {
                this.mListener.onSignInSucceeded();
            } else {
                this.mListener.onSignInFailed();
            }
        }
    }

    public void beginUserInitiatedSignIn() {
        if (this.mState == 3) {
            logWarn("beginUserInitiatedSignIn() called when already connected. Calling listener directly to notify of success.");
            notifyListener(true);
            return;
        }
        if (this.mState == 2) {
            logWarn("beginUserInitiatedSignIn() called when already connecting. Be patient! You can only call this method after you get an onSignInSucceeded() or onSignInFailed() callback. Suggestion: disable the sign-in button on startup and also when it's clicked, and re-enable when you get the callback.");
            return;
        }
        debugLog("Starting USER-INITIATED sign-in flow.");
        this.mAutoSignIn = true;
        int result = GooglePlayServicesUtil.isGooglePlayServicesAvailable(getContext());
        debugLog("isGooglePlayServicesAvailable returned " + result);
        if (result != 0) {
            debugLog("Google Play services not available. Show error dialog.");
            this.mSignInFailureReason = new SignInFailureReason(result, 0);
            showFailureDialog();
            notifyListener(false);
            return;
        }
        this.mUserInitiatedSignIn = true;
        if (this.mConnectionResult != null) {
            debugLog("beginUserInitiatedSignIn: continuing pending sign-in flow.");
            setState(2);
            resolveConnectionResult();
        } else {
            debugLog("beginUserInitiatedSignIn: starting new sign-in flow.");
            startConnections();
        }
    }

    Context getContext() {
        return this.mActivity;
    }

    void addToScope(StringBuilder scopeStringBuilder, String scope) {
        if (scopeStringBuilder.length() == 0) {
            scopeStringBuilder.append("oauth2:");
        } else {
            scopeStringBuilder.append(" ");
        }
        scopeStringBuilder.append(scope);
    }

    void startConnections() {
        if (checkState(1002, "startConnections", "startConnections should only get called when disconnected.", 1)) {
            debugLog("Starting connections.");
            setState(2);
            this.mInvitationId = null;
            connectNextClient();
        }
    }

    void connectNextClient() {
        debugLog("connectNextClient: requested clients: " + this.mRequestedClients + ", connected clients: " + this.mConnectedClients);
        if (this.mGamesClient != null && this.mGamesClient.isConnected() && (this.mConnectedClients & 1) == 0) {
            logWarn("GamesClient was already connected. Fixing.");
            this.mConnectedClients |= 1;
        }
        if (this.mPlusClient != null && this.mPlusClient.isConnected() && (this.mConnectedClients & 2) == 0) {
            logWarn("PlusClient was already connected. Fixing.");
            this.mConnectedClients |= 2;
        }
        if (this.mAppStateClient != null && this.mAppStateClient.isConnected() && (this.mConnectedClients & 4) == 0) {
            logWarn("AppStateClient was already connected. Fixing");
            this.mConnectedClients |= 4;
        }
        int pendingClients = this.mRequestedClients & (this.mConnectedClients ^ (-1));
        debugLog("Pending clients: " + pendingClients);
        if (pendingClients == 0) {
            debugLog("All clients now connected. Sign-in successful!");
            succeedSignIn();
            return;
        }
        if (this.mGamesClient != null && (pendingClients & 1) != 0) {
            debugLog("Connecting GamesClient.");
            this.mClientCurrentlyConnecting = 1;
        } else if (this.mPlusClient != null && (pendingClients & 2) != 0) {
            debugLog("Connecting PlusClient.");
            this.mClientCurrentlyConnecting = 2;
        } else if (this.mAppStateClient != null && (pendingClients & 4) != 0) {
            debugLog("Connecting AppStateClient.");
            this.mClientCurrentlyConnecting = 4;
        } else {
            throw new AssertionError("Not all clients connected, yet no one is next. R=" + this.mRequestedClients + ", C=" + this.mConnectedClients);
        }
        connectCurrentClient();
    }

    void connectCurrentClient() {
        if (this.mState == 1) {
            logWarn("GameHelper got disconnected during connection process. Aborting.");
        }
        if (checkState(1002, "connectCurrentClient", "connectCurrentClient should only get called when connecting.", 2)) {
            switch (this.mClientCurrentlyConnecting) {
                case 1:
                    this.mGamesClient.connect();
                    break;
                case 2:
                    this.mPlusClient.connect();
                    break;
                case 4:
                    this.mAppStateClient.connect();
                    break;
            }
        }
    }

    public void reconnectClients(int whatClients) {
        checkState(1001, "reconnectClients", "reconnectClients should only be called when connected. Proceeding anyway.", 3);
        boolean actuallyReconnecting = false;
        if ((whatClients & 1) != 0 && this.mGamesClient != null && this.mGamesClient.isConnected()) {
            debugLog("Reconnecting GamesClient.");
            actuallyReconnecting = true;
            this.mConnectedClients &= -2;
            this.mGamesClient.reconnect();
        }
        if ((whatClients & 4) != 0 && this.mAppStateClient != null && this.mAppStateClient.isConnected()) {
            debugLog("Reconnecting AppStateClient.");
            actuallyReconnecting = true;
            this.mConnectedClients &= -5;
            this.mAppStateClient.reconnect();
        }
        if ((whatClients & 2) != 0 && this.mPlusClient != null && this.mPlusClient.isConnected()) {
            logWarn("GameHelper is ignoring your request to reconnect PlusClient because this is unnecessary.");
        }
        if (actuallyReconnecting) {
            setState(2);
        } else {
            debugLog("No reconnections needed, so behaving as if sign in just succeeded");
            notifyListener(true);
        }
    }

    @Override // com.google.android.gms.common.GooglePlayServicesClient.ConnectionCallbacks
    public void onConnected(Bundle connectionHint) {
        this.mTurnBasedMatch = null;
        debugLog("onConnected: connected! client=" + this.mClientCurrentlyConnecting);
        this.mConnectedClients |= this.mClientCurrentlyConnecting;
        debugLog("Connected clients updated to: " + this.mConnectedClients);
        if (this.mClientCurrentlyConnecting == 1 && connectionHint != null) {
            debugLog("onConnected: connection hint provided. Checking for invite.");
            Invitation inv = (Invitation) connectionHint.getParcelable(GamesClient.EXTRA_INVITATION);
            if (inv != null && inv.getInvitationId() != null) {
                debugLog("onConnected: connection hint has a room invite!");
                this.mInvitationId = inv.getInvitationId();
                debugLog("Invitation ID: " + this.mInvitationId);
            }
            debugLog("onConnected: connection hint provided. Checking for TBMP game.");
            TurnBasedMatch match = (TurnBasedMatch) connectionHint.getParcelable(GamesClient.EXTRA_TURN_BASED_MATCH);
            if (match != null) {
                this.mTurnBasedMatch = match;
            }
        }
        connectNextClient();
    }

    void succeedSignIn() {
        checkState(1002, "succeedSignIn", "succeedSignIn should only get called in the connecting or connected state. Proceeding anyway.", 2, 3);
        debugLog("All requested clients connected. Sign-in succeeded!");
        setState(3);
        this.mSignInFailureReason = null;
        this.mAutoSignIn = true;
        this.mUserInitiatedSignIn = false;
        notifyListener(true);
    }

    @Override // com.google.android.gms.common.GooglePlayServicesClient.OnConnectionFailedListener
    public void onConnectionFailed(ConnectionResult result) {
        debugLog("onConnectionFailed");
        this.mConnectionResult = result;
        debugLog("Connection failure:");
        debugLog("   - code: " + errorCodeToString(this.mConnectionResult.getErrorCode()));
        debugLog("   - resolvable: " + this.mConnectionResult.hasResolution());
        debugLog("   - details: " + this.mConnectionResult.toString());
        if (!this.mUserInitiatedSignIn) {
            debugLog("onConnectionFailed: since user didn't initiate sign-in, failing now.");
            this.mConnectionResult = result;
            setState(1);
            notifyListener(false);
            return;
        }
        debugLog("onConnectionFailed: since user initiated sign-in, resolving problem.");
        resolveConnectionResult();
    }

    void resolveConnectionResult() {
        checkState(1002, "resolveConnectionResult", "resolveConnectionResult should only be called when connecting. Proceeding anyway.", 2);
        if (this.mExpectingResolution) {
            debugLog("We're already expecting the result of a previous resolution.");
            return;
        }
        debugLog("resolveConnectionResult: trying to resolve result: " + this.mConnectionResult);
        if (this.mConnectionResult.hasResolution()) {
            debugLog("Result has resolution. Starting it.");
            try {
                this.mExpectingResolution = true;
                this.mConnectionResult.startResolutionForResult(this.mActivity, RC_RESOLVE);
                return;
            } catch (IntentSender.SendIntentException e) {
                debugLog("SendIntentException, so connecting again.");
                connectCurrentClient();
                return;
            }
        }
        debugLog("resolveConnectionResult: result has no resolution. Giving up.");
        giveUp(new SignInFailureReason(this.mConnectionResult.getErrorCode()));
    }

    void giveUp(SignInFailureReason reason) {
        checkState(1002, "giveUp", "giveUp should only be called when connecting. Proceeding anyway.", 2);
        this.mAutoSignIn = false;
        killConnections();
        this.mSignInFailureReason = reason;
        showFailureDialog();
        notifyListener(false);
    }

    @Override // com.google.android.gms.common.GooglePlayServicesClient.ConnectionCallbacks
    public void onDisconnected() {
        debugLog("onDisconnected.");
        if (this.mState == 1) {
            debugLog("onDisconnected is expected, so no action taken.");
            return;
        }
        logWarn("Unexpectedly disconnected. Severing remaining connections.");
        killConnections();
        this.mSignInFailureReason = null;
        debugLog("Making extraordinary call to onSignInFailed callback");
        notifyListener(false);
    }

    void showFailureDialog() {
        Dialog errorDialog;
        Context ctx = getContext();
        if (ctx == null) {
            debugLog("*** No context. Can't show failure dialog.");
            return;
        }
        debugLog("Making error dialog for failure: " + this.mSignInFailureReason);
        int errorCode = this.mSignInFailureReason.getServiceErrorCode();
        int actResp = this.mSignInFailureReason.getActivityResultCode();
        switch (actResp) {
            case GamesActivityResultCodes.RESULT_SIGN_IN_FAILED /* 10002 */:
                errorDialog = makeSimpleDialog(ctx.getString(R.string.gamehelper_sign_in_failed));
                break;
            case GamesActivityResultCodes.RESULT_LICENSE_FAILED /* 10003 */:
                errorDialog = makeSimpleDialog(ctx.getString(R.string.gamehelper_license_failed));
                break;
            case GamesActivityResultCodes.RESULT_APP_MISCONFIGURED /* 10004 */:
                errorDialog = makeSimpleDialog(ctx.getString(R.string.gamehelper_app_misconfigured));
                printMisconfiguredDebugInfo();
                break;
            default:
                errorDialog = GooglePlayServicesUtil.getErrorDialog(errorCode, this.mActivity, RC_UNUSED, null);
                if (errorDialog == null) {
                    debugLog("No standard error dialog available. Making fallback dialog.");
                    errorDialog = makeSimpleDialog(String.valueOf(ctx.getString(R.string.gamehelper_unknown_error)) + " " + errorCodeToString(errorCode));
                }
                break;
        }
        debugLog("Showing error dialog.");
        errorDialog.show();
    }

    Dialog makeSimpleDialog(String text) {
        return new AlertDialog.Builder(getContext()).setMessage(text).setNeutralButton(android.R.string.ok, (DialogInterface.OnClickListener) null).create();
    }

    void debugLog(String message) {
        if (this.mDebugLog) {
            Log.d(this.mDebugTag, "GameHelper: " + message);
        }
    }

    void logWarn(String message) {
        Log.w(this.mDebugTag, "!!! GameHelper WARNING: " + message);
    }

    void logError(String message) {
        Log.e(this.mDebugTag, "*** GameHelper ERROR: " + message);
    }

    static String errorCodeToString(int errorCode) {
        switch (errorCode) {
            case 0:
                return "SUCCESS(" + errorCode + ")";
            case 1:
                return "SERVICE_MISSING(" + errorCode + ")";
            case 2:
                return "SERVICE_VERSION_UPDATE_REQUIRED(" + errorCode + ")";
            case 3:
                return "SERVICE_DISABLED(" + errorCode + ")";
            case 4:
                return "SIGN_IN_REQUIRED(" + errorCode + ")";
            case 5:
                return "INVALID_ACCOUNT(" + errorCode + ")";
            case 6:
                return "RESOLUTION_REQUIRED(" + errorCode + ")";
            case 7:
                return "NETWORK_ERROR(" + errorCode + ")";
            case 8:
                return "INTERNAL_ERROR(" + errorCode + ")";
            case 9:
                return "SERVICE_INVALID(" + errorCode + ")";
            case 10:
                return "DEVELOPER_ERROR(" + errorCode + ")";
            case 11:
                return "LICENSE_CHECK_FAILED(" + errorCode + ")";
            default:
                return "Unknown error code " + errorCode;
        }
    }

    public static class SignInFailureReason {
        public static final int NO_ACTIVITY_RESULT_CODE = -100;
        int mActivityResultCode;
        int mServiceErrorCode;

        public int getServiceErrorCode() {
            return this.mServiceErrorCode;
        }

        public int getActivityResultCode() {
            return this.mActivityResultCode;
        }

        public SignInFailureReason(int serviceErrorCode, int activityResultCode) {
            this.mServiceErrorCode = 0;
            this.mActivityResultCode = -100;
            this.mServiceErrorCode = serviceErrorCode;
            this.mActivityResultCode = activityResultCode;
        }

        public SignInFailureReason(int serviceErrorCode) {
            this(serviceErrorCode, -100);
        }

        public String toString() {
            return "SignInFailureReason(serviceErrorCode:" + GameHelper.errorCodeToString(this.mServiceErrorCode) + (this.mActivityResultCode == -100 ? ")" : ",activityResultCode:" + GameHelper.activityResponseCodeToString(this.mActivityResultCode) + ")");
        }
    }

    void printMisconfiguredDebugInfo() {
        debugLog("****");
        debugLog("****");
        debugLog("**** APP NOT CORRECTLY CONFIGURED TO USE GOOGLE PLAY GAME SERVICES");
        debugLog("**** This is usually caused by one of these reasons:");
        debugLog("**** (1) Your package name and certificate fingerprint do not match");
        debugLog("****     the client ID you registered in Developer Console.");
        debugLog("**** (2) Your App ID was incorrectly entered.");
        debugLog("**** (3) Your game settings have not been published and you are ");
        debugLog("****     trying to log in with an account that is not listed as");
        debugLog("****     a test account.");
        debugLog("****");
        Context ctx = getContext();
        if (ctx == null) {
            debugLog("*** (no Context, so can't print more debug info)");
            return;
        }
        debugLog("**** To help you debug, here is the information about this app");
        debugLog("**** Package name         : " + getContext().getPackageName());
        debugLog("**** Cert SHA1 fingerprint: " + getSHA1CertFingerprint());
        debugLog("**** App ID from          : " + getAppIdFromResource());
        debugLog("****");
        debugLog("**** Check that the above information matches your setup in ");
        debugLog("**** Developer Console. Also, check that you're logging in with the");
        debugLog("**** right account (it should be listed in the Testers section if");
        debugLog("**** your project is not yet published).");
        debugLog("****");
        debugLog("**** For more information, refer to the troubleshooting guide:");
        debugLog("****   http://developers.google.com/games/services/android/troubleshooting");
    }

    String getAppIdFromResource() {
        try {
            Resources res = getContext().getResources();
            String pkgName = getContext().getPackageName();
            int res_id = res.getIdentifier("app_id", "string", pkgName);
            return res.getString(res_id);
        } catch (Exception ex) {
            ex.printStackTrace();
            return "??? (failed to retrieve APP ID)";
        }
    }

    String getSHA1CertFingerprint() {
        try {
            Signature[] sigs = getContext().getPackageManager().getPackageInfo(getContext().getPackageName(), 64).signatures;
            if (sigs.length == 0) {
                return "ERROR: NO SIGNATURE.";
            }
            if (sigs.length > 1) {
                return "ERROR: MULTIPLE SIGNATURES";
            }
            byte[] digest = MessageDigest.getInstance("SHA1").digest(sigs[0].toByteArray());
            StringBuilder hexString = new StringBuilder();
            for (int i = 0; i < digest.length; i++) {
                if (i > 0) {
                    hexString.append(":");
                }
                byteToString(hexString, digest[i]);
            }
            return hexString.toString();
        } catch (PackageManager.NameNotFoundException ex) {
            ex.printStackTrace();
            return "(ERROR: package not found)";
        } catch (NoSuchAlgorithmException ex2) {
            ex2.printStackTrace();
            return "(ERROR: SHA1 algorithm not found)";
        }
    }

    void byteToString(StringBuilder sb, byte b) {
        int unsigned_byte = b < 0 ? b + 256 : b;
        int hi = unsigned_byte / 16;
        int lo = unsigned_byte % 16;
        sb.append("0123456789ABCDEF".substring(hi, hi + 1));
        sb.append("0123456789ABCDEF".substring(lo, lo + 1));
    }
}
