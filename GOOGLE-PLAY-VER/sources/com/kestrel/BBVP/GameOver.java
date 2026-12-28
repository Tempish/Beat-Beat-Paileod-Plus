package com.kestrel.BBVP;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Environment;
import android.support.v4.media.TransportMediator;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.widget.Toast;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import org.anddev.andengine.audio.music.MusicFactory;
import org.anddev.andengine.audio.sound.Sound;
import org.anddev.andengine.audio.sound.SoundFactory;
import org.anddev.andengine.engine.Engine;
import org.anddev.andengine.engine.camera.Camera;
import org.anddev.andengine.engine.camera.hud.HUD;
import org.anddev.andengine.engine.handler.timer.ITimerCallback;
import org.anddev.andengine.engine.handler.timer.TimerHandler;
import org.anddev.andengine.engine.options.EngineOptions;
import org.anddev.andengine.engine.options.resolutionpolicy.RatioResolutionPolicy;
import org.anddev.andengine.entity.Entity;
import org.anddev.andengine.entity.modifier.AlphaModifier;
import org.anddev.andengine.entity.modifier.ColorModifier;
import org.anddev.andengine.entity.modifier.MoveXModifier;
import org.anddev.andengine.entity.modifier.MoveYModifier;
import org.anddev.andengine.entity.modifier.ParallelEntityModifier;
import org.anddev.andengine.entity.modifier.SequenceEntityModifier;
import org.anddev.andengine.entity.primitive.Rectangle;
import org.anddev.andengine.entity.scene.Scene;
import org.anddev.andengine.entity.scene.background.ColorBackground;
import org.anddev.andengine.entity.sprite.AnimatedSprite;
import org.anddev.andengine.entity.sprite.Sprite;
import org.anddev.andengine.entity.text.Text;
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
import org.anddev.andengine.util.Debug;

/* JADX INFO: loaded from: classes.dex */
public class GameOver extends BBVPBaseGameActivity {
    private static final int CAMERA_HEIGHT = 480;
    private static final int CAMERA_WIDTH = 800;
    private TextureRegion ATextureRegion;
    private TextureRegion BTextureRegion;
    private TextureRegion CTextureRegion;
    private TextureRegion DTextureRegion;
    private TextureRegion ETextureRegion;
    private TextureRegion FTextureRegion;
    private TextureRegion SSTextureRegion;
    private TextureRegion STextureRegion;
    private Scene _scene;
    private TextureRegion backTextureRegion;
    private TextureRegion backgroundTextureRegion;
    private BitmapTextureAtlas bigBitmap;
    private Font bigfont;
    private TextureRegion congratulationTextureRegion;
    private TextureRegion gameoverTextureRegion;
    private HUD hud;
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
    private TextureRegion informationTextureRegion;
    private Camera mBoundChaseCamera;
    private BitmapTextureAtlas mbackground;
    private TiledTextureRegion mikuconTextureRegion;
    private TiledTextureRegion mikuoverTextureRegion;
    private BitmapTextureAtlas minformation;
    private BitmapTextureAtlas mmikucon;
    private BitmapTextureAtlas msecret;
    private BitmapTextureAtlas newBitmap;
    private Font newfont;
    private TextureRegion secretTextureRegion;
    private BitmapTextureAtlas secreticon;
    private Sprite sicon;
    private BitmapTextureAtlas smallBitmap;
    private Font smallfont;
    private Entity entity = new Entity();
    private Entity secret = new Entity();
    private int highscore = 0;
    private Sound[] miku = new Sound[2];
    private int evaluate = 7;
    private boolean seasonunlock = true;
    private ArrayList<TextureRegion> secretTextures2 = new ArrayList<>();
    private final int[] secretnum = {0, 0, 1, 2, 3, 0, 0, 4, 4, 5, 6, 7, 4, 4, 8, 8, 9, 10, 8, 8, 8};
    private ArrayList<Sprite> secretArr = new ArrayList<>();

