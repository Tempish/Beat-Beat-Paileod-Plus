package com.kestrel.BBVP;

import android.annotation.SuppressLint;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.KeyEvent;
import android.widget.TextView;
import android.widget.Toast;
import com.google.android.gms.wallet.WalletConstants;
import com.kestrel.BBVP.iap.IabHelper;
import com.kestrel.BBVP.iap.IabResult;
import com.kestrel.BBVP.iap.Inventory;
import com.kestrel.BBVP.iap.Purchase;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import org.anddev.andengine.audio.music.MusicFactory;
import org.anddev.andengine.audio.sound.SoundFactory;
import org.anddev.andengine.engine.Engine;
import org.anddev.andengine.engine.camera.Camera;
import org.anddev.andengine.engine.handler.timer.ITimerCallback;
import org.anddev.andengine.engine.handler.timer.TimerHandler;
import org.anddev.andengine.engine.options.EngineOptions;
import org.anddev.andengine.engine.options.resolutionpolicy.RatioResolutionPolicy;
import org.anddev.andengine.entity.Entity;
import org.anddev.andengine.entity.IEntity;
import org.anddev.andengine.entity.modifier.AlphaModifier;
import org.anddev.andengine.entity.modifier.ColorModifier;
import org.anddev.andengine.entity.modifier.IEntityModifier;
import org.anddev.andengine.entity.modifier.LoopEntityModifier;
import org.anddev.andengine.entity.modifier.MoveXModifier;
import org.anddev.andengine.entity.modifier.ParallelEntityModifier;
import org.anddev.andengine.entity.modifier.SequenceEntityModifier;
import org.anddev.andengine.entity.primitive.Rectangle;
import org.anddev.andengine.entity.scene.Scene;
import org.anddev.andengine.entity.sprite.AnimatedSprite;
import org.anddev.andengine.entity.sprite.Sprite;
import org.anddev.andengine.entity.text.ChangeableText;
import org.anddev.andengine.entity.util.FPSLogger;
import org.anddev.andengine.extension.input.touch.controller.MultiTouch;
import org.anddev.andengine.extension.input.touch.controller.MultiTouchController;
import org.anddev.andengine.extension.input.touch.exception.MultiTouchException;
import org.anddev.andengine.input.touch.TouchEvent;
import org.anddev.andengine.opengl.buffer.BufferObjectManager;
import org.anddev.andengine.opengl.font.Font;
import org.anddev.andengine.opengl.texture.TextureOptions;
import org.anddev.andengine.opengl.texture.atlas.bitmap.BitmapTextureAtlas;
import org.anddev.andengine.opengl.texture.atlas.bitmap.BitmapTextureAtlasTextureRegionFactory;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.AssetBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.FileBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.IBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.bitmap.BitmapTexture;
import org.anddev.andengine.opengl.texture.region.TextureRegion;
import org.anddev.andengine.opengl.texture.region.TiledTextureRegion;
import org.anddev.andengine.opengl.view.RenderSurfaceView;
import org.anddev.andengine.util.modifier.IModifier;
import org.apache.http.Header;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.message.BasicHeader;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;

/* JADX INFO: loaded from: classes.dex */
public class SelectRoom extends BBVPBaseGameActivity implements Thread.UncaughtExceptionHandler {
    static final int RC_REQUEST = 10001;
    static Context mContext;
    private Scene _scene;
    private Sprite activate;
    private TextureRegion activateTextureRegion;
    private TextureRegion arrowTextureRegion;
    private Sprite autobutton;
    private TextureRegion autoplayTextureRegion;
    private TextureRegion b0TextureRegion;
    private TextureRegion b10TextureRegion;
    private TextureRegion b1TextureRegion;
    private TextureRegion b2TextureRegion;
    private TextureRegion b3TextureRegion;
    private TextureRegion b4TextureRegion;
    private TextureRegion b5TextureRegion;
    private TextureRegion b6TextureRegion;
    private TextureRegion b7TextureRegion;
    private TextureRegion b8TextureRegion;
    private TextureRegion b9TextureRegion;
    private Sprite background;
    private Sprite button_skin;
    private Sprite buttonbackground;
    private Sprite buttonok0;
    private Sprite buttonok1;
    private Sprite buttonok2;
    private Sprite buttonok3;
    private Sprite buttonok4;
    private TextureRegion buttonselect;
    private Rectangle buttonskinR0;
    private Rectangle buttonskinR1;
    private Rectangle buttonskinR2;
    private Rectangle buttonskinR3;
    private Rectangle buttonskinR4;
    private TiledTextureRegion checkTextureRegion;
    private HttpClient client;
    private HttpClient client_test;
    private Sprite confrom;
    private Sprite downloadbar;
    private TextureRegion downloadbarTextureRegion;
    private Sprite downloadbarbackground;
    private TextureRegion downloadbarbackgroundTextureRegion;
    private ChangeableText downloadtext;
    private TextureRegion easyTextureRegion;
    private Sprite easybutton;
    private ChangeableText easyscore;
    private long fileSize;
    private TextureRegion hardTextureRegion;
    private Sprite hardbutton;
    private ChangeableText hardscore;
    private TextureRegion i0TextureRegion;
    private TextureRegion i10TextureRegion;
    private TextureRegion i1TextureRegion;
    private TextureRegion i2TextureRegion;
    private TextureRegion i3TextureRegion;
    private TextureRegion i4TextureRegion;
    private TextureRegion i5TextureRegion;
    private TextureRegion i6TextureRegion;
    private TextureRegion i7TextureRegion;
    private TextureRegion i8TextureRegion;
    private TextureRegion i9TextureRegion;
    private Sprite icon;
    private InputStream is;
    private Sprite leftarrow;
    private Sprite little0;
    private Sprite little1;
    private Sprite little2;
    private Sprite little3;
    private Sprite little4;
    private TextureRegion little_glass;
    private TextureRegion little_gold;
    private TextureRegion little_metal;
    private TextureRegion little_whiteware;
    private TextureRegion little_wood;
    private Camera mBoundChaseCamera;
    private BitmapTextureAtlas mDFont;
    private Thread.UncaughtExceptionHandler mDefaultHandler;
    private BitmapTextureAtlas mFont;
    private IabHelper mHelper;
    private BitmapTextureAtlas mcheck;
    private Font mdownloadFont;
    private BitmapTextureAtlas mscene;
    private Font mscoreFont;
    private BitmapTextureAtlas msecret;
    private ChangeableText name;
    private BitmapTextureAtlas nameBitmap;
    private Font namefont;
    private TextureRegion normalTextureRegion;
    private Sprite normalbutton;
    private ChangeableText normalscore;
    private float percent;
    private TextureRegion randomTextureRegion;
    private Sprite randombutton;
    private TextureRegion rightTextureRegion;
    private Sprite rightarrow;
    private TextureRegion sceneTextureRegion;
    private Scene.IOnSceneTouchListener sceneTouchListener;
    private BitmapTextureAtlas seasonBitmap;
    private Font seasonfont;
    private ChangeableText seasontext;
    private TextureRegion selectTextureRegion;
    private TextureRegion skin;
    private TextureRegion skinbutton;
    private Sprite skintext;
    private TextureRegion starTextureRegion;
    private TextureRegion startTextureRegion;
    private Sprite startbutton;
    private TextView text;
    private final int CAMERA_WIDTH = 800;
    private final int CAMERA_HEIGHT = 480;
    private Entity entity = new Entity();
    private Entity check = new Entity();
    private Entity skinentity = new Entity();

