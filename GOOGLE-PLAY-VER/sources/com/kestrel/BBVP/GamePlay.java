package com.kestrel.BBVP;

import android.content.Intent;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Environment;
import android.os.Looper;
import android.support.v4.view.ViewCompat;
import android.view.KeyEvent;
import android.widget.Toast;
import android.widget.VideoView;
import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Random;
import org.anddev.andengine.audio.music.MusicFactory;
import org.anddev.andengine.audio.sound.SoundFactory;
import org.anddev.andengine.engine.Engine;
import org.anddev.andengine.engine.FixedStepEngine;
import org.anddev.andengine.engine.camera.Camera;
import org.anddev.andengine.engine.handler.IUpdateHandler;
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
import org.anddev.andengine.entity.modifier.MoveYModifier;
import org.anddev.andengine.entity.modifier.ParallelEntityModifier;
import org.anddev.andengine.entity.modifier.ScaleModifier;
import org.anddev.andengine.entity.modifier.SequenceEntityModifier;
import org.anddev.andengine.entity.primitive.Rectangle;
import org.anddev.andengine.entity.scene.Scene;
import org.anddev.andengine.entity.scene.background.ColorBackground;
import org.anddev.andengine.entity.scene.menu.MenuScene;
import org.anddev.andengine.entity.sprite.AnimatedSprite;
import org.anddev.andengine.entity.sprite.Sprite;
import org.anddev.andengine.entity.text.ChangeableText;
import org.anddev.andengine.entity.text.Text;
import org.anddev.andengine.entity.util.FPSLogger;
import org.anddev.andengine.extension.input.touch.controller.MultiTouch;
import org.anddev.andengine.extension.input.touch.controller.MultiTouchController;
import org.anddev.andengine.extension.input.touch.exception.MultiTouchException;
import org.anddev.andengine.input.touch.TouchEvent;
import org.anddev.andengine.opengl.buffer.BufferObjectManager;
import org.anddev.andengine.opengl.font.Font;
import org.anddev.andengine.opengl.font.StrokeFont;
import org.anddev.andengine.opengl.texture.TextureOptions;
import org.anddev.andengine.opengl.texture.atlas.bitmap.BitmapTextureAtlas;
import org.anddev.andengine.opengl.texture.atlas.bitmap.BitmapTextureAtlasTextureRegionFactory;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.AssetBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.atlas.bitmap.source.IBitmapTextureAtlasSource;
import org.anddev.andengine.opengl.texture.bitmap.BitmapTexture;
import org.anddev.andengine.opengl.texture.region.TextureRegion;
import org.anddev.andengine.opengl.texture.region.TiledTextureRegion;
import org.anddev.andengine.opengl.view.RenderSurfaceView;
import org.anddev.andengine.ui.activity.LayoutGameActivity;
import org.anddev.andengine.util.HorizontalAlign;
import org.anddev.andengine.util.modifier.IModifier;
import org.anddev.andengine.util.modifier.ease.EaseQuartIn;

/* JADX INFO: loaded from: classes.dex */
public class GamePlay extends LayoutGameActivity implements MediaPlayer.OnCompletionListener {
    private static final int CAMERA_HEIGHT = 480;
    private static final int CAMERA_WIDTH = 800;
    protected static final int MENU_QUIT = 1;
    protected static final int MENU_RESET = 0;
    private Scene _scene;
    private StrokeFont autoFont;
    private Text autotext;
    private TiledTextureRegion badTextureRegion;
    private Sprite banner0;
    private TextureRegion banner0TextureRegion;
    private TextureRegion bannerTextureRegion;
    private SequenceEntityModifier bannermodifier;
    private TextureRegion bloodTextureRegion;
    private TiledTextureRegion buttonTextureRegion;
    private List<ButtonContact> buttoncontacts;
    private int buttoncontrel;
    private StrokeFont comboFont;
    private TextureRegion continueTextureRegion;
    private Sprite continuebutton;
    private Sprite exit;
    private TextureRegion exitTextureRegion;
    private TiledTextureRegion goodTextureRegion;
    private TiledTextureRegion greatTextureRegion;
    private StrokeFont hitFont;
    private TiledTextureRegion lianxian0TextureRegion;
    private TiledTextureRegion lianxian1TextureRegion;
    private TextureRegion lianxianTextureRegion;
    private Camera mBoundChaseCamera;
    private BitmapTextureAtlas mFont;
    protected Scene mMenuScene;
    private BitmapTextureAtlas mautoFont;
    private BitmapTextureAtlas mbad;
    private BitmapTextureAtlas mbar;
    private BitmapTextureAtlas mcomboFont;
    private BitmapTextureAtlas mflash;
    private BitmapTextureAtlas mgood;
    private BitmapTextureAtlas mgreat;
    private BitmapTextureAtlas mhitFont;
    private TiledTextureRegion missTextureRegion;
    private BitmapTextureAtlas mlianxian;
    private BitmapTextureAtlas mlightflash;
    private TextureRegion moveTextureRegion;
    private BitmapTextureAtlas mperfect;
    private Font mstrokeFont;
    private TiledTextureRegion perfectTextureRegion;
    private Sprite point;
    private TextureRegion pointTextureRegion;
    private ChangeableText scoretext;
    private TextureRegion slashTextureRegion;
    private VideoView videoView;
    private int COLUMN_COUNT = 6;
    private int ROW_COUNT = 4;
    private int HOLE_COUNT = this.COLUMN_COUNT * this.ROW_COUNT;
    private float[][] bloodcolor = {new float[]{1.0f, 0.0f, 0.0f}, new float[]{1.0f, 0.2f, 0.0f}, new float[]{1.0f, 0.4f, 0.0f}, new float[]{1.0f, 0.6f, 0.0f}, new float[]{1.0f, 0.8f, 0.0f}, new float[]{1.0f, 1.0f, 0.0f}, new float[]{0.8f, 1.0f, 0.0f}, new float[]{0.6f, 1.0f, 0.0f}, new float[]{0.4f, 1.0f, 0.0f}, new float[]{0.2f, 1.0f, 0.0f}, new float[]{0.0f, 1.0f, 0.0f}, new float[]{0.0f, 1.0f, 0.2f}, new float[]{0.0f, 1.0f, 0.4f}, new float[]{0.0f, 1.0f, 0.6f}, new float[]{0.0f, 1.0f, 0.8f}, new float[]{0.0f, 0.8f, 1.0f}, new float[]{0.0f, 0.6f, 1.0f}, new float[]{0.0f, 0.4f, 1.0f}, new float[]{0.0f, 0.2f, 1.0f}, new float[]{0.0f, 0.0f, 1.0f}};
    private final Random random = new Random();
    private boolean paus = false;
    private boolean isintent = false;
    private int hpmin = PublicData.hp / 10;
    private int hpmax = PublicData.hp * 2;
    private boolean canshowmenu = false;
    private int qishi = this.random.nextInt(24);
    private ArrayList<Integer> qishiarr = new ArrayList<>();
    private ArrayList<Integer> contectnum = new ArrayList<>();
    private ArrayList<Integer> buillianxian = new ArrayList<>();
    private ArrayList<Integer> buillianxiantime = new ArrayList<>();
    private ArrayList<Sprite> barlist = new ArrayList<>();
    private ArrayList<Rectangle> buttonR = new ArrayList<>();
    private ArrayList<AnimatedSprite> buttonlist = new ArrayList<>();
    private float timecheck = 0.01f;
    private boolean normalfinish = false;
    private Entity update2 = new Entity();
    private Entity update3 = new Entity();
    private Entity update4 = new Entity();

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity, org.anddev.andengine.ui.activity.BaseGameActivity
    protected void onSetContentView() {
        setContentView(R.layout.video);
        this.videoView = (VideoView) findViewById(R.id.videoView);
        this.videoView.setVideoURI(Uri.parse(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/mv.km"));
        this.videoView.setOnCompletionListener(this);
        File xml = new File(Environment.getExternalStorageDirectory() + "/KGS/BBVP/mv" + PublicData.musicID + "/" + PublicData.mode + ".btm");
        try {
            FileInputStream inStream = new FileInputStream(xml);
            this.buttoncontacts = SaxBMPService.readXML(inStream);
        } catch (Exception e) {
        }
        this.mRenderSurfaceView = (RenderSurfaceView) findViewById(R.id.xmllayoutexample_rendersurfaceview);
        this.mRenderSurfaceView.setZOrderOnTop(true);
        this.mRenderSurfaceView.setEGLConfigChooser(8, 8, 8, 8, 16, 0);
        this.mRenderSurfaceView.getHolder().setFormat(-3);
        this.mRenderSurfaceView.setRenderer(this.mEngine);
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity
    protected int getLayoutID() {
        return R.layout.video;
    }

    @Override // org.anddev.andengine.ui.activity.LayoutGameActivity
    protected int getRenderSurfaceViewID() {
        return R.id.xmllayoutexample_rendersurfaceview;
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public void onLoadComplete() {
        this.mEngine.registerUpdateHandler(new TimerHandler(0.01f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.1
            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler pTimerHandler) {
                GamePlay.this.mEngine.unregisterUpdateHandler(pTimerHandler);
                if (!GamePlay.this.paus) {
                    GamePlay.this.videoView.start();
                }
            }
        }));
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

    public Engine onCreateEngine(EngineOptions pEngineOptions) {
        return new FixedStepEngine(pEngineOptions, 20);
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public void onLoadResources() {
        BitmapTextureAtlasTextureRegionFactory.setAssetBasePath("gfx/");
        MusicFactory.setAssetBasePath("mfx/");
        SoundFactory.setAssetBasePath("mfx/");
        this.mflash = new BitmapTextureAtlas(2048, 1024, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onbutton = new AssetBitmapTextureAtlasSource(this, "gfx/button_" + PublicData.button + ".png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mflash, new TransparentBitmapTextureAtlasSource(2048, 1024), 0, 0);
        this.buttonTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mflash, onbutton, 0, 0, 10, 5);
        this.mlightflash = new BitmapTextureAtlas(2048, 2048, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onmiss = new AssetBitmapTextureAtlasSource(this, "gfx/broken_" + PublicData.button + ".png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mlightflash, new TransparentBitmapTextureAtlasSource(2048, 2048), 0, 0);
        this.missTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mlightflash, onmiss, 0, 0, 10, 1);
        this.mperfect = new BitmapTextureAtlas(2048, 2048, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onperfect = new AssetBitmapTextureAtlasSource(this, "gfx/perfect.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mperfect, new TransparentBitmapTextureAtlasSource(2048, 2048), 0, 0);
        this.perfectTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mperfect, onperfect, 0, 0, 6, 5);
        this.mbad = new BitmapTextureAtlas(2048, 1024, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onbed = new AssetBitmapTextureAtlasSource(this, "gfx/bad.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mbad, new TransparentBitmapTextureAtlasSource(2048, 1024), 0, 0);
        this.badTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mbad, onbed, 0, 0, 6, 5);
        this.mgood = new BitmapTextureAtlas(2048, 2048, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource ongood = new AssetBitmapTextureAtlasSource(this, "gfx/good.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mgood, new TransparentBitmapTextureAtlasSource(1024, 1024), 0, 0);
        this.goodTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mgood, ongood, 0, 0, 5, 5);
        this.mgreat = new BitmapTextureAtlas(2048, 2048, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource ongreat = new AssetBitmapTextureAtlasSource(this, "gfx/great.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mgreat, new TransparentBitmapTextureAtlasSource(1024, 1024), 0, 0);
        this.greatTextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mgreat, ongreat, 0, 0, 6, 5);
        this.mlianxian = new BitmapTextureAtlas(2048, 2048, BitmapTexture.BitmapTextureFormat.RGBA_4444, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        IBitmapTextureAtlasSource onlianxian0 = new AssetBitmapTextureAtlasSource(this, "gfx/lianxian0.png");
        IBitmapTextureAtlasSource onlianxian1 = new AssetBitmapTextureAtlasSource(this, "gfx/lianxian1.png");
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mlianxian, new TransparentBitmapTextureAtlasSource(2048, 2048), 0, 0);
        this.lianxian0TextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mlianxian, onlianxian0, 0, 0, 5, 2);
        this.lianxian1TextureRegion = BitmapTextureAtlasTextureRegionFactory.createTiledFromSource(this.mlianxian, onlianxian1, 0, 238, 5, 4);
        this.mbar = new BitmapTextureAtlas(2048, 2048, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        this.bannerTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "banner.png", 0, 0);
        this.banner0TextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "banner0.png", 0, 26);
        this.bloodTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "blood.png", 47, 52);
        this.pointTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "point.png", 67, 52);
        this.continueTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "continue.png", 73, 52);
        this.exitTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "exit.png", 230, 52);
        this.lianxianTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "lianxian.png", 387, 52);
        this.slashTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "slash.png", 606, 52);
        this.moveTextureRegion = BitmapTextureAtlasTextureRegionFactory.createFromAsset(this.mbar, this, "move_" + PublicData.button + ".png", 708, 52);
        this.mFont = new BitmapTextureAtlas(512, 512, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mFont, new TransparentBitmapTextureAtlasSource(512, 512), 0, 0);
        this.mstrokeFont = new Font(this.mFont, Typeface.create(Typeface.DEFAULT, 1), 20.0f, true, -1);
        this.mcomboFont = new BitmapTextureAtlas(512, 512, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mcomboFont, new TransparentBitmapTextureAtlasSource(512, 512), 0, 0);
        this.comboFont = new StrokeFont(this.mcomboFont, Typeface.create(Typeface.DEFAULT, 1), 30.0f, true, -1, 1.5f, ViewCompat.MEASURED_STATE_MASK);
        this.mhitFont = new BitmapTextureAtlas(512, 512, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mhitFont, new TransparentBitmapTextureAtlasSource(512, 512), 0, 0);
        this.hitFont = new StrokeFont(this.mhitFont, Typeface.create(Typeface.DEFAULT, 1), 40.0f, true, -1, 2.0f, ViewCompat.MEASURED_STATE_MASK);
        this.mautoFont = new BitmapTextureAtlas(512, 512, TextureOptions.BILINEAR_PREMULTIPLYALPHA);
        BitmapTextureAtlasTextureRegionFactory.createFromSource(this.mautoFont, new TransparentBitmapTextureAtlasSource(512, 512), 0, 0);
        this.autoFont = new StrokeFont(this.mautoFont, Typeface.create(Typeface.DEFAULT, 1), 200.0f, true, -1, 2.0f, ViewCompat.MEASURED_STATE_MASK);
        this.mEngine.getTextureManager().loadTextures(this.mflash, this.mbar, this.mFont, this.mlightflash, this.mperfect, this.mbad, this.mgood, this.mgreat, this.mcomboFont, this.mhitFont, this.mlianxian, this.mautoFont);
        this.mEngine.getFontManager().loadFonts(this.mstrokeFont, this.comboFont, this.hitFont, this.autoFont);
    }

    @Override // org.anddev.andengine.ui.IGameInterface
    public Scene onLoadScene() {
        this.mEngine.registerUpdateHandler(new FPSLogger());
        this.mstrokeFont.prepareLetters("1234567890".toCharArray());
        this._scene = new Scene();
        this._scene.setBackground(new ColorBackground(0.0f, 0.0f, 0.0f, 0.0f));
        this.mMenuScene = new MenuScene(this.mBoundChaseCamera);
        this.mMenuScene.setBackground(new ColorBackground(0.0f, 0.0f, 0.0f, 1.0f));
        createMenuScene();
        this._scene.setOnAreaTouchTraversalFrontToBack();
        this._scene.setTouchAreaBindingEnabled(true);
        loadcube();
        loadbar();
        if (PublicData.timecheck) {
            this.timecheck = 0.001f;
        } else {
            this.timecheck = 0.01f;
        }
        SequenceEntityModifier bannermodifier = new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.2f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.2f, 1.0f, 0.0f)));
        this.mEngine.registerUpdateHandler(new TimerHandler(this.timecheck, true, new AnonymousClass2(bannermodifier)));
        this._scene.attachChild(this.update2);
        this._scene.attachChild(this.update3);
        this._scene.attachChild(this.update4);
        return this._scene;
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$2, reason: invalid class name */
    class AnonymousClass2 implements ITimerCallback {
        private final /* synthetic */ SequenceEntityModifier val$bannermodifier;
        float timecontrel = 60.0f / PublicData.beat;
        int beat = 0;
        final float BPM = (60.0f / PublicData.beat) - 0.002f;
        final float xiaojie = this.BPM / 4.0f;