    @Override // org.anddev.andengine.ui.IGameInterface
    public void onLoadComplete() {
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity, org.anddev.andengine.ui.activity.BaseGameActivity
    protected void onSetContentView() {
        DisplayMetrics metric = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(metric);
        setContentView(R.layout.over);
        this.mRenderSurfaceView = (RenderSurfaceView) findViewById(R.id.overview);
        this.mRenderSurfaceView.setRenderer(this.mEngine);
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
        FileBitmapTextureAtlasSource source = new FileBitmapTextureAtlasSource(new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + String.valueOf(PublicData.musicID) + "/background.kg"));
        this.mbackground = new BitmapTextureAtlas(512, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.backgroundTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mbackground, source, 0, 0);
        FileBitmapTextureAtlasSource icon = new FileBitmapTextureAtlasSource(new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + String.valueOf((Integer.parseInt(PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue())) * 8) + 8) + "/icon.kg"));
        this.secreticon = new BitmapTextureAtlas(512, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.secretTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromSource(this.secreticon, icon, 0, 0);
        this.minformation = new BitmapTextureAtlas(1024, 512, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.informationTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "gameoverinformation.png", 0, 0);
        this.backTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "back.png", 0, 251);
        this.congratulationTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "congratulation.png", 0, 314);
        this.gameoverTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "gameover.png", 0, 367);
        this.SSTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateSS.png", 0, 422);
        this.STextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateS.png", TransportMediator.KEYCODE_MEDIA_PAUSE, 422);
        this.ATextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateA.png", 254, 422);
        this.BTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateB.png", 381, 422);
        this.CTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateC.png", 508, 422);
        this.DTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateD.png", 635, 422);
        this.ETextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateE.png", 762, 422);
        this.FTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.minformation, this, "evaluateF.png", 889, 422);
        this.msecret = new BitmapTextureAtlas(512, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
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
        this.mmikucon = new BitmapTextureAtlas(2048, 1024, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onmikucon = new AssetBitmapTextureAtlasSource(this, "gfx/mikucon.png");
        IBitmapTextureAtlasSource onmikuover = new AssetBitmapTextureAtlasSource(this, "gfx/mikuover.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mmikucon, new TransparentBitmapTextureAtlasSource(2048, 1024), 0, 0);
        this.mikuconTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mmikucon, onmikucon, 0, 0, 3, 2);
        this.mikuoverTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mmikucon, onmikuover, 0, 574, 3, 2);
        try {
            this.miku[0] = SoundFactory.createSoundFromAsset(this.mEngine.getSoundManager(), this, "e.mp3");
            this.miku[1] = SoundFactory.createSoundFromAsset(this.mEngine.getSoundManager(), this, "laugh.mp3");
        } catch (IOException e) {
            Debug.e(e);
        }
        this.smallBitmap = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.smallBitmap, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.smallfont = new Font(this.smallBitmap, Typeface.create(Typeface.DEFAULT_BOLD, 0), 20.0f, true, -1);
        this.newBitmap = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.newBitmap, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.newfont = new Font(this.newBitmap, Typeface.create(Typeface.DEFAULT_BOLD, 0), 15.0f, true, -1);
        this.bigBitmap = new BitmapTextureAtlas(256, 256, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.bigBitmap, new TransparentBitmapTextureAtlasSource(256, 256), 0, 0);
        this.bigfont = new Font(this.bigBitmap, Typeface.create(Typeface.DEFAULT_BOLD, 0), 30.0f, true, -1);
        this.mEngine.getTextureManager().loadTextures(this.minformation, this.mmikucon, this.smallBitmap, this.bigBitmap, this.mbackground, this.newBitmap, this.msecret, this.secreticon);
        this.mEngine.getFontManager().loadFonts(this.smallfont, this.bigfont, this.newfont);
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public Scene onLoadScene() {
        this.mEngine.registerUpdateHandler(new FPSLogger());
        this._scene = new Scene();
        this._scene.setBackground(new ColorBackground(0.0f, 0.0f, 0.0f));
        this.hud = new HUD();
        this.hud.setOnAreaTouchTraversalFrontToBack();
        this.hud.setTouchAreaBindingEnabled(true);
        this.mBoundChaseCamera.setHUD(this.hud);
        final SharedPreferences mapsinformation = getSharedPreferences("", 0);
        SharedPreferences.Editor editor = mapsinformation.edit();
        this.highscore = mapsinformation.getInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(PublicData.musicID % 8) + PublicData.mode + "score", 0);
        Sprite background = new Sprite(0.0f, 0.0f, 800.0f, 480.0f, this.backgroundTextureRegion);
        background.setZIndex(0);
        this._scene.attachChild(background);
        Rectangle black = new Rectangle(0.0f, 0.0f, 800.0f, 480.0f);
        black.setColor(0.0f, 0.0f, 0.0f, 0.7f);
        black.setZIndex(0);
        this._scene.attachChild(black);
        Sprite back = new Sprite((800 - this.backTextureRegion.getWidth()) - 10, (480 - this.backTextureRegion.getHeight()) - 10, this.backTextureRegion) { // from class: com.kestrel.BBVP.GameOver.1
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        setScale(0.9f);
                        break;
                    case 1:
                        setScale(1.0f);
                        if (!PublicData.gameover && PublicData.musicID != 0 && PublicData.musicID % 8 != 0 && !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(PublicData.musicID % 8) + PublicData.mode, false)) {
                            SharedPreferences.Editor editor2 = mapsinformation.edit();
                            GameOver.this.sicon = new Sprite(400 - (GameOver.this.secretTextureRegion.getWidth() / 2), 240 - (GameOver.this.secretTextureRegion.getHeight() / 2), GameOver.this.secretTextureRegion);
                            GameOver.this.secret.attachChild(GameOver.this.sicon);
                            for (int i = 0; i < 21; i++) {
                                int sx = i % 7;
                                int sy = i / 7;
                                if ((sy != 0 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(sx + 1) + "easy", false)) && ((sy != 1 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(sx + 1) + "normal", false)) && (sy != 2 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(sx + 1) + "hard", false)))) {
                                    Sprite si = new Sprite((sx * 42.857f) + GameOver.this.sicon.getX(), (sy * 60) + GameOver.this.sicon.getY(), (TextureRegion) GameOver.this.secretTextures2.get(GameOver.this.secretnum[i]));
                                    si.setZIndex(3);
                                    GameOver.this.secretArr.add(si);
                                    GameOver.this.secret.attachChild(si);
                                    if (PublicData.mode == "easy" && sy == 0 && PublicData.musicID % 8 == sx + 1) {
                                        si.registerEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(1.0f, 1.0f, 0.0f))));
                                    } else if (PublicData.mode == "normal" && sy == 1 && PublicData.musicID % 8 == sx + 1) {
                                        si.registerEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(1.0f, 1.0f, 0.0f))));
                                    } else if (PublicData.mode == "hard" && sy == 2 && PublicData.musicID % 8 == sx + 1) {
                                        si.registerEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(1.0f, 1.0f, 0.0f))));
                                    }
                                }
                            }
                            editor2.putBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(PublicData.musicID % 8) + PublicData.mode, true);
                            editor2.commit();
                            for (int i2 = 1; i2 < 8; i2++) {
                                if (!mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i2) + "easy", false)) {
                                    GameOver.this.seasonunlock = false;
                                }
                                if (!mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i2) + "normal", false)) {
                                    GameOver.this.seasonunlock = false;
                                }
                                if (!mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i2) + "hard", false)) {
                                    GameOver.this.seasonunlock = false;
                                }
                            }
                            if (GameOver.this.seasonunlock) {
                                editor2.putBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "unlock", true);
                                editor2.commit();
                            }
                            GameOver.this.secret.setVisible(true);
                        } else if (PublicData.signin) {
                            if (PublicData.score > GameOver.this.highscore) {
                                if (GameOver.this.getGamesClient().isConnected()) {
                                    GameOver.this.getGamesClient().submitScore(PublicData.googleid.get(String.valueOf("music" + PublicData.musicID + PublicData.mode)), PublicData.score);
                                    GameOver.this.over();
                                }
                            } else {
                                GameOver.this.over();
                            }
                        } else {
                            GameOver.this.over();
                        }
                        break;
                }
                return true;
            }
        };
        this.hud.attachChild(back);
        this.hud.registerTouchArea(back);
        if (!PublicData.gameover) {
            int point = PublicData.perfect + PublicData.great + PublicData.good + PublicData.bad + PublicData.miss;
            int pl = point / 8;
            int bad = PublicData.miss + PublicData.bad;
            int good = PublicData.great + PublicData.good;
            if (bad != 0) {
                this.evaluate--;
            }
            for (int i = this.evaluate; i > 0; i--) {
                if (bad >= pl) {
                    this.evaluate--;
                    bad -= pl;
                }
                if (good >= pl) {
                    this.evaluate--;
                    good -= pl;
                }
            }
            if (this.evaluate == 7) {
                final Sprite eva = new Sprite(0 - this.SSTextureRegion.getWidth(), 115.0f, this.SSTextureRegion);
                eva.setZIndex(1);
                eva.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.2
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva.registerEntityModifier(new MoveXModifier(0.5f, eva.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva);
            } else if (this.evaluate == 6) {
                final Sprite eva2 = new Sprite(0 - this.STextureRegion.getWidth(), 115.0f, this.STextureRegion);
                eva2.setZIndex(1);
                eva2.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.3
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva2.registerEntityModifier(new MoveXModifier(0.5f, eva2.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva2);
            } else if (this.evaluate == 5) {
                final Sprite eva3 = new Sprite(0 - this.ATextureRegion.getWidth(), 115.0f, this.ATextureRegion);
                eva3.setZIndex(1);
                eva3.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.4
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva3.registerEntityModifier(new MoveXModifier(0.5f, eva3.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva3);
            } else if (this.evaluate == 4) {
                final Sprite eva4 = new Sprite(0 - this.BTextureRegion.getWidth(), 115.0f, this.BTextureRegion);
                eva4.setZIndex(1);
                eva4.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.5
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva4.registerEntityModifier(new MoveXModifier(0.5f, eva4.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva4);
            } else if (this.evaluate == 3) {
                final Sprite eva5 = new Sprite(0 - this.CTextureRegion.getWidth(), 115.0f, this.CTextureRegion);
                eva5.setZIndex(1);
                eva5.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.6
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva5.registerEntityModifier(new MoveXModifier(0.5f, eva5.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva5);
            } else if (this.evaluate == 2) {
                final Sprite eva6 = new Sprite(0 - this.DTextureRegion.getWidth(), 115.0f, this.DTextureRegion);
                eva6.setZIndex(1);
                eva6.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.7
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva6.registerEntityModifier(new MoveXModifier(0.5f, eva6.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva6);
            } else if (this.evaluate == 1) {
                final Sprite eva7 = new Sprite(0 - this.ETextureRegion.getWidth(), 115.0f, this.ETextureRegion);
                eva7.setZIndex(1);
                eva7.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.8
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva7.registerEntityModifier(new MoveXModifier(0.5f, eva7.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva7);
            } else if (this.evaluate == 0) {
                final Sprite eva8 = new Sprite(0 - this.FTextureRegion.getWidth(), 115.0f, this.FTextureRegion);
                eva8.setZIndex(1);
                eva8.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.9
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg0) {
                        eva8.registerEntityModifier(new MoveXModifier(0.5f, eva8.getX(), 0.0f));
                    }
                }));
                this._scene.attachChild(eva8);
            }
            final AnimatedSprite mikucon = new AnimatedSprite(0.0f, 481.0f, this.mikuconTextureRegion);
            mikucon.animate(100L);
            mikucon.setZIndex(1);
            this._scene.attachChild(mikucon);
            final Sprite con = new Sprite(400 - (this.congratulationTextureRegion.getWidth() / 2), -100.0f, this.congratulationTextureRegion);
            con.setZIndex(1);
            con.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.10
                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                public void onTimePassed(TimerHandler arg0) {
                    mikucon.registerEntityModifier(new MoveYModifier(0.5f, mikucon.getY(), mikucon.getY() - mikucon.getHeight()));
                    con.registerEntityModifier(new MoveYModifier(0.5f, -100.0f, 30.0f));
                    GameOver.this.miku[1].play();
                }
            }));
            this._scene.attachChild(con);
        } else {
            final AnimatedSprite mikugameover = new AnimatedSprite(0.0f, 480.0f, this.mikuoverTextureRegion);
            mikugameover.animate(100L);
            mikugameover.setZIndex(1);
            this._scene.attachChild(mikugameover);
            final Sprite gameover = new Sprite(400 - (this.gameoverTextureRegion.getWidth() / 2), -100.0f, this.gameoverTextureRegion);
            gameover.setZIndex(1);
            gameover.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.11
                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                public void onTimePassed(TimerHandler arg0) {
                    mikugameover.registerEntityModifier(new MoveYModifier(0.5f, mikugameover.getY(), mikugameover.getY() - mikugameover.getHeight()));
                    gameover.registerEntityModifier(new MoveYModifier(0.5f, -100.0f, 30.0f));
                    GameOver.this.miku[0].play();
                }
            }));
            this._scene.attachChild(gameover);
        }
        Sprite information = new Sprite((800 - this.informationTextureRegion.getWidth()) - 40, 240 - (this.informationTextureRegion.getHeight() / 2), this.informationTextureRegion);
        information.setZIndex(0);
        this.entity.attachChild(information);
        Text perfect = new Text(information.getX(), information.getY(), this.smallfont, String.valueOf(PublicData.perfect));
        perfect.setPosition(((information.getX() + information.getWidth()) - perfect.getWidth()) - 40.0f, information.getY() + 24.0f);
        perfect.setZIndex(1);
        this.entity.attachChild(perfect);
        Text great = new Text(information.getX(), information.getY(), this.smallfont, String.valueOf(PublicData.great));
        great.setPosition(((information.getX() + information.getWidth()) - great.getWidth()) - 40.0f, information.getY() + 50.0f);
        great.setZIndex(1);
        this.entity.attachChild(great);
        Text good2 = new Text(information.getX(), information.getY(), this.smallfont, String.valueOf(PublicData.good));
        good2.setPosition(((information.getX() + information.getWidth()) - good2.getWidth()) - 40.0f, information.getY() + 75.0f);
        good2.setZIndex(1);
        this.entity.attachChild(good2);
        Text bad2 = new Text(information.getX(), information.getY(), this.smallfont, String.valueOf(PublicData.bad));
        bad2.setPosition(((information.getX() + information.getWidth()) - bad2.getWidth()) - 40.0f, information.getY() + 102.0f);
        bad2.setZIndex(1);
        this.entity.attachChild(bad2);
        Text miss = new Text(information.getX(), information.getY(), this.smallfont, String.valueOf(PublicData.miss));
        miss.setPosition(((information.getX() + information.getWidth()) - miss.getWidth()) - 40.0f, information.getY() + 127.0f);
        miss.setZIndex(1);
        this.entity.attachChild(miss);
        Text combo = new Text(information.getX(), information.getY(), this.smallfont, String.valueOf(PublicData.maxcombo));
        combo.setPosition(((information.getX() + information.getWidth()) - combo.getWidth()) - 40.0f, information.getY() + 156.0f);
        combo.setZIndex(1);
        this.entity.attachChild(combo);
        Text score = new Text(information.getX(), information.getY(), this.bigfont, String.valueOf(PublicData.score));
        score.setPosition(((information.getX() + information.getWidth()) - score.getWidth()) - 40.0f, information.getY() + 197.0f);
        score.setZIndex(1);
        this.entity.attachChild(score);
        if (PublicData.score > this.highscore) {
            Text newtext = new Text(score.getX(), score.getY(), this.newfont, "NEW");
            newtext.setPosition((score.getX() - newtext.getWidth()) - 5.0f, ((score.getY() + score.getHeight()) - newtext.getHeight()) - 4.0f);
            newtext.setColor(1.0f, 0.7f, 0.0f);
            newtext.setZIndex(1);
            this.entity.attachChild(newtext);
            editor.putInt("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(PublicData.musicID % 8) + PublicData.mode + "score", PublicData.score);
            editor.commit();
        }
        this.entity.setPosition(800.0f, 0.0f);
        this.entity.setZIndex(5);
        this.entity.registerUpdateHandler(new TimerHandler(1.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GameOver.12
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                GameOver.this.entity.registerEntityModifier(new MoveXModifier(0.5f, 800.0f, 0.0f));
            }
        }));
        this.hud.attachChild(this.entity);
        this.secret.setZIndex(6);
        this.secret.setVisible(false);
        this.hud.attachChild(this.secret);
        this.hud.sortChildren();
        this.entity.sortChildren();
        this._scene.sortChildren();
        return this._scene;
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == 4 && event.getRepeatCount() == 0) {
            SharedPreferences mapsinformation = getSharedPreferences("", 0);
            SharedPreferences.Editor editor = mapsinformation.edit();
            if (!PublicData.gameover && PublicData.musicID != 0 && PublicData.musicID % 8 != 0 && !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(PublicData.musicID % 8) + PublicData.mode, false)) {
                this.sicon = new Sprite(400 - (this.secretTextureRegion.getWidth() / 2), 240 - (this.secretTextureRegion.getHeight() / 2), this.secretTextureRegion);
                this.secret.attachChild(this.sicon);
                for (int i = 0; i < 21; i++) {
                    int sx = i % 7;
                    int sy = i / 7;
                    if ((sy != 0 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(sx + 1) + "easy", false)) && ((sy != 1 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(sx + 1) + "normal", false)) && (sy != 2 || !mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(sx + 1) + "hard", false)))) {
                        Sprite si = new Sprite((sx * 42.857f) + this.sicon.getX(), (sy * 60) + this.sicon.getY(), this.secretTextures2.get(this.secretnum[i]));
                        si.setZIndex(3);
                        this.secretArr.add(si);
                        this.secret.attachChild(si);
                        if (PublicData.mode == "easy" && sy == 0 && PublicData.musicID % 8 == sx + 1) {
                            si.registerEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(1.0f, 1.0f, 0.0f))));
                        } else if (PublicData.mode == "normal" && sy == 1 && PublicData.musicID % 8 == sx + 1) {
                            si.registerEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(1.0f, 1.0f, 0.0f))));
                        } else if (PublicData.mode == "hard" && sy == 2 && PublicData.musicID % 8 == sx + 1) {
                            si.registerEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(1.0f, 1.0f, 0.0f))));
                        }
                    }
                }
                editor.putBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(PublicData.musicID % 8) + PublicData.mode, true);
                editor.commit();
                for (int i2 = 1; i2 < 8; i2++) {
                    if (!mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i2) + "easy", false)) {
                        this.seasonunlock = false;
                    }
                    if (!mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i2) + "normal", false)) {
                        this.seasonunlock = false;
                    }
                    if (!mapsinformation.getBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "music" + String.valueOf(i2) + "hard", false)) {
                        this.seasonunlock = false;
                    }
                }
                if (this.seasonunlock) {
                    editor.putBoolean("season" + PublicData.BBVPseason.get(PublicData.belong.get(PublicData.musicID).intValue()) + "unlock", true);
                    editor.commit();
                }
                this.secret.setVisible(true);
            } else if (PublicData.signin && PublicData.score > this.highscore) {
                if (getGamesClient().isConnected()) {
                    getGamesClient().submitScore(PublicData.googleid.get(String.valueOf("music" + PublicData.musicID + PublicData.mode)), PublicData.score);
                    over();
                }
            } else {
                over();
            }
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void over() {
        this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GameOver.13
            @Override // java.lang.Runnable
            public void run() {
                if (GameOver.this.sicon != null) {
                    GameOver.this.sicon.setIgnoreUpdate(true);
                    GameOver.this.sicon.detachChildren();
                    BufferObjectManager.getActiveInstance().unloadBufferObject(GameOver.this.sicon.getVertexBuffer());
                    GameOver.this.sicon = null;
                }
                if (GameOver.this.secretArr.size() > 0) {
                    for (Sprite a : GameOver.this.secretArr) {
                        a.setIgnoreUpdate(true);
                        a.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(a.getVertexBuffer());
                    }
                }
                while (GameOver.this.entity.getChildCount() > 0) {
                    GameOver.this.entity.getChild(0).clearEntityModifiers();
                    GameOver.this.entity.getChild(0).clearUpdateHandlers();
                    GameOver.this.entity.detachChild(GameOver.this.entity.getChild(0));
                }
                while (GameOver.this._scene.getChildCount() > 0) {
                    GameOver.this._scene.getChild(0).clearEntityModifiers();
                    GameOver.this._scene.getChild(0).clearUpdateHandlers();
                    GameOver.this._scene.detachChild(GameOver.this._scene.getChild(0));
                }
                if (GameOver.this.entity != null) {
                    GameOver.this.entity.setIgnoreUpdate(true);
                    GameOver.this.entity.clearEntityModifiers();
                    GameOver.this.entity.clearUpdateHandlers();
                    GameOver.this.entity.detachSelf();
                    GameOver.this.entity = null;
                }
                if (GameOver.this._scene != null) {
                    GameOver.this._scene.setIgnoreUpdate(true);
                    GameOver.this._scene.clearEntityModifiers();
                    GameOver.this._scene.clearTouchAreas();
                    GameOver.this._scene.clearUpdateHandlers();
                    GameOver.this._scene.detachSelf();
                    GameOver.this._scene = null;
                }
                Intent intent = new Intent();
                intent.setClass(GameOver.this, SelectRoom.class);
                GameOver.this.startActivity(intent);
                GameOver.this.finish();
                System.gc();
            }
        });
    }

    @Override // com.kestrel.BBVP.GameHelper.GameHelperListener
    public void onSignInFailed() {
        PublicData.signin = false;
    }

    @Override // com.kestrel.BBVP.GameHelper.GameHelperListener
    public void onSignInSucceeded() {
        PublicData.signin = true;
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity
    protected int getLayoutID() {
        return R.layout.over;
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity
    protected int getRenderSurfaceViewID() {
        return R.id.overview;
    }
}