    @SuppressLint({"HandlerLeak"})
    private Handler handler = new Handler() { // from class: com.kestrel.BBVP.SelectRoom.1
        /* JADX WARN: Type inference failed for: r1v11, types: [com.kestrel.BBVP.SelectRoom$1$2] */
        @Override // android.os.Handler
        @SuppressLint({"NewApi", "ShowToast"})
        public void handleMessage(Message msg) {
            if (!Thread.currentThread().isInterrupted()) {
                switch (msg.what) {
                    case 0:
                        SelectRoom.this.downloadbarbackground.setVisible(true);
                        SelectRoom.this.downloadbar.setVisible(true);
                        SelectRoom.this.downloadtext.setVisible(true);
                        break;
                    case 1:
                        if (SelectRoom.this.downloadbar != null && SelectRoom.this.percent >= 0.0f && SelectRoom.this.percent <= 1.0f) {
                            SelectRoom.this.downloadbar.setScaleX(SelectRoom.this.percent);
                            SelectRoom.this.downloadtext.setText(String.valueOf(String.valueOf((int) (SelectRoom.this.percent * 100.0f))) + "%");
                            SelectRoom.this.downloadtext.setPosition((SelectRoom.this.downloadbarbackground.getX() + (SelectRoom.this.downloadbarbackground.getWidth() / 2.0f)) - (SelectRoom.this.downloadtext.getWidth() / 2.0f), (SelectRoom.this.downloadbarbackground.getY() + (SelectRoom.this.downloadbarbackground.getHeight() / 2.0f)) - (SelectRoom.this.downloadtext.getHeight() / 2.0f));
                        }
                        break;
                    case 2:
                        if (SelectRoom.this.check != null && SelectRoom.this.check.isVisible()) {
                            SelectRoom.this.gotoplay();
                        }
                        break;
                    case 3:
                        if (SelectRoom.this.check != null && SelectRoom.this.check.isVisible()) {
                            SelectRoom.this.gotoplay();
                        }
                        break;
                    case 4:
                        Toast.makeText(SelectRoom.this, "Cannot read or write to SDCARD!", 1).show();
                        if (SelectRoom.this.downloadthread != null) {
                            if (SelectRoom.this.downloadthread.isAlive()) {
                                SelectRoom.this.downloadthread.interrupt();
                            }
                            SelectRoom.this.downloadthread = null;
                        }
                        SelectRoom.this.check.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                        SelectRoom.this.downloadbarbackground.setVisible(false);
                        SelectRoom.this.downloadbar.setVisible(false);
                        SelectRoom.this.downloadtext.setVisible(false);
                        if (SelectRoom.this.hardbutton.isVisible()) {
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        } else if (SelectRoom.this.normalbutton.isVisible()) {
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        } else if (SelectRoom.this.easybutton.isVisible()) {
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        }
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.button_skin);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        try {
                            SelectRoom.this.mMP.reset();
                            SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                            SelectRoom.this.mMP.setLooping(true);
                            SelectRoom.this.mMP.prepare();
                            SelectRoom.this.mMP.start();
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                        break;
                    case 5:
                        if (SelectRoom.this.check != null && SelectRoom.this.check.isVisible()) {
                            SelectRoom.this.hostnumber++;
                            if (SelectRoom.this.hostnumber >= SelectRoom.this.host.size()) {
                                Toast.makeText(SelectRoom.this, "Download failed. Please try again later!", 1).show();
                                if (SelectRoom.this.downloadthread != null) {
                                    if (SelectRoom.this.downloadthread.isAlive()) {
                                        SelectRoom.this.downloadthread.interrupt();
                                    }
                                    SelectRoom.this.downloadthread = null;
                                }
                                if (SelectRoom.this.client != null) {
                                    SelectRoom.this.client.getConnectionManager().shutdown();
                                    SelectRoom.this.client = null;
                                }
                                if (SelectRoom.this.client_test != null) {
                                    SelectRoom.this.client_test.getConnectionManager().shutdown();
                                    SelectRoom.this.client_test = null;
                                }
                                SelectRoom.this.hostnumber = 0;
                                SelectRoom.this.check.setVisible(false);
                                SelectRoom.this.text.setAlpha(1.0f);
                                SelectRoom.this.downloadbarbackground.setVisible(false);
                                SelectRoom.this.downloadbar.setVisible(false);
                                SelectRoom.this.downloadtext.setVisible(false);
                                if (SelectRoom.this.hardbutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                                } else if (SelectRoom.this.normalbutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                                } else if (SelectRoom.this.easybutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                                }
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.button_skin);
                                SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                                try {
                                    SelectRoom.this.mMP.reset();
                                    SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                    SelectRoom.this.mMP.setLooping(true);
                                    SelectRoom.this.mMP.prepare();
                                    SelectRoom.this.mMP.start();
                                } catch (IOException e2) {
                                    e2.printStackTrace();
                                }
                            } else {
                                if (SelectRoom.this.downloadthread != null) {
                                    if (SelectRoom.this.downloadthread.isAlive()) {
                                        SelectRoom.this.downloadthread.interrupt();
                                    }
                                    SelectRoom.this.downloadthread = null;
                                }
                                SelectRoom.this.downloadthread = new Thread() { // from class: com.kestrel.BBVP.SelectRoom.1.1
                                    @Override // java.lang.Thread, java.lang.Runnable
                                    public void run() {
                                        SelectRoom.this.doDownloadTheFile_test(String.valueOf((String) SelectRoom.this.host.get(SelectRoom.this.hostnumber)) + "mv" + PublicData.musicID + "/mv.km", Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/", "mv.km");
                                    }
                                };
                                SelectRoom.this.downloadthread.start();
                            }
                        }
                        break;
                    case 6:
                        Toast.makeText(SelectRoom.this, "No networking, Please connection Internet and try again", 1).show();
                        if (SelectRoom.this.downloadthread != null) {
                            if (SelectRoom.this.downloadthread.isAlive()) {
                                SelectRoom.this.downloadthread.interrupt();
                            }
                            SelectRoom.this.downloadthread = null;
                        }
                        SelectRoom.this.check.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                        SelectRoom.this.downloadbarbackground.setVisible(false);
                        SelectRoom.this.downloadbar.setVisible(false);
                        SelectRoom.this.downloadtext.setVisible(false);
                        if (SelectRoom.this.hardbutton.isVisible()) {
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        } else if (SelectRoom.this.normalbutton.isVisible()) {
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        } else if (SelectRoom.this.easybutton.isVisible()) {
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        }
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.button_skin);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        try {
                            SelectRoom.this.mMP.reset();
                            SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                            SelectRoom.this.mMP.setLooping(true);
                            SelectRoom.this.mMP.prepare();
                            SelectRoom.this.mMP.start();
                        } catch (IOException e3) {
                            e3.printStackTrace();
                        }
                        break;
                    case 7:
                        if (SelectRoom.this.check != null && SelectRoom.this.check.isVisible()) {
                            SelectRoom.this.hostnumber++;
                            if (SelectRoom.this.hostnumber >= SelectRoom.this.host.size()) {
                                Toast.makeText(SelectRoom.this, "Check data is failed, Please try again later!", 1).show();
                                if (SelectRoom.this.downloadthread != null) {
                                    if (SelectRoom.this.downloadthread.isAlive()) {
                                        SelectRoom.this.downloadthread.interrupt();
                                    }
                                    SelectRoom.this.downloadthread = null;
                                }
                                SelectRoom.this.hostnumber = 0;
                                SelectRoom.this.check.setVisible(false);
                                SelectRoom.this.text.setAlpha(1.0f);
                                SelectRoom.this.downloadbarbackground.setVisible(false);
                                SelectRoom.this.downloadbar.setVisible(false);
                                SelectRoom.this.downloadtext.setVisible(false);
                                if (SelectRoom.this.hardbutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                                } else if (SelectRoom.this.normalbutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                                } else if (SelectRoom.this.easybutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                                }
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.button_skin);
                                SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                                try {
                                    SelectRoom.this.mMP.reset();
                                    SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                    SelectRoom.this.mMP.setLooping(true);
                                    SelectRoom.this.mMP.prepare();
                                    SelectRoom.this.mMP.start();
                                } catch (IOException e4) {
                                    e4.printStackTrace();
                                }
                            } else {
                                new Thread() { // from class: com.kestrel.BBVP.SelectRoom.1.2
                                    @Override // java.lang.Thread, java.lang.Runnable
                                    public void run() {
                                        try {
                                            SelectRoom.this.Checkfile(String.valueOf((String) SelectRoom.this.host.get(SelectRoom.this.hostnumber)) + "mv" + PublicData.musicID + "/" + PublicData.mode + ".btm", Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/", String.valueOf(PublicData.mode) + ".btm");
                                        } catch (IOException e5) {
                                            e5.printStackTrace();
                                        }
                                    }
                                }.start();
                            }
                        }
                        break;
                }
            }
            super.handleMessage(msg);
        }
    };
    private MediaPlayer mMP = new MediaPlayer();
    private boolean scoll = false;
    private ArrayList<Integer> easy = new ArrayList<>();
    private ArrayList<Integer> normal = new ArrayList<>();
    private ArrayList<Integer> hard = new ArrayList<>();
    private ArrayList<Boolean> season = new ArrayList<>();
    private long downLoadFileSize = 0;
    private int level = 0;
    private float[][] starcolor = {new float[]{0.0f, 1.0f, 0.0f}, new float[]{0.0f, 0.6f, 1.0f}, new float[]{1.0f, 0.0f, 0.0f}};
    private String base64EncodedPublicKey = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAtg/mDWOTklD/2aClrH8QXdiQzW8VASKp7gGEQ7re7kgYtfDa1klxX3c+ApiRvumNdJ5iA6Pb9M4+OOr4QKCHo20TJ0IMU8wxE5BUQndATL8UH0YS2/UBWyXTuAeRGTYeHja/+I46LhMvPuYxrGsyu7KEslpGzOGayZRdEs1uMM/kMtsMC2BWZEjGWfAGoUpcMVzyfbwqyr8bJ5GjCe08psxIFX9vNxVgyucZ2Bc+hvfos8HIjg0MxiduW/uH+5Ripz0M4bzUkCas94nzBdNF5AfxQdl7uMrD0iM5DGy842t4rFZN2X/2XWdXZ5CcIV2zE/pbT2FafRSfLUNoK52S0QIDAQAB";
    private boolean iap_is_ok = false;
    private String sku = "android.test.purchased";
    private ArrayList<TextureRegion> sbackgroundTextures = new ArrayList<>();
    private ArrayList<TextureRegion> siconTextures = new ArrayList<>();
    private ArrayList<TextureRegion> secretTextures = new ArrayList<>();
    private ArrayList<TextureRegion> secretTextures2 = new ArrayList<>();
    private ArrayList<Sprite> iconla = new ArrayList<>();
    private ArrayList<Sprite> secretbackground = new ArrayList<>();
    private ArrayList<Sprite> secreticon = new ArrayList<>();
    private ArrayList<Sprite> star = new ArrayList<>();
    private final int[] secretnum = {0, 0, 1, 2, 3, 0, 0, 4, 4, 5, 6, 7, 4, 4, 8, 8, 9, 10, 8, 8, 8};
    private final String TAG = "BeatBeatVocaloidPlus";
    private int REQUEST_LEADERBOARD = 1002;
    private ArrayList<String> host = new ArrayList<>();
    private int hostnumber = 0;
    private boolean canback = false;
    private boolean stop = false;
    private Thread downloadthread = null;

    @SuppressLint({"HandlerLeak"})
    Handler iapHandler = new Handler() { // from class: com.kestrel.BBVP.SelectRoom.2
        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            switch (msg.what) {
                case 0:
                    if (SelectRoom.this.iap_is_ok) {
                        SelectRoom.this.mHelper.flagEndAsync();
                        SelectRoom.this.mHelper.launchPurchaseFlow(SelectRoom.this, "season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()), 10001, SelectRoom.this.mPurchaseFinishedListener);
                    } else {
                        SelectRoom.this.showMessage(SelectRoom.this.getResources().getString(R.string.WARNING).toString(), SelectRoom.this.getResources().getString(R.string.MESSAGE).toString());
                    }
                    break;
                case 1:
                    if (SelectRoom.this.iap_is_ok) {
                        SelectRoom.this.mHelper.flagEndAsync();
                        SelectRoom.this.mHelper.launchPurchaseFlow(SelectRoom.this, SelectRoom.this.sku, 10001, SelectRoom.this.mPurchaseFinishedListener);
                    } else {
                        SelectRoom.this.showMessage(SelectRoom.this.getResources().getString(R.string.WARNING).toString(), SelectRoom.this.getResources().getString(R.string.MESSAGE).toString());
                    }
                    break;
            }
        }
    };
    IabHelper.OnIabPurchaseFinishedListener mPurchaseFinishedListener = new IabHelper.OnIabPurchaseFinishedListener() { // from class: com.kestrel.BBVP.SelectRoom.3
        @Override // com.kestrel.BBVP.iap.IabHelper.OnIabPurchaseFinishedListener
        public void onIabPurchaseFinished(IabResult result, Purchase purchase) {
            Log.d("BeatBeatVocaloidPlus", "Purchase finished: " + result + ", purchase: " + purchase);
            if (!result.isFailure()) {
                Log.d("BeatBeatVocaloidPlus", "Purchase successful.");
                if (!purchase.getSku().equals("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()))) {
                    if (purchase.getSku().equals(SelectRoom.this.sku)) {
                        PublicData.checkpay = false;
                        SelectRoom.this.mHelper.consumeAsync(purchase, SelectRoom.this.mConsumeFinishedListener);
                        return;
                    }
                    return;
                }
                PublicData.checkpay = false;
                SharedPreferences score = SelectRoom.this.getSharedPreferences("", 0);
                SharedPreferences.Editor editor = score.edit();
                editor.putBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()), true);
                editor.commit();
                SelectRoom.this.activate.setVisible(false);
                SelectRoom.this.seasontext.setVisible(false);
                SelectRoom.this.activate.setIgnoreUpdate(true);
                SelectRoom.this.seasontext.setIgnoreUpdate(true);
                SelectRoom.this.season.set(PublicData.belong.get(PublicData.musicID).intValue(), true);
            }
        }
    };
    IabHelper.QueryInventoryFinishedListener mGotInventoryListener = new IabHelper.QueryInventoryFinishedListener() { // from class: com.kestrel.BBVP.SelectRoom.4
        @Override // com.kestrel.BBVP.iap.IabHelper.QueryInventoryFinishedListener
        public void onQueryInventoryFinished(IabResult result, Inventory inventory) {
            Log.d("BeatBeatVocaloidPlus", "Query inventory finished.");
            if (!result.isFailure()) {
                Log.d("BeatBeatVocaloidPlus", "Query inventory was successful.");
                SharedPreferences score = SelectRoom.this.getSharedPreferences("", 0);
                SharedPreferences.Editor editor = score.edit();
                for (int i = 0; i < PublicData.BBVPseason.size(); i++) {
                    if (inventory.hasPurchase("season" + String.valueOf(i)) && !((Boolean) SelectRoom.this.season.get(i)).booleanValue()) {
                        PublicData.checkpay = false;
                        editor.putBoolean("season" + String.valueOf(i), true);
                        editor.commit();
                        SelectRoom.this.season.set(i, true);
                        if (i == PublicData.musicID) {
                            SelectRoom.this.activate.setVisible(false);
                            SelectRoom.this.seasontext.setVisible(false);
                            SelectRoom.this.activate.setIgnoreUpdate(true);
                            SelectRoom.this.seasontext.setIgnoreUpdate(true);
                        }
                    } else if (i == 0) {
                        editor.putBoolean("season" + String.valueOf(i), true);
                        editor.commit();
                        SelectRoom.this.season.set(i, true);
                        if (i == PublicData.musicID) {
                            SelectRoom.this.activate.setVisible(false);
                            SelectRoom.this.seasontext.setVisible(false);
                            SelectRoom.this.activate.setIgnoreUpdate(true);
                            SelectRoom.this.seasontext.setIgnoreUpdate(true);
                        }
                    } else {
                        editor.putBoolean("season" + String.valueOf(i), false);
                        editor.commit();
                        SelectRoom.this.season.set(i, false);
                        if (i == PublicData.musicID) {
                            SelectRoom.this.activate.setVisible(true);
                            SelectRoom.this.seasontext.setVisible(true);
                            SelectRoom.this.activate.setIgnoreUpdate(false);
                            SelectRoom.this.seasontext.setIgnoreUpdate(false);
                        }
                    }
                }
                if (inventory.hasPurchase(SelectRoom.this.sku)) {
                    Purchase purchase = inventory.getPurchase(SelectRoom.this.sku);
                    SelectRoom.this.mHelper.consumeAsync(purchase, SelectRoom.this.mConsumeFinishedListener);
                }
            }
        }
    };
    IabHelper.OnConsumeFinishedListener mConsumeFinishedListener = new IabHelper.OnConsumeFinishedListener() { // from class: com.kestrel.BBVP.SelectRoom.5
        @Override // com.kestrel.BBVP.iap.IabHelper.OnConsumeFinishedListener
        public void onConsumeFinished(Purchase purchase, IabResult result) {
            Log.d("BeatBeatVocaloidPlus", "Consumption finished. Purchase: " + purchase + ", result: " + result);
            if (result.isSuccess() && purchase.getSku().equals(SelectRoom.this.sku)) {
                SharedPreferences score = SelectRoom.this.getSharedPreferences("", 0);
                SharedPreferences.Editor editor = score.edit();
                editor.putBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()), true);
                editor.commit();
                SelectRoom.this.activate.setVisible(false);
                SelectRoom.this.seasontext.setVisible(false);
                SelectRoom.this.activate.setIgnoreUpdate(true);
                SelectRoom.this.seasontext.setIgnoreUpdate(true);
                SelectRoom.this.season.set(PublicData.belong.get(PublicData.musicID).intValue(), true);
            }
        }
    };

    public void init(Context ctx) {
        mContext = ctx;
        this.mDefaultHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(this);
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public void onLoadComplete() {
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity, org.anddev.andengine.ui.activity.BaseGameActivity
    protected void onSetContentView() {
        DisplayMetrics metric = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(metric);
        setContentView(R.layout.text);
        this.mRenderSurfaceView = (RenderSurfaceView) findViewById(R.id.selectroomview);
        this.mRenderSurfaceView.setRenderer(this.mEngine);
        this.text = (TextView) findViewById(R.id.textView);
        this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public Engine onLoadEngine() {
        this.mBoundChaseCamera = new Camera(0.0f, 0.0f, 800.0f, 480.0f);
        Engine engine = new Engine(new EngineOptions(true, EngineOptions.ScreenOrientation.LANDSCAPE, new RatioResolutionPolicy(800.0f, 480.0f), this.mBoundChaseCamera).setNeedsMusic(true).setNeedsSound(true));
        try {
            if (MultiTouch.isSupported(this)) {
                engine.setTouchController(new MultiTouchController());
                MultiTouch.isSupportedDistinct(this);
            } else {
                Toast.makeText(this, "Sorry your device does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations.", 1).show();
            }
        } catch (MultiTouchException e) {
            Toast.makeText(this, "Sorry your Android Version does NOT support MultiTouch!\n\n(Falling back to SingleTouch.)\n\nControls are placed at different vertical locations.", 1).show();
        }
        return engine;
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public void onLoadResources() {
        if (PublicData.musicname.size() != 0) {
            for (int i = 0; i < PublicData.musicname.size(); i++) {
                FileBitmapTextureAtlasSource source = new FileBitmapTextureAtlasSource(new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + i + "/background.kg"));
                BitmapTextureAtlas texture = new BitmapTextureAtlas(512, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
                this.sbackgroundTextures.add(BitmapTextureAtlasTextureRegionFactory.createFromSource(texture, source, 0, 0));
                this.mEngine.getTextureManager().loadTexture(texture);
                FileBitmapTextureAtlasSource icon = new FileBitmapTextureAtlasSource(new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + i + "/icon.kg"));
                BitmapTextureAtlas texture2 = new BitmapTextureAtlas(512, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
                this.siconTextures.add(BitmapTextureAtlasTextureRegionFactory.createFromSource(texture2, icon, 0, 0));
                this.mEngine.getTextureManager().loadTexture(texture2);
            }
        }
        BitmapTextureAtlasTextureRegionFactory.setAssetBasePath("gfx/");
        MusicFactory.setAssetBasePath("mfx/");
        SoundFactory.setAssetBasePath("mfx/");
        this.mscene = new BitmapTextureAtlas(2048, 2048, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.sceneTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "basebackground.png", 0, 0);
        this.hardTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "hard.png", 0, 482);
        this.normalTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "normal.png", 71, 482);
        this.easyTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "easy.png", 142, 482);
        this.randomTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "ranking.png", 213, 482);
        this.starTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "star.png", 380, 482);
        this.arrowTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "arrow.png", WalletConstants.ERROR_CODE_AUTHENTICATION_FAILURE, 482);
        this.activateTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "activate.png", 468, 482);
        this.startTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "selectbutton.png", 778, 482);
        this.selectTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "selectmode.png", 1031, 482);
        this.rightTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "confrom.png", 1109, 482);
        this.autoplayTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "autobutton.png", 1142, 482);
        this.skinbutton = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "skinbutton.png", 1273, 482);
        this.skin = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "skin.png", 1344, 482);
        this.downloadbarbackgroundTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "downloadbarbackground.png", 0, 575);
        this.downloadbarTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "downloadbar.png", 120, 575);
        this.buttonselect = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "buttonselect.png", 232, 575);
        this.little_glass = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "little_glass.png", 867, 575);
        this.little_wood = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "little_wood.png", 938, 575);
        this.little_metal = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "little_metal.png", 1009, 575);
        this.little_whiteware = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "little_whiteware.png", 1080, 575);
        this.little_gold = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mscene, this, "little_gold.png", 1151, 575);
        this.msecret = new BitmapTextureAtlas(512, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.b0TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b0.png", 0, 0);
        this.secretTextures.add(this.b0TextureRegion);
        this.b1TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b1.png", 58, 0);
        this.secretTextures.add(this.b1TextureRegion);
        this.b2TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b2.png", 116, 0);
        this.secretTextures.add(this.b2TextureRegion);
        this.b3TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b3.png", 174, 0);
        this.secretTextures.add(this.b3TextureRegion);
        this.b4TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b4.png", 232, 0);
        this.secretTextures.add(this.b4TextureRegion);
        this.b5TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b5.png", 290, 0);
        this.secretTextures.add(this.b5TextureRegion);
        this.b6TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b6.png", 348, 0);
        this.secretTextures.add(this.b6TextureRegion);
        this.b7TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b7.png", WalletConstants.ERROR_CODE_SPENDING_LIMIT_EXCEEDED, 0);
        this.secretTextures.add(this.b7TextureRegion);
        this.b8TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b8.png", 0, 80);
        this.secretTextures.add(this.b8TextureRegion);
        this.b9TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b9.png", 58, 80);
        this.secretTextures.add(this.b9TextureRegion);
        this.b10TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/b10.png", 116, 80);
        this.secretTextures.add(this.b10TextureRegion);
        this.i0TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i0.png", 0, 160);
        this.secretTextures2.add(this.i0TextureRegion);
        this.i1TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i1.png", 43, 160);
        this.secretTextures2.add(this.i1TextureRegion);
        this.i2TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i2.png", 86, 160);
        this.secretTextures2.add(this.i2TextureRegion);
        this.i3TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i3.png", 129, 160);
        this.secretTextures2.add(this.i3TextureRegion);
        this.i4TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i4.png", 172, 160);
        this.secretTextures2.add(this.i4TextureRegion);
        this.i5TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i5.png", 215, 160);
        this.secretTextures2.add(this.i5TextureRegion);
        this.i6TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i6.png", 258, 160);
        this.secretTextures2.add(this.i6TextureRegion);
        this.i7TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i7.png", 301, 160);
        this.secretTextures2.add(this.i7TextureRegion);
        this.i8TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i8.png", 344, 160);
        this.secretTextures2.add(this.i8TextureRegion);
        this.i9TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i9.png", 387, 160);
        this.secretTextures2.add(this.i9TextureRegion);
        this.i10TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.msecret, this, "secret/i10.png", 430, 80);
        this.secretTextures2.add(this.i10TextureRegion);
        this.mcheck = new BitmapTextureAtlas(1024, 256, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onbutton = new AssetBitmapTextureAtlasSource(this, "gfx/download.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mcheck, new TransparentBitmapTextureAtlasSource(1024, 256), 0, 0);
        this.checkTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mcheck, onbutton, 0, 0, 4, 1);
        this.nameBitmap = new BitmapTextureAtlas(1024, 1024, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.nameBitmap, new TransparentBitmapTextureAtlasSource(1024, 1024), 0, 0);
        this.namefont = new Font(this.nameBitmap, Typeface.create(Typeface.DEFAULT_BOLD, 0), 30.0f, true, -1);
        this.seasonBitmap = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.seasonBitmap, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.seasonfont = new Font(this.seasonBitmap, Typeface.create(Typeface.DEFAULT_BOLD, 0), 30.0f, true, -1);
        this.mFont = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mFont, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.mscoreFont = new Font(this.mFont, Typeface.create(Typeface.DEFAULT, 1), 21.0f, true, -1);
        this.mDFont = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mDFont, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.mdownloadFont = new Font(this.mDFont, Typeface.create(Typeface.DEFAULT, 1), 11.0f, true, -1);
        this.mEngine.getTextureManager().loadTextures(this.mscene, this.nameBitmap, this.mFont, this.mcheck, this.seasonBitmap, this.msecret, this.mDFont);
        this.mEngine.getFontManager().loadFonts(this.namefont, this.mscoreFont, this.seasonfont, this.mdownloadFont);
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public Scene onLoadScene() {
        this.mdownloadFont.prepareLetters("1234567890%".toCharArray());
        init(getApplicationContext());
        PublicData.reset();
        mContext = this;
        this.mEngine.registerUpdateHandler(new FPSLogger());
        this._scene = new Scene();
        SharedPreferences mapsinformation = getSharedPreferences("", 0);
        final SharedPreferences.Editor editor = mapsinformation.edit();
        PublicData.button = mapsinformation.getString("buttonskin", "glass");
        for (int i = 0; i < 100; i++) {
            this.season.add(Boolean.valueOf(mapsinformation.getBoolean("season" + String.valueOf(i), false)));
            String h = mapsinformation.getString("host" + String.valueOf(i), "");
            if (h != "") {
                this.host.add(h);
            }
        }
        for (int s = 0; s < 17; s++) {
            int se = mapsinformation.getInt("mv" + String.valueOf(s) + "easy", 0);
            int sn = mapsinformation.getInt("mv" + String.valueOf(s) + "normal", 0);
            int sh = mapsinformation.getInt("mv" + String.valueOf(s) + "hard", 0);
            if (se != 0) {
                editor.putInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(s).intValue()) + "music" + String.valueOf(s % 8) + "easyscore", se);
                editor.remove("mv" + String.valueOf(s) + "easy");
            }
            if (sn != 0) {
                editor.putInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(s).intValue()) + "music" + String.valueOf(s % 8) + "normalscore", sn);
                editor.remove("mv" + String.valueOf(s) + "normal");
            }
            if (sh != 0) {
                editor.putInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(s).intValue()) + "music" + String.valueOf(s % 8) + "hardscore", sh);
                editor.remove("mv" + String.valueOf(s) + "hard");
            }
            editor.commit();
        }
        if (!this.season.get(0).booleanValue()) {
            this.season.set(0, true);
            editor.putBoolean("season0", true);
            editor.commit();
        }
        Sprite scene = new Sprite(0.0f, 480 - this.sceneTextureRegion.getHeight(), this.sceneTextureRegion);
        scene.setZIndex(3);
        this._scene.attachChild(scene);
        if (PublicData.mode.equals("easy")) {
            this.level = PublicData.easy.get(PublicData.musicID).intValue();
        } else if (PublicData.mode.equals("normal")) {
            this.level = PublicData.normal.get(PublicData.musicID).intValue();
        } else if (PublicData.mode.equals("hard")) {
            this.level = PublicData.hard.get(PublicData.musicID).intValue();
        }
        this.background = new Sprite(0.0f, 0.0f, 800.0f, 480.0f, this.sbackgroundTextures.get(PublicData.musicID));
        this.background.setZIndex(0);
        this._scene.attachChild(this.background);
        this.icon = new Sprite(110.0f, 100.0f, this.siconTextures.get(PublicData.musicID));
        this.icon.setZIndex(4);
        this._scene.attachChild(this.icon);
        float x = 400.0f;
        for (int i2 = 0; i2 < PublicData.musicname.size(); i2++) {
            this.easy.add(Integer.valueOf(mapsinformation.getInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(i2).intValue()) + "music" + String.valueOf(i2 % 8) + "easyscore", 0)));
            this.normal.add(Integer.valueOf(mapsinformation.getInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(i2).intValue()) + "music" + String.valueOf(i2 % 8) + "normalscore", 0)));
            this.hard.add(Integer.valueOf(mapsinformation.getInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(i2).intValue()) + "music" + String.valueOf(i2 % 8) + "hardscore", 0)));
            Sprite icon = new Sprite(800.0f, 480.0f, this.siconTextures.get(i2));
            icon.setZIndex(2);
            icon.setScaleCenter(icon.getWidth() / 2.0f, icon.getHeight());
            icon.setScale(0.35f);
            icon.setPosition(x - (icon.getWidth() / 2.0f), (480.0f - icon.getHeight()) - 3.0f);
            this.iconla.add(icon);
            this.entity.attachChild(icon);
            x += 110.0f;
            if (i2 != 0 && i2 % 8 == 0) {
                for (int p = 0; p < 21; p++) {
                    int sx = p % 7;
                    int sy = p / 7;
                    if ((sy != 0 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(i2).intValue()) + "music" + String.valueOf(sx + 1) + "easy", false)) && ((sy != 1 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(i2).intValue()) + "music" + String.valueOf(sx + 1) + "normal", false)) && (sy != 2 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(i2).intValue()) + "music" + String.valueOf(sx + 1) + "hard", false)))) {
                        Sprite si = new Sprite((sx * 14.999949f) + icon.getX() + ((icon.getWidth() / 2.0f) - ((icon.getWidth() / 2.0f) * 0.35f)), (sy * 21.0f) + icon.getY() + (icon.getHeight() - (icon.getHeight() * 0.35f)), this.secretTextures2.get(this.secretnum[p]));
                        si.setScaleCenter(0.0f, 0.0f);
                        si.setScale(0.35f);
                        si.setZIndex(2);
                        this.entity.attachChild(si);
                    }
                }
            }
        }
        for (int i3 = 0; i3 < 21; i3++) {
            int sx2 = i3 % 7;
            int sy2 = i3 / 7;
            Sprite sb = new Sprite(114.285f * sx2, sy2 * 160, this.secretTextures.get(this.secretnum[i3]));
            sb.setScaleCenter(0.0f, 0.0f);
            sb.setScale(2.0f);
            sb.setZIndex(1);
            sb.setVisible(false);
            sb.setIgnoreUpdate(true);
            this.secretbackground.add(sb);
            this._scene.attachChild(sb);
            Sprite si2 = new Sprite((sx2 * 42.857f) + 110.0f, (sy2 * 60) + 100, this.secretTextures2.get(this.secretnum[i3]));
            si2.setZIndex(5);
            si2.setVisible(false);
            si2.setIgnoreUpdate(true);
            this.secreticon.add(si2);
            this._scene.attachChild(si2);
        }
        this.leftarrow = new Sprite(0.0f, (240 - (this.arrowTextureRegion.getHeight() / 2)) - 20, this.arrowTextureRegion.deepCopy()) { // from class: com.kestrel.BBVP.SelectRoom.6
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (getUserData() == "ok" && !SelectRoom.this.scoll) {
                            setScale(0.9f);
                            break;
                        }
                        break;
                    case 1:
                        if (getUserData() == "ok" && !SelectRoom.this.scoll) {
                            setScale(1.0f);
                            PublicData.musicID++;
                            if (PublicData.musicID == SelectRoom.this.iconla.size() - 1) {
                                SelectRoom.this.leftarrow.setVisible(false);
                                SelectRoom.this.leftarrow.setUserData(null);
                            }
                            SelectRoom.this.rightarrow.setVisible(true);
                            SelectRoom.this.rightarrow.setUserData("ok");
                            SelectRoom.this.entity.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.SelectRoom.6.1
                                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                                }

                                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                                }
                            }, new MoveXModifier(0.2f, SelectRoom.this.entity.getX(), 0.0f - (((((Sprite) SelectRoom.this.iconla.get(PublicData.musicID)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(PublicData.musicID)).getX()) - 400.0f))));
                            if (PublicData.mode.equals("easy")) {
                                SelectRoom.this.level = PublicData.easy.get(PublicData.musicID).intValue();
                            } else if (PublicData.mode.equals("normal")) {
                                SelectRoom.this.level = PublicData.normal.get(PublicData.musicID).intValue();
                            } else if (PublicData.mode.equals("hard")) {
                                SelectRoom.this.level = PublicData.hard.get(PublicData.musicID).intValue();
                            }
                            for (int i4 = 0; i4 < SelectRoom.this.star.size(); i4++) {
                                Sprite s2 = (Sprite) SelectRoom.this.star.get(i4);
                                if (i4 >= SelectRoom.this.level) {
                                    s2.setVisible(false);
                                    s2.setIgnoreUpdate(true);
                                } else {
                                    s2.setVisible(true);
                                    s2.setIgnoreUpdate(false);
                                }
                            }
                            SelectRoom.this.easyscore.setText(String.valueOf(SelectRoom.this.easy.get(PublicData.musicID)));
                            SelectRoom.this.easyscore.setPosition((800.0f - SelectRoom.this.easyscore.getWidth()) - 87.0f, 85.0f);
                            SelectRoom.this.normalscore.setText(String.valueOf(SelectRoom.this.normal.get(PublicData.musicID)));
                            SelectRoom.this.normalscore.setPosition((800.0f - SelectRoom.this.normalscore.getWidth()) - 87.0f, 135.0f);
                            SelectRoom.this.hardscore.setText(String.valueOf(SelectRoom.this.hard.get(PublicData.musicID)));
                            SelectRoom.this.hardscore.setPosition((800.0f - SelectRoom.this.hardscore.getWidth()) - 87.0f, 185.0f);
                            if (PublicData.musicID == 0 || PublicData.musicID % 8 != 0) {
                                SelectRoom.this.name.reset();
                                SelectRoom.this.name.setText(PublicData.musicname.get(PublicData.musicID));
                                SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                if (SelectRoom.this.name.getWidth() > 300.0f) {
                                    SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                } else {
                                    SelectRoom.this.name.setScale(1.0f);
                                }
                                SelectRoom.this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
                                SelectRoom.this.randombutton.setVisible(true);
                                SelectRoom.this.text.setVisibility(0);
                                try {
                                    SelectRoom.this.mMP.reset();
                                    SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                    SelectRoom.this.mMP.setLooping(true);
                                    SelectRoom.this.mMP.prepare();
                                    SelectRoom.this.mMP.start();
                                } catch (IOException e) {
                                    e.printStackTrace();
                                }
                                for (int i5 = 0; i5 < 21; i5++) {
                                    ((Sprite) SelectRoom.this.secretbackground.get(i5)).setVisible(false);
                                    ((Sprite) SelectRoom.this.secreticon.get(i5)).setVisible(false);
                                    ((Sprite) SelectRoom.this.secretbackground.get(i5)).setIgnoreUpdate(true);
                                    ((Sprite) SelectRoom.this.secreticon.get(i5)).setIgnoreUpdate(true);
                                }
                            } else {
                                SharedPreferences mapsinformation2 = SelectRoom.this.getSharedPreferences("", 0);
                                if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "unlock", false)) {
                                    SelectRoom.this.mMP.stop();
                                    SelectRoom.this.name.reset();
                                    SelectRoom.this.name.setText("????");
                                    SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                    SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                    if (SelectRoom.this.name.getWidth() > 300.0f) {
                                        SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                    } else {
                                        SelectRoom.this.name.setScale(1.0f);
                                    }
                                    SelectRoom.this.text.setVisibility(4);
                                    SelectRoom.this.randombutton.setVisible(false);
                                } else {
                                    SelectRoom.this.name.reset();
                                    SelectRoom.this.name.setText(PublicData.musicname.get(PublicData.musicID));
                                    SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                    SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                    if (SelectRoom.this.name.getWidth() > 300.0f) {
                                        SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                    } else {
                                        SelectRoom.this.name.setScale(1.0f);
                                    }
                                    SelectRoom.this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
                                    try {
                                        SelectRoom.this.mMP.reset();
                                        SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                        SelectRoom.this.mMP.setLooping(true);
                                        SelectRoom.this.mMP.prepare();
                                        SelectRoom.this.mMP.start();
                                    } catch (IOException e2) {
                                        e2.printStackTrace();
                                    }
                                }
                                for (int i6 = 0; i6 < 7; i6++) {
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i6 + 1) + "easy", false)) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6)).setVisible(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6)).setVisible(true);
                                    }
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i6 + 1) + "normal", false)) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6 + 7)).setVisible(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6 + 7)).setVisible(true);
                                    }
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i6 + 1) + "hard", false)) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6 + 14)).setVisible(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6 + 14)).setVisible(true);
                                    }
                                }
                            }
                            if (!((Boolean) SelectRoom.this.season.get(PublicData.belong.get(PublicData.musicID).intValue())).booleanValue()) {
                                SelectRoom.this.activate.setVisible(true);
                                SelectRoom.this.seasontext.setText("SEASON " + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()));
                                SelectRoom.this.seasontext.setVisible(true);
                            } else {
                                SelectRoom.this.activate.setVisible(false);
                                SelectRoom.this.seasontext.setVisible(false);
                                SelectRoom.this.activate.setIgnoreUpdate(true);
                                SelectRoom.this.seasontext.setIgnoreUpdate(true);
                            }
                            SelectRoom.this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.6.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    SelectRoom.this.background.setIgnoreUpdate(true);
                                    SelectRoom.this._scene.detachChild(SelectRoom.this.background);
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.background.getVertexBuffer());
                                    SelectRoom.this.background = null;
                                    SelectRoom.this.icon.setIgnoreUpdate(true);
                                    SelectRoom.this._scene.detachChild(SelectRoom.this.icon);
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.icon.getVertexBuffer());
                                    SelectRoom.this.icon = null;
                                    SelectRoom.this.background = new Sprite(0.0f, 0.0f, 800.0f, 480.0f, (TextureRegion) SelectRoom.this.sbackgroundTextures.get(PublicData.musicID));
                                    SelectRoom.this.background.setZIndex(0);
                                    SelectRoom.this._scene.attachChild(SelectRoom.this.background);
                                    SelectRoom.this.icon = new Sprite(110.0f, 100.0f, (TextureRegion) SelectRoom.this.siconTextures.get(PublicData.musicID));
                                    SelectRoom.this.icon.setZIndex(4);
                                    SelectRoom.this._scene.attachChild(SelectRoom.this.icon);
                                    SelectRoom.this._scene.sortChildren();
                                }
                            });
                            break;
                        }
                        break;
                }
                return true;
            }
        };
        this.leftarrow.setFlippedHorizontal(true);
        this.leftarrow.setZIndex(3);
        this.leftarrow.registerEntityModifier(new LoopEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.5f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f), new AlphaModifier(0.5f, 0.0f, 1.0f)))));
        this._scene.attachChild(this.leftarrow);
        this._scene.registerTouchArea(this.leftarrow);
        this.rightarrow = new Sprite(800 - this.arrowTextureRegion.getWidth(), (240 - (this.arrowTextureRegion.getHeight() / 2)) - 20, this.arrowTextureRegion.deepCopy()) { // from class: com.kestrel.BBVP.SelectRoom.7
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (getUserData() == "ok" && !SelectRoom.this.scoll) {
                            setScale(0.9f);
                            break;
                        }
                        break;
                    case 1:
                        if (getUserData() == "ok" && !SelectRoom.this.scoll) {
                            setScale(1.0f);
                            PublicData.musicID--;
                            if (PublicData.musicID == 0) {
                                SelectRoom.this.rightarrow.setVisible(false);
                                SelectRoom.this.rightarrow.setUserData(null);
                            }
                            SelectRoom.this.leftarrow.setVisible(true);
                            SelectRoom.this.leftarrow.setUserData("ok");
                            SelectRoom.this.entity.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.SelectRoom.7.1
                                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                                }

                                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                                }
                            }, new MoveXModifier(0.2f, SelectRoom.this.entity.getX(), 0.0f - (((((Sprite) SelectRoom.this.iconla.get(PublicData.musicID)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(PublicData.musicID)).getX()) - 400.0f))));
                            if (PublicData.mode.equals("easy")) {
                                SelectRoom.this.level = PublicData.easy.get(PublicData.musicID).intValue();
                            } else if (PublicData.mode.equals("normal")) {
                                SelectRoom.this.level = PublicData.normal.get(PublicData.musicID).intValue();
                            } else if (PublicData.mode.equals("hard")) {
                                SelectRoom.this.level = PublicData.hard.get(PublicData.musicID).intValue();
                            }
                            for (int i4 = 0; i4 < SelectRoom.this.star.size(); i4++) {
                                Sprite s2 = (Sprite) SelectRoom.this.star.get(i4);
                                if (i4 >= SelectRoom.this.level) {
                                    s2.setVisible(false);
                                    s2.setIgnoreUpdate(true);
                                } else {
                                    s2.setVisible(true);
                                }
                            }
                            SelectRoom.this.easyscore.setText(String.valueOf(SelectRoom.this.easy.get(PublicData.musicID)));
                            SelectRoom.this.easyscore.setPosition((800.0f - SelectRoom.this.easyscore.getWidth()) - 87.0f, 85.0f);
                            SelectRoom.this.normalscore.setText(String.valueOf(SelectRoom.this.normal.get(PublicData.musicID)));
                            SelectRoom.this.normalscore.setPosition((800.0f - SelectRoom.this.normalscore.getWidth()) - 87.0f, 135.0f);
                            SelectRoom.this.hardscore.setText(String.valueOf(SelectRoom.this.hard.get(PublicData.musicID)));
                            SelectRoom.this.hardscore.setPosition((800.0f - SelectRoom.this.hardscore.getWidth()) - 87.0f, 185.0f);
                            if (PublicData.musicID == 0 || PublicData.musicID % 8 != 0) {
                                SelectRoom.this.name.reset();
                                SelectRoom.this.name.setText(PublicData.musicname.get(PublicData.musicID));
                                SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                if (SelectRoom.this.name.getWidth() > 300.0f) {
                                    SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                } else {
                                    SelectRoom.this.name.setScale(1.0f);
                                }
                                SelectRoom.this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
                                try {
                                    SelectRoom.this.mMP.reset();
                                    SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                    SelectRoom.this.mMP.setLooping(true);
                                    SelectRoom.this.mMP.prepare();
                                    SelectRoom.this.mMP.start();
                                } catch (IOException e) {
                                    e.printStackTrace();
                                }
                                SelectRoom.this.randombutton.setVisible(true);
                                SelectRoom.this.text.setVisibility(0);
                                for (int i5 = 0; i5 < 21; i5++) {
                                    ((Sprite) SelectRoom.this.secretbackground.get(i5)).setVisible(false);
                                    ((Sprite) SelectRoom.this.secreticon.get(i5)).setVisible(false);
                                    ((Sprite) SelectRoom.this.secretbackground.get(i5)).setIgnoreUpdate(true);
                                    ((Sprite) SelectRoom.this.secreticon.get(i5)).setIgnoreUpdate(true);
                                }
                            } else {
                                SharedPreferences mapsinformation2 = SelectRoom.this.getSharedPreferences("", 0);
                                if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "unlock", false)) {
                                    SelectRoom.this.mMP.stop();
                                    SelectRoom.this.name.reset();
                                    SelectRoom.this.name.setText("????");
                                    SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                    SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                    if (SelectRoom.this.name.getWidth() > 300.0f) {
                                        SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                    } else {
                                        SelectRoom.this.name.setScale(1.0f);
                                    }
                                    SelectRoom.this.text.setVisibility(4);
                                    SelectRoom.this.randombutton.setVisible(false);
                                } else {
                                    SelectRoom.this.name.reset();
                                    SelectRoom.this.name.setText(PublicData.musicname.get(PublicData.musicID));
                                    SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                    SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                    if (SelectRoom.this.name.getWidth() > 300.0f) {
                                        SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                    } else {
                                        SelectRoom.this.name.setScale(1.0f);
                                    }
                                    SelectRoom.this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
                                    try {
                                        SelectRoom.this.mMP.reset();
                                        SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                        SelectRoom.this.mMP.setLooping(true);
                                        SelectRoom.this.mMP.prepare();
                                        SelectRoom.this.mMP.start();
                                    } catch (IOException e2) {
                                        e2.printStackTrace();
                                    }
                                }
                                for (int i6 = 0; i6 < 7; i6++) {
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i6 + 1) + "easy", false)) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6)).setVisible(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6)).setVisible(true);
                                    }
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i6 + 1) + "normal", false)) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6 + 7)).setVisible(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6 + 7)).setVisible(true);
                                    }
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i6 + 1) + "hard", false)) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6 + 14)).setVisible(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6 + 14)).setVisible(true);
                                    }
                                }
                            }
                            if (!((Boolean) SelectRoom.this.season.get(PublicData.belong.get(PublicData.musicID).intValue())).booleanValue()) {
                                SelectRoom.this.activate.setVisible(true);
                                SelectRoom.this.seasontext.setText("SEASON " + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()));
                                SelectRoom.this.seasontext.setVisible(true);
                            } else {
                                SelectRoom.this.activate.setVisible(false);
                                SelectRoom.this.seasontext.setVisible(false);
                                SelectRoom.this.activate.setIgnoreUpdate(true);
                                SelectRoom.this.seasontext.setIgnoreUpdate(true);
                            }
                            SelectRoom.this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.7.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    SelectRoom.this.background.setIgnoreUpdate(true);
                                    SelectRoom.this._scene.detachChild(SelectRoom.this.background);
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.background.getVertexBuffer());
                                    SelectRoom.this.background = null;
                                    SelectRoom.this.icon.setIgnoreUpdate(true);
                                    SelectRoom.this._scene.detachChild(SelectRoom.this.icon);
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.icon.getVertexBuffer());
                                    SelectRoom.this.icon = null;
                                    SelectRoom.this.background = new Sprite(0.0f, 0.0f, 800.0f, 480.0f, (TextureRegion) SelectRoom.this.sbackgroundTextures.get(PublicData.musicID));
                                    SelectRoom.this.background.setZIndex(0);
                                    SelectRoom.this._scene.attachChild(SelectRoom.this.background);
                                    SelectRoom.this.icon = new Sprite(110.0f, 100.0f, (TextureRegion) SelectRoom.this.siconTextures.get(PublicData.musicID));
                                    SelectRoom.this.icon.setZIndex(4);
                                    SelectRoom.this._scene.attachChild(SelectRoom.this.icon);
                                    SelectRoom.this._scene.sortChildren();
                                }
                            });
                            break;
                        }
                        break;
                }
                return true;
            }
        };
        this.rightarrow.setZIndex(3);
        this.rightarrow.registerEntityModifier(new LoopEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.5f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f), new AlphaModifier(0.5f, 0.0f, 1.0f)))));
        this._scene.attachChild(this.rightarrow);
        this._scene.registerTouchArea(this.rightarrow);
        if (PublicData.musicID == 0) {
            this.rightarrow.setUserData(null);
            this.rightarrow.setVisible(false);
            this.leftarrow.setUserData("ok");
            this.leftarrow.setVisible(true);
        } else if (PublicData.musicID == this.iconla.size() - 1) {
            this.leftarrow.setUserData(null);
            this.leftarrow.setVisible(false);
            this.rightarrow.setUserData("ok");
            this.rightarrow.setVisible(true);
        } else {
            this.rightarrow.setUserData("ok");
            this.rightarrow.setVisible(true);
            this.leftarrow.setUserData("ok");
            this.leftarrow.setVisible(true);
        }
        final Rectangle point = new Rectangle(400.0f, 450.0f, 4.6f, 4.6f);
        point.setVisible(false);
        this._scene.attachChild(point);
        this.startbutton = new Sprite(470.0f, 310.0f, this.startTextureRegion) { // from class: com.kestrel.BBVP.SelectRoom.8
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Type inference failed for: r2v45, types: [com.kestrel.BBVP.SelectRoom$8$1] */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            @SuppressLint({"NewApi"})
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (!SelectRoom.this.scoll) {
                            setScale(0.9f);
                        }
                        return true;
                    case 1:
                        if (!SelectRoom.this.scoll) {
                            setScale(1.0f);
                            if (((Boolean) SelectRoom.this.season.get(PublicData.belong.get(PublicData.musicID).intValue())).booleanValue() || !PublicData.pay) {
                                int seasonInt = PublicData.belong.get(PublicData.musicID).intValue();
                                SharedPreferences mapsinformation2 = SelectRoom.this.getSharedPreferences("", 0);
                                if (seasonInt == 0 || PublicData.musicID % 8 != 0 || mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "unlock", false) || !PublicData.pay) {
                                    SelectRoom.this.mMP.reset();
                                    SelectRoom.this.mMP.stop();
                                    SelectRoom.this.check.setVisible(true);
                                    SelectRoom.this.text.setAlpha(0.1f);
                                    SelectRoom.this._scene.setOnSceneTouchListener(null);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.startbutton);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.leftarrow);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.rightarrow);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.randombutton);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.easybutton);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.normalbutton);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.hardbutton);
                                    SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.button_skin);
                                    SelectRoom.this.downLoadFileSize = 0L;
                                    SelectRoom.this.hostnumber = 0;
                                    SelectRoom.this.stop = false;
                                    new Thread() { // from class: com.kestrel.BBVP.SelectRoom.8.1
                                        @Override // java.lang.Thread, java.lang.Runnable
                                        public void run() {
                                            try {
                                                SelectRoom.this.Checkfile(String.valueOf((String) SelectRoom.this.host.get(SelectRoom.this.hostnumber)) + "mv" + PublicData.musicID + "/" + PublicData.mode + ".btm", Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/", String.valueOf(PublicData.mode) + ".btm");
                                            } catch (IOException e) {
                                                e.printStackTrace();
                                            }
                                        }
                                    }.start();
                                } else {
                                    Toast.makeText(SelectRoom.this, "Did not achieve the unlock condition", 1).show();
                                }
                            } else if (!PublicData.debug) {
                                SelectRoom.this.iapHandler.sendEmptyMessage(0);
                            } else {
                                SelectRoom.this.iapHandler.sendEmptyMessage(1);
                            }
                        }
                        return true;
                    default:
                        return true;
                }
            }
        };
        this.startbutton.setZIndex(4);
        this._scene.attachChild(this.startbutton);
        this._scene.registerTouchArea(this.startbutton);
        this.hardbutton = new Sprite(35.0f, 5.0f, this.hardTextureRegion) { // from class: com.kestrel.BBVP.SelectRoom.9
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            setScale(0.9f);
                        }
                        return true;
                    case 1:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            setScale(1.0f);
                            setVisible(false);
                            SelectRoom.this.normalbutton.setVisible(true);
                            PublicData.mode = "normal";
                            SelectRoom.this._scene.unregisterTouchArea(this);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                            SelectRoom.this.level = PublicData.normal.get(PublicData.musicID).intValue();
                            for (int i4 = 0; i4 < SelectRoom.this.star.size(); i4++) {
                                Sprite s2 = (Sprite) SelectRoom.this.star.get(i4);
                                if (i4 >= SelectRoom.this.level) {
                                    s2.setVisible(false);
                                    s2.setIgnoreUpdate(true);
                                } else {
                                    s2.setVisible(true);
                                }
                                if (PublicData.mode.equals("easy")) {
                                    s2.setColor(SelectRoom.this.starcolor[0][0], SelectRoom.this.starcolor[0][1], SelectRoom.this.starcolor[0][2]);
                                } else if (PublicData.mode.equals("normal")) {
                                    s2.setColor(SelectRoom.this.starcolor[1][0], SelectRoom.this.starcolor[1][1], SelectRoom.this.starcolor[1][2]);
                                } else if (PublicData.mode.equals("hard")) {
                                    s2.setColor(SelectRoom.this.starcolor[2][0], SelectRoom.this.starcolor[2][1], SelectRoom.this.starcolor[2][2]);
                                }
                            }
                        }
                        return true;
                    default:
                        return true;
                }
            }
        };
        this.hardbutton.setZIndex(4);
        this._scene.attachChild(this.hardbutton);
        this.normalbutton = new Sprite(35.0f, 5.0f, this.normalTextureRegion) { // from class: com.kestrel.BBVP.SelectRoom.10
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            setScale(0.9f);
                        }
                        return true;
                    case 1:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            setScale(1.0f);
                            setVisible(false);
                            SelectRoom.this.easybutton.setVisible(true);
                            PublicData.mode = "easy";
                            SelectRoom.this._scene.unregisterTouchArea(this);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                            SelectRoom.this.level = PublicData.easy.get(PublicData.musicID).intValue();
                            for (int i4 = 0; i4 < SelectRoom.this.star.size(); i4++) {
                                Sprite s2 = (Sprite) SelectRoom.this.star.get(i4);
                                if (i4 >= SelectRoom.this.level) {
                                    s2.setVisible(false);
                                    s2.setIgnoreUpdate(true);
                                } else {
                                    s2.setVisible(true);
                                }
                                if (PublicData.mode.equals("easy")) {
                                    s2.setColor(SelectRoom.this.starcolor[0][0], SelectRoom.this.starcolor[0][1], SelectRoom.this.starcolor[0][2]);
                                } else if (PublicData.mode.equals("normal")) {
                                    s2.setColor(SelectRoom.this.starcolor[1][0], SelectRoom.this.starcolor[1][1], SelectRoom.this.starcolor[1][2]);
                                } else if (PublicData.mode.equals("hard")) {
                                    s2.setColor(SelectRoom.this.starcolor[2][0], SelectRoom.this.starcolor[2][1], SelectRoom.this.starcolor[2][2]);
                                }
                            }
                        }
                        return true;
                    default:
                        return true;
                }
            }
        };
        this.normalbutton.setZIndex(4);
        this._scene.attachChild(this.normalbutton);
        this.easybutton = new Sprite(35.0f, 5.0f, this.easyTextureRegion) { // from class: com.kestrel.BBVP.SelectRoom.11
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            setScale(0.9f);
                        }
                        return true;
                    case 1:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            setScale(1.0f);
                            setVisible(false);
                            SelectRoom.this.hardbutton.setVisible(true);
                            PublicData.mode = "hard";
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                            SelectRoom.this._scene.unregisterTouchArea(this);
                            SelectRoom.this.level = PublicData.hard.get(PublicData.musicID).intValue();
                            for (int i4 = 0; i4 < SelectRoom.this.star.size(); i4++) {
                                Sprite s2 = (Sprite) SelectRoom.this.star.get(i4);
                                if (i4 >= SelectRoom.this.level) {
                                    s2.setVisible(false);
                                    s2.setIgnoreUpdate(true);
                                } else {
                                    s2.setVisible(true);
                                }
                                if (PublicData.mode.equals("easy")) {
                                    s2.setColor(SelectRoom.this.starcolor[0][0], SelectRoom.this.starcolor[0][1], SelectRoom.this.starcolor[0][2]);
                                } else if (PublicData.mode.equals("normal")) {
                                    s2.setColor(SelectRoom.this.starcolor[1][0], SelectRoom.this.starcolor[1][1], SelectRoom.this.starcolor[1][2]);
                                } else if (PublicData.mode.equals("hard")) {
                                    s2.setColor(SelectRoom.this.starcolor[2][0], SelectRoom.this.starcolor[2][1], SelectRoom.this.starcolor[2][2]);
                                }
                            }
                        }
                        return true;
                    default:
                        return true;
                }
            }
        };
        this.easybutton.setZIndex(4);
        this._scene.attachChild(this.easybutton);
        this.button_skin = new Sprite(698.0f, 5.0f, this.skinbutton) { // from class: com.kestrel.BBVP.SelectRoom.12
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (!SelectRoom.this.scoll) {
                            setScale(0.9f);
                        }
                        return true;
                    case 1:
                        if (!SelectRoom.this.scoll) {
                            setScale(1.0f);
                            SelectRoom.this.text.setAlpha(0.1f);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.normalbutton);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.easybutton);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.hardbutton);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.randombutton);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.autobutton);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.rightarrow);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.leftarrow);
                            SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.startbutton);
                            SelectRoom.this._scene.setOnSceneTouchListener(null);
                            SelectRoom.this.skinentity.setVisible(true);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.buttonskinR0);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.buttonskinR1);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.buttonskinR2);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.buttonskinR3);
                            SelectRoom.this._scene.registerTouchArea(SelectRoom.this.buttonskinR4);
                        }
                        return true;
                    default:
                        return true;
                }
            }
        };
        this.button_skin.setZIndex(4);
        this._scene.attachChild(this.button_skin);
        this._scene.registerTouchArea(this.button_skin);
        this.little0 = new Sprite(this.button_skin.getX(), this.button_skin.getY(), this.little_glass);
        this.little0.setZIndex(4);
        this._scene.attachChild(this.little0);
        this.little1 = new Sprite(this.button_skin.getX(), this.button_skin.getY(), this.little_wood);
        this.little1.setZIndex(4);
        this._scene.attachChild(this.little1);
        this.little2 = new Sprite(this.button_skin.getX(), this.button_skin.getY(), this.little_metal);
        this.little2.setZIndex(4);
        this._scene.attachChild(this.little2);
        this.little3 = new Sprite(this.button_skin.getX(), this.button_skin.getY(), this.little_whiteware);
        this.little3.setZIndex(4);
        this._scene.attachChild(this.little3);
        this.little4 = new Sprite(this.button_skin.getX(), this.button_skin.getY(), this.little_gold);
        this.little4.setZIndex(4);
        this._scene.attachChild(this.little4);
        this.skintext = new Sprite((this.button_skin.getX() + (this.button_skin.getWidth() / 2.0f)) - (this.skin.getWidth() / 2), (this.button_skin.getY() + this.button_skin.getHeight()) - 5.0f, this.skin);
        this.skintext.setZIndex(4);
        this._scene.attachChild(this.skintext);
        if (PublicData.mode.equals("easy")) {
            this.hardbutton.setVisible(false);
            this.normalbutton.setVisible(false);
            this._scene.registerTouchArea(this.easybutton);
        } else if (PublicData.mode.equals("normal")) {
            this.easybutton.setVisible(false);
            this.hardbutton.setVisible(false);
            this._scene.registerTouchArea(this.normalbutton);
        } else if (PublicData.mode.equals("hard")) {
            this.easybutton.setVisible(false);
            this.normalbutton.setVisible(false);
            this._scene.registerTouchArea(this.hardbutton);
        }
        Sprite selectmode = new Sprite((this.normalbutton.getX() + (this.normalbutton.getWidth() / 2.0f)) - (this.selectTextureRegion.getWidth() / 2), (this.normalbutton.getY() + this.normalbutton.getHeight()) - 5.0f, this.selectTextureRegion);
        selectmode.setZIndex(4);
        this._scene.attachChild(selectmode);
        try {
            this.mMP.reset();
            this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
            this.mMP.setLooping(true);
            this.mMP.prepare();
            this.mMP.start();
        } catch (IOException e) {
            e.printStackTrace();
        }
        this.entity.setPosition(0.0f - (((this.iconla.get(PublicData.musicID).getWidth() / 2.0f) + this.iconla.get(PublicData.musicID).getX()) - 400.0f), this.entity.getY());
        this.sceneTouchListener = new Scene.IOnSceneTouchListener() { // from class: com.kestrel.BBVP.SelectRoom.13
            boolean intouch = false;
            float xx = 0.0f;
            int ID = 0;

            @Override // org.anddev.andengine.entity.scene.Scene.IOnSceneTouchListener
            public boolean onSceneTouchEvent(Scene pScene, TouchEvent pSceneTouchEvent) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (!this.intouch) {
                            this.intouch = true;
                            this.xx = pSceneTouchEvent.getX();
                            this.ID = PublicData.musicID;
                        }
                        break;
                    case 1:
                        if (this.intouch) {
                            if (SelectRoom.this.scoll) {
                                if (SelectRoom.this.hardbutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                                } else if (SelectRoom.this.normalbutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                                } else if (SelectRoom.this.easybutton.isVisible()) {
                                    SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                                }
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.randombutton);
                                SelectRoom.this._scene.registerTouchArea(SelectRoom.this.button_skin);
                                if (SelectRoom.this.entity.getX() >= 0.0f) {
                                    SelectRoom.this.entity.setPosition(0.0f, SelectRoom.this.entity.getY());
                                    PublicData.musicID = 0;
                                    SelectRoom.this.rightarrow.setUserData(null);
                                    SelectRoom.this.rightarrow.setVisible(false);
                                    SelectRoom.this.leftarrow.setUserData("ok");
                                    SelectRoom.this.leftarrow.setVisible(true);
                                } else if (SelectRoom.this.entity.getX() <= 0.0f - (((((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getX()) - 400.0f)) {
                                    SelectRoom.this.entity.setPosition(0.0f - (((((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getX()) - 400.0f), SelectRoom.this.entity.getY());
                                    PublicData.musicID = SelectRoom.this.iconla.size() - 1;
                                    SelectRoom.this.leftarrow.setUserData(null);
                                    SelectRoom.this.leftarrow.setVisible(false);
                                    SelectRoom.this.rightarrow.setUserData("ok");
                                    SelectRoom.this.rightarrow.setVisible(true);
                                } else {
                                    for (int i4 = 0; i4 < SelectRoom.this.iconla.size(); i4++) {
                                        if (((Sprite) SelectRoom.this.iconla.get(i4)).collidesWith(point)) {
                                            PublicData.musicID = i4;
                                            if (PublicData.musicID != 0) {
                                                if (PublicData.musicID == SelectRoom.this.iconla.size() - 1) {
                                                    SelectRoom.this.leftarrow.setUserData(null);
                                                    SelectRoom.this.leftarrow.setVisible(false);
                                                    SelectRoom.this.rightarrow.setUserData("ok");
                                                    SelectRoom.this.rightarrow.setVisible(true);
                                                } else {
                                                    SelectRoom.this.rightarrow.setUserData("ok");
                                                    SelectRoom.this.rightarrow.setVisible(true);
                                                    SelectRoom.this.leftarrow.setUserData("ok");
                                                    SelectRoom.this.leftarrow.setVisible(true);
                                                }
                                            } else {
                                                SelectRoom.this.rightarrow.setUserData(null);
                                                SelectRoom.this.rightarrow.setVisible(false);
                                                SelectRoom.this.leftarrow.setUserData("ok");
                                                SelectRoom.this.leftarrow.setVisible(true);
                                            }
                                            SelectRoom.this.entity.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.SelectRoom.13.1
                                                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                                                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                                                }

                                                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                                                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                                                }
                                            }, new MoveXModifier(0.2f, SelectRoom.this.entity.getX(), 0.0f - (((((Sprite) SelectRoom.this.iconla.get(PublicData.musicID)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(PublicData.musicID)).getX()) - 400.0f))));
                                        }
                                    }
                                }
                                if (PublicData.mode.equals("easy")) {
                                    SelectRoom.this.level = PublicData.easy.get(PublicData.musicID).intValue();
                                } else if (PublicData.mode.equals("normal")) {
                                    SelectRoom.this.level = PublicData.normal.get(PublicData.musicID).intValue();
                                } else if (PublicData.mode.equals("hard")) {
                                    SelectRoom.this.level = PublicData.hard.get(PublicData.musicID).intValue();
                                }
                                for (int i5 = 0; i5 < SelectRoom.this.star.size(); i5++) {
                                    Sprite s2 = (Sprite) SelectRoom.this.star.get(i5);
                                    if (i5 >= SelectRoom.this.level) {
                                        s2.setVisible(false);
                                        s2.setIgnoreUpdate(true);
                                    } else {
                                        s2.setVisible(true);
                                    }
                                }
                                SelectRoom.this.easyscore.setText(String.valueOf(SelectRoom.this.easy.get(PublicData.musicID)));
                                SelectRoom.this.easyscore.setPosition((800.0f - SelectRoom.this.easyscore.getWidth()) - 87.0f, 85.0f);
                                SelectRoom.this.normalscore.setText(String.valueOf(SelectRoom.this.normal.get(PublicData.musicID)));
                                SelectRoom.this.normalscore.setPosition((800.0f - SelectRoom.this.normalscore.getWidth()) - 87.0f, 135.0f);
                                SelectRoom.this.hardscore.setText(String.valueOf(SelectRoom.this.hard.get(PublicData.musicID)));
                                SelectRoom.this.hardscore.setPosition((800.0f - SelectRoom.this.hardscore.getWidth()) - 87.0f, 185.0f);
                                if (PublicData.musicID == 0 || PublicData.musicID % 8 != 0) {
                                    SelectRoom.this.name.reset();
                                    SelectRoom.this.name.setText(PublicData.musicname.get(PublicData.musicID));
                                    SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                    SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                    if (SelectRoom.this.name.getWidth() > 300.0f) {
                                        SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                    } else {
                                        SelectRoom.this.name.setScale(1.0f);
                                    }
                                    SelectRoom.this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
                                    if (this.ID != PublicData.musicID) {
                                        try {
                                            SelectRoom.this.mMP.reset();
                                            SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                            SelectRoom.this.mMP.setLooping(true);
                                            SelectRoom.this.mMP.prepare();
                                            SelectRoom.this.mMP.start();
                                        } catch (IOException e2) {
                                            e2.printStackTrace();
                                        }
                                    }
                                    SelectRoom.this.randombutton.setVisible(true);
                                    SelectRoom.this.text.setVisibility(0);
                                    for (int i6 = 0; i6 < 21; i6++) {
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6)).setVisible(false);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6)).setVisible(false);
                                        ((Sprite) SelectRoom.this.secretbackground.get(i6)).setIgnoreUpdate(true);
                                        ((Sprite) SelectRoom.this.secreticon.get(i6)).setIgnoreUpdate(true);
                                    }
                                } else {
                                    SharedPreferences mapsinformation2 = SelectRoom.this.getSharedPreferences("", 0);
                                    if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "unlock", false)) {
                                        SelectRoom.this.mMP.stop();
                                        SelectRoom.this.name.reset();
                                        SelectRoom.this.name.setText("????");
                                        SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                        SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                        if (SelectRoom.this.name.getWidth() > 300.0f) {
                                            SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                        } else {
                                            SelectRoom.this.name.setScale(1.0f);
                                        }
                                        SelectRoom.this.text.setVisibility(4);
                                        SelectRoom.this.randombutton.setVisible(false);
                                    } else {
                                        SelectRoom.this.name.reset();
                                        SelectRoom.this.name.setText(PublicData.musicname.get(PublicData.musicID));
                                        SelectRoom.this.name.setPosition((SelectRoom.this.icon.getX() + (SelectRoom.this.icon.getWidth() / 2.0f)) - (SelectRoom.this.name.getWidth() / 2.0f), 50.0f);
                                        SelectRoom.this.name.setScaleCenter(SelectRoom.this.name.getWidth() / 2.0f, SelectRoom.this.name.getHeight() / 2.0f);
                                        if (SelectRoom.this.name.getWidth() > 300.0f) {
                                            SelectRoom.this.name.setScale(300.0f / SelectRoom.this.name.getWidth());
                                        } else {
                                            SelectRoom.this.name.setScale(1.0f);
                                        }
                                        SelectRoom.this.text.setText(PublicData.musicinformation.get(PublicData.musicID));
                                        if (this.ID != PublicData.musicID) {
                                            try {
                                                SelectRoom.this.mMP.reset();
                                                SelectRoom.this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                                                SelectRoom.this.mMP.setLooping(true);
                                                SelectRoom.this.mMP.prepare();
                                                SelectRoom.this.mMP.start();
                                            } catch (IOException e3) {
                                                e3.printStackTrace();
                                            }
                                        }
                                    }
                                    for (int i7 = 0; i7 < 7; i7++) {
                                        if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i7 + 1) + "easy", false)) {
                                            ((Sprite) SelectRoom.this.secretbackground.get(i7)).setVisible(true);
                                            ((Sprite) SelectRoom.this.secreticon.get(i7)).setVisible(true);
                                        }
                                        if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i7 + 1) + "normal", false)) {
                                            ((Sprite) SelectRoom.this.secretbackground.get(i7 + 7)).setVisible(true);
                                            ((Sprite) SelectRoom.this.secreticon.get(i7 + 7)).setVisible(true);
                                        }
                                        if (!mapsinformation2.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i7 + 1) + "hard", false)) {
                                            ((Sprite) SelectRoom.this.secretbackground.get(i7 + 14)).setVisible(true);
                                            ((Sprite) SelectRoom.this.secreticon.get(i7 + 14)).setVisible(true);
                                        }
                                    }
                                }
                                if (!((Boolean) SelectRoom.this.season.get(PublicData.belong.get(PublicData.musicID).intValue())).booleanValue()) {
                                    SelectRoom.this.activate.setVisible(true);
                                    SelectRoom.this.seasontext.setText("SEASON " + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()));
                                    SelectRoom.this.seasontext.setVisible(true);
                                } else {
                                    SelectRoom.this.activate.setVisible(false);
                                    SelectRoom.this.seasontext.setVisible(false);
                                    SelectRoom.this.activate.setIgnoreUpdate(true);
                                    SelectRoom.this.seasontext.setIgnoreUpdate(true);
                                }
                            }
                            SelectRoom.this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.13.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    SelectRoom.this.background.setIgnoreUpdate(true);
                                    SelectRoom.this._scene.detachChild(SelectRoom.this.background);
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.background.getVertexBuffer());
                                    SelectRoom.this.background = null;
                                    SelectRoom.this.icon.setIgnoreUpdate(true);
                                    SelectRoom.this._scene.detachChild(SelectRoom.this.icon);
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.icon.getVertexBuffer());
                                    SelectRoom.this.icon = null;
                                    SelectRoom.this.background = new Sprite(0.0f, 0.0f, 800.0f, 480.0f, (TextureRegion) SelectRoom.this.sbackgroundTextures.get(PublicData.musicID));
                                    SelectRoom.this.background.setZIndex(0);
                                    SelectRoom.this._scene.attachChild(SelectRoom.this.background);
                                    SelectRoom.this.icon = new Sprite(110.0f, 100.0f, (TextureRegion) SelectRoom.this.siconTextures.get(PublicData.musicID));
                                    SelectRoom.this.icon.setZIndex(4);
                                    SelectRoom.this._scene.attachChild(SelectRoom.this.icon);
                                    SelectRoom.this._scene.sortChildren();
                                }
                            });
                            this.xx = pSceneTouchEvent.getX();
                            this.intouch = false;
                            SelectRoom.this.scoll = false;
                        }
                        break;
                    case 2:
                        if (this.intouch) {
                            if (pSceneTouchEvent.getX() - this.xx >= 20.0f || pSceneTouchEvent.getX() - this.xx <= 20.0f) {
                                SelectRoom.this.scoll = true;
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.startbutton);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.leftarrow);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.rightarrow);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.normalbutton);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.hardbutton);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.easybutton);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.randombutton);
                                SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.button_skin);
                                if (SelectRoom.this.entity.getX() >= 0.0f && pSceneTouchEvent.getX() - this.xx >= 0.0f) {
                                    SelectRoom.this.entity.setPosition(0.0f, SelectRoom.this.entity.getY());
                                } else if (SelectRoom.this.entity.getX() > 0.0f - (((((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getX()) - 400.0f) || pSceneTouchEvent.getX() - this.xx > 0.0f) {
                                    SelectRoom.this.entity.setPosition(SelectRoom.this.entity.getX() + (pSceneTouchEvent.getX() - this.xx), SelectRoom.this.entity.getY());
                                    this.xx = pSceneTouchEvent.getX();
                                } else {
                                    SelectRoom.this.entity.setPosition(0.0f - (((((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getWidth() / 2.0f) + ((Sprite) SelectRoom.this.iconla.get(SelectRoom.this.iconla.size() - 1)).getX()) - 400.0f), SelectRoom.this.entity.getY());
                                }
                            }
                        }
                        break;
                }
                return true;
            }
        };
        this._scene.setOnSceneTouchListener(this.sceneTouchListener);
        this.name = new ChangeableText(0.0f, 0.0f, this.namefont, PublicData.musicname.get(PublicData.musicID), 50);
        this.name.setPosition((this.icon.getX() + (this.icon.getWidth() / 2.0f)) - (this.name.getWidth() / 2.0f), 50.0f);
        this.name.setScaleCenter(this.name.getWidth() / 2.0f, this.name.getHeight() / 2.0f);
        if (this.name.getWidth() > 300.0f) {
            this.name.setScale(300.0f / this.name.getWidth());
        } else {
            this.name.setScale(1.0f);
        }
        this.name.setZIndex(4);
        this._scene.attachChild(this.name);
        this.easyscore = new ChangeableText(0.0f, 0.0f, this.mscoreFont, String.valueOf(this.easy.get(PublicData.musicID)), 9);
        this.easyscore.setPosition((800.0f - this.easyscore.getWidth()) - 87.0f, 85.0f);
        this.easyscore.setZIndex(4);
        this._scene.attachChild(this.easyscore);
        this.normalscore = new ChangeableText(0.0f, 0.0f, this.mscoreFont, String.valueOf(this.normal.get(PublicData.musicID)), 9);
        this.normalscore.setPosition((800.0f - this.normalscore.getWidth()) - 87.0f, 135.0f);
        this.normalscore.setZIndex(4);
        this._scene.attachChild(this.normalscore);
        this.hardscore = new ChangeableText(0.0f, 0.0f, this.mscoreFont, String.valueOf(this.hard.get(PublicData.musicID)), 9);
        this.hardscore.setPosition((800.0f - this.hardscore.getWidth()) - 87.0f, 185.0f);
        this.hardscore.setZIndex(4);
        this._scene.attachChild(this.hardscore);
        this.randombutton = new Sprite(603.0f, 225.0f, this.randomTextureRegion) { // from class: com.kestrel.BBVP.SelectRoom.14
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        setScale(0.9f);
                        break;
                    case 1:
                        setScale(1.0f);
                        if (isVisible() && !SelectRoom.this.scoll) {
                            if (SelectRoom.this.getGamesClient().isConnected() && PublicData.signin) {
                                SelectRoom.this.startActivityForResult(SelectRoom.this.getGamesClient().getLeaderboardIntent(PublicData.googleid.get(String.valueOf("music" + PublicData.musicID + PublicData.mode))), SelectRoom.this.REQUEST_LEADERBOARD);
                                SelectRoom.this.text.setVisibility(4);
                            } else {
                                SelectRoom.this.gameServicesSignIn();
                                SelectRoom.this.text.setVisibility(4);
                            }
                            break;
                        }
                        break;
                }
                return true;
            }
        };
        this.randombutton.setZIndex(4);
        this._scene.attachChild(this.randombutton);
        this._scene.registerTouchArea(this.randombutton);
        this.autobutton = new Sprite(469.0f, 226.0f, this.autoplayTextureRegion) { // from class: com.kestrel.BBVP.SelectRoom.15
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 1:
                        if (isVisible() && !SelectRoom.this.scoll) {
                            if (!PublicData.autoplay) {
                                PublicData.autoplay = true;
                                SelectRoom.this.confrom.setVisible(true);
                            } else {
                                PublicData.autoplay = false;
                                SelectRoom.this.confrom.setVisible(false);
                            }
                            break;
                        }
                    case 0:
                    default:
                        return true;
                }
            }
        };
        this.autobutton.setZIndex(4);
        this._scene.attachChild(this.autobutton);
        this._scene.registerTouchArea(this.autobutton);
        this.confrom = new Sprite(((this.autobutton.getX() + this.autobutton.getWidth()) - this.rightTextureRegion.getWidth()) + 5.0f, ((this.autobutton.getY() + this.autobutton.getHeight()) - this.rightTextureRegion.getHeight()) - 2.0f, this.rightTextureRegion);
        this.confrom.setZIndex(4);
        if (!PublicData.autoplay) {
            this.confrom.setVisible(false);
        }
        this._scene.attachChild(this.confrom);
        Rectangle checkbackground = new Rectangle(0.0f, 0.0f, 800.0f, 480.0f);
        checkbackground.setColor(0.0f, 0.0f, 0.0f, 0.9f);
        checkbackground.setZIndex(0);
        this.check.attachChild(checkbackground);
        AnimatedSprite download = new AnimatedSprite(0.0f, 0.0f, this.checkTextureRegion);
        download.setPosition(400.0f - (download.getWidth() / 2.0f), 240.0f - (download.getHeight() / 2.0f));
        download.setZIndex(1);
        download.animate(200L);
        this.check.attachChild(download);
        this.downloadbarbackground = new Sprite((download.getX() + (download.getWidth() / 2.0f)) - (this.downloadbarbackgroundTextureRegion.getWidth() / 2), download.getY() + (download.getHeight() / 2.0f) + 45.0f, this.downloadbarbackgroundTextureRegion);
        this.downloadbarbackground.setZIndex(1);
        this.downloadbarbackground.setVisible(false);
        this.check.attachChild(this.downloadbarbackground);
        this.downloadbar = new Sprite((this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f)) - (this.downloadbarTextureRegion.getWidth() / 2), (this.downloadbarbackground.getY() + (this.downloadbarbackground.getHeight() / 2.0f)) - (this.downloadbarTextureRegion.getHeight() / 2), this.downloadbarTextureRegion);
        this.downloadbar.setZIndex(2);
        this.downloadbar.setScaleCenter(0.0f, this.downloadbar.getHeight() / 2.0f);
        this.downloadbar.setScaleX(0.0f);
        this.downloadbar.setVisible(false);
        this.check.attachChild(this.downloadbar);
        this.downloadtext = new ChangeableText(this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f), this.downloadbarbackground.getY(), this.mdownloadFont, "0%", 4);
        this.downloadtext.setPosition((this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f)) - (this.downloadtext.getWidth() / 2.0f), (this.downloadbarbackground.getY() + (this.downloadbarbackground.getHeight() / 2.0f)) - (this.downloadtext.getHeight() / 2.0f));
        this.downloadtext.setZIndex(2);
        this.downloadtext.setVisible(false);
        this.check.attachChild(this.downloadtext);
        float sx3 = 125.0f;
        for (int i4 = 0; i4 < 8; i4++) {
            Sprite s2 = new Sprite(sx3, 290.0f, this.starTextureRegion.deepCopy());
            s2.setZIndex(4);
            if (i4 >= this.level) {
                s2.setVisible(false);
                s2.setIgnoreUpdate(true);
            }
            if (PublicData.mode.equals("easy")) {
                s2.setColor(this.starcolor[0][0], this.starcolor[0][1], this.starcolor[0][2]);
            } else if (PublicData.mode.equals("normal")) {
                s2.setColor(this.starcolor[1][0], this.starcolor[1][1], this.starcolor[1][2]);
            } else if (PublicData.mode.equals("hard")) {
                s2.setColor(this.starcolor[2][0], this.starcolor[2][1], this.starcolor[2][2]);
            }
            this.star.add(s2);
            sx3 = (float) (((double) sx3) + 33.3d);
            this._scene.attachChild(s2);
        }
        this.activate = new Sprite((this.icon.getX() + (this.icon.getWidth() / 2.0f)) - (this.activateTextureRegion.getWidth() / 2), (this.icon.getY() + (this.icon.getHeight() / 2.0f)) - (this.activateTextureRegion.getHeight() / 2), this.activateTextureRegion);
        this.activate.setZIndex(6);
        this.activate.setVisible(false);
        this._scene.attachChild(this.activate);
        this.seasontext = new ChangeableText(this.activate.getX() + 20.0f, this.activate.getY() + 5.0f, this.seasonfont, "SEASON " + PublicData.BBVPseason.get(0), 10);
        this.seasontext.setZIndex(6);
        this.seasontext.setVisible(false);
        this._scene.attachChild(this.seasontext);
        Rectangle skinbackground = new Rectangle(0.0f, 0.0f, 800.0f, 480.0f);
        skinbackground.setColor(0.0f, 0.0f, 0.0f, 0.8f);
        skinbackground.setZIndex(0);
        this.skinentity.attachChild(skinbackground);
        this.buttonbackground = new Sprite(400 - (this.buttonselect.getWidth() / 2), 240 - (this.buttonselect.getHeight() / 2), this.buttonselect);
        this.buttonbackground.setZIndex(1);
        this.skinentity.attachChild(this.buttonbackground);
        this.buttonskinR0 = new Rectangle(119.0f, 180.0f, 102.0f, 102.0f) { // from class: com.kestrel.BBVP.SelectRoom.16
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 1:
                        PublicData.button = "glass";
                        editor.putString("buttonskin", "glass");
                        editor.commit();
                        SelectRoom.this.buttonok0.setVisible(true);
                        SelectRoom.this.buttonok1.setVisible(false);
                        SelectRoom.this.buttonok2.setVisible(false);
                        SelectRoom.this.buttonok3.setVisible(false);
                        SelectRoom.this.buttonok4.setVisible(false);
                        SelectRoom.this.little0.setVisible(true);
                        SelectRoom.this.little1.setVisible(false);
                        SelectRoom.this.little2.setVisible(false);
                        SelectRoom.this.little3.setVisible(false);
                        SelectRoom.this.little4.setVisible(false);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.randombutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.autobutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR0);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR1);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR2);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR3);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR4);
                        SelectRoom.this.skinentity.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                    default:
                        return true;
                }
            }
        };
        this.buttonskinR1 = new Rectangle(14.5f + this.buttonskinR0.getX() + this.buttonskinR0.getWidth(), this.buttonskinR0.getY(), 102.0f, 102.0f) { // from class: com.kestrel.BBVP.SelectRoom.17
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 1:
                        PublicData.button = "wood";
                        editor.putString("buttonskin", "wood");
                        editor.commit();
                        SelectRoom.this.buttonok1.setVisible(true);
                        SelectRoom.this.buttonok0.setVisible(false);
                        SelectRoom.this.buttonok2.setVisible(false);
                        SelectRoom.this.buttonok3.setVisible(false);
                        SelectRoom.this.buttonok4.setVisible(false);
                        SelectRoom.this.little1.setVisible(true);
                        SelectRoom.this.little0.setVisible(false);
                        SelectRoom.this.little2.setVisible(false);
                        SelectRoom.this.little3.setVisible(false);
                        SelectRoom.this.little4.setVisible(false);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.randombutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.autobutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR0);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR1);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR2);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR3);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR4);
                        SelectRoom.this.skinentity.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                    default:
                        return true;
                }
            }
        };
        this.buttonskinR2 = new Rectangle(14.5f + this.buttonskinR1.getX() + this.buttonskinR1.getWidth(), this.buttonskinR0.getY(), 102.0f, 102.0f) { // from class: com.kestrel.BBVP.SelectRoom.18
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 1:
                        PublicData.button = "metal";
                        editor.putString("buttonskin", "metal");
                        editor.commit();
                        SelectRoom.this.buttonok2.setVisible(true);
                        SelectRoom.this.buttonok1.setVisible(false);
                        SelectRoom.this.buttonok0.setVisible(false);
                        SelectRoom.this.buttonok3.setVisible(false);
                        SelectRoom.this.buttonok4.setVisible(false);
                        SelectRoom.this.little2.setVisible(true);
                        SelectRoom.this.little1.setVisible(false);
                        SelectRoom.this.little0.setVisible(false);
                        SelectRoom.this.little3.setVisible(false);
                        SelectRoom.this.little4.setVisible(false);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.randombutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.autobutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR0);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR1);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR2);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR3);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR4);
                        SelectRoom.this.skinentity.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                    default:
                        return true;
                }
            }
        };
        this.buttonskinR3 = new Rectangle(14.5f + this.buttonskinR2.getX() + this.buttonskinR2.getWidth(), this.buttonskinR0.getY(), 102.0f, 102.0f) { // from class: com.kestrel.BBVP.SelectRoom.19
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 1:
                        PublicData.button = "whiteware";
                        editor.putString("buttonskin", "whiteware");
                        editor.commit();
                        SelectRoom.this.buttonok3.setVisible(true);
                        SelectRoom.this.buttonok1.setVisible(false);
                        SelectRoom.this.buttonok2.setVisible(false);
                        SelectRoom.this.buttonok0.setVisible(false);
                        SelectRoom.this.buttonok4.setVisible(false);
                        SelectRoom.this.little3.setVisible(true);
                        SelectRoom.this.little1.setVisible(false);
                        SelectRoom.this.little2.setVisible(false);
                        SelectRoom.this.little0.setVisible(false);
                        SelectRoom.this.little4.setVisible(false);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.randombutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.autobutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR0);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR1);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR2);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR3);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR4);
                        SelectRoom.this.skinentity.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                    default:
                        return true;
                }
            }
        };
        this.buttonskinR4 = new Rectangle(14.5f + this.buttonskinR3.getX() + this.buttonskinR3.getWidth(), this.buttonskinR0.getY(), 102.0f, 102.0f) { // from class: com.kestrel.BBVP.SelectRoom.20
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 1:
                        PublicData.button = "gold";
                        editor.putString("buttonskin", "gold");
                        editor.commit();
                        SelectRoom.this.buttonok4.setVisible(true);
                        SelectRoom.this.buttonok1.setVisible(false);
                        SelectRoom.this.buttonok2.setVisible(false);
                        SelectRoom.this.buttonok3.setVisible(false);
                        SelectRoom.this.buttonok0.setVisible(false);
                        SelectRoom.this.little4.setVisible(true);
                        SelectRoom.this.little1.setVisible(false);
                        SelectRoom.this.little2.setVisible(false);
                        SelectRoom.this.little3.setVisible(false);
                        SelectRoom.this.little0.setVisible(false);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.normalbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.easybutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.hardbutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.randombutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.autobutton);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.rightarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.leftarrow);
                        SelectRoom.this._scene.registerTouchArea(SelectRoom.this.startbutton);
                        SelectRoom.this._scene.setOnSceneTouchListener(SelectRoom.this.sceneTouchListener);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR0);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR1);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR2);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR3);
                        SelectRoom.this._scene.unregisterTouchArea(SelectRoom.this.buttonskinR4);
                        SelectRoom.this.skinentity.setVisible(false);
                        SelectRoom.this.text.setAlpha(1.0f);
                    default:
                        return true;
                }
            }
        };
        this.buttonok0 = new Sprite(158.0f, 291.0f, this.rightTextureRegion.deepCopy());
        this.skinentity.attachChild(this.buttonok0);
        this.buttonok1 = new Sprite(this.buttonok0.getX() + this.buttonok0.getWidth() + 85.0f, this.buttonok0.getY(), this.rightTextureRegion.deepCopy());
        this.skinentity.attachChild(this.buttonok1);
        this.buttonok2 = new Sprite(this.buttonok1.getX() + this.buttonok1.getWidth() + 86.0f, this.buttonok0.getY(), this.rightTextureRegion.deepCopy());
        this.skinentity.attachChild(this.buttonok2);
        this.buttonok3 = new Sprite(this.buttonok2.getX() + this.buttonok2.getWidth() + 85.0f, this.buttonok0.getY(), this.rightTextureRegion.deepCopy());
        this.skinentity.attachChild(this.buttonok3);
        this.buttonok4 = new Sprite(this.buttonok3.getX() + this.buttonok3.getWidth() + 86.0f, this.buttonok0.getY(), this.rightTextureRegion.deepCopy());
        this.skinentity.attachChild(this.buttonok4);
        if (PublicData.button.equals("glass")) {
            this.buttonok1.setVisible(false);
            this.buttonok2.setVisible(false);
            this.buttonok3.setVisible(false);
            this.buttonok4.setVisible(false);
            this.little1.setVisible(false);
            this.little2.setVisible(false);
            this.little3.setVisible(false);
            this.little4.setVisible(false);
        } else if (PublicData.button.equals("wood")) {
            this.buttonok0.setVisible(false);
            this.buttonok2.setVisible(false);
            this.buttonok3.setVisible(false);
            this.buttonok4.setVisible(false);
            this.little0.setVisible(false);
            this.little2.setVisible(false);
            this.little3.setVisible(false);
            this.little4.setVisible(false);
        } else if (PublicData.button.equals("metal")) {
            this.buttonok1.setVisible(false);
            this.buttonok0.setVisible(false);
            this.buttonok3.setVisible(false);
            this.buttonok4.setVisible(false);
            this.little1.setVisible(false);
            this.little0.setVisible(false);
            this.little3.setVisible(false);
            this.little4.setVisible(false);
        } else if (PublicData.button.equals("whiteware")) {
            this.buttonok1.setVisible(false);
            this.buttonok2.setVisible(false);
            this.buttonok0.setVisible(false);
            this.buttonok4.setVisible(false);
            this.little1.setVisible(false);
            this.little2.setVisible(false);
            this.little0.setVisible(false);
            this.little4.setVisible(false);
        } else if (PublicData.button.equals("gold")) {
            this.buttonok1.setVisible(false);
            this.buttonok2.setVisible(false);
            this.buttonok3.setVisible(false);
            this.buttonok0.setVisible(false);
            this.little1.setVisible(false);
            this.little2.setVisible(false);
            this.little3.setVisible(false);
            this.little0.setVisible(false);
        }
        this.entity.setZIndex(2);
        this.skinentity.setZIndex(10);
        this.skinentity.setVisible(false);
        this.check.setZIndex(10);
        this.check.setVisible(false);
        this.check.sortChildren();
        this._scene.attachChild(this.entity);
        this._scene.attachChild(this.skinentity);
        this._scene.attachChild(this.check);
        this._scene.sortChildren();
        this.mHelper = new IabHelper(this, this.base64EncodedPublicKey);
        this.mHelper.enableDebugLogging(false);
        this.mHelper.startSetup(new IabHelper.OnIabSetupFinishedListener() { // from class: com.kestrel.BBVP.SelectRoom.21
            @Override // com.kestrel.BBVP.iap.IabHelper.OnIabSetupFinishedListener
            public void onIabSetupFinished(IabResult result) {
                Log.d("BeatBeatVocaloidPlus", "Setup finished.");
                if (result.isSuccess()) {
                    SelectRoom.this.iap_is_ok = true;
                    if (SelectRoom.this.iap_is_ok && PublicData.checkpay) {
                        System.out.println("查询");
                        SelectRoom.this.mHelper.queryInventoryAsync(SelectRoom.this.mGotInventoryListener);
                    }
                    Log.d("BeatBeatVocaloidPlus", "Setup successful. Querying inventory.");
                }
            }
        });
        this._scene.registerUpdateHandler(new TimerHandler(2.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.SelectRoom.22
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                SelectRoom.this.canback = true;
            }
        }));
        return this._scene;
    }

    public void doDownloadTheFile_test(String strPath, String filePath, String filename) {
        RandomAccessFile fos;
        byte[] buf;
        File f = new File(String.valueOf(filePath) + filename);
        String md5 = null;
        try {
            md5 = MD5Util.getFileMD5String(f).toUpperCase();
        } catch (IOException e1) {
            e1.printStackTrace();
        }
        long size = 0;
        if (!Environment.getExternalStorageState().equals("mounted")) {
            if (this.check == null || !this.check.isVisible()) {
                return;
            }
            sendMsg(0);
            return;
        }
        System.out.println(strPath);
        if (f.exists()) {
            size = f.length();
            System.out.println(md5.equals(PublicData.mv_md5.get(PublicData.musicID)));
            if (md5 != null && md5.equals(PublicData.mv_md5.get(PublicData.musicID))) {
                sendMsg(2);
                return;
            }
        }
        if (checkNetWorkStatus()) {
            try {
                BasicHttpParams httpParams = new BasicHttpParams();
                HttpConnectionParams.setConnectionTimeout(httpParams, 10000);
                HttpConnectionParams.setSoTimeout(httpParams, 10000);
                this.client = new DefaultHttpClient(httpParams);
                this.client_test = new DefaultHttpClient(httpParams);
                HttpGet request = new HttpGet(strPath);
                HttpGet request_test = new HttpGet(strPath);
                HttpResponse response_test = this.client_test.execute(request_test);
                this.fileSize = response_test.getEntity().getContentLength();
                if (this.fileSize != 0 && this.fileSize == size) {
                    if (this.client != null) {
                        this.client.getConnectionManager().closeExpiredConnections();
                        this.client.getConnectionManager().shutdown();
                        this.client = null;
                    }
                    if (this.client_test != null) {
                        this.client_test.getConnectionManager().closeExpiredConnections();
                        this.client_test.getConnectionManager().shutdown();
                        this.client_test = null;
                    }
                    sendMsg(2);
                    return;
                }
                if (this.fileSize < 10000000 && !this.stop) {
                    if (this.client != null) {
                        this.client.getConnectionManager().closeExpiredConnections();
                        this.client.getConnectionManager().shutdown();
                        this.client = null;
                    }
                    if (this.client_test != null) {
                        this.client_test.getConnectionManager().closeExpiredConnections();
                        this.client_test.getConnectionManager().shutdown();
                        this.client_test = null;
                    }
                    sendMsg(5);
                    return;
                }
                Header header_size = new BasicHeader("Range", "bytes=" + size + "-" + this.fileSize);
                request.addHeader(header_size);
                HttpResponse response = this.client.execute(request);
                this.is = response.getEntity().getContent();
                if (this.is == null) {
                    throw new RuntimeException("stream is null");
                }
                try {
                    new File(filePath).mkdirs();
                    while (true) {
                        int numread = this.is.read(buf);
                        if (numread <= 0) {
                            break;
                        }
                        if (this.stop) {
                            if (this.downloadthread == null) {
                                break;
                            }
                            if (this.downloadthread.isAlive()) {
                                this.downloadthread.interrupt();
                                if (this.is != null) {
                                    try {
                                        this.is.close();
                                        this.is = null;
                                    } catch (IOException e) {
                                        e.printStackTrace();
                                    }
                                }
                            }
                            this.downloadthread = null;
                            break;
                        }
                        fos.write(buf, 0, numread);
                        this.downLoadFileSize += (long) numread;
                        this.percent = (this.downLoadFileSize + size) / this.fileSize;
                        if (PublicData.debug) {
                            System.out.println(this.percent);
                        }
                        sendMsg(1);
                    }
                } catch (Exception e2) {
                }
                File myTempFile = new File(String.valueOf(filePath) + filename);
                fos = new RandomAccessFile(myTempFile, "rw");
                fos.seek(size);
                System.out.println("开始下载:" + this.fileSize);
                buf = new byte[1024];
                sendMsg(0);
                this.downLoadFileSize = 0L;
                if (this.client != null) {
                    this.client.getConnectionManager().closeExpiredConnections();
                    this.client.getConnectionManager().shutdown();
                    this.client = null;
                }
                if (this.client_test != null) {
                    this.client_test.getConnectionManager().closeExpiredConnections();
                    this.client_test.getConnectionManager().shutdown();
                    this.client_test = null;
                }
                this.is.close();
                try {
                    String md6 = MD5Util.getFileMD5String(f).toUpperCase();
                    if (md6 != null && md6.equals(PublicData.mv_md5.get(PublicData.musicID))) {
                        sendMsg(3);
                    } else if (!this.stop) {
                        sendMsg(5);
                    }
                    return;
                } catch (IOException e3) {
                    e3.printStackTrace();
                    return;
                }
            } catch (Exception ex) {
                if (this.client != null) {
                    this.client.getConnectionManager().shutdown();
                    this.client = null;
                }
                if (this.client_test != null) {
                    this.client_test.getConnectionManager().shutdown();
                    this.client_test = null;
                }
                System.out.println("报错问题:" + ex.toString());
                if (!this.stop) {
                    sendMsg(5);
                    return;
                }
                return;
            }
        }
        if (!checkNetWorkStatus()) {
            if (this.client != null) {
                this.client.getConnectionManager().closeExpiredConnections();
                this.client.getConnectionManager().shutdown();
                this.client = null;
            }
            if (this.client_test != null) {
                this.client_test.getConnectionManager().closeExpiredConnections();
                this.client_test.getConnectionManager().shutdown();
                this.client_test = null;
            }
            sendMsg(6);
        }
    }

    private void sendMsg(int flag) {
        Message msg = new Message();
        msg.what = flag;
        this.handler.sendMessage(msg);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    @SuppressLint({"NewApi"})
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == 4 && event.getRepeatCount() == 0) {
            if (!this.canback) {
                return true;
            }
            if (!this.check.isVisible()) {
                gotoback();
                return true;
            }
            if (!this.check.isVisible()) {
                return true;
            }
            if (this.downloadthread != null) {
                if (this.downloadthread.isAlive()) {
                    this.downloadthread.interrupt();
                }
                this.downloadthread = null;
            }
            if (this.client != null) {
                this.client.getConnectionManager().shutdown();
                this.client = null;
            }
            if (this.client_test != null) {
                this.client_test.getConnectionManager().shutdown();
                this.client_test = null;
            }
            this.stop = true;
            this.check.setVisible(false);
            this.text.setAlpha(1.0f);
            this.downloadbarbackground.setVisible(false);
            this.downloadbar.setVisible(false);
            this.downloadtext.setVisible(false);
            this.downloadbar.setScaleX(0.0f);
            if (this.hardbutton.isVisible()) {
                this._scene.registerTouchArea(this.hardbutton);
            } else if (this.normalbutton.isVisible()) {
                this._scene.registerTouchArea(this.normalbutton);
            } else if (this.easybutton.isVisible()) {
                this._scene.registerTouchArea(this.easybutton);
            }
            this._scene.registerTouchArea(this.startbutton);
            this._scene.registerTouchArea(this.leftarrow);
            this._scene.registerTouchArea(this.rightarrow);
            this._scene.setOnSceneTouchListener(this.sceneTouchListener);
            try {
                this.mMP.reset();
                this.mMP.setDataSource(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/sample.ks");
                this.mMP.setLooping(true);
                this.mMP.prepare();
                this.mMP.start();
                return true;
            } catch (IOException e) {
                e.printStackTrace();
                return true;
            }
        }
        if (keyCode == 3 || keyCode == 84) {
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, org.anddev.andengine.ui.IGameInterface
    public void onPauseGame() {
        this.mMP.pause();
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, org.anddev.andengine.ui.IGameInterface
    public void onResumeGame() {
        if (this.mMP != null && !this.mMP.isPlaying()) {
            this.text.setVisibility(0);
            this.mMP.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void gotoplay() {
        File f = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/mv.km");
        File x = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/" + PublicData.mode + ".btm");
        if (f.exists() && x.exists()) {
            if (this.downloadthread != null) {
                if (this.downloadthread.isAlive()) {
                    this.downloadthread.interrupt();
                }
                this.downloadthread = null;
            }
            this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.23
                @Override // java.lang.Runnable
                public void run() {
                    if (SelectRoom.this.star.size() > 0) {
                        for (Sprite a : SelectRoom.this.star) {
                            a.setIgnoreUpdate(true);
                            a.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(a.getVertexBuffer());
                        }
                    }
                    if (SelectRoom.this.secreticon.size() > 0) {
                        for (Sprite b : SelectRoom.this.secreticon) {
                            b.setIgnoreUpdate(true);
                            b.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(b.getVertexBuffer());
                        }
                    }
                    if (SelectRoom.this.secretbackground.size() > 0) {
                        for (Sprite c : SelectRoom.this.secretbackground) {
                            c.setIgnoreUpdate(true);
                            c.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(c.getVertexBuffer());
                        }
                    }
                    if (SelectRoom.this.background != null) {
                        SelectRoom.this.background.setIgnoreUpdate(true);
                        SelectRoom.this._scene.detachChild(SelectRoom.this.background);
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.background.getVertexBuffer());
                        SelectRoom.this.background = null;
                    }
                    if (SelectRoom.this.icon != null) {
                        SelectRoom.this.icon.setIgnoreUpdate(true);
                        SelectRoom.this._scene.detachChild(SelectRoom.this.icon);
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.icon.getVertexBuffer());
                        SelectRoom.this.icon = null;
                    }
                    if (SelectRoom.this.iconla.size() > 0) {
                        for (Sprite f2 : SelectRoom.this.iconla) {
                            f2.setIgnoreUpdate(true);
                            f2.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(f2.getVertexBuffer());
                        }
                    }
                    if (SelectRoom.this.hardbutton != null) {
                        SelectRoom.this.hardbutton.setIgnoreUpdate(true);
                        SelectRoom.this.hardbutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.hardbutton.getVertexBuffer());
                        SelectRoom.this.hardbutton = null;
                    }
                    if (SelectRoom.this.normalbutton != null) {
                        SelectRoom.this.normalbutton.setIgnoreUpdate(true);
                        SelectRoom.this.normalbutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.normalbutton.getVertexBuffer());
                        SelectRoom.this.normalbutton = null;
                    }
                    if (SelectRoom.this.easybutton != null) {
                        SelectRoom.this.easybutton.setIgnoreUpdate(true);
                        SelectRoom.this.easybutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.easybutton.getVertexBuffer());
                        SelectRoom.this.easybutton = null;
                    }
                    if (SelectRoom.this.randombutton != null) {
                        SelectRoom.this.randombutton.setIgnoreUpdate(true);
                        SelectRoom.this.randombutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.randombutton.getVertexBuffer());
                        SelectRoom.this.randombutton = null;
                    }
                    if (SelectRoom.this.activate != null) {
                        SelectRoom.this.activate.setIgnoreUpdate(true);
                        SelectRoom.this.activate.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.activate.getVertexBuffer());
                        SelectRoom.this.activate = null;
                    }
                    if (SelectRoom.this.leftarrow != null) {
                        SelectRoom.this.leftarrow.setIgnoreUpdate(true);
                        SelectRoom.this.leftarrow.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.leftarrow.getVertexBuffer());
                        SelectRoom.this.leftarrow = null;
                    }
                    if (SelectRoom.this.rightarrow != null) {
                        SelectRoom.this.rightarrow.setIgnoreUpdate(true);
                        SelectRoom.this.rightarrow.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.rightarrow.getVertexBuffer());
                        SelectRoom.this.rightarrow = null;
                    }
                    if (SelectRoom.this.startbutton != null) {
                        SelectRoom.this.startbutton.setIgnoreUpdate(true);
                        SelectRoom.this.startbutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.startbutton.getVertexBuffer());
                        SelectRoom.this.startbutton = null;
                    }
                    if (SelectRoom.this.confrom != null) {
                        SelectRoom.this.confrom.setIgnoreUpdate(true);
                        SelectRoom.this.confrom.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.confrom.getVertexBuffer());
                        SelectRoom.this.confrom = null;
                    }
                    if (SelectRoom.this.downloadbarbackground != null) {
                        SelectRoom.this.downloadbarbackground.setIgnoreUpdate(true);
                        SelectRoom.this.downloadbarbackground.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.downloadbarbackground.getVertexBuffer());
                        SelectRoom.this.downloadbarbackground = null;
                    }
                    if (SelectRoom.this.downloadbar != null) {
                        SelectRoom.this.downloadbar.setIgnoreUpdate(true);
                        SelectRoom.this.downloadbar.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.downloadbar.getVertexBuffer());
                        SelectRoom.this.downloadbar = null;
                    }
                    if (SelectRoom.this.downloadtext != null) {
                        SelectRoom.this.downloadtext.setIgnoreUpdate(true);
                        SelectRoom.this.downloadtext.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.downloadtext.getVertexBuffer());
                        SelectRoom.this.downloadtext = null;
                    }
                    if (SelectRoom.this.name != null) {
                        SelectRoom.this.name.setIgnoreUpdate(true);
                        SelectRoom.this.name.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.name.getVertexBuffer());
                        SelectRoom.this.name = null;
                    }
                    if (SelectRoom.this.hardscore != null) {
                        SelectRoom.this.hardscore.setIgnoreUpdate(true);
                        SelectRoom.this.hardscore.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.hardscore.getVertexBuffer());
                        SelectRoom.this.hardscore = null;
                    }
                    if (SelectRoom.this.normalscore != null) {
                        SelectRoom.this.normalscore.setIgnoreUpdate(true);
                        SelectRoom.this.normalscore.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.normalscore.getVertexBuffer());
                        SelectRoom.this.normalscore = null;
                    }
                    if (SelectRoom.this.button_skin != null) {
                        SelectRoom.this.button_skin.setIgnoreUpdate(true);
                        SelectRoom.this.button_skin.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.button_skin.getVertexBuffer());
                        SelectRoom.this.button_skin = null;
                    }
                    if (SelectRoom.this.buttonbackground != null) {
                        SelectRoom.this.buttonbackground.setIgnoreUpdate(true);
                        SelectRoom.this.buttonbackground.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonbackground.getVertexBuffer());
                        SelectRoom.this.buttonbackground = null;
                    }
                    if (SelectRoom.this.skintext != null) {
                        SelectRoom.this.skintext.setIgnoreUpdate(true);
                        SelectRoom.this.skintext.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.skintext.getVertexBuffer());
                        SelectRoom.this.skintext = null;
                    }
                    if (SelectRoom.this.easyscore != null) {
                        SelectRoom.this.easyscore.setIgnoreUpdate(true);
                        SelectRoom.this.easyscore.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.easyscore.getVertexBuffer());
                        SelectRoom.this.easyscore = null;
                    }
                    if (SelectRoom.this.seasontext != null) {
                        SelectRoom.this.seasontext.setIgnoreUpdate(true);
                        SelectRoom.this.seasontext.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.seasontext.getVertexBuffer());
                        SelectRoom.this.seasontext = null;
                    }
                    if (SelectRoom.this.buttonok0 != null) {
                        SelectRoom.this.buttonok0.setIgnoreUpdate(true);
                        SelectRoom.this.buttonok0.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok0.getVertexBuffer());
                        SelectRoom.this.buttonok0 = null;
                    }
                    if (SelectRoom.this.buttonok1 != null) {
                        SelectRoom.this.buttonok1.setIgnoreUpdate(true);
                        SelectRoom.this.buttonok1.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok1.getVertexBuffer());
                        SelectRoom.this.buttonok1 = null;
                    }
                    if (SelectRoom.this.buttonok2 != null) {
                        SelectRoom.this.buttonok2.setIgnoreUpdate(true);
                        SelectRoom.this.buttonok2.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok2.getVertexBuffer());
                        SelectRoom.this.buttonok2 = null;
                    }
                    if (SelectRoom.this.buttonok3 != null) {
                        SelectRoom.this.buttonok3.setIgnoreUpdate(true);
                        SelectRoom.this.buttonok3.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok3.getVertexBuffer());
                        SelectRoom.this.buttonok3 = null;
                    }
                    if (SelectRoom.this.buttonok4 != null) {
                        SelectRoom.this.buttonok4.setIgnoreUpdate(true);
                        SelectRoom.this.buttonok4.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok4.getVertexBuffer());
                        SelectRoom.this.buttonok4 = null;
                    }
                    while (SelectRoom.this.skinentity.getChildCount() > 0) {
                        SelectRoom.this.skinentity.getChild(0).clearEntityModifiers();
                        SelectRoom.this.skinentity.getChild(0).clearUpdateHandlers();
                        SelectRoom.this.skinentity.detachChild(SelectRoom.this.skinentity.getChild(0));
                    }
                    while (SelectRoom.this.check.getChildCount() > 0) {
                        SelectRoom.this.check.getChild(0).clearEntityModifiers();
                        SelectRoom.this.check.getChild(0).clearUpdateHandlers();
                        SelectRoom.this.check.detachChild(SelectRoom.this.check.getChild(0));
                    }
                    while (SelectRoom.this.entity.getChildCount() > 0) {
                        SelectRoom.this.entity.getChild(0).clearEntityModifiers();
                        SelectRoom.this.entity.getChild(0).clearUpdateHandlers();
                        SelectRoom.this.entity.detachChild(SelectRoom.this.entity.getChild(0));
                    }
                    while (SelectRoom.this._scene.getChildCount() > 0) {
                        SelectRoom.this._scene.getChild(0).clearEntityModifiers();
                        SelectRoom.this._scene.getChild(0).clearUpdateHandlers();
                        SelectRoom.this._scene.detachChild(SelectRoom.this._scene.getChild(0));
                    }
                    if (SelectRoom.this.skinentity != null) {
                        SelectRoom.this.skinentity.setIgnoreUpdate(true);
                        SelectRoom.this.skinentity.clearEntityModifiers();
                        SelectRoom.this.skinentity.clearUpdateHandlers();
                        SelectRoom.this.skinentity.detachSelf();
                        SelectRoom.this.skinentity = null;
                    }
                    if (SelectRoom.this.check != null) {
                        SelectRoom.this.check.setIgnoreUpdate(true);
                        SelectRoom.this.check.clearEntityModifiers();
                        SelectRoom.this.check.clearUpdateHandlers();
                        SelectRoom.this.check.detachSelf();
                        SelectRoom.this.check = null;
                    }
                    if (SelectRoom.this.entity != null) {
                        SelectRoom.this.entity.setIgnoreUpdate(true);
                        SelectRoom.this.entity.clearEntityModifiers();
                        SelectRoom.this.entity.clearUpdateHandlers();
                        SelectRoom.this.entity.detachSelf();
                        SelectRoom.this.entity = null;
                    }
                    if (SelectRoom.this._scene != null) {
                        SelectRoom.this._scene.setIgnoreUpdate(true);
                        SelectRoom.this._scene.clearEntityModifiers();
                        SelectRoom.this._scene.clearTouchAreas();
                        SelectRoom.this._scene.clearUpdateHandlers();
                        SelectRoom.this._scene.detachSelf();
                        SelectRoom.this._scene = null;
                    }
                }
            });
            Intent intent = new Intent();
            intent.setClass(this, GamePlay.class);
            startActivity(intent);
            finish();
            System.gc();
            return;
        }
        if (!this.stop) {
            sendMsg(5);
        }
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity
    protected int getLayoutID() {
        return R.layout.text;
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity
    protected int getRenderSurfaceViewID() {
        return R.id.selectroomview;
    }

    @SuppressLint({"ShowToast"})
    void complain(String message) {
        Log.e("BeatBeatVocaloidPlus", "**** Error: " + message);
        Toast.makeText(this, "**** Error: " + message, 1).show();
    }

    @Override // com.kestrel.BBVP.BBVPBaseGameActivity, android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        Log.d("BeatBeatVocaloidPlus", "onActivityResult(" + requestCode + "," + resultCode + "," + data);
        if (!this.mHelper.handleActivityResult(requestCode, resultCode, data)) {
            super.onActivityResult(requestCode, resultCode, data);
        } else {
            Log.d("BeatBeatVocaloidPlus", "onActivityResult handled by IABUtil.");
        }
    }

    private boolean checkNetWorkStatus() {
        ConnectivityManager cwjManager = (ConnectivityManager) getSystemService("connectivity");
        cwjManager.getActiveNetworkInfo();
        if (cwjManager.getActiveNetworkInfo() == null) {
            return false;
        }
        boolean netSataus = cwjManager.getActiveNetworkInfo().isAvailable();
        return netSataus;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMessage(String title, String message) {
        new AlertDialog.Builder(this).setTitle(title).setMessage(message).setPositiveButton(getResources().getString(R.string.OK), (DialogInterface.OnClickListener) null).show();
    }

    @Override // com.kestrel.BBVP.GameHelper.GameHelperListener
    public void onSignInFailed() {
        PublicData.signin = false;
    }

    @Override // com.kestrel.BBVP.GameHelper.GameHelperListener
    public void onSignInSucceeded() {
        PublicData.signin = true;
    }

    public void gameServicesSignIn() {
        ((SelectRoom) mContext).runOnUiThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.24
            @Override // java.lang.Runnable
            public void run() {
                ((SelectRoom) SelectRoom.mContext).beginUserInitiatedSignIn();
            }
        });
    }

    public void gameServicesSignOut() {
        ((SelectRoom) mContext).runOnUiThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.25
            @Override // java.lang.Runnable
            public void run() {
                ((SelectRoom) SelectRoom.mContext).signOut();
                PublicData.signin = false;
            }
        });
    }

    public static void updateTopScoreLeaderboard(int score) {
        ((SelectRoom) mContext).getGamesClient().submitScore("leaderboardid", score);
    }

    public static void updateAchievement(String id, int percentage) {
        ((SelectRoom) mContext).getGamesClient().incrementAchievement(id, percentage);
    }

    public static void showLeaderboards() {
        ((SelectRoom) mContext).runOnUiThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.26
            @Override // java.lang.Runnable
            public void run() {
                ((SelectRoom) SelectRoom.mContext).startActivityForResult(((SelectRoom) SelectRoom.mContext).getGamesClient().getLeaderboardIntent("leaderboardidfromgoogleplay"), 5001);
            }
        });
    }

    public static void showAchievements() {
        ((SelectRoom) mContext).runOnUiThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.27
            @Override // java.lang.Runnable
            public void run() {
                ((SelectRoom) SelectRoom.mContext).startActivityForResult(((SelectRoom) SelectRoom.mContext).getGamesClient().getAchievementsIntent(), 5001);
            }
        });
    }

    private void gotoback() {
        this.stop = true;
        this.mMP.stop();
        this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.SelectRoom.28
            @Override // java.lang.Runnable
            public void run() {
                if (SelectRoom.this.star.size() > 0) {
                    for (Sprite a : SelectRoom.this.star) {
                        a.setIgnoreUpdate(true);
                        a.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(a.getVertexBuffer());
                    }
                }
                if (SelectRoom.this.secreticon.size() > 0) {
                    for (Sprite b : SelectRoom.this.secreticon) {
                        b.setIgnoreUpdate(true);
                        b.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(b.getVertexBuffer());
                    }
                }
                if (SelectRoom.this.secretbackground.size() > 0) {
                    for (Sprite c : SelectRoom.this.secretbackground) {
                        c.setIgnoreUpdate(true);
                        c.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(c.getVertexBuffer());
                    }
                }
                if (SelectRoom.this.iconla.size() > 0) {
                    for (Sprite f : SelectRoom.this.iconla) {
                        f.setIgnoreUpdate(true);
                        f.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(f.getVertexBuffer());
                    }
                }
                if (SelectRoom.this.background != null) {
                    SelectRoom.this.background.setIgnoreUpdate(true);
                    SelectRoom.this._scene.detachChild(SelectRoom.this.background);
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.background.getVertexBuffer());
                    SelectRoom.this.background = null;
                }
                if (SelectRoom.this.icon != null) {
                    SelectRoom.this.icon.setIgnoreUpdate(true);
                    SelectRoom.this._scene.detachChild(SelectRoom.this.icon);
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.icon.getVertexBuffer());
                    SelectRoom.this.icon = null;
                }
                if (SelectRoom.this.hardbutton != null) {
                    SelectRoom.this.hardbutton.setIgnoreUpdate(true);
                    SelectRoom.this.hardbutton.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.hardbutton.getVertexBuffer());
                    SelectRoom.this.hardbutton = null;
                }
                if (SelectRoom.this.normalbutton != null) {
                    SelectRoom.this.normalbutton.setIgnoreUpdate(true);
                    SelectRoom.this.normalbutton.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.normalbutton.getVertexBuffer());
                    SelectRoom.this.normalbutton = null;
                }
                if (SelectRoom.this.easybutton != null) {
                    SelectRoom.this.easybutton.setIgnoreUpdate(true);
                    SelectRoom.this.easybutton.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.easybutton.getVertexBuffer());
                    SelectRoom.this.easybutton = null;
                }
                if (SelectRoom.this.randombutton != null) {
                    SelectRoom.this.randombutton.setIgnoreUpdate(true);
                    SelectRoom.this.randombutton.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.randombutton.getVertexBuffer());
                    SelectRoom.this.randombutton = null;
                }
                if (SelectRoom.this.activate != null) {
                    SelectRoom.this.activate.setIgnoreUpdate(true);
                    SelectRoom.this.activate.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.activate.getVertexBuffer());
                    SelectRoom.this.activate = null;
                }
                if (SelectRoom.this.leftarrow != null) {
                    SelectRoom.this.leftarrow.setIgnoreUpdate(true);
                    SelectRoom.this.leftarrow.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.leftarrow.getVertexBuffer());
                    SelectRoom.this.leftarrow = null;
                }
                if (SelectRoom.this.rightarrow != null) {
                    SelectRoom.this.rightarrow.setIgnoreUpdate(true);
                    SelectRoom.this.rightarrow.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.rightarrow.getVertexBuffer());
                    SelectRoom.this.rightarrow = null;
                }
                if (SelectRoom.this.startbutton != null) {
                    SelectRoom.this.startbutton.setIgnoreUpdate(true);
                    SelectRoom.this.startbutton.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.startbutton.getVertexBuffer());
                    SelectRoom.this.startbutton = null;
                }
                if (SelectRoom.this.confrom != null) {
                    SelectRoom.this.confrom.setIgnoreUpdate(true);
                    SelectRoom.this.confrom.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.confrom.getVertexBuffer());
                    SelectRoom.this.confrom = null;
                }
                if (SelectRoom.this.downloadbarbackground != null) {
                    SelectRoom.this.downloadbarbackground.setIgnoreUpdate(true);
                    SelectRoom.this.downloadbarbackground.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.downloadbarbackground.getVertexBuffer());
                    SelectRoom.this.downloadbarbackground = null;
                }
                if (SelectRoom.this.downloadbar != null) {
                    SelectRoom.this.downloadbar.setIgnoreUpdate(true);
                    SelectRoom.this.downloadbar.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.downloadbar.getVertexBuffer());
                    SelectRoom.this.downloadbar = null;
                }
                if (SelectRoom.this.downloadtext != null) {
                    SelectRoom.this.downloadtext.setIgnoreUpdate(true);
                    SelectRoom.this.downloadtext.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.downloadtext.getVertexBuffer());
                    SelectRoom.this.downloadtext = null;
                }
                if (SelectRoom.this.name != null) {
                    SelectRoom.this.name.setIgnoreUpdate(true);
                    SelectRoom.this.name.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.name.getVertexBuffer());
                    SelectRoom.this.name = null;
                }
                if (SelectRoom.this.hardscore != null) {
                    SelectRoom.this.hardscore.setIgnoreUpdate(true);
                    SelectRoom.this.hardscore.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.hardscore.getVertexBuffer());
                    SelectRoom.this.hardscore = null;
                }
                if (SelectRoom.this.normalscore != null) {
                    SelectRoom.this.normalscore.setIgnoreUpdate(true);
                    SelectRoom.this.normalscore.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.normalscore.getVertexBuffer());
                    SelectRoom.this.normalscore = null;
                }
                if (SelectRoom.this.easyscore != null) {
                    SelectRoom.this.easyscore.setIgnoreUpdate(true);
                    SelectRoom.this.easyscore.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.easyscore.getVertexBuffer());
                    SelectRoom.this.easyscore = null;
                }
                if (SelectRoom.this.seasontext != null) {
                    SelectRoom.this.seasontext.setIgnoreUpdate(true);
                    SelectRoom.this.seasontext.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.seasontext.getVertexBuffer());
                    SelectRoom.this.seasontext = null;
                }
                if (SelectRoom.this.button_skin != null) {
                    SelectRoom.this.button_skin.setIgnoreUpdate(true);
                    SelectRoom.this.button_skin.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.button_skin.getVertexBuffer());
                    SelectRoom.this.button_skin = null;
                }
                if (SelectRoom.this.buttonbackground != null) {
                    SelectRoom.this.buttonbackground.setIgnoreUpdate(true);
                    SelectRoom.this.buttonbackground.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonbackground.getVertexBuffer());
                    SelectRoom.this.buttonbackground = null;
                }
                if (SelectRoom.this.skintext != null) {
                    SelectRoom.this.skintext.setIgnoreUpdate(true);
                    SelectRoom.this.skintext.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.skintext.getVertexBuffer());
                    SelectRoom.this.skintext = null;
                }
                if (SelectRoom.this.buttonok0 != null) {
                    SelectRoom.this.buttonok0.setIgnoreUpdate(true);
                    SelectRoom.this.buttonok0.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok0.getVertexBuffer());
                    SelectRoom.this.buttonok0 = null;
                }
                if (SelectRoom.this.buttonok1 != null) {
                    SelectRoom.this.buttonok1.setIgnoreUpdate(true);
                    SelectRoom.this.buttonok1.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok1.getVertexBuffer());
                    SelectRoom.this.buttonok1 = null;
                }
                if (SelectRoom.this.buttonok2 != null) {
                    SelectRoom.this.buttonok2.setIgnoreUpdate(true);
                    SelectRoom.this.buttonok2.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok2.getVertexBuffer());
                    SelectRoom.this.buttonok2 = null;
                }
                if (SelectRoom.this.buttonok3 != null) {
                    SelectRoom.this.buttonok3.setIgnoreUpdate(true);
                    SelectRoom.this.buttonok3.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok3.getVertexBuffer());
                    SelectRoom.this.buttonok3 = null;
                }
                if (SelectRoom.this.buttonok4 != null) {
                    SelectRoom.this.buttonok4.setIgnoreUpdate(true);
                    SelectRoom.this.buttonok4.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(SelectRoom.this.buttonok4.getVertexBuffer());
                    SelectRoom.this.buttonok4 = null;
                }
                while (SelectRoom.this.skinentity.getChildCount() > 0) {
                    SelectRoom.this.skinentity.getChild(0).clearEntityModifiers();
                    SelectRoom.this.skinentity.getChild(0).clearUpdateHandlers();
                    SelectRoom.this.skinentity.detachChild(SelectRoom.this.skinentity.getChild(0));
                }
                while (SelectRoom.this.check.getChildCount() > 0) {
                    SelectRoom.this.check.getChild(0).clearEntityModifiers();
                    SelectRoom.this.check.getChild(0).clearUpdateHandlers();
                    SelectRoom.this.check.detachChild(SelectRoom.this.check.getChild(0));
                }
                while (SelectRoom.this.entity.getChildCount() > 0) {
                    SelectRoom.this.entity.getChild(0).clearEntityModifiers();
                    SelectRoom.this.entity.getChild(0).clearUpdateHandlers();
                    SelectRoom.this.entity.detachChild(SelectRoom.this.entity.getChild(0));
                }
                while (SelectRoom.this._scene.getChildCount() > 0) {
                    SelectRoom.this._scene.getChild(0).clearEntityModifiers();
                    SelectRoom.this._scene.getChild(0).clearUpdateHandlers();
                    SelectRoom.this._scene.detachChild(SelectRoom.this._scene.getChild(0));
                }
                if (SelectRoom.this.skinentity != null) {
                    SelectRoom.this.skinentity.setIgnoreUpdate(true);
                    SelectRoom.this.skinentity.clearEntityModifiers();
                    SelectRoom.this.skinentity.clearUpdateHandlers();
                    SelectRoom.this.skinentity.detachSelf();
                    SelectRoom.this.skinentity = null;
                }
                if (SelectRoom.this.check != null) {
                    SelectRoom.this.check.setIgnoreUpdate(true);
                    SelectRoom.this.check.clearEntityModifiers();
                    SelectRoom.this.check.clearUpdateHandlers();
                    SelectRoom.this.check.detachSelf();
                    SelectRoom.this.check = null;
                }
                if (SelectRoom.this.entity != null) {
                    SelectRoom.this.entity.setIgnoreUpdate(true);
                    SelectRoom.this.entity.clearEntityModifiers();
                    SelectRoom.this.entity.clearUpdateHandlers();
                    SelectRoom.this.entity.detachSelf();
                    SelectRoom.this.entity = null;
                }
                if (SelectRoom.this._scene != null) {
                    SelectRoom.this._scene.setIgnoreUpdate(true);
                    SelectRoom.this._scene.clearEntityModifiers();
                    SelectRoom.this._scene.clearTouchAreas();
                    SelectRoom.this._scene.clearUpdateHandlers();
                    SelectRoom.this._scene.detachSelf();
                    SelectRoom.this._scene = null;
                }
            }
        });
        Intent intent = new Intent();
        intent.setClass(this, Title.class);
        startActivity(intent);
        finish();
        System.gc();
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public void uncaughtException(Thread thread, Throwable ex) {
        if (!handleException(ex) && this.mDefaultHandler != null) {
            this.mDefaultHandler.uncaughtException(thread, ex);
        } else {
            gotoback();
        }
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [com.kestrel.BBVP.SelectRoom$29] */
    private boolean handleException(Throwable ex) {
        if (ex == null) {
            Log.w("BeatBeatVocaloidPlus", "handleException --- ex==null");
            return true;
        }
        String msg = ex.getStackTrace()[0].getFileName();
        if (msg == null) {
            return false;
        }
        System.out.println(msg);
        if (!msg.equals("BitmapTextureAtlas.java")) {
            return false;
        }
        new Thread() { // from class: com.kestrel.BBVP.SelectRoom.29
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                Looper.prepare();
                Toast toast = Toast.makeText(SelectRoom.mContext, "Data error,Please re-check and re-download the data.", 1);
                toast.setGravity(17, 0, 0);
                toast.show();
                Looper.loop();
            }
        }.start();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Checkfile(String url, String path, String filename) throws IOException {
        System.setProperty("http.keepAlive", "false");
        File f = new File(String.valueOf(path) + filename);
        String md5 = null;
        try {
            md5 = MD5Util.getFileMD5String(f).toUpperCase();
        } catch (IOException e1) {
            e1.printStackTrace();
        }
        if (!Environment.getExternalStorageState().equals("mounted")) {
            System.out.println(url);
            if (f.exists() && ((PublicData.mode == "easy" && md5.equals(PublicData.easy_xml_md5.get(PublicData.musicID))) || ((PublicData.mode == "normal" && md5.equals(PublicData.normal_xml_md5.get(PublicData.musicID))) || ((PublicData.mode == "hard" && md5.equals(PublicData.hard_xml_md5.get(PublicData.musicID))) || !PublicData.MD5CHECK)))) {
                this.hostnumber = 0;
                if (this.downloadthread != null) {
                    if (this.downloadthread.isAlive()) {
                        this.downloadthread.interrupt();
                    }
                    this.downloadthread = null;
                }
                this.downloadthread = new Thread() { // from class: com.kestrel.BBVP.SelectRoom.30
                    @Override // java.lang.Thread, java.lang.Runnable
                    public void run() {
                        SelectRoom.this.doDownloadTheFile_test(String.valueOf((String) SelectRoom.this.host.get(SelectRoom.this.hostnumber)) + "mv" + PublicData.musicID + "/mv.km", Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/", "mv.km");
                    }
                };
                this.downloadthread.start();
                return;
            }
            sendMsg(6);
            return;
        }
        if (f.exists() && ((PublicData.mode == "easy" && md5.equals(PublicData.easy_xml_md5.get(PublicData.musicID))) || ((PublicData.mode == "normal" && md5.equals(PublicData.normal_xml_md5.get(PublicData.musicID))) || ((PublicData.mode == "hard" && md5.equals(PublicData.hard_xml_md5.get(PublicData.musicID))) || !PublicData.MD5CHECK)))) {
            this.hostnumber = 0;
            if (this.downloadthread != null) {
                if (this.downloadthread.isAlive()) {
                    this.downloadthread.interrupt();
                }
                this.downloadthread = null;
            }
            this.downloadthread = new Thread() { // from class: com.kestrel.BBVP.SelectRoom.31
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    SelectRoom.this.doDownloadTheFile_test(String.valueOf((String) SelectRoom.this.host.get(SelectRoom.this.hostnumber)) + "mv" + PublicData.musicID + "/mv.km", Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/", "mv.km");
                }
            };
            this.downloadthread.start();
            return;
        }
        try {
            String filename2 = url.substring(url.lastIndexOf("/") + 1);
            URL myURL = new URL(url);
            URLConnection conn = myURL.openConnection();
            HttpURLConnection httpUrlConnection = (HttpURLConnection) conn;
            httpUrlConnection.setRequestProperty("Content-type", "application/x-java-serialized-object");
            httpUrlConnection.setConnectTimeout(10000);
            httpUrlConnection.setReadTimeout(10000);
            httpUrlConnection.connect();
            this.is = httpUrlConnection.getInputStream();
            int fileSize = conn.getContentLength();
            System.out.println(url);
            if (fileSize > 20000) {
                try {
                    new File(path).mkdirs();
                } catch (Exception e) {
                    e.printStackTrace();
                }
                if (this.is == null) {
                    throw new RuntimeException("stream is null");
                }
                FileOutputStream fos = new FileOutputStream(String.valueOf(path) + filename2);
                byte[] buf = new byte[4096];
                System.out.println("开始下载:" + fileSize);
                while (true) {
                    int numread = this.is.read(buf);
                    if (numread == -1) {
                        break;
                    }
                    if (this.stop) {
                        if (this.is == null) {
                            break;
                        }
                        try {
                            this.is.close();
                            this.is = null;
                            break;
                        } catch (IOException e2) {
                            e2.printStackTrace();
                            break;
                        }
                    }
                    fos.write(buf, 0, numread);
                }
                try {
                    this.is.close();
                } catch (Exception ex) {
                    Log.e("tag", "自己打印的error: " + ex.getMessage(), ex);
                }
                try {
                    String md6 = MD5Util.getFileMD5String(f).toUpperCase();
                    System.out.println(String.valueOf(md6) + " | " + PublicData.hard_xml_md5.get(PublicData.musicID));
                    if (f.exists() && ((PublicData.mode == "easy" && md6.equals(PublicData.easy_xml_md5.get(PublicData.musicID))) || ((PublicData.mode == "normal" && md6.equals(PublicData.normal_xml_md5.get(PublicData.musicID))) || ((PublicData.mode == "hard" && md6.equals(PublicData.hard_xml_md5.get(PublicData.musicID))) || !PublicData.MD5CHECK)))) {
                        this.hostnumber = 0;
                        if (this.downloadthread != null) {
                            if (this.downloadthread.isAlive()) {
                                this.downloadthread.interrupt();
                            }
                            this.downloadthread = null;
                        }
                        this.downloadthread = new Thread() { // from class: com.kestrel.BBVP.SelectRoom.32
                            @Override // java.lang.Thread, java.lang.Runnable
                            public void run() {
                                System.out.println("下载完成");
                                SelectRoom.this.doDownloadTheFile_test(String.valueOf((String) SelectRoom.this.host.get(SelectRoom.this.hostnumber)) + "mv" + PublicData.musicID + "/mv.km", Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/", "mv.km");
                            }
                        };
                        this.downloadthread.start();
                        return;
                    }
                    sendMsg(7);
                    return;
                } catch (IOException e3) {
                    e3.printStackTrace();
                    return;
                }
            }
            if (PublicData.folder.size() != 0) {
                System.out.println("大小问题:" + fileSize);
                sendMsg(7);
            }
        } catch (Exception e4) {
            System.out.println("报错问题:" + e4.toString());
            if (PublicData.folder.size() != 0 && !this.stop) {
                if (f.exists()) {
                    f.delete();
                }
                sendMsg(7);
            }
        }
    }
}
