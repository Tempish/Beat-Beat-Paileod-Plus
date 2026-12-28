package com.kestrel.BBVP;

import android.content.Context;
import android.content.Intent;
import android.os.AsyncTask;
import android.os.Bundle;
import com.google.android.gms.appstate.AppStateClient;
import com.google.android.gms.auth.GoogleAuthUtil;
import com.google.android.gms.games.GamesClient;
import com.google.android.gms.plus.PlusClient;
import org.anddev.andengine.ui.activity.LayoutGameActivity;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.impl.client.DefaultHttpClient;

/* JADX INFO: loaded from: classes.dex */
public abstract class BBVPBaseGameActivity extends LayoutGameActivity implements GameHelper.GameHelperListener {
    public static final int CLIENT_ALL = 7;
    public static final int CLIENT_APPSTATE = 4;
    public static final int CLIENT_GAMES = 1;
    public static final int CLIENT_PLUS = 2;
    private String[] mAdditionalScopes;
    protected boolean mDebugLog;
    protected String mDebugTag;
    protected GameHelper mHelper;
    protected int mRequestedClients;

    protected BBVPBaseGameActivity() {
        this.mRequestedClients = 1;
        this.mDebugTag = "BaseGameActivity";
        this.mDebugLog = false;
        this.mHelper = new GameHelper(this);
    }

    protected BBVPBaseGameActivity(int requestedClients) {
        this.mRequestedClients = 1;
        this.mDebugTag = "BaseGameActivity";
        this.mDebugLog = false;
        setRequestedClients(requestedClients, new String[0]);
    }

    protected void setRequestedClients(int requestedClients, String... additionalScopes) {
        this.mRequestedClients = requestedClients;
        this.mAdditionalScopes = additionalScopes;
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, android.app.Activity
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        this.mHelper = new GameHelper(this);
        if (this.mDebugLog) {
            this.mHelper.enableDebugLog(this.mDebugLog, this.mDebugTag);
        }
        this.mHelper.setup(this, this.mRequestedClients, this.mAdditionalScopes);
    }

    @Override // android.app.Activity
    protected void onStart() {
        super.onStart();
        this.mHelper.onStart(this);
    }

    @Override // android.app.Activity
    protected void onStop() {
        super.onStop();
        this.mHelper.onStop();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int request, int response, Intent data) {
        super.onActivityResult(request, response, data);
        this.mHelper.onActivityResult(request, response, data);
    }

    protected GamesClient getGamesClient() {
        return this.mHelper.getGamesClient();
    }

    protected AppStateClient getAppStateClient() {
        return this.mHelper.getAppStateClient();
    }

    protected PlusClient getPlusClient() {
        return this.mHelper.getPlusClient();
    }

    protected boolean isSignedIn() {
        return this.mHelper.isSignedIn();
    }

    protected void beginUserInitiatedSignIn() {
        this.mHelper.beginUserInitiatedSignIn();
    }

    protected void signOut() {
        this.mHelper.signOut();
    }

    protected void showAlert(String title, String message) {
        this.mHelper.showAlert(title, message);
    }

    protected void showAlert(String message) {
        this.mHelper.showAlert(message);
    }

    protected void enableDebugLog(boolean enabled, String tag) {
        this.mDebugLog = true;
        this.mDebugTag = tag;
        if (this.mHelper != null) {
            this.mHelper.enableDebugLog(enabled, tag);
        }
    }

    protected String getInvitationId() {
        return this.mHelper.getInvitationId();
    }

    protected void reconnectClients(int whichClients) {
        this.mHelper.reconnectClients(whichClients);
    }

    protected String getScopes() {
        return this.mHelper.getScopes();
    }

    protected String[] getScopesArray() {
        return this.mHelper.getScopesArray();
    }

    protected boolean hasSignInError() {
        return this.mHelper.hasSignInError();
    }

    protected GameHelper.SignInFailureReason getSignInError() {
        return this.mHelper.getSignInError();
    }

    public void resetAchievements() {
        if (isSignedIn()) {
            String accountName = getGamesClient().getCurrentAccountName();
            String scopes = getScopes();
            new ResetterTask(this, accountName, scopes).execute(null);
        }
    }

    private class ResetterTask extends AsyncTask<Void, Void, Void> {
        public String mAccountName;
        public Context mContext;
        public String mScope;

        public ResetterTask(Context con, String name, String sc) {
            this.mContext = con;
            this.mAccountName = name;
            this.mScope = sc;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public Void doInBackground(Void... params) {
            try {
                String accesstoken = GoogleAuthUtil.getToken(this.mContext, this.mAccountName, this.mScope);
                HttpClient client = new DefaultHttpClient();
                HttpPost post = new HttpPost("https://www.googleapis.com/games/v1management/achievements/reset?access_token=" + accesstoken);
                client.execute(post);
                return null;
            } catch (Exception e) {
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(Void result) {
            BBVPBaseGameActivity.this.startActivityForResult(BBVPBaseGameActivity.this.getGamesClient().getAchievementsIntent(), 0);
        }
    }
}
