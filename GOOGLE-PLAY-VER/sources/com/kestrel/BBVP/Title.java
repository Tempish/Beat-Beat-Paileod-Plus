package com.kestrel.BBVP;

import android.annotation.SuppressLint;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.os.Environment;
import android.os.Handler;
import android.os.Message;
import android.os.Process;
import android.util.Log;
import android.view.KeyEvent;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Map;
import java.util.Random;
import org.anddev.andengine.audio.music.MusicFactory;
import org.anddev.andengine.audio.sound.SoundFactory;
import org.anddev.andengine.engine.Engine;
import org.anddev.andengine.engine.camera.Camera;
import org.anddev.andengine.engine.camera.hud.HUD;
import org.anddev.andengine.engine.handler.timer.ITimerCallback;
import org.anddev.andengine.engine.handler.timer.TimerHandler;
import org.anddev.andengine.engine.options.EngineOptions;
import org.anddev.andengine.engine.options.resolutionpolicy.RatioResolutionPolicy;
import org.anddev.andengine.entity.Entity;
import org.anddev.andengine.entity.IEntity;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;
import org.anddev.andengine.entity.modifier.AlphaModifier;
import org.anddev.andengine.entity.modifier.ColorModifier;
import org.anddev.andengine.entity.modifier.IEntityModifier;
import org.anddev.andengine.entity.modifier.MoveYModifier;
import org.anddev.andengine.entity.modifier.ParallelEntityModifier;
import org.anddev.andengine.entity.modifier.ScaleModifier;
import org.anddev.andengine.entity.modifier.SequenceEntityModifier;
import org.anddev.andengine.entity.primitive.Rectangle;
import org.anddev.andengine.entity.scene.Scene;
import org.anddev.andengine.entity.scene.background.ColorBackground;
import org.anddev.andengine.entity.sprite.AnimatedSprite;
import org.anddev.andengine.entity.sprite.Sprite;
import org.anddev.andengine.entity.text.ChangeableText;
import org.anddev.andengine.entity.util.FPSLogger;
import org.anddev.andengine.extension.input.touch.controller.MultiTouch;
import org.anddev.andengine.extension.input.touch.controller.MultiTouchController;
import org.anddev.andengine.extension.input.touch.exception.MultiTouchException;
import org.anddev.andengine.input.touch.TouchEvent;
import org.anddev.andengine.opengl.font.Font;
import org.anddev.andengine.opengl.texture.TextureOptions;
import org.anddev.andengine.opengl.texture.atlas.bitmap.BitmapTextureAtlas;
import org.anddev.andengine.opengl.texture.atlas.bitmap.BitmapTextureAtlasTextureRegionFactory;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.AssetBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.IBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.bitmap.BitmapTexture;
import org.anddev.andengine.opengl.texture.region.TextureRegion;
import org.anddev.andengine.opengl.texture.region.TiledTextureRegion;
import org.anddev.andengine.ui.activity.BaseGameActivity;
import org.anddev.andengine.util.modifier.IModifier;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"HandlerLeak"})
public class Title extends BaseGameActivity implements MediaPlayer.OnCompletionListener {
    private static final int CAMERA_HEIGHT = 480;
    private static final int CAMERA_WIDTH = 800;
    private TextureRegion HTP0TextureRegion;
    private TextureRegion HTP1TextureRegion;
    private TextureRegion HTP2TextureRegion;
    private TextureRegion HTP3TextureRegion;
    private TextureRegion HTP4TextureRegion;
    private TextureRegion HTP5TextureRegion;
    private TextureRegion HTP6TextureRegion;
    private TextureRegion HTP7TextureRegion;
    private Scene _scene;
    private Sprite background;
    private TextureRegion backgroundTextureRegion;
    private Rectangle black;
    private TextureRegion blackTextureRegion;
    private Sprite button;
    private TiledTextureRegion checkTextureRegion;
    private TextureRegion cubeTextureRegion;
    private Sprite downloadbar;
    private TextureRegion downloadbarTextureRegion;
    private Sprite downloadbarbackground;
    private TextureRegion downloadbarbackgroundTextureRegion;
    private ChangeableText downloadtext;
    private HUD hud;
    private InputStream is;
    private Camera mBoundChaseCamera;
    private BitmapTextureAtlas mDFont;
    private BitmapTextureAtlas mHTP;
    private MediaPlayer mMP;
    private BitmapTextureAtlas mSprite;
    private BitmapTextureAtlas mbackground;
    private BitmapTextureAtlas mcheck;
    private Font mdownloadFont;
    private AnimatedSprite mikubody;
    private TiledTextureRegion mikubodyTextureRegion;
    private TiledTextureRegion mikumouthTextureRegion;
    private TextureRegion titleTextureRegion;
    private TextureRegion titlebuttonTextureRegion;
    private Entity entity = new Entity();
    private Entity miku = new Entity();
    private Random random = new Random();
    private int version = 0;
    private int downloadnum = 0;
    private int folder = 0;
    private float downloadbarfloat = 0.0f;
    private String versionurl = "";
    private Handler handler = new Handler() { // from class: com.kestrel.BBVP.Title.1
        @Override // android.os.Handler
        @SuppressLint({"ShowToast"})
        public void handleMessage(Message msg) {
            if (!Thread.currentThread().isInterrupted()) {
                switch (msg.what) {
                    case 0:
                        Toast.makeText(Title.this, "Cannot read or write to SDCARD!", 1).show();
                        Title.this.reset();
                        break;
                    case 1:
                        if (Title.this.hostnumber >= Title.this.host.size()) {
                            Toast.makeText(Title.this, "Download failed. Please try again later!", 1).show();
                            Title.this.reset();
                        } else {
                            Title.this.hostnumber++;
                            Title.this.downloaddata(Title.this.downloadnum);
                        }
                        break;
                    case 2:
                        Toast.makeText(Title.this, "No networking, Please connection Internet and try again", 1).show();
                        Title.this.reset();
                        break;
                    case 3:
                        Toast.makeText(Title.this, "Check data is failed, Please try again later!", 1).show();
                        Title.this.reset();
                        break;
                    case 4:
                        Toast.makeText(Title.this, "Download failed. Please try again later!!", 1).show();
                        Title.this.reset();
                        break;
                    case 5:
                        try {
                            File yourFile = new File(Environment.getExternalStorageDirectory().getPath(), "/KGS/BBVP/detail.json");
                            FileInputStream stream = new FileInputStream(yourFile);
                            try {
                                FileChannel fc = stream.getChannel();
                                MappedByteBuffer bb = fc.map(FileChannel.MapMode.READ_ONLY, 0L, fc.size());
                                String jsonStr = Charset.forName("UTF-8").decode(bb).toString();
                                Title.this.getMap(jsonStr);
                                Title.this.downloadbarbackground.setVisible(true);
                                Title.this.downloadbar.setVisible(true);
                                Title.this.downloadtext.setVisible(true);
                                Title.this.downloaddata(Title.this.downloadnum);
                                stream.close();
                            } catch (Throwable th) {
                                stream.close();
                                throw th;
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                        break;
                }
            }
            super.handleMessage(msg);
        }
    };
    private boolean isplaying = false;
    private ArrayList<String> host = new ArrayList<>();
    private int hostnumber = 0;
    private boolean canback = false;
    private boolean stop = false;
    private ArrayList<Sprite> HTPA = new ArrayList<>();

    @Override // org.anddev.andengine.ui.IGameInterface
    public void onLoadComplete() {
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
        BitmapTextureAtlasTextureRegionFactory.setAssetBasePath("gfx/");
        MusicFactory.setAssetBasePath("mfx/");
        SoundFactory.setAssetBasePath("mfx/");
        this.mSprite = new BitmapTextureAtlas(2048, 1024, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.backgroundTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "titlebackground.png", 0, 0);
        this.blackTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "background.png", 802, 0);
        this.cubeTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "cube.png", 1604, 0);
        this.titleTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "title.png", 0, 610);
        this.titlebuttonTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "startbutton.png", 802, 610);
        this.downloadbarbackgroundTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "downloadbarbackground.png", 0, 752);
        this.downloadbarTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mSprite, this, "downloadbar.png", 120, 752);
        this.mHTP = new BitmapTextureAtlas(1024, 2048, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.HTP0TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP0.png", 0, 0);
        this.HTP1TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP1.png", 0, 170);
        this.HTP2TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP2.png", 0, 340);
        this.HTP3TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP3.png", 0, 510);
        this.HTP4TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP4.png", 0, 680);
        this.HTP5TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP5.png", 0, 850);
        this.HTP6TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP6.png", 0, 1020);
        this.HTP7TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mHTP, this, "HTP7.png", 0, 1190);
        this.mbackground = new BitmapTextureAtlas(2048, 512, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onmikubody = new AssetBitmapTextureAtlasSource(this, "gfx/mikubody.png");
        IBitmapTextureAtlasSource onmikumouth = new AssetBitmapTextureAtlasSource(this, "gfx/mikumouth.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mbackground, new TransparentBitmapTextureAtlasSource(2048, 512), 0, 0);
        this.mikubodyTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mbackground, onmikubody, 0, 0, 3, 1);
        this.mikumouthTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mbackground, onmikumouth, 1490, 0, 6, 1);
        this.mcheck = new BitmapTextureAtlas(1024, 256, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onbutton = new AssetBitmapTextureAtlasSource(this, "gfx/check.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mcheck, new TransparentBitmapTextureAtlasSource(1024, 256), 0, 0);
        this.checkTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mcheck, onbutton, 0, 0, 4, 1);
        this.mDFont = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mDFont, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.mdownloadFont = new Font(this.mDFont, Typeface.create(Typeface.DEFAULT, 1), 11.0f, true, -1);
        this.mEngine.getTextureManager().loadTextures(this.mSprite, this.mcheck, this.mbackground, this.mDFont, this.mHTP);
        this.mEngine.getFontManager().loadFonts(this.mdownloadFont);
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public Scene onLoadScene() {
        if (PublicData.debug) {
            this.versionurl = "http://iruinefree02.opendrive.com/files/M180Njg3NjYyOF9GNFVncl8zMjEy/version.json";
        } else {
            this.versionurl = "http://iruinefree02.opendrive.com/files/M180Njg3NjYyOF9GNFVncl8zMjEy/version.json";
        }
        PublicData.redownload();
        this.mEngine.registerUpdateHandler(new FPSLogger());
        this._scene = new Scene();
        this._scene.setBackground(new ColorBackground(0.0f, 0.0f, 0.0f));
        this.hud = new HUD();
        this.hud.setOnAreaTouchTraversalFrontToBack();
        this.hud.setTouchAreaBindingEnabled(true);
        this.mBoundChaseCamera.setHUD(this.hud);
        SharedPreferences mapsinformation = getSharedPreferences("", 0);
        this.version = mapsinformation.getInt("version", 0);
        for (int i = 0; i < 100; i++) {
            String h = mapsinformation.getString("host" + String.valueOf(i), "");
            if (h != "") {
                this.host.add(h);
            }
        }
        this.mMP = MediaPlayer.create(this, R.raw.melt);
        this.mMP.start();
        this.isplaying = true;
        this.mMP.setOnCompletionListener(this);
        Sprite blackbackground = new Sprite(0.0f, 0.0f, 800.0f, 480.0f, this.blackTextureRegion);
        this._scene.attachChild(blackbackground);
        this.background = new Sprite(0.0f, 0.0f, this.backgroundTextureRegion);
        this.background.setPosition(400.0f - (this.background.getWidth() / 2.0f), 480.0f);
        this.background.setRotationCenter(this.background.getWidth() / 2.0f, this.background.getHeight() / 2.0f);
        this.background.setScaleCenter(this.background.getWidth() / 2.0f, this.background.getHeight() / 2.0f);
        this.background.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.2
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                Title.this.background.registerEntityModifier(new SequenceEntityModifier(new MoveYModifier(0.5f, 480.0f, 480.0f - Title.this.background.getHeight())));
            }
        }));
        this.background.setZIndex(1);
        this._scene.attachChild(this.background);
        backgroundupdate();
        this.black = new Rectangle(0.0f, 0.0f, 800.0f, 480.0f);
        this.black.setColor(0.0f, 0.0f, 0.0f, 0.7f);
        this.black.setZIndex(1);
        this.black.setVisible(false);
        this._scene.attachChild(this.black);
        this.mikubody = new AnimatedSprite(0.0f, 480 - this.mikubodyTextureRegion.getHeight(), this.mikubodyTextureRegion);
        this.mikubody.setZIndex(1);
        this.mikubody.setCurrentTileIndex(0);
        this.miku.attachChild(this.mikubody);
        this.mikubody.registerUpdateHandler(new TimerHandler(1.0f, true, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.3
            int a = 0;

            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                this.a = Title.this.random.nextInt(10);
                if (this.a <= 2) {
                    Title.this.mikubody.animate(new long[]{200, 200, 200}, 0, 2, false);
                }
            }
        }));
        final AnimatedSprite mikumouth = new AnimatedSprite(193.0f, 235.0f, this.mikumouthTextureRegion);
        mikumouth.setZIndex(1);
        mikumouth.setCurrentTileIndex(0);
        this.miku.attachChild(mikumouth);
        mikumouth.registerUpdateHandler(new TimerHandler(0.5f, true, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.4
            int a = 0;

            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                this.a = Title.this.random.nextInt(6);
                mikumouth.setCurrentTileIndex(this.a);
            }
        }));
        this.miku.registerUpdateHandler(new TimerHandler(12.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.5
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                Title.this.black.setVisible(true);
                Title.this.miku.registerEntityModifier(new MoveYModifier(0.5f, 480.0f, 0.0f));
            }
        }));
        final Sprite title = new Sprite(400 - (this.titleTextureRegion.getWidth() / 2), 0.0f, this.titleTextureRegion);
        title.setZIndex(2);
        title.setColor(0.3f, 0.3f, 0.3f);
        title.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.6
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                title.registerEntityModifier(new SequenceEntityModifier(new ColorModifier(0.1f, 0.3f, 1.0f, 0.3f, 1.0f, 0.3f, 1.0f), new ColorModifier(0.1f, 1.0f, 0.3f, 1.0f, 0.3f, 1.0f, 0.3f), new ColorModifier(0.1f, 0.3f, 1.0f, 0.3f, 1.0f, 0.3f, 1.0f), new ColorModifier(0.1f, 1.0f, 0.3f, 1.0f, 0.3f, 1.0f, 0.3f), new ColorModifier(0.1f, 0.3f, 1.0f, 0.3f, 1.0f, 0.3f, 1.0f)));
            }
        }));
        this.hud.attachChild(title);
        this.button = new Sprite((800 - this.titlebuttonTextureRegion.getWidth()) - 20, (480 - this.titlebuttonTextureRegion.getHeight()) - 20, this.titlebuttonTextureRegion) { // from class: com.kestrel.BBVP.Title.7
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Type inference failed for: r1v3, types: [com.kestrel.BBVP.Title$7$2] */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            @SuppressLint({"HandlerLeak"})
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        setScale(0.9f);
                        return true;
                    case 1:
                        setScale(1.0f);
                        Title.this.stop = false;
                        final Handler handler = new Handler() { // from class: com.kestrel.BBVP.Title.7.1
                            @Override // android.os.Handler
                            public void handleMessage(Message msg) {
                                super.handleMessage(msg);
                                switch (msg.what) {
                                    case 1:
                                        Title.this.checkdata();
                                        break;
                                }
                            }
                        };
                        new Thread() { // from class: com.kestrel.BBVP.Title.7.2
                            @Override // java.lang.Thread, java.lang.Runnable
                            public void run() {
                                String result = DetailLoading.handleGet(Title.this.versionurl);
                                Title.this.getVersionMap(result);
                                Message message = handler.obtainMessage();
                                message.what = 1;
                                message.obj = result;
                                handler.sendMessage(message);
                            }
                        }.start();
                        Title.this.hud.unregisterTouchArea(this);
                        Title.this.entity.setVisible(true);
                        Title.this.HTPupdate();
                        return true;
                    default:
                        return true;
                }
            }
        };
        this.button.setZIndex(2);
        this.hud.attachChild(this.button);
        this.hud.registerTouchArea(this.button);
        Rectangle checkbackground = new Rectangle(0.0f, 0.0f, 800.0f, 480.0f);
        checkbackground.setColor(0.0f, 0.0f, 0.0f, 0.9f);
        checkbackground.setZIndex(0);
        this.entity.attachChild(checkbackground);
        AnimatedSprite check = new AnimatedSprite(0.0f, 0.0f, this.checkTextureRegion);
        check.setPosition(400.0f - (check.getWidth() / 2.0f), (240.0f - (check.getHeight() / 2.0f)) + 110.0f);
        check.setZIndex(1);
        check.animate(200L);
        this.entity.attachChild(check);
        Sprite htp0 = new Sprite(400 - (this.HTP0TextureRegion.getWidth() / 2), 60.0f, this.HTP0TextureRegion);
        htp0.setZIndex(1);
        this.HTPA.add(htp0);
        this.entity.attachChild(htp0);
        Sprite htp1 = new Sprite(htp0.getX(), htp0.getY(), this.HTP1TextureRegion);
        htp1.setZIndex(1);
        htp1.setVisible(false);
        this.HTPA.add(htp1);
        this.entity.attachChild(htp1);
        Sprite htp2 = new Sprite(htp0.getX(), htp0.getY(), this.HTP2TextureRegion);
        htp2.setZIndex(1);
        htp2.setVisible(false);
        this.HTPA.add(htp2);
        this.entity.attachChild(htp2);
        Sprite htp3 = new Sprite(htp0.getX(), htp0.getY(), this.HTP3TextureRegion);
        htp3.setZIndex(1);
        htp3.setVisible(false);
        this.HTPA.add(htp3);
        this.entity.attachChild(htp3);
        Sprite htp4 = new Sprite(htp0.getX(), htp0.getY(), this.HTP4TextureRegion);
        htp4.setZIndex(1);
        htp4.setVisible(false);
        this.HTPA.add(htp4);
        this.entity.attachChild(htp4);
        Sprite htp5 = new Sprite(htp0.getX(), htp0.getY(), this.HTP5TextureRegion);
        htp5.setZIndex(1);
        htp5.setVisible(false);
        this.HTPA.add(htp5);
        this.entity.attachChild(htp5);
        Sprite htp6 = new Sprite(htp0.getX(), htp0.getY(), this.HTP6TextureRegion);
        htp6.setZIndex(1);
        htp6.setVisible(false);
        this.HTPA.add(htp6);
        this.entity.attachChild(htp6);
        Sprite htp7 = new Sprite(htp0.getX(), htp0.getY(), this.HTP7TextureRegion);
        htp7.setZIndex(1);
        htp7.setVisible(false);
        this.HTPA.add(htp7);
        this.entity.attachChild(htp7);
        this.downloadbarbackground = new Sprite((check.getX() + (check.getWidth() / 2.0f)) - (this.downloadbarbackgroundTextureRegion.getWidth() / 2), check.getY() + (check.getHeight() / 2.0f) + 45.0f, this.downloadbarbackgroundTextureRegion);
        this.downloadbarbackground.setZIndex(1);
        this.downloadbarbackground.setVisible(false);
        this.entity.attachChild(this.downloadbarbackground);
        this.downloadbar = new Sprite((this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f)) - (this.downloadbarTextureRegion.getWidth() / 2), (this.downloadbarbackground.getY() + (this.downloadbarbackground.getHeight() / 2.0f)) - (this.downloadbarTextureRegion.getHeight() / 2), this.downloadbarTextureRegion);
        this.downloadbar.setZIndex(2);
        this.downloadbar.setScaleCenter(0.0f, this.downloadbar.getHeight() / 2.0f);
        this.downloadbar.setScaleX(this.downloadbarfloat);
        this.downloadbar.setVisible(false);
        this.entity.attachChild(this.downloadbar);
        this.downloadtext = new ChangeableText(this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f), this.downloadbarbackground.getY(), this.mdownloadFont, "0%", 4);
        this.downloadtext.setPosition((this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f)) - (this.downloadtext.getWidth() / 2.0f), (this.downloadbarbackground.getY() + (this.downloadbarbackground.getHeight() / 2.0f)) - (this.downloadtext.getHeight() / 2.0f));
        this.downloadtext.setZIndex(2);
        this.downloadtext.setVisible(false);
        this.entity.attachChild(this.downloadtext);
        this.entity.setVisible(false);
        this.entity.setZIndex(5);
        this.entity.sortChildren();
        this.hud.attachChild(this.entity);
        this.miku.setZIndex(1);
        this.hud.sortChildren();
        this.miku.setPosition(this.miku.getX(), 480.0f);
        this._scene.attachChild(this.miku);
        this._scene.sortChildren();
        this._scene.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.8
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                Title.this.canback = true;
            }
        }));
        return this._scene;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void HTPupdate() {
        for (Sprite htp : this.HTPA) {
            htp.setVisible(false);
        }
        this.HTPA.get(0).setVisible(true);
        this.entity.registerUpdateHandler(new TimerHandler(10.0f, true, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.9
            int num = 0;

            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                if (this.num >= Title.this.HTPA.size() - 1) {
                    this.num = 0;
                } else {
                    this.num++;
                }
                for (int i = 0; i < Title.this.HTPA.size(); i++) {
                    if (i == this.num) {
                        ((Sprite) Title.this.HTPA.get(i)).setVisible(true);
                    } else {
                        ((Sprite) Title.this.HTPA.get(i)).setVisible(false);
                    }
                }
            }
        }));
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.Title$10, reason: invalid class name */
    class AnonymousClass10 implements ITimerCallback {
        AnonymousClass10() {
        }

        @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
        public void onTimePassed(TimerHandler arg0) {
            float scale = Title.this.random.nextFloat() + 0.5f;
            final Sprite cube = new Sprite(Title.this.random.nextInt(Title.CAMERA_WIDTH) - 17, Title.this.random.nextInt(Title.CAMERA_HEIGHT) - 17, Title.this.cubeTextureRegion.deepCopy());
            cube.setRotationCenter(cube.getWidth() / 2.0f, cube.getHeight() / 2.0f);
            cube.setScaleCenter(cube.getWidth() / 2.0f, cube.getHeight() / 2.0f);
            cube.setRotation(Title.this.random.nextInt(360));
            cube.setZIndex(0);
            cube.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.Title.10.1
                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierStarted(IModifier<IEntity> arg1, IEntity arg2) {
                }

                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierFinished(IModifier<IEntity> arg1, IEntity arg2) {
                    Engine engine = Title.this.mEngine;
                    final Sprite sprite = cube;
                    engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.Title.10.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            sprite.setIgnoreUpdate(true);
                            Title.this._scene.detachChild(sprite);
                        }
                    });
                }
            }, new ParallelEntityModifier(new ScaleModifier(0.5f, 0.0f, scale), new AlphaModifier(0.5f, 0.0f, 1.0f), new ColorModifier(0.5f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f)), new ParallelEntityModifier(new ScaleModifier(0.5f, scale, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f), new ColorModifier(0.5f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f))));
            Title.this._scene.attachChild(cube);
            Title.this._scene.sortChildren();
        }
    }

    private void backgroundupdate() {
        this._scene.registerUpdateHandler(new TimerHandler(0.02f, true, new AnonymousClass10()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r3v63, types: [com.kestrel.BBVP.Title$11] */
    /* JADX WARN: Type inference failed for: r3v9, types: [com.kestrel.BBVP.Title$12] */
    public void checkdata() {
        if (PublicData.version > this.version && checkNetWorkStatus()) {
            if (PublicData.host.size() != 0) {
                SharedPreferences score = getSharedPreferences("", 0);
                SharedPreferences.Editor editor = score.edit();
                this.downloadnum = 0;
                for (int i = 0; i < PublicData.host.size(); i++) {
                    if (i < this.host.size()) {
                        this.host.set(i, PublicData.host.get(i));
                    } else {
                        this.host.add(PublicData.host.get(i));
                    }
                    editor.putString("host" + String.valueOf(i), PublicData.host.get(i));
                    editor.commit();
                }
                if (PublicData.version == 3) {
                    for (int i2 = 24; i2 > 0; i2--) {
                        File file = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2));
                        if (!file.exists() && i2 - 8 > 0) {
                            File file2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2 - 8));
                            file2.renameTo(file);
                        }
                        File easy = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/easy.xml");
                        if (easy.exists()) {
                            easy.delete();
                        }
                        File normal = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/normal.xml");
                        if (normal.exists()) {
                            normal.delete();
                        }
                        File hard = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/hard.xml");
                        if (hard.exists()) {
                            hard.delete();
                        }
                        File icon = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/icon.png");
                        if (icon.exists()) {
                            icon.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/icon.kg"));
                        }
                        File background = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/background.png");
                        if (background.exists()) {
                            background.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/background.kg"));
                        }
                        File mp3 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/sample.mp3");
                        if (mp3.exists()) {
                            mp3.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/sample.ks"));
                        }
                        File mv = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/mv.mp4");
                        if (mv.exists()) {
                            mv.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + String.valueOf(i2) + "/mv.km"));
                        }
                    }
                    File easy2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/easy.xml");
                    if (easy2.exists()) {
                        easy2.delete();
                    }
                    File normal2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/normal.xml");
                    if (normal2.exists()) {
                        normal2.delete();
                    }
                    File hard2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/hard.xml");
                    if (hard2.exists()) {
                        hard2.delete();
                    }
                    File icon2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/icon.png");
                    if (icon2.exists()) {
                        icon2.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/icon.kg"));
                    }
                    File background2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/background.png");
                    if (background2.exists()) {
                        background2.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/background.kg"));
                    }
                    File mp4 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/sample.mp3");
                    if (mp4.exists()) {
                        mp4.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/sample.ks"));
                    }
                    File mv2 = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/mv.mp4");
                    if (mv2.exists()) {
                        mv2.renameTo(new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv0/mv.km"));
                    }
                }
            }
            this.entity.setVisible(true);
            HTPupdate();
            new Thread() { // from class: com.kestrel.BBVP.Title.11
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    try {
                        Title.this.down_detail(PublicData.gamedetail, Environment.getExternalStorageDirectory() + "/KGS/BBVP/", "detail.json");
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            }.start();
            System.out.println(PublicData.version);
            return;
        }
        if (this.version == 0) {
            if (checkNetWorkStatus()) {
                sendMsg(4);
                return;
            } else {
                sendMsg(2);
                return;
            }
        }
        try {
            File yourFile = new File(Environment.getExternalStorageDirectory().getPath(), "/KGS/BBVP/detail.json");
            if (yourFile.exists() && yourFile.length() > 2000) {
                FileInputStream stream = new FileInputStream(yourFile);
                try {
                    FileChannel fc = stream.getChannel();
                    MappedByteBuffer bb = fc.map(FileChannel.MapMode.READ_ONLY, 0L, fc.size());
                    String jsonStr = Charset.forName("UTF-8").decode(bb).toString();
                    getMap(jsonStr);
                    this.downloadbarbackground.setVisible(true);
                    this.downloadbar.setVisible(true);
                    this.downloadtext.setVisible(true);
                    downloaddata(this.downloadnum);
                    if (PublicData.host.size() != 0) {
                        SharedPreferences score2 = getSharedPreferences("", 0);
                        SharedPreferences.Editor editor2 = score2.edit();
                        for (int i3 = 0; i3 < PublicData.host.size(); i3++) {
                            if (i3 < this.host.size()) {
                                this.host.set(i3, PublicData.host.get(i3));
                            } else {
                                this.host.add(PublicData.host.get(i3));
                            }
                            editor2.putString("host" + String.valueOf(i3), PublicData.host.get(i3));
                            editor2.commit();
                        }
                    }
                    System.out.println("没有更新");
                    return;
                } finally {
                    stream.close();
                }
            }
            if (checkNetWorkStatus()) {
                if (PublicData.host.size() != 0) {
                    SharedPreferences score3 = getSharedPreferences("", 0);
                    SharedPreferences.Editor editor3 = score3.edit();
                    for (int i4 = 0; i4 < PublicData.host.size(); i4++) {
                        if (i4 < this.host.size()) {
                            this.host.set(i4, PublicData.host.get(i4));
                        } else {
                            this.host.add(PublicData.host.get(i4));
                        }
                        editor3.putString("host" + String.valueOf(i4), PublicData.host.get(i4));
                        editor3.commit();
                    }
                }
                new Thread() { // from class: com.kestrel.BBVP.Title.12
                    @Override // java.lang.Thread, java.lang.Runnable
                    public void run() {
                        try {
                            Title.this.down_detail(PublicData.gamedetail, Environment.getExternalStorageDirectory() + "/KGS/BBVP/", "detail.json");
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                    }
                }.start();
                return;
            }
            sendMsg(2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Map<String, Object> getVersionMap(String jsonString) {
        if (jsonString != null) {
            try {
                JSONObject jsonObject = new JSONObject(jsonString).getJSONObject(TMXConstants.TAG_DATA);
                PublicData.version = Integer.parseInt(jsonObject.optString("version"));
                PublicData.gamedetail = jsonObject.optString("detail");
                JSONArray hostarray = jsonObject.getJSONArray("host");
                if (hostarray != null && hostarray.length() > 0) {
                    for (int i = 0; i < hostarray.length(); i++) {
                        PublicData.host.add(hostarray.getString(i));
                        System.out.println(PublicData.host);
                    }
                    return null;
                }
                return null;
            } catch (JSONException e) {
                e.printStackTrace();
                return null;
            }
        }
        if (this.version != 0) {
            checkdata();
            return null;
        }
        sendMsg(3);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r3v57, types: [com.kestrel.BBVP.Title$13] */
    public void downloaddata(int pint) {
        if (PublicData.url.size() != 0 && pint <= PublicData.url.size() - 1 && this.entity.isVisible()) {
            this.downloadbarfloat = pint / PublicData.url.size();
            this.downloadbar.setScaleX(this.downloadbarfloat);
            this.downloadtext.setText(String.valueOf(String.valueOf((int) (this.downloadbarfloat * 100.0f))) + "%");
            this.downloadtext.setPosition((this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f)) - (this.downloadtext.getWidth() / 2.0f), (this.downloadbarbackground.getY() + (this.downloadbarbackground.getHeight() / 2.0f)) - (this.downloadtext.getHeight() / 2.0f));
            if (this.hostnumber < this.host.size()) {
                new Thread() { // from class: com.kestrel.BBVP.Title.13
                    @Override // java.lang.Thread, java.lang.Runnable
                    public void run() {
                        try {
                            Title.this.down_file(String.valueOf((String) Title.this.host.get(Title.this.hostnumber)) + PublicData.folder.get(Title.this.downloadnum) + PublicData.url.get(Title.this.downloadnum), Environment.getExternalStorageDirectory() + "/KGS/BBVP/" + PublicData.folder.get(Title.this.downloadnum), PublicData.url.get(Title.this.downloadnum));
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                    }
                }.start();
                return;
            } else {
                sendMsg(4);
                return;
            }
        }
        if (PublicData.url.size() != 0 && pint >= PublicData.url.size() && this.entity.isVisible() && PublicData.musicname.size() != 0 && PublicData.musicinformation.size() != 0 && PublicData.mv_md5.size() != 0 && PublicData.easy_xml_md5.size() != 0 && PublicData.normal_xml_md5.size() != 0 && PublicData.hard_xml_md5.size() != 0) {
            this.version = PublicData.version;
            SharedPreferences score = getSharedPreferences("", 0);
            SharedPreferences.Editor editor = score.edit();
            editor.putInt("version", this.version);
            editor.commit();
            this.downloadbar.setScaleX(1.0f);
            this.downloadtext.setText("100%");
            this.downloadtext.setPosition((this.downloadbarbackground.getX() + (this.downloadbarbackground.getWidth() / 2.0f)) - (this.downloadtext.getWidth() / 2.0f), (this.downloadbarbackground.getY() + (this.downloadbarbackground.getHeight() / 2.0f)) - (this.downloadtext.getHeight() / 2.0f));
            this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.Title.14
                @Override // java.lang.Runnable
                public void run() {
                    if (Title.this._scene != null) {
                        Title.this.mEngine.getScene().unregisterUpdateHandler(Title.this._scene);
                        for (int i = 0; i < Title.this.entity.getChildCount(); i++) {
                            Title.this.entity.getChild(i).setIgnoreUpdate(true);
                            Title.this.entity.getChild(i).detachChildren();
                            Title.this.entity.getChild(i).clearEntityModifiers();
                            Title.this.entity.getChild(i).clearUpdateHandlers();
                        }
                        for (int i2 = 0; i2 < Title.this.miku.getChildCount(); i2++) {
                            Title.this.miku.getChild(i2).setIgnoreUpdate(true);
                            Title.this.miku.getChild(i2).detachChildren();
                            Title.this.miku.getChild(i2).clearEntityModifiers();
                            Title.this.miku.getChild(i2).clearUpdateHandlers();
                        }
                        for (int i3 = 0; i3 < Title.this._scene.getChildCount(); i3++) {
                            Title.this._scene.getChild(i3).setIgnoreUpdate(true);
                            Title.this._scene.getChild(i3).detachChildren();
                            Title.this._scene.getChild(i3).clearEntityModifiers();
                            Title.this._scene.getChild(i3).clearUpdateHandlers();
                        }
                    }
                }
            });
            Intent intent = new Intent();
            intent.setClass(this, SelectRoom.class);
            startActivity(intent);
            finish();
            System.gc();
            return;
        }
        if (pint >= PublicData.url.size() && this.entity.isVisible()) {
            if (PublicData.musicname.size() == 0 || PublicData.musicinformation.size() == 0 || PublicData.mv_md5.size() == 0 || PublicData.easy_xml_md5.size() == 0 || PublicData.normal_xml_md5.size() == 0 || PublicData.hard_xml_md5.size() == 0) {
                sendMsg(3);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void down_detail(String url, String path, String filename) throws IOException {
        try {
            if (!Environment.getExternalStorageState().equals("mounted")) {
                sendMsg(5);
                return;
            }
            System.out.println(url);
            if (checkNetWorkStatus()) {
                try {
                    String filename2 = url.substring(url.lastIndexOf("/") + 1);
                    URL myURL = new URL(url);
                    URLConnection conn = myURL.openConnection();
                    conn.connect();
                    this.is = conn.getInputStream();
                    int fileSize = conn.getContentLength();
                    if (fileSize > 2000) {
                        try {
                            new File(path).mkdirs();
                        } catch (Exception e) {
                        }
                        if (this.is == null) {
                            throw new RuntimeException("stream is null");
                        }
                        FileOutputStream fos = new FileOutputStream(String.valueOf(path) + filename2);
                        byte[] buf = new byte[1024];
                        while (true) {
                            int numread = this.is.read(buf);
                            if (numread != -1) {
                                fos.write(buf, 0, numread);
                            } else {
                                sendMsg(5);
                                try {
                                    this.is.close();
                                    return;
                                } catch (Exception ex) {
                                    Log.e("tag", "error: " + ex.getMessage(), ex);
                                    return;
                                }
                            }
                        }
                    } else {
                        System.out.println("大小问题:" + fileSize);
                        sendMsg(4);
                    }
                } catch (Exception e2) {
                    sendMsg(4);
                }
            } else if (!checkNetWorkStatus()) {
                sendMsg(2);
            }
        } catch (Exception e3) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void down_file(String url, String path, String filename) throws IOException {
        System.setProperty("http.keepAlive", "false");
        if (!Environment.getExternalStorageState().equals("mounted")) {
            sendMsg(0);
            return;
        }
        System.out.println(url);
        File f = new File(String.valueOf(path) + filename);
        String md5 = null;
        try {
            md5 = MD5Util.getFileMD5String(f).toUpperCase();
        } catch (IOException e1) {
            e1.printStackTrace();
        }
        if (f.exists() && md5.equals(PublicData.data_md5.get(this.downloadnum))) {
            this.hostnumber = 0;
            this.downloadnum++;
            downloaddata(this.downloadnum);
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
            System.out.println("文件MD5:" + md5 + " | 固定MD5：" + PublicData.data_md5.get(this.downloadnum));
            if (fileSize > 2000) {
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
                    if (md6 != null && md6.equals(PublicData.data_md5.get(this.downloadnum))) {
                        this.hostnumber = 0;
                        this.downloadnum++;
                        downloaddata(this.downloadnum);
                    } else if (!this.stop) {
                        sendMsg(1);
                    }
                    return;
                } catch (IOException e3) {
                    e3.printStackTrace();
                    return;
                }
            }
            if (PublicData.folder.size() != 0) {
                System.out.println("大小问题:" + fileSize);
                sendMsg(1);
            }
        } catch (Exception e4) {
            System.out.println("报错问题:" + e4.toString());
            if (PublicData.folder.size() != 0 && !this.stop) {
                if (f.exists()) {
                    f.delete();
                }
                sendMsg(1);
            }
        }
    }

    private void sendMsg(int flag) {
        Message msg = new Message();
        msg.what = flag;
        this.handler.sendMessage(msg);
    }

    public Map<String, Object> getMap(String jsonString) {
        try {
            JSONObject jsonObject = new JSONObject(jsonString).getJSONObject(TMXConstants.TAG_DATA);
            JSONArray seasonarray = jsonObject.getJSONArray("season");
            if (seasonarray != null && seasonarray.length() > 0) {
                for (int i = 0; i < seasonarray.length(); i++) {
                    PublicData.BBVPseason.add(String.valueOf(i));
                    for (int p = 0; p < seasonarray.getJSONObject(i).getJSONArray("music").length(); p++) {
                        PublicData.belong.add(Integer.valueOf(i));
                        PublicData.musicname.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("name"));
                        PublicData.musicinformation.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("information"));
                        PublicData.easy.add(Integer.valueOf(Integer.parseInt(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("easy"))));
                        PublicData.normal.add(Integer.valueOf(Integer.parseInt(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("normal"))));
                        PublicData.hard.add(Integer.valueOf(Integer.parseInt(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("hard"))));
                        PublicData.googleid.put("music" + String.valueOf(this.folder) + "easy", seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("easy_id"));
                        PublicData.googleid.put("music" + String.valueOf(this.folder) + "normal", seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("normal_id"));
                        PublicData.googleid.put("music" + String.valueOf(this.folder) + "hard", seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("hard_id"));
                        PublicData.easy_xml_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("easy_xml_md5"));
                        PublicData.normal_xml_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("normal_xml_md5"));
                        PublicData.hard_xml_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("hard_xml_md5"));
                        PublicData.mv_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("mv_md5"));
                        PublicData.url.add("icon.kg");
                        PublicData.folder.add("mv" + String.valueOf(this.folder) + "/");
                        PublicData.data_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("icon_md5"));
                        PublicData.url.add("background.kg");
                        PublicData.folder.add("mv" + String.valueOf(this.folder) + "/");
                        PublicData.data_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("background_md5"));
                        PublicData.url.add("sample.ks");
                        PublicData.folder.add("mv" + String.valueOf(this.folder) + "/");
                        PublicData.data_md5.add(seasonarray.getJSONObject(i).getJSONArray("music").getJSONObject(p).getString("sample_md5"));
                        this.folder++;
                    }
                }
                return null;
            }
            return null;
        } catch (JSONException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, org.anddev.andengine.ui.IGameInterface
    public void onPauseGame() {
        if (this.mMP != null && this.mMP.isPlaying()) {
            this.mMP.pause();
        } else {
            this._scene.clearUpdateHandlers();
        }
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, org.anddev.andengine.ui.IGameInterface
    public void onResumeGame() {
        if (this.mMP != null && !this.mMP.isPlaying() && this.isplaying) {
            this.mMP.start();
        } else if (!this.isplaying) {
            this.hud.registerUpdateHandler(new TimerHandler(5.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.15
                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                public void onTimePassed(TimerHandler arg0) {
                    Title.this.mMP.start();
                    Title.this.isplaying = true;
                    Title.this.miku.registerUpdateHandler(new TimerHandler(12.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.15.1
                        @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                        public void onTimePassed(TimerHandler arg1) {
                            Title.this.black.setVisible(true);
                            Title.this.miku.registerEntityModifier(new MoveYModifier(0.5f, 480.0f, 0.0f));
                        }
                    }));
                }
            }));
        }
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer arg0) {
        this.isplaying = false;
        this.black.setVisible(false);
        this.miku.registerEntityModifier(new MoveYModifier(0.5f, 0.0f, 480.0f));
        this.hud.registerUpdateHandler(new TimerHandler(5.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.16
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg1) {
                Title.this.mMP.start();
                Title.this.isplaying = true;
                Title.this.miku.registerUpdateHandler(new TimerHandler(12.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.Title.16.1
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg2) {
                        Title.this.black.setVisible(true);
                        Title.this.miku.registerEntityModifier(new MoveYModifier(0.5f, 480.0f, 0.0f));
                    }
                }));
            }
        }));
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
    public void reset() {
        PublicData.redownload();
        this.entity.setVisible(false);
        this.entity.clearUpdateHandlers();
        this.downloadbarbackground.setVisible(false);
        this.downloadbar.setVisible(false);
        this.downloadtext.setVisible(false);
        this.folder = 0;
        this.downloadbarfloat = 0.0f;
        this.hostnumber = 0;
        this.hud.registerTouchArea(this.button);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == 4 && event.getRepeatCount() == 0) {
            if (this.canback) {
                if (this.entity.isVisible()) {
                    this.stop = true;
                    if (this.downloadbar.isVisible()) {
                        File f = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/" + PublicData.folder.get(this.downloadnum) + PublicData.url.get(this.downloadnum));
                        if (f.exists()) {
                            System.out.println("删除：" + f);
                            f.delete();
                        }
                    }
                    reset();
                } else {
                    Process.killProcess(Process.myPid());
                }
            }
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }
}