        AnonymousClass2(SequenceEntityModifier sequenceEntityModifier) {
            this.val$bannermodifier = sequenceEntityModifier;
        }

        /* JADX WARN: Type inference failed for: r1v178, types: [com.kestrel.BBVP.GamePlay$2$1] */
        @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
        public void onTimePassed(TimerHandler arg0) {
            if ((PublicData.hp / GamePlay.this.hpmin) - 1 <= 2 && ((Sprite) GamePlay.this.barlist.get(0)).getUserData() == null) {
                ((Sprite) GamePlay.this.barlist.get(0)).setUserData("warning");
                ((Sprite) GamePlay.this.barlist.get(0)).registerEntityModifier(new LoopEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.2f, GamePlay.this.bloodcolor[0][0], 0.0f, GamePlay.this.bloodcolor[0][1], 0.0f, GamePlay.this.bloodcolor[0][2], 0.0f), new AlphaModifier(0.2f, 1.0f, 0.0f)), new ParallelEntityModifier(new ColorModifier(0.2f, 0.0f, GamePlay.this.bloodcolor[0][0], 0.0f, GamePlay.this.bloodcolor[0][1], 0.0f, GamePlay.this.bloodcolor[0][2]), new AlphaModifier(0.2f, 0.0f, 1.0f)))));
                ((Sprite) GamePlay.this.barlist.get(1)).setUserData("warning");
                ((Sprite) GamePlay.this.barlist.get(1)).registerEntityModifier(new LoopEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.2f, GamePlay.this.bloodcolor[1][0], 0.0f, GamePlay.this.bloodcolor[1][1], 0.0f, GamePlay.this.bloodcolor[1][2], 0.0f), new AlphaModifier(0.2f, 1.0f, 0.0f)), new ParallelEntityModifier(new ColorModifier(0.2f, 0.0f, GamePlay.this.bloodcolor[1][0], 0.0f, GamePlay.this.bloodcolor[1][1], 0.0f, GamePlay.this.bloodcolor[1][2]), new AlphaModifier(0.2f, 0.0f, 1.0f)))));
                ((Sprite) GamePlay.this.barlist.get(2)).setUserData("warning");
                ((Sprite) GamePlay.this.barlist.get(2)).registerEntityModifier(new LoopEntityModifier(new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.2f, GamePlay.this.bloodcolor[2][0], 0.0f, GamePlay.this.bloodcolor[2][1], 0.0f, GamePlay.this.bloodcolor[2][2], 0.0f), new AlphaModifier(0.2f, 1.0f, 0.0f)), new ParallelEntityModifier(new ColorModifier(0.2f, 0.0f, GamePlay.this.bloodcolor[2][0], 0.0f, GamePlay.this.bloodcolor[2][1], 0.0f, GamePlay.this.bloodcolor[2][2]), new AlphaModifier(0.2f, 0.0f, 1.0f)))));
            }
            for (int i = 0; i < GamePlay.this.barlist.size(); i++) {
                if (i <= (PublicData.hp / GamePlay.this.hpmin) - 1) {
                    if ((PublicData.hp / GamePlay.this.hpmin) - 1 > 2) {
                        ((Sprite) GamePlay.this.barlist.get(i)).clearEntityModifiers();
                        ((Sprite) GamePlay.this.barlist.get(i)).setColor(GamePlay.this.bloodcolor[i][0], GamePlay.this.bloodcolor[i][1], GamePlay.this.bloodcolor[i][2], 1.0f);
                    }
                    ((Sprite) GamePlay.this.barlist.get(i)).setVisible(true);
                } else {
                    if ((PublicData.hp / GamePlay.this.hpmin) - 1 > 2) {
                        ((Sprite) GamePlay.this.barlist.get(i)).clearEntityModifiers();
                        ((Sprite) GamePlay.this.barlist.get(i)).setColor(GamePlay.this.bloodcolor[i][0], GamePlay.this.bloodcolor[i][1], GamePlay.this.bloodcolor[i][2], 1.0f);
                    }
                    ((Sprite) GamePlay.this.barlist.get(i)).setVisible(false);
                }
            }
            if (GamePlay.this.videoView.isPlaying() && this.beat <= PublicData.ttb) {
                if ((!PublicData.timecheck && GamePlay.this.videoView.getCurrentPosition() >= ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getdelay() + PublicData.delay) || (PublicData.timecheck && this.timecontrel >= this.BPM && GamePlay.this.videoView.getCurrentPosition() >= PublicData.start - 900)) {
                    if (PublicData.timecheck) {
                        System.out.println(GamePlay.this.videoView.getCurrentPosition());
                    }
                    GamePlay.this.banner0.unregisterEntityModifier(this.val$bannermodifier);
                    this.val$bannermodifier.reset();
                    GamePlay.this.banner0.registerEntityModifier(this.val$bannermodifier);
                    if (GamePlay.this.buttoncontacts.size() > 0 && ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter1() != -1) {
                        if (((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getid0() == 0) {
                            if (!PublicData.randommode) {
                                if (((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter1() == 99) {
                                    GamePlay.this.buttoncontectcheck();
                                } else {
                                    GamePlay.this.buttoncontect(((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter1());
                                }
                            } else if (PublicData.buttoncheck) {
                                GamePlay.this.buttoncontectcheck();
                            } else {
                                GamePlay.this.buttoncontectrandom();
                            }
                        } else {
                            if (PublicData.buttoncheck) {
                                GamePlay.this.buillianxiantime.add(Integer.valueOf(this.beat + 4));
                            }
                            if (PublicData.lianxiannum.size() > 1) {
                                while (PublicData.lianxiannum.size() != 0 && this.beat + 4 != PublicData.lianxiannum.get(0).intValue()) {
                                    PublicData.lianxiannum.remove(0);
                                    PublicData.lianxian.remove(1);
                                    PublicData.lianxian.remove(0);
                                }
                            }
                            if (!PublicData.randommode && ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter1() != 99) {
                                if (PublicData.lianxian.size() == 0) {
                                    new Thread() { // from class: com.kestrel.BBVP.GamePlay.2.1
                                        @Override // java.lang.Thread, java.lang.Runnable
                                        public void run() {
                                            Looper.prepare();
                                            Toast toast = Toast.makeText(GamePlay.this, "Data error,Please re-check and re-download the data.", 1);
                                            toast.setGravity(17, 0, 0);
                                            toast.show();
                                            Looper.loop();
                                        }
                                    }.start();
                                    File f = new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/" + PublicData.mode + ".xml");
                                    f.delete();
                                    GamePlay.this.goback();
                                } else {
                                    GamePlay.this.loadlianxian((AnimatedSprite) GamePlay.this.buttonlist.get(PublicData.lianxian.get(0).intValue()), PublicData.lianxian.get(0).intValue(), PublicData.lianxian.get(1).intValue());
                                    GamePlay.this.contectnum.add(PublicData.lianxian.get(1));
                                    GamePlay.this.contectnum.add(PublicData.lianxian.get(0));
                                    PublicData.lianxian.remove(1);
                                    PublicData.lianxian.remove(0);
                                    PublicData.lianxiannum.remove(0);
                                }
                            } else {
                                GamePlay.this.randomlianxian();
                            }
                        }
                    }
                    if (GamePlay.this.buttoncontacts.size() > 0 && ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter2() != -1) {
                        GamePlay.this.update2.clearUpdateHandlers();
                        final int point = ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter2();
                        if (((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getid1() == 0) {
                            GamePlay.this.update2.registerUpdateHandler(new TimerHandler(this.xiaojie, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.2.2
                                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                                public void onTimePassed(TimerHandler arg1) {
                                    if (!PublicData.randommode) {
                                        if (point == 99) {
                                            GamePlay.this.buttoncontectcheck();
                                            return;
                                        } else {
                                            GamePlay.this.buttoncontect(point);
                                            return;
                                        }
                                    }
                                    if (PublicData.buttoncheck) {
                                        GamePlay.this.buttoncontectcheck();
                                    } else {
                                        GamePlay.this.buttoncontectrandom();
                                    }
                                }
                            }));
                        } else {
                            if (PublicData.buttoncheck) {
                                GamePlay.this.buillianxiantime.add(Integer.valueOf(this.beat + 4));
                            }
                            if (PublicData.lianxiannum.size() != 0) {
                                while (PublicData.lianxiannum.size() != 0 && this.beat + 4 != PublicData.lianxiannum.get(0).intValue()) {
                                    PublicData.lianxiannum.remove(0);
                                    PublicData.lianxian.remove(1);
                                    PublicData.lianxian.remove(0);
                                }
                            }
                            GamePlay.this.update2.registerUpdateHandler(new TimerHandler(this.xiaojie, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.2.3
                                /* JADX WARN: Type inference failed for: r1v6, types: [com.kestrel.BBVP.GamePlay$2$3$1] */
                                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                                public void onTimePassed(TimerHandler arg1) {
                                    if (!PublicData.randommode) {
                                        if (point != 99) {
                                            if (PublicData.lianxian.size() == 0) {
                                                new Thread() { // from class: com.kestrel.BBVP.GamePlay.2.3.1
                                                    @Override // java.lang.Thread, java.lang.Runnable
                                                    public void run() {
                                                        Looper.prepare();
                                                        Toast toast = Toast.makeText(GamePlay.this, "Data error,Please re-check and re-download the data.", 1);
                                                        toast.setGravity(17, 0, 0);
                                                        toast.show();
                                                        Looper.loop();
                                                    }
                                                }.start();
                                                File f2 = new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/" + PublicData.mode + ".xml");
                                                f2.delete();
                                                GamePlay.this.goback();
                                                return;
                                            }
                                            GamePlay.this.loadlianxian((AnimatedSprite) GamePlay.this.buttonlist.get(PublicData.lianxian.get(0).intValue()), PublicData.lianxian.get(0).intValue(), PublicData.lianxian.get(1).intValue());
                                            GamePlay.this.contectnum.add(PublicData.lianxian.get(1));
                                            GamePlay.this.contectnum.add(PublicData.lianxian.get(0));
                                            PublicData.lianxian.remove(1);
                                            PublicData.lianxian.remove(0);
                                            PublicData.lianxiannum.remove(0);
                                            return;
                                        }
                                        GamePlay.this.randomlianxian();
                                        return;
                                    }
                                    GamePlay.this.randomlianxian();
                                }
                            }));
                        }
                    }
                    if (GamePlay.this.buttoncontacts.size() > 0 && ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter3() != -1) {
                        GamePlay.this.update3.clearUpdateHandlers();
                        final int point2 = ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter3();
                        if (((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getid2() == 0) {
                            GamePlay.this.update3.registerUpdateHandler(new TimerHandler(this.xiaojie * 2.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.2.4
                                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                                public void onTimePassed(TimerHandler arg1) {
                                    if (!PublicData.randommode) {
                                        if (point2 == 99) {
                                            GamePlay.this.buttoncontectcheck();
                                            return;
                                        } else {
                                            GamePlay.this.buttoncontect(point2);
                                            return;
                                        }
                                    }
                                    if (PublicData.buttoncheck) {
                                        GamePlay.this.buttoncontectcheck();
                                    } else {
                                        GamePlay.this.buttoncontectrandom();
                                    }
                                }
                            }));
                        } else {
                            if (PublicData.buttoncheck) {
                                GamePlay.this.buillianxiantime.add(Integer.valueOf(this.beat + 4));
                            }
                            if (PublicData.lianxiannum.size() != 0) {
                                while (PublicData.lianxiannum.size() != 0 && this.beat + 4 != PublicData.lianxiannum.get(0).intValue()) {
                                    PublicData.lianxiannum.remove(0);
                                    PublicData.lianxian.remove(1);
                                    PublicData.lianxian.remove(0);
                                }
                            }
                            GamePlay.this.update3.registerUpdateHandler(new TimerHandler(this.xiaojie * 2.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.2.5
                                /* JADX WARN: Type inference failed for: r1v6, types: [com.kestrel.BBVP.GamePlay$2$5$1] */
                                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                                public void onTimePassed(TimerHandler arg1) {
                                    if (!PublicData.randommode) {
                                        if (point2 != 99) {
                                            if (PublicData.lianxian.size() == 0) {
                                                new Thread() { // from class: com.kestrel.BBVP.GamePlay.2.5.1
                                                    @Override // java.lang.Thread, java.lang.Runnable
                                                    public void run() {
                                                        Looper.prepare();
                                                        Toast toast = Toast.makeText(GamePlay.this, "Data error,Please re-check and re-download the data.", 1);
                                                        toast.setGravity(17, 0, 0);
                                                        toast.show();
                                                        Looper.loop();
                                                    }
                                                }.start();
                                                File f2 = new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/" + PublicData.mode + ".xml");
                                                f2.delete();
                                                GamePlay.this.goback();
                                                return;
                                            }
                                            GamePlay.this.loadlianxian((AnimatedSprite) GamePlay.this.buttonlist.get(PublicData.lianxian.get(0).intValue()), PublicData.lianxian.get(0).intValue(), PublicData.lianxian.get(1).intValue());
                                            GamePlay.this.contectnum.add(PublicData.lianxian.get(1));
                                            GamePlay.this.contectnum.add(PublicData.lianxian.get(0));
                                            PublicData.lianxian.remove(1);
                                            PublicData.lianxian.remove(0);
                                            PublicData.lianxiannum.remove(0);
                                            return;
                                        }
                                        GamePlay.this.randomlianxian();
                                        return;
                                    }
                                    GamePlay.this.randomlianxian();
                                }
                            }));
                        }
                    }
                    if (GamePlay.this.buttoncontacts.size() > 0 && ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter4() != -1) {
                        GamePlay.this.update4.clearUpdateHandlers();
                        final int point3 = ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getmatter4();
                        if (((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getid3() == 0) {
                            GamePlay.this.update4.registerUpdateHandler(new TimerHandler(this.xiaojie * 3.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.2.6
                                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                                public void onTimePassed(TimerHandler arg1) {
                                    if (!PublicData.randommode) {
                                        if (point3 == 99) {
                                            GamePlay.this.buttoncontectcheck();
                                            return;
                                        } else {
                                            GamePlay.this.buttoncontect(point3);
                                            return;
                                        }
                                    }
                                    if (PublicData.buttoncheck) {
                                        GamePlay.this.buttoncontectcheck();
                                    } else {
                                        GamePlay.this.buttoncontectrandom();
                                    }
                                }
                            }));
                        } else {
                            if (PublicData.buttoncheck) {
                                GamePlay.this.buillianxiantime.add(Integer.valueOf(this.beat + 4));
                            }
                            if (PublicData.lianxiannum.size() != 0) {
                                while (PublicData.lianxiannum.size() != 0 && this.beat + 4 != PublicData.lianxiannum.get(0).intValue()) {
                                    PublicData.lianxiannum.remove(0);
                                    PublicData.lianxian.remove(1);
                                    PublicData.lianxian.remove(0);
                                }
                            }
                            GamePlay.this.update4.registerUpdateHandler(new TimerHandler(this.xiaojie * 3.0f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.2.7
                                /* JADX WARN: Type inference failed for: r1v6, types: [com.kestrel.BBVP.GamePlay$2$7$1] */
                                @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                                public void onTimePassed(TimerHandler arg1) {
                                    if (!PublicData.randommode) {
                                        if (point3 != 99) {
                                            if (PublicData.lianxian.size() == 0) {
                                                new Thread() { // from class: com.kestrel.BBVP.GamePlay.2.7.1
                                                    @Override // java.lang.Thread, java.lang.Runnable
                                                    public void run() {
                                                        Looper.prepare();
                                                        Toast toast = Toast.makeText(GamePlay.this, "Data error,Please re-check and re-download the data.", 1);
                                                        toast.setGravity(17, 0, 0);
                                                        toast.show();
                                                        Looper.loop();
                                                    }
                                                }.start();
                                                File f2 = new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/" + PublicData.mode + ".xml");
                                                f2.delete();
                                                GamePlay.this.goback();
                                                return;
                                            }
                                            GamePlay.this.loadlianxian((AnimatedSprite) GamePlay.this.buttonlist.get(PublicData.lianxian.get(0).intValue()), PublicData.lianxian.get(0).intValue(), PublicData.lianxian.get(1).intValue());
                                            GamePlay.this.contectnum.add(PublicData.lianxian.get(1));
                                            GamePlay.this.contectnum.add(PublicData.lianxian.get(0));
                                            PublicData.lianxian.remove(1);
                                            PublicData.lianxian.remove(0);
                                            PublicData.lianxiannum.remove(0);
                                            return;
                                        }
                                        GamePlay.this.randomlianxian();
                                        return;
                                    }
                                    GamePlay.this.randomlianxian();
                                }
                            }));
                        }
                    }
                    this.timecontrel = 0.0f;
                    this.beat++;
                } else if (PublicData.timecheck) {
                    this.timecontrel += GamePlay.this.timecheck;
                }
            }
            if ((this.beat >= PublicData.ttb || ((ButtonContact) GamePlay.this.buttoncontacts.get(this.beat)).getdelay() >= 799999) && GamePlay.this.canshowmenu) {
                GamePlay.this.canshowmenu = false;
                GamePlay.this.normalfinish = true;
            }
        }
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer pvideoView) {
        if (!PublicData.autoplay) {
            if (!this.normalfinish) {
                File f = new File(String.valueOf(Environment.getExternalStorageDirectory().getPath()) + "/KGS/BBVP/mv" + PublicData.musicID + "/mv.km");
                f.delete();
                goback();
            } else {
                PublicData.gameover = false;
                this.canshowmenu = false;
                gameover();
            }
        } else {
            goback();
        }
        if (PublicData.buttoncheck) {
            System.out.println("滑动");
            Iterator<Integer> it = this.buillianxian.iterator();
            while (it.hasNext()) {
                int i = it.next().intValue();
                System.out.println(i);
            }
            System.out.println("时间点");
            Iterator<Integer> it2 = this.buillianxiantime.iterator();
            while (it2.hasNext()) {
                int p = it2.next().intValue();
                System.out.println(p);
            }
        }
    }

    private void loadcube() {
        float f = 110.0f;
        for (int i = 0; i < this.HOLE_COUNT; i++) {
            int y = i / this.COLUMN_COUNT;
            int x = i % this.COLUMN_COUNT;
            final int num = i;
            final AnimatedSprite cube = new AnimatedSprite((x * 110) + 55, (y * 110) + 15, this.buttonTextureRegion.deepCopy());
            cube.setRotationCenter(cube.getWidth() / 2.0f, cube.getHeight() / 2.0f);
            cube.setScaleCenter(cube.getWidth() / 2.0f, cube.getHeight() / 2.0f);
            cube.setCurrentTileIndex(49);
            cube.setZIndex(1);
            cube.setVisible(false);
            this.buttonlist.add(cube);
            this._scene.attachChild(cube);
            Rectangle cuber = new Rectangle((cube.getX() + (cube.getWidth() / 2.0f)) - 55.0f, (cube.getY() + (cube.getHeight() / 2.0f)) - 55.0f, f, f) { // from class: com.kestrel.BBVP.GamePlay.3
                @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
                public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                    switch (pSceneTouchEvent.getAction()) {
                        case 0:
                            if (!PublicData.autoplay && cube.isVisible() && cube.isAnimationRunning()) {
                                if (cube.getCurrentTileIndex() < 42 || cube.getCurrentTileIndex() > 44) {
                                    if (cube.getCurrentTileIndex() != 41 && cube.getCurrentTileIndex() != 45) {
                                        if (cube.getCurrentTileIndex() == 40 || cube.getCurrentTileIndex() == 46) {
                                            GamePlay.this.good(cube, num);
                                            cube.stopAnimation();
                                            cube.setFlippedHorizontal(false);
                                            cube.setFlippedVertical(false);
                                            cube.clearUpdateHandlers();
                                            cube.setVisible(false);
                                        } else {
                                            GamePlay.this.bad(cube, num);
                                            cube.stopAnimation();
                                            cube.setFlippedHorizontal(false);
                                            cube.setFlippedVertical(false);
                                            cube.clearUpdateHandlers();
                                            cube.setVisible(false);
                                        }
                                    } else {
                                        GamePlay.this.great(cube, num);
                                        cube.stopAnimation();
                                        cube.setFlippedHorizontal(false);
                                        cube.setFlippedVertical(false);
                                        cube.clearUpdateHandlers();
                                        cube.setVisible(false);
                                    }
                                } else {
                                    GamePlay.this.perfect(cube, num);
                                    cube.stopAnimation();
                                    cube.setFlippedHorizontal(false);
                                    cube.setFlippedVertical(false);
                                    cube.clearUpdateHandlers();
                                    cube.setVisible(false);
                                }
                                break;
                            }
                            break;
                        case 1:
                            if (!PublicData.autoplay && cube.isVisible() && cube.isAnimationRunning()) {
                                if (cube.getCurrentTileIndex() < 42 || cube.getCurrentTileIndex() > 44) {
                                    if (cube.getCurrentTileIndex() != 41 && cube.getCurrentTileIndex() != 45) {
                                        if (cube.getCurrentTileIndex() == 40 || cube.getCurrentTileIndex() == 46) {
                                            GamePlay.this.good(cube, num);
                                            cube.stopAnimation();
                                            cube.setFlippedHorizontal(false);
                                            cube.setFlippedVertical(false);
                                            cube.clearUpdateHandlers();
                                            cube.setVisible(false);
                                        } else {
                                            GamePlay.this.bad(cube, num);
                                            cube.stopAnimation();
                                            cube.setFlippedHorizontal(false);
                                            cube.setFlippedVertical(false);
                                            cube.clearUpdateHandlers();
                                            cube.setVisible(false);
                                        }
                                    } else {
                                        GamePlay.this.great(cube, num);
                                        cube.stopAnimation();
                                        cube.setFlippedHorizontal(false);
                                        cube.setFlippedVertical(false);
                                        cube.clearUpdateHandlers();
                                        cube.setVisible(false);
                                    }
                                } else {
                                    GamePlay.this.perfect(cube, num);
                                    cube.stopAnimation();
                                    cube.setFlippedHorizontal(false);
                                    cube.setFlippedVertical(false);
                                    cube.clearUpdateHandlers();
                                    cube.setVisible(false);
                                }
                                break;
                            }
                            break;
                    }
                    return true;
                }
            };
            this._scene.registerTouchArea(cuber);
            this.buttonR.add(cuber);
        }
        this._scene.sortChildren();
    }

    private void loadbar() {
        float x = 5.0f;
        for (int i = 0; i < 20; i++) {
            Sprite blood = new Sprite(x, 2.8f, this.bloodTextureRegion.deepCopy());
            blood.setZIndex(2);
            blood.setColor(this.bloodcolor[i][0], this.bloodcolor[i][1], this.bloodcolor[i][2]);
            this.barlist.add(blood);
            if (i > (PublicData.hp / this.hpmin) - 1) {
                blood.setVisible(false);
            }
            this._scene.attachChild(blood);
            x = (float) (((double) x) + 8.7d);
        }
        this.scoretext = new ChangeableText(0.0f, 0.0f, this.mstrokeFont, String.valueOf(PublicData.score), HorizontalAlign.CENTER, 9);
        this.scoretext.setPosition((800.0f - this.scoretext.getWidth()) - 10.0f, -3.0f);
        this.scoretext.setZIndex(5);
        this._scene.attachChild(this.scoretext);
        ChangeableText name = new ChangeableText(0.0f, 0.0f, this.mstrokeFont, PublicData.musicname.get(PublicData.musicID), HorizontalAlign.CENTER, 50);
        name.setPosition(400.0f - (name.getWidth() / 2.0f), -3.0f);
        name.setScaleCenter(name.getWidth() / 2.0f, name.getHeight() / 2.0f);
        if (name.getWidth() > 205.0f) {
            name.setScale(205.0f / name.getWidth());
        } else {
            name.setScale(1.0f);
        }
        name.setZIndex(5);
        this._scene.attachChild(name);
        Sprite banner = new Sprite(0.0f, 0.0f, this.bannerTextureRegion);
        banner.setZIndex(4);
        this._scene.attachChild(banner);
        this.banner0 = new Sprite(0.0f, 0.0f, this.banner0TextureRegion);
        this.banner0.setZIndex(4);
        this.banner0.setColor(0.0f, 0.0f, 0.0f, 0.0f);
        this.bannermodifier = new SequenceEntityModifier(new ParallelEntityModifier(new ColorModifier(0.2f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.2f, 1.0f, 0.0f)));
        this._scene.attachChild(this.banner0);
        this.point = new Sprite(295.0f, 18.0f, this.pointTextureRegion);
        this.point.setZIndex(5);
        this._scene.attachChild(this.point);
        this.point.registerUpdateHandler(new TimerHandler(0.1f, true, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.4
            float jiacheng = 0.0f;
            float postion = 205.0f * this.jiacheng;

            @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
            public void onTimePassed(TimerHandler arg0) {
                if (GamePlay.this.videoView.isPlaying()) {
                    this.jiacheng = GamePlay.this.videoView.getCurrentPosition() / GamePlay.this.videoView.getDuration();
                    this.postion = 205.0f * this.jiacheng;
                    GamePlay.this.point.setPosition(295.0f + this.postion, GamePlay.this.point.getY());
                }
            }
        }));
        this.canshowmenu = true;
        if (PublicData.autoplay) {
            this.autotext = new Text(0.0f, 0.0f, this.autoFont, "AUTO\nPLAY");
            this.autotext.setZIndex(0);
            this.autotext.setColor(0.3f, 0.3f, 0.3f, 0.3f);
            this.autotext.setPosition(400.0f - (this.autotext.getWidth() / 2.0f), 240.0f - (this.autotext.getHeight() / 2.0f));
            this._scene.attachChild(this.autotext);
        }
        this._scene.sortChildren();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buttoncontectcheck() {
        if (this.qishiarr.size() == 0 && this.qishiarr.size() == 0) {
            if (this.qishi + 1 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 1)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi + 1))) {
                this.qishiarr.add(Integer.valueOf(this.qishi + 1));
            }
            if (this.qishi + 5 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 5)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi + 5))) {
                this.qishiarr.add(Integer.valueOf(this.qishi + 5));
            }
            if (this.qishi + 6 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 6)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi + 6))) {
                this.qishiarr.add(Integer.valueOf(this.qishi + 6));
            }
            if (this.qishi + 7 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 7)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi + 7))) {
                this.qishiarr.add(Integer.valueOf(this.qishi + 7));
            }
            if (this.qishi - 1 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 1)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi - 1))) {
                this.qishiarr.add(Integer.valueOf(this.qishi - 1));
            }
            if (this.qishi - 5 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 5)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi - 5))) {
                this.qishiarr.add(Integer.valueOf(this.qishi - 5));
            }
            if (this.qishi - 6 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 6)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi - 6))) {
                this.qishiarr.add(Integer.valueOf(this.qishi - 6));
            }
            if (this.qishi - 7 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 7)) && this.buttonlist.get(this.qishi).collidesWith(this.buttonlist.get(this.qishi - 7))) {
                this.qishiarr.add(Integer.valueOf(this.qishi - 7));
            }
            if (this.qishiarr.size() == 0) {
                if (this.qishi + 2 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 2))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi + 2));
                }
                if (this.qishi + 4 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 4))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi + 4));
                }
                if (this.qishi + 8 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 8))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi + 8));
                }
                if (this.qishi + 12 <= 23 && !this.contectnum.contains(Integer.valueOf(this.qishi + 12))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi + 12));
                }
                if (this.qishi - 2 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 2))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi - 2));
                }
                if (this.qishi - 4 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 4))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi - 4));
                }
                if (this.qishi - 8 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 8))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi - 8));
                }
                if (this.qishi - 12 >= 0 && !this.contectnum.contains(Integer.valueOf(this.qishi - 12))) {
                    this.qishiarr.add(Integer.valueOf(this.qishi - 12));
                }
                if (this.qishiarr.size() == 0) {
                    for (int i = 0; i < this.buttonlist.size(); i++) {
                        if (!this.contectnum.contains(Integer.valueOf(i))) {
                            this.qishiarr.add(Integer.valueOf(i));
                        }
                    }
                }
            }
        }
        if (this.qishiarr.size() != 0) {
            this.buttoncontrel = this.random.nextInt(this.qishiarr.size());
            int q = this.qishiarr.get(this.buttoncontrel).intValue();
            this.qishi = q;
            this.contectnum.add(Integer.valueOf(q));
            loadupdate(q);
            this.qishiarr.clear();
            return;
        }
        buttoncontectcheck();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buttoncontectrandom() {
        int buttoncontrel = this.random.nextInt(this.buttonlist.size());
        if (!this.contectnum.contains(Integer.valueOf(buttoncontrel)) && this.buttonlist.get(buttoncontrel).getUserData() == null) {
            this.contectnum.add(Integer.valueOf(buttoncontrel));
            loadupdate(buttoncontrel);
        } else {
            buttoncontectrandom();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buttoncontect(int pint) {
        this.contectnum.add(Integer.valueOf(pint));
        loadupdate(pint);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void randomlianxian() {
        int arrow = this.random.nextInt(4);
        int lianxian1 = this.random.nextInt(this.buttonlist.size());
        if (arrow == 0 && lianxian1 + 1 <= 23 && !this.contectnum.contains(Integer.valueOf(lianxian1)) && !this.contectnum.contains(Integer.valueOf(lianxian1 + 1)) && this.buttonlist.get(lianxian1).collidesWith(this.buttonlist.get(lianxian1 + 1))) {
            this.contectnum.add(Integer.valueOf(lianxian1));
            this.contectnum.add(Integer.valueOf(lianxian1 + 1));
            loadlianxian(this.buttonlist.get(lianxian1), lianxian1, lianxian1 + 1);
            return;
        }
        if (arrow == 1 && lianxian1 - 1 >= 0 && !this.contectnum.contains(Integer.valueOf(lianxian1)) && !this.contectnum.contains(Integer.valueOf(lianxian1 - 1)) && this.buttonlist.get(lianxian1).collidesWith(this.buttonlist.get(lianxian1 - 1))) {
            this.contectnum.add(Integer.valueOf(lianxian1));
            this.contectnum.add(Integer.valueOf(lianxian1 - 1));
            loadlianxian(this.buttonlist.get(lianxian1), lianxian1, lianxian1 - 1);
            return;
        }
        if (arrow == 2 && lianxian1 + 6 <= 23 && !this.contectnum.contains(Integer.valueOf(lianxian1)) && !this.contectnum.contains(Integer.valueOf(lianxian1 + 6)) && this.buttonlist.get(lianxian1).collidesWith(this.buttonlist.get(lianxian1 + 6))) {
            this.contectnum.add(Integer.valueOf(lianxian1));
            this.contectnum.add(Integer.valueOf(lianxian1 + 6));
            loadlianxian(this.buttonlist.get(lianxian1), lianxian1, lianxian1 + 6);
        } else {
            if (arrow == 3 && lianxian1 - 6 >= 0 && !this.contectnum.contains(Integer.valueOf(lianxian1)) && !this.contectnum.contains(Integer.valueOf(lianxian1 - 6)) && this.buttonlist.get(lianxian1).collidesWith(this.buttonlist.get(lianxian1 - 6))) {
                this.contectnum.add(Integer.valueOf(lianxian1));
                this.contectnum.add(Integer.valueOf(lianxian1 - 6));
                loadlianxian(this.buttonlist.get(lianxian1), lianxian1, lianxian1 - 6);
                return;
            }
            randomlianxian();
        }
    }

    private void loadupdate(int pint) {
        int a = this.random.nextInt(2);
        int b = this.random.nextInt(2);
        if (PublicData.buttoncheck) {
            System.out.println(pint);
        }
        this.buttonlist.get(pint).setRotation(0.0f);
        this.buttonlist.get(pint).setVisible(true);
        if (a == 0) {
            if (b == 0) {
                this.buttonlist.get(pint).setFlippedHorizontal(false);
            } else {
                this.buttonlist.get(pint).setFlippedHorizontal(true);
            }
            this.buttonlist.get(pint).animate(new long[]{25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25}, 0, 18, 0, new AnonymousClass5(pint));
            return;
        }
        if (b == 0) {
            this.buttonlist.get(pint).setFlippedVertical(false);
        } else {
            this.buttonlist.get(pint).setFlippedVertical(true);
        }
        this.buttonlist.get(pint).animate(new long[]{25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25, 25}, 19, 37, 0, new AnonymousClass6(pint));
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$5, reason: invalid class name */
    class AnonymousClass5 implements AnimatedSprite.IAnimationListener {
        private final /* synthetic */ int val$pint;

        AnonymousClass5(int i) {
            this.val$pint = i;
        }

        @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
        public void onAnimationEnd(AnimatedSprite arg0) {
            ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).setFlippedHorizontal(false);
            ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).setFlippedVertical(false);
            if (!PublicData.autoplay) {
                ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 38, 49, 0, new AnonymousClass1(this.val$pint));
            } else {
                final int i = this.val$pint;
                ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).animate(new long[]{100, 100, 100, 100, 100, 100}, 38, 43, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.5.2
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg1) {
                        if (((AnimatedSprite) GamePlay.this.buttonlist.get(i)).getUserData() == null) {
                            ((AnimatedSprite) GamePlay.this.buttonlist.get(i)).setVisible(false);
                            ((AnimatedSprite) GamePlay.this.buttonlist.get(i)).setCurrentTileIndex(49);
                            ((AnimatedSprite) GamePlay.this.buttonlist.get(i)).clearUpdateHandlers();
                            GamePlay.this.perfect((AnimatedSprite) GamePlay.this.buttonlist.get(i), i);
                        }
                        GamePlay.this._scene.sortChildren();
                    }
                });
            }
        }

        /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$5$1, reason: invalid class name */
        class AnonymousClass1 implements AnimatedSprite.IAnimationListener {
            private final /* synthetic */ int val$pint;

            AnonymousClass1(int i) {
                this.val$pint = i;
            }

            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                if (((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getUserData() == null) {
                    ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).setVisible(false);
                    if (PublicData.hp - PublicData.missblood > 0) {
                        PublicData.hp -= PublicData.missblood;
                    } else {
                        PublicData.hp = 0;
                        if (!PublicData.debug) {
                            PublicData.gameover = true;
                            GamePlay.this.canshowmenu = false;
                            GamePlay.this.gameover();
                        }
                    }
                    PublicData.combo = 0;
                    PublicData.miss++;
                    final AnimatedSprite glass = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.missTextureRegion.deepCopy());
                    glass.setPosition(3.0f + (((((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getWidth() / 2.0f) + ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getX()) - (glass.getWidth() / 2.0f)), (((((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getHeight() / 2.0f) + ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getY()) - (glass.getHeight() / 2.0f)) + 11.0f);
                    final int i = this.val$pint;
                    glass.animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 0, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.5.1.1
                        @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                        public void onAnimationEnd(AnimatedSprite arg1) {
                            Engine engine = GamePlay.this.mEngine;
                            final int i2 = i;
                            final AnimatedSprite animatedSprite = glass;
                            engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.5.1.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    GamePlay.this.contectnum.remove(Integer.valueOf(i2));
                                    if (animatedSprite != null) {
                                        animatedSprite.detachSelf();
                                        animatedSprite.setIgnoreUpdate(true);
                                    }
                                }
                            });
                        }
                    });
                    glass.registerEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, EaseQuartIn.getInstance()), new AlphaModifier(1.0f, 1.0f, 0.0f, EaseQuartIn.getInstance())));
                    glass.setZIndex(2);
                    GamePlay.this._scene.attachChild(glass);
                }
                GamePlay.this._scene.sortChildren();
            }
        }
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$6, reason: invalid class name */
    class AnonymousClass6 implements AnimatedSprite.IAnimationListener {
        private final /* synthetic */ int val$pint;

        AnonymousClass6(int i) {
            this.val$pint = i;
        }

        @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
        public void onAnimationEnd(AnimatedSprite arg0) {
            ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).setFlippedHorizontal(false);
            ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).setFlippedVertical(false);
            if (!PublicData.autoplay) {
                ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 38, 49, 0, new AnonymousClass1(this.val$pint));
            } else {
                final int i = this.val$pint;
                ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).animate(new long[]{100, 100, 100, 100, 100, 100}, 38, 43, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.6.2
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg1) {
                        if (((AnimatedSprite) GamePlay.this.buttonlist.get(i)).getUserData() == null) {
                            ((AnimatedSprite) GamePlay.this.buttonlist.get(i)).setVisible(false);
                            ((AnimatedSprite) GamePlay.this.buttonlist.get(i)).setCurrentTileIndex(49);
                            ((AnimatedSprite) GamePlay.this.buttonlist.get(i)).clearUpdateHandlers();
                            GamePlay.this.perfect((AnimatedSprite) GamePlay.this.buttonlist.get(i), i);
                        }
                        GamePlay.this._scene.sortChildren();
                    }
                });
            }
        }

        /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$6$1, reason: invalid class name */
        class AnonymousClass1 implements AnimatedSprite.IAnimationListener {
            private final /* synthetic */ int val$pint;

            AnonymousClass1(int i) {
                this.val$pint = i;
            }

            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                if (((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getUserData() == null) {
                    ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).setVisible(false);
                    if (PublicData.hp - PublicData.missblood > 0) {
                        PublicData.hp -= PublicData.missblood;
                    } else {
                        PublicData.hp = 0;
                        if (!PublicData.debug) {
                            PublicData.gameover = true;
                            GamePlay.this.canshowmenu = false;
                            GamePlay.this.gameover();
                        }
                    }
                    PublicData.combo = 0;
                    PublicData.miss++;
                    final AnimatedSprite glass = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.missTextureRegion.deepCopy());
                    glass.setPosition(3.0f + (((((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getWidth() / 2.0f) + ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getX()) - (glass.getWidth() / 2.0f)), (((((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getHeight() / 2.0f) + ((AnimatedSprite) GamePlay.this.buttonlist.get(this.val$pint)).getY()) - (glass.getHeight() / 2.0f)) + 11.0f);
                    final int i = this.val$pint;
                    glass.animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 0, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.6.1.1
                        @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                        public void onAnimationEnd(AnimatedSprite arg1) {
                            Engine engine = GamePlay.this.mEngine;
                            final int i2 = i;
                            final AnimatedSprite animatedSprite = glass;
                            engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.6.1.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    GamePlay.this.contectnum.remove(Integer.valueOf(i2));
                                    if (animatedSprite != null) {
                                        animatedSprite.detachSelf();
                                        animatedSprite.setIgnoreUpdate(true);
                                    }
                                }
                            });
                        }
                    });
                    glass.registerEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, EaseQuartIn.getInstance()), new AlphaModifier(1.0f, 1.0f, 0.0f, EaseQuartIn.getInstance())));
                    glass.setZIndex(2);
                    GamePlay.this._scene.attachChild(glass);
                }
                GamePlay.this._scene.sortChildren();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadlianxian(AnimatedSprite cube, final int pint1, final int pint2) {
        if (PublicData.buttoncheck) {
            System.out.println(pint1);
            this.buillianxian.add(Integer.valueOf(pint1));
            this.buillianxian.add(Integer.valueOf(pint2));
        }
        final float x = cube.getX();
        final float y = cube.getY();
        final Sprite movebutton = new Sprite(cube.getX(), cube.getY(), this.moveTextureRegion.deepCopy());
        movebutton.setZIndex(4);
        this._scene.attachChild(movebutton);
        final Rectangle rec = new Rectangle(movebutton.getX(), movebutton.getY(), movebutton.getWidth(), movebutton.getHeight(), movebutton) { // from class: com.kestrel.BBVP.GamePlay.7
            boolean canmove = false;
            private final /* synthetic */ Sprite val$movebutton;
            float x;
            float xx;
            float y;
            float yy;

            {
                this.val$movebutton = movebutton;
                this.x = movebutton.getX();
                this.y = movebutton.getY();
            }

            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        if (!this.canmove && !PublicData.autoplay) {
                            this.canmove = true;
                            this.xx = pSceneTouchEvent.getX();
                            this.yy = pSceneTouchEvent.getY();
                        }
                        return true;
                    case 1:
                        if (this.canmove && !PublicData.autoplay) {
                            this.canmove = false;
                            setPosition(this.val$movebutton.getX(), this.val$movebutton.getY());
                            if (this.val$movebutton.getUserData() == "heng1" && pSceneTouchEvent.getX() - this.xx >= 110.0f) {
                                this.val$movebutton.setPosition(this.x + 110.0f, this.y);
                            } else if (this.val$movebutton.getUserData() == "heng2" && pSceneTouchEvent.getX() - this.xx <= -110.0f) {
                                this.val$movebutton.setPosition(this.x - 110.0f, this.y);
                            } else if (this.val$movebutton.getUserData() == "shu1" && pSceneTouchEvent.getY() - this.yy >= 110.0f) {
                                this.val$movebutton.setPosition(this.x, this.y + 110.0f);
                            } else if (this.val$movebutton.getUserData() == "shu2" && pSceneTouchEvent.getY() - this.yy <= -110.0f) {
                                this.val$movebutton.setPosition(this.x, this.y - 110.0f);
                            } else {
                                this.val$movebutton.setPosition(this.x, this.y);
                            }
                        }
                        return true;
                    case 2:
                        if (this.val$movebutton.isVisible() && this.val$movebutton.getUserData() == "heng1" && this.canmove && !PublicData.autoplay) {
                            if (this.val$movebutton.getX() <= this.x && pSceneTouchEvent.getX() - this.xx <= 0.0f) {
                                this.val$movebutton.setPosition(this.x, this.y);
                            } else if (this.val$movebutton.getX() >= this.x + 110.0f && pSceneTouchEvent.getX() - this.xx >= 110.0f) {
                                this.val$movebutton.setPosition(this.x + 110.0f, this.y);
                            } else {
                                this.val$movebutton.setPosition(pSceneTouchEvent.getX() - (this.val$movebutton.getWidth() / 2.0f), this.val$movebutton.getY());
                            }
                        } else if (this.val$movebutton.isVisible() && this.val$movebutton.getUserData() == "heng2" && this.canmove) {
                            if (this.val$movebutton.getX() >= this.x && pSceneTouchEvent.getX() - this.xx >= 0.0f) {
                                this.val$movebutton.setPosition(this.x, this.y);
                            } else if (this.val$movebutton.getX() <= this.x - 110.0f && pSceneTouchEvent.getX() - this.xx <= -110.0f) {
                                this.val$movebutton.setPosition(this.x - 110.0f, this.y);
                            } else {
                                this.val$movebutton.setPosition(pSceneTouchEvent.getX() - (this.val$movebutton.getWidth() / 2.0f), this.val$movebutton.getY());
                            }
                        } else if (this.val$movebutton.isVisible() && this.val$movebutton.getUserData() == "shu1" && this.canmove) {
                            if (this.val$movebutton.getY() <= this.y && pSceneTouchEvent.getY() - this.yy <= 0.0f) {
                                this.val$movebutton.setPosition(this.x, this.y);
                            } else if (this.val$movebutton.getY() >= this.y + 110.0f && pSceneTouchEvent.getY() - this.yy >= 110.0f) {
                                this.val$movebutton.setPosition(this.x, this.y + 110.0f);
                            } else {
                                this.val$movebutton.setPosition(this.val$movebutton.getX(), pSceneTouchEvent.getY() - (this.val$movebutton.getHeight() / 2.0f));
                            }
                        } else if (this.val$movebutton.isVisible() && this.val$movebutton.getUserData() == "shu2" && this.canmove) {
                            if (this.val$movebutton.getY() >= this.y && pSceneTouchEvent.getY() - this.yy >= 0.0f) {
                                this.val$movebutton.setPosition(this.x, this.y);
                            } else if (this.val$movebutton.getY() <= this.y - 110.0f && pSceneTouchEvent.getY() - this.yy <= -110.0f) {
                                this.val$movebutton.setPosition(this.x, this.y - 110.0f);
                            } else {
                                this.val$movebutton.setPosition(this.val$movebutton.getX(), pSceneTouchEvent.getY() - (this.val$movebutton.getHeight() / 2.0f));
                            }
                        }
                        setPosition(pSceneTouchEvent.getX() - (getWidth() / 2.0f), pSceneTouchEvent.getY() - (getHeight() / 2.0f));
                        return true;
                    default:
                        return true;
                }
            }
        };
        this._scene.registerTouchArea(rec);
        if (pint2 - pint1 == 1) {
            movebutton.setUserData("heng1");
            final Sprite kuang1 = new Sprite(18.0f + this.buttonlist.get(pint1).getX(), this.buttonlist.get(pint1).getY() + 18.0f, this.lianxianTextureRegion.deepCopy());
            kuang1.setZIndex(3);
            this._scene.attachChild(kuang1);
            final Sprite slash = new Sprite(kuang1.getX(), kuang1.getY() + 3.0f, this.slashTextureRegion.deepCopy());
            if (PublicData.button.equals("wood")) {
                kuang1.setColor(0.56f, 0.26f, 0.03f);
            } else if (PublicData.button.equals("whiteware")) {
                kuang1.setColor(0.5f, 0.5f, 0.5f);
                slash.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("metal")) {
                kuang1.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("gold")) {
                kuang1.setColor(1.0f, 0.83f, 0.33f);
                slash.setColor(1.0f, 0.83f, 0.33f);
            }
            slash.setScaleCenterX(0.0f);
            slash.setScaleX(0.0f);
            slash.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass8(slash, movebutton, kuang1, pint1, pint2, rec), new ScaleModifier(0.4f, 0.0f, 1.0f, 1.0f, 1.0f), new MoveXModifier(0.7f, slash.getX(), ((kuang1.getX() + kuang1.getWidth()) - slash.getWidth()) - 3.0f)));
            kuang1.registerUpdateHandler(new IUpdateHandler() { // from class: com.kestrel.BBVP.GamePlay.9
                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void reset() {
                }

                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void onUpdate(float arg0) {
                    if (movebutton.getX() >= x + 110.0f && movebutton.isVisible()) {
                        GamePlay.this._scene.unregisterTouchArea(rec);
                        movebutton.setPosition(x + 110.0f, movebutton.getY());
                        GamePlay.this.lianxianperfect(movebutton, kuang1, pint1, pint2, 0);
                        kuang1.clearUpdateHandlers();
                        Engine engine = GamePlay.this.mEngine;
                        final Sprite sprite = slash;
                        final Sprite sprite2 = movebutton;
                        final Rectangle rectangle = rec;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.9.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (sprite != null) {
                                    sprite.detachSelf();
                                    sprite.setIgnoreUpdate(true);
                                }
                                if (sprite2 != null) {
                                    sprite2.detachSelf();
                                    sprite2.setIgnoreUpdate(true);
                                }
                                rectangle.setIgnoreUpdate(true);
                                GamePlay.this._scene.unregisterTouchArea(rectangle);
                            }
                        });
                    }
                }
            });
            this._scene.attachChild(slash);
        } else if (pint1 - pint2 == 1) {
            movebutton.setUserData("heng2");
            final Sprite kuang2 = new Sprite(16.0f + this.buttonlist.get(pint2).getX(), this.buttonlist.get(pint2).getY() + 18.0f, this.lianxianTextureRegion.deepCopy());
            kuang2.setZIndex(3);
            this._scene.attachChild(kuang2);
            final Sprite slash2 = new Sprite(kuang2.getX() + 110.0f, kuang2.getY() + 3.0f, this.slashTextureRegion.deepCopy());
            if (PublicData.button.equals("wood")) {
                kuang2.setColor(0.56f, 0.26f, 0.03f);
            } else if (PublicData.button.equals("whiteware")) {
                kuang2.setColor(0.5f, 0.5f, 0.5f);
                slash2.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("metal")) {
                kuang2.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("gold")) {
                kuang2.setColor(1.0f, 0.83f, 0.33f);
                slash2.setColor(1.0f, 0.83f, 0.33f);
            }
            slash2.setScaleCenterX(slash2.getWidth());
            slash2.setFlippedHorizontal(true);
            slash2.setScaleX(0.0f);
            slash2.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass10(slash2, movebutton, kuang2, pint1, pint2, rec), new ScaleModifier(0.4f, 0.0f, 1.0f, 1.0f, 1.0f), new MoveXModifier(0.7f, slash2.getX(), kuang2.getX() + 3.0f)));
            kuang2.registerUpdateHandler(new IUpdateHandler() { // from class: com.kestrel.BBVP.GamePlay.11
                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void reset() {
                }

                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void onUpdate(float arg0) {
                    if (movebutton.getX() <= x - 110.0f && movebutton.isVisible()) {
                        GamePlay.this._scene.unregisterTouchArea(rec);
                        movebutton.setPosition(x - 110.0f, movebutton.getY());
                        GamePlay.this.lianxianperfect(movebutton, kuang2, pint1, pint2, 1);
                        kuang2.clearUpdateHandlers();
                        Engine engine = GamePlay.this.mEngine;
                        final Sprite sprite = slash2;
                        final Sprite sprite2 = movebutton;
                        final Rectangle rectangle = rec;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.11.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (sprite != null) {
                                    sprite.detachSelf();
                                    sprite.setIgnoreUpdate(true);
                                }
                                if (sprite2 != null) {
                                    sprite2.detachSelf();
                                    sprite2.setIgnoreUpdate(true);
                                }
                                rectangle.setIgnoreUpdate(true);
                                GamePlay.this._scene.unregisterTouchArea(rectangle);
                            }
                        });
                    }
                }
            });
            this._scene.attachChild(slash2);
        } else if (pint2 - pint1 == 6) {
            movebutton.setUserData("shu1");
            final Sprite kuang3 = new Sprite((this.buttonlist.get(pint1).getWidth() + this.buttonlist.get(pint1).getX()) - 17.0f, this.buttonlist.get(pint1).getY() + 18.0f, this.lianxianTextureRegion.deepCopy());
            kuang3.setRotationCenter(0.0f, 0.0f);
            kuang3.setRotation(90.0f);
            kuang3.setZIndex(3);
            final Sprite slash3 = new Sprite(kuang3.getX() - 104.0f, kuang3.getY() + 3.0f, this.slashTextureRegion.deepCopy());
            if (PublicData.button.equals("wood")) {
                kuang3.setColor(0.56f, 0.26f, 0.03f);
            } else if (PublicData.button.equals("whiteware")) {
                kuang3.setColor(0.5f, 0.5f, 0.5f);
                slash3.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("metal")) {
                kuang3.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("gold")) {
                kuang3.setColor(1.0f, 0.83f, 0.33f);
                slash3.setColor(1.0f, 0.83f, 0.33f);
            }
            slash3.setScaleCenterX(0.0f);
            slash3.setRotationCenter(slash3.getWidth() / 2.0f, slash3.getHeight() / 2.0f);
            slash3.setRotation(90.0f);
            slash3.setScaleX(0.0f);
            slash3.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass12(slash3, movebutton, kuang3, pint1, pint2, rec), new ScaleModifier(0.4f, 0.0f, 1.0f, 1.0f, 1.0f), new MoveYModifier(0.7f, slash3.getY(), slash3.getY() + 113.0f)));
            kuang3.registerUpdateHandler(new IUpdateHandler() { // from class: com.kestrel.BBVP.GamePlay.13
                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void reset() {
                }

                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void onUpdate(float arg0) {
                    if (movebutton.getY() >= y + 110.0f && movebutton.isVisible()) {
                        GamePlay.this._scene.unregisterTouchArea(rec);
                        movebutton.setPosition(movebutton.getX(), y + 110.0f);
                        GamePlay.this.lianxianperfect(movebutton, kuang3, pint1, pint2, 2);
                        kuang3.clearUpdateHandlers();
                        Engine engine = GamePlay.this.mEngine;
                        final Sprite sprite = slash3;
                        final Sprite sprite2 = movebutton;
                        final Rectangle rectangle = rec;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.13.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (sprite != null) {
                                    sprite.detachSelf();
                                    sprite.setIgnoreUpdate(true);
                                }
                                if (sprite2 != null) {
                                    sprite2.detachSelf();
                                    sprite2.setIgnoreUpdate(true);
                                }
                                rectangle.setIgnoreUpdate(true);
                                GamePlay.this._scene.unregisterTouchArea(rectangle);
                            }
                        });
                    }
                }
            });
            this._scene.attachChild(slash3);
            this._scene.attachChild(kuang3);
        } else if (pint1 - pint2 == 6) {
            movebutton.setUserData("shu2");
            final Sprite kuang4 = new Sprite((this.buttonlist.get(pint2).getWidth() + this.buttonlist.get(pint2).getX()) - 17.0f, this.buttonlist.get(pint2).getY() + 16.0f, this.lianxianTextureRegion.deepCopy());
            kuang4.setRotationCenter(0.0f, 0.0f);
            kuang4.setRotation(90.0f);
            kuang4.setZIndex(3);
            final Sprite slash4 = new Sprite(kuang4.getX() - 104.0f, kuang4.getY() + 113.0f, this.slashTextureRegion.deepCopy());
            if (PublicData.button.equals("wood")) {
                kuang4.setColor(0.56f, 0.26f, 0.03f);
            } else if (PublicData.button.equals("whiteware")) {
                kuang4.setColor(0.5f, 0.5f, 0.5f);
                slash4.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("metal")) {
                kuang4.setColor(0.5f, 0.5f, 0.5f);
            } else if (PublicData.button.equals("gold")) {
                kuang4.setColor(1.0f, 0.83f, 0.33f);
                slash4.setColor(1.0f, 0.83f, 0.33f);
            }
            slash4.setScaleCenterX(0.0f);
            slash4.setRotationCenter(slash4.getWidth() / 2.0f, slash4.getHeight() / 2.0f);
            slash4.setRotation(-90.0f);
            slash4.setScaleX(0.0f);
            slash4.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass14(slash4, movebutton, kuang4, pint1, pint2, rec), new ScaleModifier(0.4f, 0.0f, 1.0f, 1.0f, 1.0f), new MoveYModifier(0.7f, slash4.getY(), slash4.getY() - 110.0f)));
            kuang4.registerUpdateHandler(new IUpdateHandler() { // from class: com.kestrel.BBVP.GamePlay.15
                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void reset() {
                }

                @Override // org.anddev.andengine.engine.handler.IUpdateHandler
                public void onUpdate(float arg0) {
                    if (movebutton.getY() <= y - 110.0f && movebutton.isVisible()) {
                        GamePlay.this._scene.unregisterTouchArea(rec);
                        movebutton.setPosition(movebutton.getX(), y - 110.0f);
                        GamePlay.this.lianxianperfect(movebutton, kuang4, pint1, pint2, 3);
                        kuang4.clearUpdateHandlers();
                        Engine engine = GamePlay.this.mEngine;
                        final Sprite sprite = slash4;
                        final Sprite sprite2 = movebutton;
                        final Rectangle rectangle = rec;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.15.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (sprite != null) {
                                    sprite.detachSelf();
                                    sprite.setIgnoreUpdate(true);
                                }
                                if (sprite2 != null) {
                                    sprite2.detachSelf();
                                    sprite2.setIgnoreUpdate(true);
                                }
                                rectangle.setIgnoreUpdate(true);
                                GamePlay.this._scene.unregisterTouchArea(rectangle);
                            }
                        });
                    }
                }
            });
            this._scene.attachChild(slash4);
            this._scene.attachChild(kuang4);
        }
        this._scene.sortChildren();
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$8, reason: invalid class name */
    class AnonymousClass8 implements IEntityModifier.IEntityModifierListener {
        private final /* synthetic */ Sprite val$kuang1;
        private final /* synthetic */ Sprite val$movebutton;
        private final /* synthetic */ int val$pint1;
        private final /* synthetic */ int val$pint2;
        private final /* synthetic */ Rectangle val$rec;
        private final /* synthetic */ Sprite val$slash;

        AnonymousClass8(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
            this.val$slash = sprite;
            this.val$movebutton = sprite2;
            this.val$kuang1 = sprite3;
            this.val$pint1 = i;
            this.val$pint2 = i2;
            this.val$rec = rectangle;
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setVisible(true);
            if (PublicData.autoplay) {
                Sprite sprite = this.val$movebutton;
                final Sprite sprite2 = this.val$movebutton;
                sprite.registerUpdateHandler(new TimerHandler(0.9f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.8.1
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg2) {
                        sprite2.registerEntityModifier(new MoveXModifier(0.2f, sprite2.getX(), sprite2.getX() + 110.0f));
                    }
                }));
            }
        }

        /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$8$2, reason: invalid class name */
        class AnonymousClass2 implements IEntityModifier.IEntityModifierListener {
            private final /* synthetic */ Sprite val$kuang1;
            private final /* synthetic */ Sprite val$movebutton;
            private final /* synthetic */ int val$pint1;
            private final /* synthetic */ int val$pint2;
            private final /* synthetic */ Rectangle val$rec;
            private final /* synthetic */ Sprite val$slash;

            AnonymousClass2(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
                this.val$movebutton = sprite;
                this.val$kuang1 = sprite2;
                this.val$slash = sprite3;
                this.val$pint1 = i;
                this.val$pint2 = i2;
                this.val$rec = rectangle;
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                final AnimatedSprite glass = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.missTextureRegion.deepCopy());
                glass.setPosition(((this.val$movebutton.getX() + (this.val$movebutton.getWidth() / 2.0f)) - (glass.getWidth() / 2.0f)) + 4.0f, ((this.val$movebutton.getY() + (this.val$movebutton.getHeight() / 2.0f)) - (glass.getHeight() / 2.0f)) + 11.0f);
                final int i = this.val$pint1;
                final int i2 = this.val$pint2;
                glass.animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 0, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.8.2.1
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg2) {
                        Engine engine = GamePlay.this.mEngine;
                        final int i3 = i;
                        final int i4 = i2;
                        final AnimatedSprite animatedSprite = glass;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.8.2.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                GamePlay.this.contectnum.remove(Integer.valueOf(i3));
                                GamePlay.this.contectnum.remove(Integer.valueOf(i4));
                                if (animatedSprite != null) {
                                    animatedSprite.detachSelf();
                                    animatedSprite.setIgnoreUpdate(true);
                                }
                            }
                        });
                    }
                });
                glass.registerEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, EaseQuartIn.getInstance()), new AlphaModifier(1.0f, 1.0f, 0.0f, EaseQuartIn.getInstance())));
                glass.setZIndex(2);
                GamePlay.this._scene.attachChild(glass);
                if (PublicData.hp - PublicData.missblood > 0) {
                    PublicData.hp -= PublicData.missblood;
                } else {
                    PublicData.hp = 0;
                    if (!PublicData.debug) {
                        PublicData.gameover = true;
                        GamePlay.this.canshowmenu = false;
                        GamePlay.this.gameover();
                    }
                }
                PublicData.combo = 0;
                PublicData.miss++;
                this.val$kuang1.clearUpdateHandlers();
                Engine engine = GamePlay.this.mEngine;
                final Sprite sprite = this.val$kuang1;
                final Sprite sprite2 = this.val$slash;
                final Sprite sprite3 = this.val$movebutton;
                final Rectangle rectangle = this.val$rec;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.8.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (sprite != null) {
                            sprite.detachSelf();
                            sprite.setIgnoreUpdate(true);
                        }
                        if (sprite2 != null) {
                            sprite2.detachSelf();
                            sprite2.setIgnoreUpdate(true);
                        }
                        if (sprite3 != null) {
                            sprite3.detachSelf();
                            sprite3.setIgnoreUpdate(true);
                        }
                        rectangle.setIgnoreUpdate(true);
                        GamePlay.this._scene.unregisterTouchArea(rectangle);
                    }
                });
                this.val$slash.setVisible(false);
                this.val$slash.setScaleCenterX(0.0f);
                this.val$slash.setPosition(this.val$kuang1.getX(), this.val$kuang1.getY() + 3.0f);
            }
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setScaleCenterX(this.val$slash.getWidth());
            this.val$slash.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass2(this.val$movebutton, this.val$kuang1, this.val$slash, this.val$pint1, this.val$pint2, this.val$rec), new ScaleModifier(0.4f, 1.0f, 0.0f, 1.0f, 1.0f)));
        }
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$10, reason: invalid class name */
    class AnonymousClass10 implements IEntityModifier.IEntityModifierListener {
        private final /* synthetic */ Sprite val$kuang1;
        private final /* synthetic */ Sprite val$movebutton;
        private final /* synthetic */ int val$pint1;
        private final /* synthetic */ int val$pint2;
        private final /* synthetic */ Rectangle val$rec;
        private final /* synthetic */ Sprite val$slash;

        AnonymousClass10(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
            this.val$slash = sprite;
            this.val$movebutton = sprite2;
            this.val$kuang1 = sprite3;
            this.val$pint1 = i;
            this.val$pint2 = i2;
            this.val$rec = rectangle;
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setVisible(true);
            if (PublicData.autoplay) {
                Sprite sprite = this.val$movebutton;
                final Sprite sprite2 = this.val$movebutton;
                sprite.registerUpdateHandler(new TimerHandler(0.9f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.10.1
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg2) {
                        sprite2.registerEntityModifier(new MoveXModifier(0.2f, sprite2.getX(), sprite2.getX() - 110.0f));
                    }
                }));
            }
        }

        /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$10$2, reason: invalid class name */
        class AnonymousClass2 implements IEntityModifier.IEntityModifierListener {
            private final /* synthetic */ Sprite val$kuang1;
            private final /* synthetic */ Sprite val$movebutton;
            private final /* synthetic */ int val$pint1;
            private final /* synthetic */ int val$pint2;
            private final /* synthetic */ Rectangle val$rec;
            private final /* synthetic */ Sprite val$slash;

            AnonymousClass2(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
                this.val$movebutton = sprite;
                this.val$kuang1 = sprite2;
                this.val$slash = sprite3;
                this.val$pint1 = i;
                this.val$pint2 = i2;
                this.val$rec = rectangle;
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                final AnimatedSprite glass = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.missTextureRegion.deepCopy());
                glass.setPosition(((this.val$movebutton.getX() + (this.val$movebutton.getWidth() / 2.0f)) - (glass.getWidth() / 2.0f)) + 4.0f, ((this.val$movebutton.getY() + (this.val$movebutton.getHeight() / 2.0f)) - (glass.getHeight() / 2.0f)) + 11.0f);
                final int i = this.val$pint1;
                final int i2 = this.val$pint2;
                glass.animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 0, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.10.2.1
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg2) {
                        Engine engine = GamePlay.this.mEngine;
                        final int i3 = i;
                        final int i4 = i2;
                        final AnimatedSprite animatedSprite = glass;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.10.2.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                GamePlay.this.contectnum.remove(Integer.valueOf(i3));
                                GamePlay.this.contectnum.remove(Integer.valueOf(i4));
                                if (animatedSprite != null) {
                                    animatedSprite.detachSelf();
                                    animatedSprite.setIgnoreUpdate(true);
                                }
                            }
                        });
                    }
                });
                glass.registerEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, EaseQuartIn.getInstance()), new AlphaModifier(1.0f, 1.0f, 0.0f, EaseQuartIn.getInstance())));
                glass.setZIndex(2);
                GamePlay.this._scene.attachChild(glass);
                if (PublicData.hp - PublicData.missblood > 0) {
                    PublicData.hp -= PublicData.missblood;
                } else {
                    PublicData.hp = 0;
                    if (!PublicData.debug) {
                        PublicData.gameover = true;
                        GamePlay.this.canshowmenu = false;
                        GamePlay.this.gameover();
                    }
                }
                PublicData.combo = 0;
                PublicData.miss++;
                this.val$kuang1.clearUpdateHandlers();
                Engine engine = GamePlay.this.mEngine;
                final Sprite sprite = this.val$kuang1;
                final Sprite sprite2 = this.val$slash;
                final Sprite sprite3 = this.val$movebutton;
                final Rectangle rectangle = this.val$rec;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.10.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (sprite != null) {
                            sprite.detachSelf();
                            sprite.setIgnoreUpdate(true);
                        }
                        if (sprite2 != null) {
                            sprite2.detachSelf();
                            sprite2.setIgnoreUpdate(true);
                        }
                        if (sprite3 != null) {
                            sprite3.detachSelf();
                            sprite3.setIgnoreUpdate(true);
                        }
                        rectangle.setIgnoreUpdate(true);
                        GamePlay.this._scene.unregisterTouchArea(rectangle);
                    }
                });
                this.val$slash.setVisible(false);
                this.val$slash.setScaleCenterX(this.val$slash.getWidth());
                this.val$slash.setPosition(this.val$kuang1.getX() + 110.0f, this.val$kuang1.getY() + 3.0f);
            }
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setScaleCenterX(0.0f);
            this.val$slash.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass2(this.val$movebutton, this.val$kuang1, this.val$slash, this.val$pint1, this.val$pint2, this.val$rec), new ScaleModifier(0.4f, 1.0f, 0.0f, 1.0f, 1.0f)));
        }
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$12, reason: invalid class name */
    class AnonymousClass12 implements IEntityModifier.IEntityModifierListener {
        private final /* synthetic */ Sprite val$kuang1;
        private final /* synthetic */ Sprite val$movebutton;
        private final /* synthetic */ int val$pint1;
        private final /* synthetic */ int val$pint2;
        private final /* synthetic */ Rectangle val$rec;
        private final /* synthetic */ Sprite val$slash;

        AnonymousClass12(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
            this.val$slash = sprite;
            this.val$movebutton = sprite2;
            this.val$kuang1 = sprite3;
            this.val$pint1 = i;
            this.val$pint2 = i2;
            this.val$rec = rectangle;
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setVisible(true);
            if (PublicData.autoplay) {
                Sprite sprite = this.val$movebutton;
                final Sprite sprite2 = this.val$movebutton;
                sprite.registerUpdateHandler(new TimerHandler(0.9f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.12.1
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg2) {
                        sprite2.registerEntityModifier(new MoveYModifier(0.2f, sprite2.getY(), sprite2.getY() + 110.0f));
                    }
                }));
            }
        }

        /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$12$2, reason: invalid class name */
        class AnonymousClass2 implements IEntityModifier.IEntityModifierListener {
            private final /* synthetic */ Sprite val$kuang1;
            private final /* synthetic */ Sprite val$movebutton;
            private final /* synthetic */ int val$pint1;
            private final /* synthetic */ int val$pint2;
            private final /* synthetic */ Rectangle val$rec;
            private final /* synthetic */ Sprite val$slash;

            AnonymousClass2(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
                this.val$movebutton = sprite;
                this.val$kuang1 = sprite2;
                this.val$slash = sprite3;
                this.val$pint1 = i;
                this.val$pint2 = i2;
                this.val$rec = rectangle;
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                final AnimatedSprite glass = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.missTextureRegion.deepCopy());
                glass.setPosition(((this.val$movebutton.getX() + (this.val$movebutton.getWidth() / 2.0f)) - (glass.getWidth() / 2.0f)) + 4.0f, ((this.val$movebutton.getY() + (this.val$movebutton.getHeight() / 2.0f)) - (glass.getHeight() / 2.0f)) + 11.0f);
                final int i = this.val$pint1;
                final int i2 = this.val$pint2;
                glass.animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 0, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.12.2.1
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg2) {
                        Engine engine = GamePlay.this.mEngine;
                        final int i3 = i;
                        final int i4 = i2;
                        final AnimatedSprite animatedSprite = glass;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.12.2.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                GamePlay.this.contectnum.remove(Integer.valueOf(i3));
                                GamePlay.this.contectnum.remove(Integer.valueOf(i4));
                                if (animatedSprite != null) {
                                    animatedSprite.detachSelf();
                                    animatedSprite.setIgnoreUpdate(true);
                                }
                            }
                        });
                    }
                });
                glass.registerEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, EaseQuartIn.getInstance()), new AlphaModifier(1.0f, 1.0f, 0.0f, EaseQuartIn.getInstance())));
                glass.setZIndex(2);
                GamePlay.this._scene.attachChild(glass);
                if (PublicData.hp - PublicData.missblood > 0) {
                    PublicData.hp -= PublicData.missblood;
                } else {
                    PublicData.hp = 0;
                    if (!PublicData.debug) {
                        PublicData.gameover = true;
                        GamePlay.this.canshowmenu = false;
                        GamePlay.this.gameover();
                    }
                }
                PublicData.combo = 0;
                PublicData.miss++;
                this.val$kuang1.clearUpdateHandlers();
                Engine engine = GamePlay.this.mEngine;
                final Sprite sprite = this.val$kuang1;
                final Sprite sprite2 = this.val$slash;
                final Sprite sprite3 = this.val$movebutton;
                final Rectangle rectangle = this.val$rec;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.12.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (sprite != null) {
                            sprite.detachSelf();
                            sprite.setIgnoreUpdate(true);
                        }
                        if (sprite2 != null) {
                            sprite2.detachSelf();
                            sprite2.setIgnoreUpdate(true);
                        }
                        if (sprite3 != null) {
                            sprite3.detachSelf();
                            sprite3.setIgnoreUpdate(true);
                        }
                        rectangle.setIgnoreUpdate(true);
                        GamePlay.this._scene.unregisterTouchArea(rectangle);
                    }
                });
                this.val$slash.setVisible(false);
                this.val$slash.setScaleCenterX(0.0f);
                this.val$slash.setPosition(this.val$kuang1.getX() - 104.0f, this.val$kuang1.getY() + 3.0f);
            }
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setScaleCenterX(this.val$slash.getWidth());
            this.val$slash.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass2(this.val$movebutton, this.val$kuang1, this.val$slash, this.val$pint1, this.val$pint2, this.val$rec), new ScaleModifier(0.4f, 1.0f, 0.0f, 1.0f, 1.0f)));
        }
    }

    /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$14, reason: invalid class name */
    class AnonymousClass14 implements IEntityModifier.IEntityModifierListener {
        private final /* synthetic */ Sprite val$kuang1;
        private final /* synthetic */ Sprite val$movebutton;
        private final /* synthetic */ int val$pint1;
        private final /* synthetic */ int val$pint2;
        private final /* synthetic */ Rectangle val$rec;
        private final /* synthetic */ Sprite val$slash;

        AnonymousClass14(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
            this.val$slash = sprite;
            this.val$movebutton = sprite2;
            this.val$kuang1 = sprite3;
            this.val$pint1 = i;
            this.val$pint2 = i2;
            this.val$rec = rectangle;
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setVisible(true);
            if (PublicData.autoplay) {
                Sprite sprite = this.val$movebutton;
                final Sprite sprite2 = this.val$movebutton;
                sprite.registerUpdateHandler(new TimerHandler(0.9f, new ITimerCallback() { // from class: com.kestrel.BBVP.GamePlay.14.1
                    @Override // org.anddev.andengine.engine.handler.timer.ITimerCallback
                    public void onTimePassed(TimerHandler arg2) {
                        sprite2.registerEntityModifier(new MoveYModifier(0.2f, sprite2.getY(), sprite2.getY() - 110.0f));
                    }
                }));
            }
        }

        /* JADX INFO: renamed from: com.kestrel.BBVP.GamePlay$14$2, reason: invalid class name */
        class AnonymousClass2 implements IEntityModifier.IEntityModifierListener {
            private final /* synthetic */ Sprite val$kuang1;
            private final /* synthetic */ Sprite val$movebutton;
            private final /* synthetic */ int val$pint1;
            private final /* synthetic */ int val$pint2;
            private final /* synthetic */ Rectangle val$rec;
            private final /* synthetic */ Sprite val$slash;

            AnonymousClass2(Sprite sprite, Sprite sprite2, Sprite sprite3, int i, int i2, Rectangle rectangle) {
                this.val$movebutton = sprite;
                this.val$kuang1 = sprite2;
                this.val$slash = sprite3;
                this.val$pint1 = i;
                this.val$pint2 = i2;
                this.val$rec = rectangle;
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                final AnimatedSprite glass = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.missTextureRegion.deepCopy());
                glass.setPosition(((this.val$movebutton.getX() + (this.val$movebutton.getWidth() / 2.0f)) - (glass.getWidth() / 2.0f)) + 4.0f, ((this.val$movebutton.getY() + (this.val$movebutton.getHeight() / 2.0f)) - (glass.getHeight() / 2.0f)) + 11.0f);
                final int i = this.val$pint1;
                final int i2 = this.val$pint2;
                glass.animate(new long[]{100, 100, 100, 100, 100, 100, 100, 100, 100, 100}, 0, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.14.2.1
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg2) {
                        Engine engine = GamePlay.this.mEngine;
                        final int i3 = i;
                        final int i4 = i2;
                        final AnimatedSprite animatedSprite = glass;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.14.2.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                GamePlay.this.contectnum.remove(Integer.valueOf(i3));
                                GamePlay.this.contectnum.remove(Integer.valueOf(i4));
                                if (animatedSprite != null) {
                                    animatedSprite.detachSelf();
                                    animatedSprite.setIgnoreUpdate(true);
                                }
                            }
                        });
                    }
                });
                glass.registerEntityModifier(new ParallelEntityModifier(new ColorModifier(1.0f, 1.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f, EaseQuartIn.getInstance()), new AlphaModifier(1.0f, 1.0f, 0.0f, EaseQuartIn.getInstance())));
                glass.setZIndex(2);
                GamePlay.this._scene.attachChild(glass);
                if (PublicData.hp - PublicData.missblood > 0) {
                    PublicData.hp -= PublicData.missblood;
                } else {
                    PublicData.hp = 0;
                    if (!PublicData.debug) {
                        PublicData.gameover = true;
                        GamePlay.this.canshowmenu = false;
                        GamePlay.this.gameover();
                    }
                }
                PublicData.combo = 0;
                PublicData.miss++;
                this.val$kuang1.clearUpdateHandlers();
                Engine engine = GamePlay.this.mEngine;
                final Sprite sprite = this.val$kuang1;
                final Sprite sprite2 = this.val$slash;
                final Sprite sprite3 = this.val$movebutton;
                final Rectangle rectangle = this.val$rec;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.14.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (sprite != null) {
                            sprite.detachSelf();
                            sprite.setIgnoreUpdate(true);
                        }
                        if (sprite2 != null) {
                            sprite2.detachSelf();
                            sprite2.setIgnoreUpdate(true);
                        }
                        if (sprite3 != null) {
                            sprite3.detachSelf();
                            sprite3.setIgnoreUpdate(true);
                        }
                        rectangle.setIgnoreUpdate(true);
                        GamePlay.this._scene.unregisterTouchArea(rectangle);
                    }
                });
                this.val$slash.setVisible(false);
                this.val$slash.setScaleCenterX(0.0f);
                this.val$slash.setPosition(this.val$kuang1.getX() - 104.0f, this.val$kuang1.getY() + 113.0f);
            }
        }

        @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
        public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
            this.val$slash.setScaleCenterX(this.val$slash.getWidth());
            this.val$slash.registerEntityModifier(new SequenceEntityModifier(new AnonymousClass2(this.val$movebutton, this.val$kuang1, this.val$slash, this.val$pint1, this.val$pint2, this.val$rec), new ScaleModifier(0.4f, 1.0f, 0.0f, 1.0f, 1.0f)));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lianxianperfect(final Sprite glass, final Sprite kuang, final int num1, final int num2, int potion) {
        PublicData.combo++;
        if (PublicData.score >= 999999999) {
            PublicData.score = 999999999;
        } else {
            PublicData.score += PublicData.combo * 200;
        }
        if (PublicData.combo > PublicData.maxcombo) {
            PublicData.maxcombo = PublicData.combo;
        }
        this.scoretext.setText(String.valueOf(PublicData.score));
        this.scoretext.setPosition((800.0f - this.scoretext.getWidth()) - 10.0f, -3.0f);
        final AnimatedSprite lianxian0 = new AnimatedSprite(kuang.getX() + (kuang.getWidth() / 2.0f), kuang.getY() + kuang.getHeight(), this.lianxian0TextureRegion.deepCopy());
        if (potion == 0) {
            lianxian0.setPosition((kuang.getX() + (kuang.getWidth() / 2.0f)) - (lianxian0.getWidth() / 2.0f), (kuang.getY() + (kuang.getHeight() / 2.0f)) - (lianxian0.getHeight() / 2.0f));
            lianxian0.setFlippedHorizontal(false);
        } else if (potion == 1) {
            lianxian0.setPosition((kuang.getX() + (kuang.getWidth() / 2.0f)) - (lianxian0.getWidth() / 2.0f), (kuang.getY() + (kuang.getHeight() / 2.0f)) - (lianxian0.getHeight() / 2.0f));
            lianxian0.setFlippedHorizontal(true);
        } else if (potion == 2) {
            lianxian0.setPosition((kuang.getX() + (kuang.getWidth() / 2.0f)) - (lianxian0.getWidth() / 2.0f), ((kuang.getY() + (kuang.getHeight() / 2.0f)) - (lianxian0.getHeight() / 2.0f)) + 10.0f);
            lianxian0.setFlippedHorizontal(false);
            lianxian0.setRotationCenter(0.0f, 0.0f);
            lianxian0.setRotation(90.0f);
        } else if (potion == 3) {
            lianxian0.setPosition((kuang.getX() + (kuang.getWidth() / 2.0f)) - (lianxian0.getWidth() / 2.0f), ((kuang.getY() + (kuang.getHeight() / 2.0f)) - (lianxian0.getHeight() / 2.0f)) + 10.0f);
            lianxian0.setFlippedHorizontal(true);
            lianxian0.setRotationCenter(0.0f, 0.0f);
            lianxian0.setRotation(90.0f);
        }
        lianxian0.animate(new long[]{50, 50, 50}, 0, 2, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.16
            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                final AnimatedSprite lianxian1 = new AnimatedSprite(0.0f, 0.0f, GamePlay.this.lianxian1TextureRegion.deepCopy());
                lianxian1.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (lianxian1.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (lianxian1.getHeight() / 2.0f));
                lianxian1.animate(50L, false, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.16.1
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg1) {
                        Engine engine = GamePlay.this.mEngine;
                        final AnimatedSprite animatedSprite = lianxian1;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.16.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (animatedSprite != null) {
                                    animatedSprite.detachSelf();
                                    animatedSprite.setIgnoreUpdate(true);
                                }
                            }
                        });
                    }
                });
                lianxian1.setZIndex(2);
                GamePlay.this._scene.attachChild(lianxian1);
                GamePlay.this._scene.sortChildren();
                final Sprite sprite = kuang;
                final AnimatedSprite animatedSprite = lianxian0;
                lianxian0.animate(new long[]{50, 50, 50, 50, 50, 50, 50}, 3, 9, 0, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.16.2
                    @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
                    public void onAnimationEnd(AnimatedSprite arg1) {
                        Engine engine = GamePlay.this.mEngine;
                        final Sprite sprite2 = sprite;
                        final AnimatedSprite animatedSprite2 = animatedSprite;
                        engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.16.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (sprite2 != null) {
                                    sprite2.detachSelf();
                                    sprite2.setIgnoreUpdate(true);
                                }
                                if (animatedSprite2 != null) {
                                    animatedSprite2.detachSelf();
                                    animatedSprite2.setIgnoreUpdate(true);
                                }
                            }
                        });
                    }
                });
            }
        });
        lianxian0.setZIndex(2);
        this._scene.attachChild(lianxian0);
        final Text hittext = new Text(glass.getX(), glass.getY(), this.hitFont, "PERFECT");
        hittext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
        hittext.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (hittext.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (hittext.getHeight() / 2.0f));
        hittext.setZIndex(3);
        hittext.setScaleCenter(hittext.getWidth() / 2.0f, hittext.getHeight() / 2.0f);
        hittext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.17
            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                if (GamePlay.this.contectnum.size() != 0 && GamePlay.this.contectnum.contains(Integer.valueOf(num1))) {
                    GamePlay.this.contectnum.remove(Integer.valueOf(num1));
                }
                if (GamePlay.this.contectnum.size() != 0 && GamePlay.this.contectnum.contains(Integer.valueOf(num2))) {
                    GamePlay.this.contectnum.remove(Integer.valueOf(num2));
                }
                Engine engine = GamePlay.this.mEngine;
                final Text text = hittext;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.17.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (text != null) {
                            text.detachSelf();
                            text.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        }, new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 1.0f), new AlphaModifier(0.5f, 0.0f, 1.0f), new ScaleModifier(0.5f, 0.0f, 1.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 0.0f, 1.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f))));
        this._scene.attachChild(hittext);
        if (PublicData.combo >= 2) {
            final Text combotext = new Text(glass.getX(), glass.getY(), this.comboFont, "COMBO " + String.valueOf(PublicData.combo));
            combotext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
            combotext.setPosition((hittext.getX() + (hittext.getWidth() / 2.0f)) - (combotext.getWidth() / 2.0f), hittext.getY() - 10.0f);
            combotext.setZIndex(3);
            combotext.setScaleCenter(combotext.getWidth() / 2.0f, combotext.getHeight() / 2.0f);
            combotext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.18
                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                }

                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                    Engine engine = GamePlay.this.mEngine;
                    final Text text = combotext;
                    engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.18.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (text != null) {
                                text.detachSelf();
                                text.setIgnoreUpdate(true);
                            }
                        }
                    });
                }
            }, new ParallelEntityModifier(new ColorModifier(0.25f, 0.0f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f), new AlphaModifier(0.25f, 0.0f, 1.0f), new MoveYModifier(0.25f, combotext.getY(), combotext.getY() - 20.0f)), new AlphaModifier(0.5f, 1.0f, 1.0f), new ParallelEntityModifier(new ColorModifier(0.25f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.25f, 1.0f, 0.0f), new MoveYModifier(0.25f, combotext.getY() - 20.0f, combotext.getY() - 40.0f))));
            this._scene.attachChild(combotext);
        }
        if (PublicData.hp + PublicData.perfectblood <= this.hpmax) {
            PublicData.hp += PublicData.perfectblood;
        } else {
            PublicData.hp = this.hpmax;
        }
        PublicData.perfect++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void perfect(final AnimatedSprite glass, final int num) {
        PublicData.combo++;
        if (PublicData.score >= 999999999) {
            PublicData.score = 999999999;
        } else {
            PublicData.score += PublicData.combo * 50;
        }
        if (PublicData.combo > PublicData.maxcombo) {
            PublicData.maxcombo = PublicData.combo;
        }
        this.scoretext.setText(String.valueOf(PublicData.score));
        this.scoretext.setPosition((800.0f - this.scoretext.getWidth()) - 10.0f, -3.0f);
        final AnimatedSprite perfect = new AnimatedSprite(glass.getX(), glass.getY(), this.perfectTextureRegion.deepCopy());
        perfect.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (perfect.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (perfect.getHeight() / 2.0f));
        perfect.setScaleCenter(perfect.getWidth() / 2.0f, perfect.getHeight() / 2.0f);
        perfect.setScale(0.8f);
        perfect.animate(50L, false, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.19
            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                Engine engine = GamePlay.this.mEngine;
                final AnimatedSprite animatedSprite = glass;
                final AnimatedSprite animatedSprite2 = perfect;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.19.1
                    @Override // java.lang.Runnable
                    public void run() {
                        animatedSprite.setUserData(null);
                        if (animatedSprite2 != null) {
                            animatedSprite2.detachSelf();
                            animatedSprite2.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        });
        perfect.setZIndex(2);
        this._scene.attachChild(perfect);
        final Text hittext = new Text(glass.getX(), glass.getY(), this.hitFont, "PERFECT");
        hittext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
        hittext.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (hittext.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (hittext.getHeight() / 2.0f));
        hittext.setZIndex(2);
        hittext.setScaleCenter(hittext.getWidth() / 2.0f, hittext.getHeight() / 2.0f);
        hittext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.20
            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                if (GamePlay.this.contectnum.size() != 0 && GamePlay.this.contectnum.contains(Integer.valueOf(num))) {
                    GamePlay.this.contectnum.remove(Integer.valueOf(num));
                }
                Engine engine = GamePlay.this.mEngine;
                final Text text = hittext;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.20.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (text != null) {
                            text.detachSelf();
                            text.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        }, new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 0.6f, 0.0f, 0.0f, 0.0f, 1.0f), new AlphaModifier(0.5f, 0.0f, 1.0f), new ScaleModifier(0.5f, 0.0f, 1.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 0.6f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f))));
        this._scene.attachChild(hittext);
        if (PublicData.combo >= 2) {
            final Text combotext = new Text(glass.getX(), glass.getY(), this.comboFont, "COMBO " + String.valueOf(PublicData.combo));
            combotext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
            combotext.setPosition((hittext.getX() + (hittext.getWidth() / 2.0f)) - (combotext.getWidth() / 2.0f), hittext.getY() - 10.0f);
            combotext.setZIndex(2);
            combotext.setScaleCenter(combotext.getWidth() / 2.0f, combotext.getHeight() / 2.0f);
            combotext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.21
                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                }

                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                    Engine engine = GamePlay.this.mEngine;
                    final Text text = combotext;
                    engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.21.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (text != null) {
                                text.detachSelf();
                                text.setIgnoreUpdate(true);
                            }
                        }
                    });
                }
            }, new ParallelEntityModifier(new ColorModifier(0.25f, 0.0f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f), new AlphaModifier(0.25f, 0.0f, 1.0f), new MoveYModifier(0.25f, combotext.getY(), combotext.getY() - 20.0f)), new AlphaModifier(0.5f, 1.0f, 1.0f), new ParallelEntityModifier(new ColorModifier(0.25f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.25f, 1.0f, 0.0f), new MoveYModifier(0.25f, combotext.getY() - 20.0f, combotext.getY() - 40.0f))));
            this._scene.attachChild(combotext);
        }
        if (PublicData.hp + PublicData.perfectblood <= this.hpmax) {
            PublicData.hp += PublicData.perfectblood;
        } else {
            PublicData.hp = this.hpmax;
        }
        PublicData.perfect++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void great(final AnimatedSprite glass, final int num) {
        PublicData.combo++;
        if (PublicData.score >= 999999999) {
            PublicData.score = 999999999;
        } else {
            PublicData.score += PublicData.combo * 40;
        }
        if (PublicData.combo > PublicData.maxcombo) {
            PublicData.maxcombo = PublicData.combo;
        }
        this.scoretext.setText(String.valueOf(PublicData.score));
        this.scoretext.setPosition((800.0f - this.scoretext.getWidth()) - 10.0f, -3.0f);
        final AnimatedSprite perfect = new AnimatedSprite(glass.getX(), glass.getY(), this.greatTextureRegion.deepCopy());
        perfect.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (perfect.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (perfect.getHeight() / 2.0f));
        perfect.setScaleCenter(perfect.getWidth() / 2.0f, perfect.getHeight() / 2.0f);
        perfect.setScale(0.8f);
        perfect.animate(50L, false, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.22
            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                Engine engine = GamePlay.this.mEngine;
                final AnimatedSprite animatedSprite = glass;
                final AnimatedSprite animatedSprite2 = perfect;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.22.1
                    @Override // java.lang.Runnable
                    public void run() {
                        animatedSprite.setUserData(null);
                        if (animatedSprite2 != null) {
                            animatedSprite2.detachSelf();
                            animatedSprite2.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        });
        perfect.setZIndex(2);
        this._scene.attachChild(perfect);
        final Text hittext = new Text(glass.getX(), glass.getY(), this.hitFont, "GREAT");
        hittext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
        hittext.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (hittext.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - hittext.getHeight());
        hittext.setZIndex(2);
        hittext.setScaleCenter(hittext.getWidth() / 2.0f, hittext.getHeight() / 2.0f);
        hittext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.23
            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                if (GamePlay.this.contectnum.size() != 0 && GamePlay.this.contectnum.contains(Integer.valueOf(num))) {
                    GamePlay.this.contectnum.remove(Integer.valueOf(num));
                }
                Engine engine = GamePlay.this.mEngine;
                final Text text = hittext;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.23.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (text != null) {
                            text.detachSelf();
                            text.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        }, new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 1.0f, 0.0f, 0.6f, 0.0f, 0.0f), new AlphaModifier(0.5f, 0.0f, 1.0f), new ScaleModifier(0.5f, 0.0f, 1.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 1.0f, 0.0f, 0.6f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f))));
        this._scene.attachChild(hittext);
        if (PublicData.combo >= 2) {
            final Text combotext = new Text(glass.getX(), glass.getY(), this.comboFont, "COMBO " + String.valueOf(PublicData.combo));
            combotext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
            combotext.setPosition((hittext.getX() + (hittext.getWidth() / 2.0f)) - (combotext.getWidth() / 2.0f), hittext.getY() - 10.0f);
            combotext.setZIndex(2);
            combotext.setScaleCenter(combotext.getWidth() / 2.0f, combotext.getHeight() / 2.0f);
            combotext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.24
                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                }

                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                    Engine engine = GamePlay.this.mEngine;
                    final Text text = combotext;
                    engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.24.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (text != null) {
                                text.detachSelf();
                                text.setIgnoreUpdate(true);
                            }
                        }
                    });
                }
            }, new ParallelEntityModifier(new ColorModifier(0.25f, 0.0f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f), new AlphaModifier(0.25f, 0.0f, 1.0f), new MoveYModifier(0.25f, combotext.getY(), combotext.getY() - 20.0f)), new AlphaModifier(0.5f, 1.0f, 1.0f), new ParallelEntityModifier(new ColorModifier(0.25f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.25f, 1.0f, 0.0f), new MoveYModifier(0.25f, combotext.getY() - 20.0f, combotext.getY() - 40.0f))));
            this._scene.attachChild(combotext);
        }
        if (PublicData.hp + PublicData.greatblood <= this.hpmax) {
            PublicData.hp += PublicData.greatblood;
        } else {
            PublicData.hp = this.hpmax;
        }
        PublicData.great++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void good(final AnimatedSprite glass, final int num) {
        PublicData.combo++;
        if (PublicData.score >= 999999999) {
            PublicData.score = 999999999;
        } else {
            PublicData.score += PublicData.combo * 30;
        }
        if (PublicData.combo > PublicData.maxcombo) {
            PublicData.maxcombo = PublicData.combo;
        }
        this.scoretext.setText(String.valueOf(PublicData.score));
        this.scoretext.setPosition((800.0f - this.scoretext.getWidth()) - 10.0f, -3.0f);
        final AnimatedSprite perfect = new AnimatedSprite(glass.getX(), glass.getY(), this.goodTextureRegion.deepCopy());
        perfect.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (perfect.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (perfect.getHeight() / 2.0f));
        perfect.setScaleCenter(perfect.getWidth() / 2.0f, perfect.getHeight() / 2.0f);
        perfect.setScale(0.8f);
        perfect.animate(50L, false, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.25
            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                Engine engine = GamePlay.this.mEngine;
                final AnimatedSprite animatedSprite = glass;
                final AnimatedSprite animatedSprite2 = perfect;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.25.1
                    @Override // java.lang.Runnable
                    public void run() {
                        animatedSprite.setUserData(null);
                        if (animatedSprite2 != null) {
                            animatedSprite2.detachSelf();
                            animatedSprite2.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        });
        perfect.setZIndex(2);
        this._scene.attachChild(perfect);
        final Text hittext = new Text(glass.getX(), glass.getY(), this.hitFont, "GOOD");
        hittext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
        hittext.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (hittext.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (hittext.getHeight() / 2.0f));
        hittext.setZIndex(2);
        hittext.setScaleCenter(hittext.getWidth() / 2.0f, hittext.getHeight() / 2.0f);
        hittext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.26
            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                if (GamePlay.this.contectnum.size() != 0 && GamePlay.this.contectnum.contains(Integer.valueOf(num))) {
                    GamePlay.this.contectnum.remove(Integer.valueOf(num));
                }
                Engine engine = GamePlay.this.mEngine;
                final Text text = hittext;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.26.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (text != null) {
                            text.detachSelf();
                            text.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        }, new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 0.0f, 0.0f, 0.6f, 0.0f, 1.0f), new AlphaModifier(0.5f, 0.0f, 1.0f), new ScaleModifier(0.5f, 0.0f, 1.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 0.0f, 0.6f, 0.0f, 1.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f))));
        this._scene.attachChild(hittext);
        if (PublicData.combo >= 2) {
            final Text combotext = new Text(glass.getX(), glass.getY(), this.comboFont, "COMBO " + String.valueOf(PublicData.combo));
            combotext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
            combotext.setPosition((hittext.getX() + (hittext.getWidth() / 2.0f)) - (combotext.getWidth() / 2.0f), hittext.getY() - 10.0f);
            combotext.setZIndex(2);
            combotext.setScaleCenter(combotext.getWidth() / 2.0f, combotext.getHeight() / 2.0f);
            combotext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.27
                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
                }

                @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
                public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                    Engine engine = GamePlay.this.mEngine;
                    final Text text = combotext;
                    engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.27.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (text != null) {
                                text.detachSelf();
                                text.setIgnoreUpdate(true);
                            }
                        }
                    });
                }
            }, new ParallelEntityModifier(new ColorModifier(0.25f, 0.0f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f), new AlphaModifier(0.25f, 0.0f, 1.0f), new MoveYModifier(0.25f, combotext.getY(), combotext.getY() - 20.0f)), new AlphaModifier(0.5f, 1.0f, 1.0f), new ParallelEntityModifier(new ColorModifier(0.25f, 1.0f, 0.0f, 0.3f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.25f, 1.0f, 0.0f), new MoveYModifier(0.25f, combotext.getY() - 20.0f, combotext.getY() - 40.0f))));
            this._scene.attachChild(combotext);
        }
        if (PublicData.hp + PublicData.goodblood <= this.hpmax) {
            PublicData.hp += PublicData.goodblood;
        } else {
            PublicData.hp = this.hpmax;
        }
        PublicData.good++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bad(final AnimatedSprite glass, final int num) {
        final AnimatedSprite perfect = new AnimatedSprite(glass.getX(), glass.getY(), this.badTextureRegion.deepCopy());
        perfect.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (perfect.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (perfect.getHeight() / 2.0f));
        perfect.animate(50L, false, new AnimatedSprite.IAnimationListener() { // from class: com.kestrel.BBVP.GamePlay.28
            @Override // org.anddev.andengine.entity.sprite.AnimatedSprite.IAnimationListener
            public void onAnimationEnd(AnimatedSprite arg0) {
                Engine engine = GamePlay.this.mEngine;
                final AnimatedSprite animatedSprite = glass;
                final AnimatedSprite animatedSprite2 = perfect;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.28.1
                    @Override // java.lang.Runnable
                    public void run() {
                        animatedSprite.setUserData(null);
                        if (animatedSprite2 != null) {
                            animatedSprite2.detachSelf();
                            animatedSprite2.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        });
        perfect.setZIndex(2);
        this._scene.attachChild(perfect);
        final Text hittext = new Text(glass.getX(), glass.getY(), this.hitFont, "BAD");
        hittext.setColor(0.0f, 0.0f, 0.0f, 0.0f);
        hittext.setPosition((glass.getX() + (glass.getWidth() / 2.0f)) - (hittext.getWidth() / 2.0f), (glass.getY() + (glass.getHeight() / 2.0f)) - (hittext.getHeight() / 2.0f));
        hittext.setZIndex(2);
        hittext.setScaleCenter(hittext.getWidth() / 2.0f, hittext.getHeight() / 2.0f);
        hittext.registerEntityModifier(new SequenceEntityModifier(new IEntityModifier.IEntityModifierListener() { // from class: com.kestrel.BBVP.GamePlay.29
            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierStarted(IModifier<IEntity> arg0, IEntity arg1) {
            }

            @Override // org.anddev.andengine.util.modifier.IModifier.IModifierListener
            public void onModifierFinished(IModifier<IEntity> arg0, IEntity arg1) {
                if (GamePlay.this.contectnum.size() != 0 && GamePlay.this.contectnum.contains(Integer.valueOf(num))) {
                    GamePlay.this.contectnum.remove(Integer.valueOf(num));
                }
                Engine engine = GamePlay.this.mEngine;
                final Text text = hittext;
                engine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.29.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (text != null) {
                            text.detachSelf();
                            text.setIgnoreUpdate(true);
                        }
                    }
                });
            }
        }, new ParallelEntityModifier(new ColorModifier(0.5f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.5f, 0.0f, 1.0f), new ScaleModifier(0.5f, 0.0f, 1.0f)), new ParallelEntityModifier(new ColorModifier(0.5f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f), new AlphaModifier(0.5f, 1.0f, 0.0f))));
        this._scene.attachChild(hittext);
        if (PublicData.hp - PublicData.badblood > 0) {
            PublicData.hp -= PublicData.badblood;
        } else {
            PublicData.hp = 0;
            if (!PublicData.debug) {
                PublicData.gameover = true;
                this.canshowmenu = false;
                gameover();
            }
        }
        PublicData.combo = 0;
        PublicData.bad++;
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, org.anddev.andengine.ui.IGameInterface
    public void onPauseGame() {
        if (!this.isintent && this.videoView != null && this.videoView.isPlaying()) {
            this.videoView.pause();
        }
        this.paus = true;
    }

    @Override // org.anddev.andengine.ui.activity.BaseGameActivity, org.anddev.andengine.ui.IGameInterface
    public void onResumeGame() {
        if (!this.isintent && this.paus) {
            this.videoView.pause();
            this._scene.setChildScene(this.mMenuScene, false, true, true);
        }
    }

    protected void createMenuScene() {
        this.continuebutton = new Sprite((400 - this.continueTextureRegion.getWidth()) - 30, 240 - (this.continueTextureRegion.getHeight() / 2), this.continueTextureRegion) { // from class: com.kestrel.BBVP.GamePlay.30
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        setScale(0.9f);
                        break;
                    case 1:
                        setScale(1.0f);
                        GamePlay.this.videoView.start();
                        GamePlay.this._scene.back();
                        GamePlay.this.paus = false;
                        break;
                }
                return true;
            }
        };
        this.mMenuScene.attachChild(this.continuebutton);
        this.mMenuScene.registerTouchArea(this.continuebutton);
        this.exit = new Sprite(430.0f, 240 - (this.exitTextureRegion.getHeight() / 2), this.exitTextureRegion) { // from class: com.kestrel.BBVP.GamePlay.31
            @Override // org.anddev.andengine.entity.shape.Shape, org.anddev.andengine.entity.scene.Scene.ITouchArea
            public boolean onAreaTouched(TouchEvent pSceneTouchEvent, float pTouchAreaLocalX, float pTouchAreaLocalY) {
                switch (pSceneTouchEvent.getAction()) {
                    case 0:
                        setScale(0.9f);
                        break;
                    case 1:
                        setScale(1.0f);
                        GamePlay.this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.31.1
                            @Override // java.lang.Runnable
                            public void run() {
                                GamePlay.this.mEngine.clearUpdateHandlers();
                                GamePlay.this._scene.clearUpdateHandlers();
                                GamePlay.this.update2.clearUpdateHandlers();
                                GamePlay.this.update3.clearUpdateHandlers();
                                GamePlay.this.update4.clearUpdateHandlers();
                                GamePlay.this.point.clearUpdateHandlers();
                                GamePlay.this.videoView.stopPlayback();
                                GamePlay.this.videoView = null;
                                for (Sprite a : GamePlay.this.barlist) {
                                    a.setIgnoreUpdate(true);
                                    a.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(a.getVertexBuffer());
                                }
                                for (Rectangle b : GamePlay.this.buttonR) {
                                    b.setIgnoreUpdate(true);
                                    b.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(b.getVertexBuffer());
                                }
                                for (AnimatedSprite c : GamePlay.this.buttonlist) {
                                    c.setIgnoreUpdate(true);
                                    c.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(c.getVertexBuffer());
                                }
                                if (GamePlay.this.scoretext != null) {
                                    GamePlay.this.scoretext.setIgnoreUpdate(true);
                                    GamePlay.this.scoretext.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.scoretext.getVertexBuffer());
                                    GamePlay.this.scoretext = null;
                                }
                                if (GamePlay.this.exit != null) {
                                    GamePlay.this.exit.setIgnoreUpdate(true);
                                    GamePlay.this.exit.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.exit.getVertexBuffer());
                                    GamePlay.this.exit = null;
                                }
                                if (GamePlay.this.continuebutton != null) {
                                    GamePlay.this.continuebutton.setIgnoreUpdate(true);
                                    GamePlay.this.continuebutton.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.continuebutton.getVertexBuffer());
                                    GamePlay.this.continuebutton = null;
                                }
                                if (GamePlay.this.point != null) {
                                    GamePlay.this.point.setIgnoreUpdate(true);
                                    GamePlay.this.point.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.point.getVertexBuffer());
                                    GamePlay.this.point = null;
                                }
                                if (GamePlay.this.banner0 != null) {
                                    GamePlay.this.banner0.setIgnoreUpdate(true);
                                    GamePlay.this.banner0.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.banner0.getVertexBuffer());
                                    GamePlay.this.banner0 = null;
                                }
                                if (GamePlay.this.autotext != null) {
                                    GamePlay.this.autotext.setIgnoreUpdate(true);
                                    GamePlay.this.autotext.detachChildren();
                                    BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.autotext.getVertexBuffer());
                                    GamePlay.this.autotext = null;
                                }
                                while (GamePlay.this.mMenuScene.getChildCount() > 0) {
                                    GamePlay.this.mMenuScene.getChild(0).clearEntityModifiers();
                                    GamePlay.this.mMenuScene.getChild(0).clearUpdateHandlers();
                                    GamePlay.this.mMenuScene.detachChild(GamePlay.this.mMenuScene.getChild(0));
                                }
                                while (GamePlay.this._scene.getChildCount() > 0) {
                                    GamePlay.this._scene.getChild(0).clearEntityModifiers();
                                    GamePlay.this._scene.getChild(0).clearUpdateHandlers();
                                    GamePlay.this._scene.detachChild(GamePlay.this._scene.getChild(0));
                                }
                                if (GamePlay.this.mMenuScene != null) {
                                    GamePlay.this.mMenuScene.setIgnoreUpdate(true);
                                    GamePlay.this.mMenuScene.clearEntityModifiers();
                                    GamePlay.this.mMenuScene.clearUpdateHandlers();
                                    GamePlay.this.mMenuScene.detachSelf();
                                    GamePlay.this.mMenuScene = null;
                                }
                                if (GamePlay.this._scene != null) {
                                    GamePlay.this._scene.setIgnoreUpdate(true);
                                    GamePlay.this._scene.clearEntityModifiers();
                                    GamePlay.this._scene.clearUpdateHandlers();
                                    GamePlay.this._scene.detachSelf();
                                    GamePlay.this._scene = null;
                                }
                            }
                        });
                        Intent intent = new Intent();
                        intent.setClass(GamePlay.this, SelectRoom.class);
                        GamePlay.this.startActivity(intent);
                        GamePlay.this.finish();
                        System.gc();
                        break;
                }
                return true;
            }
        };
        this.mMenuScene.attachChild(this.exit);
        this.mMenuScene.registerTouchArea(this.exit);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void gameover() {
        if (!this.isintent) {
            this.isintent = true;
            this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.32
                @Override // java.lang.Runnable
                public void run() {
                    GamePlay.this.mEngine.clearUpdateHandlers();
                    GamePlay.this._scene.clearUpdateHandlers();
                    GamePlay.this.update2.clearUpdateHandlers();
                    GamePlay.this.update3.clearUpdateHandlers();
                    GamePlay.this.update4.clearUpdateHandlers();
                    GamePlay.this.point.clearUpdateHandlers();
                    GamePlay.this.videoView.stopPlayback();
                    GamePlay.this.videoView = null;
                    if (GamePlay.this.barlist.size() > 0) {
                        for (Sprite a : GamePlay.this.barlist) {
                            a.setIgnoreUpdate(true);
                            a.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(a.getVertexBuffer());
                        }
                    }
                    if (GamePlay.this.buttonR.size() > 0) {
                        for (Rectangle b : GamePlay.this.buttonR) {
                            b.setIgnoreUpdate(true);
                            b.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(b.getVertexBuffer());
                        }
                    }
                    if (GamePlay.this.buttonlist.size() > 0) {
                        for (AnimatedSprite c : GamePlay.this.buttonlist) {
                            c.setIgnoreUpdate(true);
                            c.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(c.getVertexBuffer());
                        }
                    }
                    if (GamePlay.this.scoretext != null) {
                        GamePlay.this.scoretext.setIgnoreUpdate(true);
                        GamePlay.this.scoretext.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.scoretext.getVertexBuffer());
                        GamePlay.this.scoretext = null;
                    }
                    if (GamePlay.this.exit != null) {
                        GamePlay.this.exit.setIgnoreUpdate(true);
                        GamePlay.this.exit.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.exit.getVertexBuffer());
                        GamePlay.this.exit = null;
                    }
                    if (GamePlay.this.continuebutton != null) {
                        GamePlay.this.continuebutton.setIgnoreUpdate(true);
                        GamePlay.this.continuebutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.continuebutton.getVertexBuffer());
                        GamePlay.this.continuebutton = null;
                    }
                    if (GamePlay.this.point != null) {
                        GamePlay.this.point.setIgnoreUpdate(true);
                        GamePlay.this.point.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.point.getVertexBuffer());
                        GamePlay.this.point = null;
                    }
                    if (GamePlay.this.banner0 != null) {
                        GamePlay.this.banner0.setIgnoreUpdate(true);
                        GamePlay.this.banner0.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.banner0.getVertexBuffer());
                        GamePlay.this.banner0 = null;
                    }
                    if (GamePlay.this.autotext != null) {
                        GamePlay.this.autotext.setIgnoreUpdate(true);
                        GamePlay.this.autotext.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.autotext.getVertexBuffer());
                        GamePlay.this.autotext = null;
                    }
                    while (GamePlay.this.mMenuScene.getChildCount() > 0) {
                        GamePlay.this.mMenuScene.getChild(0).clearEntityModifiers();
                        GamePlay.this.mMenuScene.getChild(0).clearUpdateHandlers();
                        GamePlay.this.mMenuScene.detachChild(GamePlay.this.mMenuScene.getChild(0));
                    }
                    while (GamePlay.this._scene.getChildCount() > 0) {
                        GamePlay.this._scene.getChild(0).clearEntityModifiers();
                        GamePlay.this._scene.getChild(0).clearUpdateHandlers();
                        GamePlay.this._scene.detachChild(GamePlay.this._scene.getChild(0));
                    }
                    if (GamePlay.this.mMenuScene != null) {
                        GamePlay.this.mMenuScene.setIgnoreUpdate(true);
                        GamePlay.this.mMenuScene.clearEntityModifiers();
                        GamePlay.this.mMenuScene.clearTouchAreas();
                        GamePlay.this.mMenuScene.clearUpdateHandlers();
                        GamePlay.this.mMenuScene.detachSelf();
                        GamePlay.this.mMenuScene = null;
                    }
                    if (GamePlay.this._scene != null) {
                        GamePlay.this._scene.setIgnoreUpdate(true);
                        GamePlay.this._scene.clearEntityModifiers();
                        GamePlay.this._scene.clearTouchAreas();
                        GamePlay.this._scene.clearUpdateHandlers();
                        GamePlay.this._scene.detachSelf();
                        GamePlay.this._scene = null;
                    }
                }
            });
            Intent intent = new Intent();
            intent.setClass(this, GameOver.class);
            startActivity(intent);
            System.gc();
        }
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void goback() {
        if (!this.isintent) {
            this.isintent = true;
            this.mEngine.runOnUpdateThread(new Runnable() { // from class: com.kestrel.BBVP.GamePlay.33
                @Override // java.lang.Runnable
                public void run() {
                    GamePlay.this.mEngine.clearUpdateHandlers();
                    GamePlay.this._scene.clearUpdateHandlers();
                    GamePlay.this.update2.clearUpdateHandlers();
                    GamePlay.this.update3.clearUpdateHandlers();
                    GamePlay.this.update4.clearUpdateHandlers();
                    GamePlay.this.point.clearUpdateHandlers();
                    GamePlay.this.videoView.stopPlayback();
                    GamePlay.this.videoView = null;
                    if (GamePlay.this.barlist.size() > 0) {
                        for (Sprite a : GamePlay.this.barlist) {
                            a.setIgnoreUpdate(true);
                            a.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(a.getVertexBuffer());
                        }
                    }
                    if (GamePlay.this.buttonR.size() > 0) {
                        for (Rectangle b : GamePlay.this.buttonR) {
                            b.setIgnoreUpdate(true);
                            b.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(b.getVertexBuffer());
                        }
                    }
                    if (GamePlay.this.buttonlist.size() > 0) {
                        for (AnimatedSprite c : GamePlay.this.buttonlist) {
                            c.setIgnoreUpdate(true);
                            c.detachChildren();
                            BufferObjectManager.getActiveInstance().unloadBufferObject(c.getVertexBuffer());
                        }
                    }
                    if (GamePlay.this.scoretext != null) {
                        GamePlay.this.scoretext.setIgnoreUpdate(true);
                        GamePlay.this.scoretext.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.scoretext.getVertexBuffer());
                        GamePlay.this.scoretext = null;
                    }
                    if (GamePlay.this.exit != null) {
                        GamePlay.this.exit.setIgnoreUpdate(true);
                        GamePlay.this.exit.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.exit.getVertexBuffer());
                        GamePlay.this.exit = null;
                    }
                    if (GamePlay.this.continuebutton != null) {
                        GamePlay.this.continuebutton.setIgnoreUpdate(true);
                        GamePlay.this.continuebutton.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.continuebutton.getVertexBuffer());
                        GamePlay.this.continuebutton = null;
                    }
                    if (GamePlay.this.point != null) {
                        GamePlay.this.point.setIgnoreUpdate(true);
                        GamePlay.this.point.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.point.getVertexBuffer());
                        GamePlay.this.point = null;
                    }
                    if (GamePlay.this.banner0 != null) {
                        GamePlay.this.banner0.setIgnoreUpdate(true);
                        GamePlay.this.banner0.detachChildren();
                        BufferObjectManager.getActiveInstance().unloadBufferObject(GamePlay.this.banner0.getVertexBuffer());
                        GamePlay.this.banner0 = null;
                    }
                    while (GamePlay.this.mMenuScene.getChildCount() > 0) {
                        GamePlay.this.mMenuScene.getChild(0).clearEntityModifiers();
                        GamePlay.this.mMenuScene.getChild(0).clearUpdateHandlers();
                        GamePlay.this.mMenuScene.detachChild(GamePlay.this.mMenuScene.getChild(0));
                    }
                    while (GamePlay.this._scene.getChildCount() > 0) {
                        GamePlay.this._scene.getChild(0).clearEntityModifiers();
                        GamePlay.this._scene.getChild(0).clearUpdateHandlers();
                        GamePlay.this._scene.detachChild(GamePlay.this._scene.getChild(0));
                    }
                    if (GamePlay.this.mMenuScene != null) {
                        GamePlay.this.mMenuScene.setIgnoreUpdate(true);
                        GamePlay.this.mMenuScene.clearEntityModifiers();
                        GamePlay.this.mMenuScene.clearTouchAreas();
                        GamePlay.this.mMenuScene.clearUpdateHandlers();
                        GamePlay.this.mMenuScene.detachSelf();
                        GamePlay.this.mMenuScene = null;
                    }
                    if (GamePlay.this._scene != null) {
                        GamePlay.this._scene.setIgnoreUpdate(true);
                        GamePlay.this._scene.clearEntityModifiers();
                        GamePlay.this._scene.clearTouchAreas();
                        GamePlay.this._scene.clearUpdateHandlers();
                        GamePlay.this._scene.detachSelf();
                        GamePlay.this._scene = null;
                    }
                }
            });
            Intent intent = new Intent();
            intent.setClass(this, SelectRoom.class);
            startActivity(intent);
            System.gc();
        }
        finish();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == 4 && event.getRepeatCount() == 0) {
            if (!this.canshowmenu || this._scene.hasChildScene()) {
                return true;
            }
            this.paus = true;
            this.videoView.pause();
            this._scene.setChildScene(this.mMenuScene, false, true, true);
            return true;
        }
        if (keyCode == 3 || keyCode == 84) {
            return true;
        }
        if (keyCode == 82 && event.getAction() == 0) {
            if (this._scene.hasChildScene()) {
                return true;
            }
            this.videoView.pause();
            this._scene.setChildScene(this.mMenuScene, false, true, true);
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }
}
