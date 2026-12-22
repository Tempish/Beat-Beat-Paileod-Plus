###### Class org.godotengine.godot.input.InputEventRunnable (org.godotengine.godot.input.InputEventRunnable)
.class final Lorg/godotengine/godot/input/InputEventRunnable;
.super Ljava/lang/Object;
.source "InputEventRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/input/InputEventRunnable$EventType;
    }
.end annotation


# static fields
.field private static final MAX_TOUCH_POINTER_COUNT:I = 0xa

.field private static final POOL:Landroidx/core/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/core/util/Pools$Pool<",
            "Lorg/godotengine/godot/input/InputEventRunnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private actionPointerId:I

.field private axis:I

.field private button:I

.field private buttonsMask:I

.field private connected:Z

.field private final creationRank:I

.field private currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field private doubleTap:Z

.field private echo:Z

.field private eventAction:I

.field private eventDeltaX:F

.field private eventDeltaY:F

.field private eventPressed:Z

.field private eventX:F

.field private eventY:F

.field private hatX:I

.field private hatY:I

.field private joystickDevice:I

.field private joystickName:Ljava/lang/String;

.field private keyLabel:I

.field private magnifyFactor:F

.field private physicalKeycode:I

.field private pointerCount:I

.field private final positions:[F

.field private pressure:F

.field private rotatedValue0:F

.field private rotatedValue1:F

.field private rotatedValue2:F

.field private sensorType:I

.field private sourceMouseRelative:Z

.field private tiltX:F

.field private tiltY:F

.field private unicode:I

.field private value:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 54
    const-class v0, Lorg/godotengine/godot/input/InputEventRunnable;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable;->TAG:Ljava/lang/String;

    .line 58
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$1;

    invoke-direct {v0}, Lorg/godotengine/godot/input/InputEventRunnable$1;-><init>()V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable;->POOL:Landroidx/core/util/Pools$Pool;

    return-void
.end method

.method private constructor <init>(I)V
    .registers 3
    .param p1, "creationRank"    # I

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 156
    const/16 v0, 0x3c

    new-array v0, v0, [F

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    .line 100
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->creationRank:I

    .line 101
    return-void
.end method

.method synthetic constructor <init>(ILorg/godotengine/godot/input/InputEventRunnable-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/godotengine/godot/input/InputEventRunnable;-><init>(I)V

    return-void
.end method

.method static obtain()Lorg/godotengine/godot/input/InputEventRunnable;
    .registers 3

    .line 86
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable;->POOL:Landroidx/core/util/Pools$Pool;

    invoke-interface {v0}, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/input/InputEventRunnable;

    .line 87
    .local v0, "runnable":Lorg/godotengine/godot/input/InputEventRunnable;
    if-nez v0, :cond_11

    .line 88
    sget-object v1, Lorg/godotengine/godot/input/InputEventRunnable;->TAG:Ljava/lang/String;

    const-string v2, "Input event pool is at capacity"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    :cond_11
    return-object v0
.end method

.method private recycle()V
    .registers 2

    .line 350
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 351
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable;->POOL:Landroidx/core/util/Pools$Pool;

    invoke-interface {v0, p0}, Landroidx/core/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    .line 352
    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 263
    :try_start_0
    iget-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    if-nez v0, :cond_f

    .line 264
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable;->TAG:Ljava/lang/String;

    const-string v1, "Invalid event type"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_cf

    .line 342
    invoke-direct {p0}, Lorg/godotengine/godot/input/InputEventRunnable;->recycle()V

    .line 265
    return-void

    .line 268
    :cond_f
    :try_start_f
    iget-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    invoke-virtual {v0}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_d4

    goto/16 :goto_ca

    .line 322
    :pswitch_1a
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->sensorType:I

    sparse-switch v0, :sswitch_data_ec

    goto/16 :goto_ca

    .line 328
    :sswitch_21
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue0:F

    neg-float v0, v0

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue1:F

    neg-float v1, v1

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue2:F

    neg-float v2, v2

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->gravity(FFF)V

    .line 329
    goto/16 :goto_ca

    .line 336
    :sswitch_2f
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue0:F

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue1:F

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue2:F

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->gyroscope(FFF)V

    goto/16 :goto_ca

    .line 332
    :sswitch_3a
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue0:F

    neg-float v0, v0

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue1:F

    neg-float v1, v1

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue2:F

    neg-float v2, v2

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->magnetometer(FFF)V

    .line 333
    goto/16 :goto_ca

    .line 324
    :sswitch_48
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue0:F

    neg-float v0, v0

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue1:F

    neg-float v1, v1

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue2:F

    neg-float v2, v2

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->accelerometer(FFF)V

    .line 325
    goto/16 :goto_ca

    .line 318
    :pswitch_56
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->physicalKeycode:I

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->unicode:I

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->keyLabel:I

    iget-boolean v3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventPressed:Z

    iget-boolean v4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->echo:Z

    invoke-static {v0, v1, v2, v3, v4}, Lorg/godotengine/godot/GodotLib;->key(IIIZZ)V

    .line 319
    goto :goto_ca

    .line 314
    :pswitch_64
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    iget-boolean v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->connected:Z

    iget-object v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->joyconnectionchanged(IZLjava/lang/String;)V

    .line 315
    goto :goto_ca

    .line 310
    :pswitch_6e
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->hatX:I

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->hatY:I

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->joyhat(III)V

    .line 311
    goto :goto_ca

    .line 306
    :pswitch_78
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->axis:I

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->value:F

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->joyaxis(IIF)V

    .line 307
    goto :goto_ca

    .line 302
    :pswitch_82
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->button:I

    iget-boolean v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventPressed:Z

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->joybutton(IIZ)V

    .line 303
    goto :goto_ca

    .line 298
    :pswitch_8c
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventX:F

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventY:F

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaX:F

    iget v3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaY:F

    invoke-static {v0, v1, v2, v3}, Lorg/godotengine/godot/GodotLib;->pan(FFFF)V

    .line 299
    goto :goto_ca

    .line 294
    :pswitch_98
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventX:F

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventY:F

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->magnifyFactor:F

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/GodotLib;->magnify(FFF)V

    .line 295
    goto :goto_ca

    .line 285
    :pswitch_a2
    iget v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventAction:I

    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->actionPointerId:I

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->pointerCount:I

    iget-object v3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    iget-boolean v4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->doubleTap:Z

    invoke-static {v0, v1, v2, v3, v4}, Lorg/godotengine/godot/GodotLib;->dispatchTouchEvent(III[FZ)V

    .line 291
    goto :goto_ca

    .line 270
    :pswitch_b0
    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventAction:I

    iget v2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->buttonsMask:I

    iget v3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventX:F

    iget v4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventY:F

    iget v5, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaX:F

    iget v6, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaY:F

    iget-boolean v7, p0, Lorg/godotengine/godot/input/InputEventRunnable;->doubleTap:Z

    iget-boolean v8, p0, Lorg/godotengine/godot/input/InputEventRunnable;->sourceMouseRelative:Z

    iget v9, p0, Lorg/godotengine/godot/input/InputEventRunnable;->pressure:F

    iget v10, p0, Lorg/godotengine/godot/input/InputEventRunnable;->tiltX:F

    iget v11, p0, Lorg/godotengine/godot/input/InputEventRunnable;->tiltY:F

    invoke-static/range {v1 .. v11}, Lorg/godotengine/godot/GodotLib;->dispatchMouseEvent(IIFFFFZZFFF)V
    :try_end_c9
    .catchall {:try_start_f .. :try_end_c9} :catchall_cf

    .line 282
    nop

    .line 342
    :goto_ca
    invoke-direct {p0}, Lorg/godotengine/godot/input/InputEventRunnable;->recycle()V

    .line 343
    nop

    .line 344
    return-void

    .line 342
    :catchall_cf
    move-exception v0

    invoke-direct {p0}, Lorg/godotengine/godot/input/InputEventRunnable;->recycle()V

    .line 343
    throw v0

    :pswitch_data_d4
    .packed-switch 0x0
        :pswitch_b0
        :pswitch_a2
        :pswitch_98
        :pswitch_8c
        :pswitch_82
        :pswitch_78
        :pswitch_6e
        :pswitch_64
        :pswitch_56
        :pswitch_1a
    .end packed-switch

    :sswitch_data_ec
    .sparse-switch
        0x1 -> :sswitch_48
        0x2 -> :sswitch_3a
        0x4 -> :sswitch_2f
        0x9 -> :sswitch_21
    .end sparse-switch
.end method

.method setJoystickAxisEvent(IIF)V
    .registers 5
    .param p1, "device"    # I
    .param p2, "axis"    # I
    .param p3, "value"    # F

    .line 207
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_AXIS:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 208
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    .line 209
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->axis:I

    .line 210
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->value:F

    .line 211
    return-void
.end method

.method setJoystickButtonEvent(IIZ)V
    .registers 5
    .param p1, "device"    # I
    .param p2, "button"    # I
    .param p3, "pressed"    # Z

    .line 197
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_BUTTON:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 198
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    .line 199
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->button:I

    .line 200
    iput-boolean p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventPressed:Z

    .line 201
    return-void
.end method

.method setJoystickConnectionChangedEvent(IZLjava/lang/String;)V
    .registers 5
    .param p1, "device"    # I
    .param p2, "connected"    # Z
    .param p3, "name"    # Ljava/lang/String;

    .line 227
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_CONNECTION_CHANGED:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 228
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    .line 229
    iput-boolean p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->connected:Z

    .line 230
    iput-object p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickName:Ljava/lang/String;

    .line 231
    return-void
.end method

.method setJoystickHatEvent(III)V
    .registers 5
    .param p1, "device"    # I
    .param p2, "hatX"    # I
    .param p3, "hatY"    # I

    .line 217
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_HAT:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 218
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->joystickDevice:I

    .line 219
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->hatX:I

    .line 220
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->hatY:I

    .line 221
    return-void
.end method

.method setKeyEvent(IIIZZ)V
    .registers 7
    .param p1, "physicalKeycode"    # I
    .param p2, "unicode"    # I
    .param p3, "keyLabel"    # I
    .param p4, "pressed"    # Z
    .param p5, "echo"    # Z

    .line 239
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->KEY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 240
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->physicalKeycode:I

    .line 241
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->unicode:I

    .line 242
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->keyLabel:I

    .line 243
    iput-boolean p4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventPressed:Z

    .line 244
    iput-boolean p5, p0, Lorg/godotengine/godot/input/InputEventRunnable;->echo:Z

    .line 245
    return-void
.end method

.method setMagnifyEvent(FFF)V
    .registers 5
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "factor"    # F

    .line 176
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->MAGNIFY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 177
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventX:F

    .line 178
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventY:F

    .line 179
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->magnifyFactor:F

    .line 180
    return-void
.end method

.method setMouseEvent(IIFFFFZZFFF)V
    .registers 13
    .param p1, "eventAction"    # I
    .param p2, "buttonsMask"    # I
    .param p3, "x"    # F
    .param p4, "y"    # F
    .param p5, "deltaX"    # F
    .param p6, "deltaY"    # F
    .param p7, "doubleClick"    # Z
    .param p8, "sourceMouseRelative"    # Z
    .param p9, "pressure"    # F
    .param p10, "tiltX"    # F
    .param p11, "tiltY"    # F

    .line 139
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->MOUSE:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 140
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventAction:I

    .line 141
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->buttonsMask:I

    .line 142
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventX:F

    .line 143
    iput p4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventY:F

    .line 144
    iput p5, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaX:F

    .line 145
    iput p6, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaY:F

    .line 146
    iput-boolean p7, p0, Lorg/godotengine/godot/input/InputEventRunnable;->doubleTap:Z

    .line 147
    iput-boolean p8, p0, Lorg/godotengine/godot/input/InputEventRunnable;->sourceMouseRelative:Z

    .line 148
    iput p9, p0, Lorg/godotengine/godot/input/InputEventRunnable;->pressure:F

    .line 149
    iput p10, p0, Lorg/godotengine/godot/input/InputEventRunnable;->tiltX:F

    .line 150
    iput p11, p0, Lorg/godotengine/godot/input/InputEventRunnable;->tiltY:F

    .line 151
    return-void
.end method

.method setPanEvent(FFFF)V
    .registers 6
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "deltaX"    # F
    .param p4, "deltaY"    # F

    .line 184
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->PAN:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 185
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventX:F

    .line 186
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventY:F

    .line 187
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaX:F

    .line 188
    iput p4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventDeltaY:F

    .line 189
    return-void
.end method

.method setSensorEvent(IFFF)V
    .registers 6
    .param p1, "sensorType"    # I
    .param p2, "rotatedValue0"    # F
    .param p3, "rotatedValue1"    # F
    .param p4, "rotatedValue2"    # F

    .line 253
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->SENSOR:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 254
    iput p1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->sensorType:I

    .line 255
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue0:F

    .line 256
    iput p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue1:F

    .line 257
    iput p4, p0, Lorg/godotengine/godot/input/InputEventRunnable;->rotatedValue2:F

    .line 258
    return-void
.end method

.method setTouchEvent(Landroid/view/MotionEvent;IZ)V
    .registers 8
    .param p1, "event"    # Landroid/view/MotionEvent;
    .param p2, "eventAction"    # I
    .param p3, "doubleTap"    # Z

    .line 158
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->TOUCH:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->currentEventType:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 159
    iput p2, p0, Lorg/godotengine/godot/input/InputEventRunnable;->eventAction:I

    .line 160
    iput-boolean p3, p0, Lorg/godotengine/godot/input/InputEventRunnable;->doubleTap:Z

    .line 161
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->actionPointerId:I

    .line 162
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lorg/godotengine/godot/input/InputEventRunnable;->pointerCount:I

    .line 163
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1f
    iget v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->pointerCount:I

    if-ge v0, v1, :cond_6f

    .line 164
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    mul-int/lit8 v2, v0, 0x6

    add-int/lit8 v2, v2, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    int-to-float v3, v3

    aput v3, v1, v2

    .line 165
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    mul-int/lit8 v2, v0, 0x6

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    aput v3, v1, v2

    .line 166
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    mul-int/lit8 v2, v0, 0x6

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    aput v3, v1, v2

    .line 167
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    mul-int/lit8 v2, v0, 0x6

    add-int/lit8 v2, v2, 0x3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result v3

    aput v3, v1, v2

    .line 168
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    mul-int/lit8 v2, v0, 0x6

    add-int/lit8 v2, v2, 0x4

    invoke-static {p1}, Lorg/godotengine/godot/input/GodotInputHandler;->getEventTiltX(Landroid/view/MotionEvent;)F

    move-result v3

    aput v3, v1, v2

    .line 169
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable;->positions:[F

    mul-int/lit8 v2, v0, 0x6

    add-int/lit8 v2, v2, 0x5

    invoke-static {p1}, Lorg/godotengine/godot/input/GodotInputHandler;->getEventTiltY(Landroid/view/MotionEvent;)F

    move-result v3

    aput v3, v1, v2

    .line 163
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 171
    .end local v0    # "i":I
    :cond_6f
    return-void
.end method

###### Class org.godotengine.godot.input.InputEventRunnable.AnonymousClass1 (org.godotengine.godot.input.InputEventRunnable$1)
.class Lorg/godotengine/godot/input/InputEventRunnable$1;
.super Ljava/lang/Object;
.source "InputEventRunnable.java"

# interfaces
.implements Landroidx/core/util/Pools$Pool;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/input/InputEventRunnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/core/util/Pools$Pool<",
        "Lorg/godotengine/godot/input/InputEventRunnable;",
        ">;"
    }
.end annotation


# static fields
.field private static final MAX_POOL_SIZE:I = 0x4b0


# instance fields
.field private final createdCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lorg/godotengine/godot/input/InputEventRunnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x4b0

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable$1;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 62
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable$1;->createdCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public bridge synthetic acquire()Ljava/lang/Object;
    .registers 2

    .line 58
    invoke-virtual {p0}, Lorg/godotengine/godot/input/InputEventRunnable$1;->acquire()Lorg/godotengine/godot/input/InputEventRunnable;

    move-result-object v0

    return-object v0
.end method

.method public acquire()Lorg/godotengine/godot/input/InputEventRunnable;
    .registers 6

    .line 67
    iget-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable$1;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/input/InputEventRunnable;

    .line 68
    .local v0, "instance":Lorg/godotengine/godot/input/InputEventRunnable;
    if-nez v0, :cond_1d

    .line 69
    iget-object v1, p0, Lorg/godotengine/godot/input/InputEventRunnable$1;->createdCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    .line 70
    .local v1, "creationCount":I
    const/16 v2, 0x4b0

    if-gt v1, v2, :cond_1d

    .line 71
    new-instance v2, Lorg/godotengine/godot/input/InputEventRunnable;

    add-int/lit8 v3, v1, -0x1

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lorg/godotengine/godot/input/InputEventRunnable;-><init>(ILorg/godotengine/godot/input/InputEventRunnable-IA;)V

    move-object v0, v2

    .line 75
    .end local v1    # "creationCount":I
    :cond_1d
    return-object v0
.end method

.method public bridge synthetic release(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 58
    check-cast p1, Lorg/godotengine/godot/input/InputEventRunnable;

    invoke-virtual {p0, p1}, Lorg/godotengine/godot/input/InputEventRunnable$1;->release(Lorg/godotengine/godot/input/InputEventRunnable;)Z

    move-result p1

    return p1
.end method

.method public release(Lorg/godotengine/godot/input/InputEventRunnable;)Z
    .registers 3
    .param p1, "instance"    # Lorg/godotengine/godot/input/InputEventRunnable;

    .line 80
    iget-object v0, p0, Lorg/godotengine/godot/input/InputEventRunnable$1;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

###### Class org.godotengine.godot.input.InputEventRunnable.EventType (org.godotengine.godot.input.InputEventRunnable$EventType)
.class final enum Lorg/godotengine/godot/input/InputEventRunnable$EventType;
.super Ljava/lang/Enum;
.source "InputEventRunnable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/input/InputEventRunnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "EventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/input/InputEventRunnable$EventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum JOYSTICK_AXIS:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum JOYSTICK_BUTTON:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum JOYSTICK_CONNECTION_CHANGED:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum JOYSTICK_HAT:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum KEY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum MAGNIFY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum MOUSE:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum PAN:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum SENSOR:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

.field public static final enum TOUCH:Lorg/godotengine/godot/input/InputEventRunnable$EventType;


# direct methods
.method private static synthetic $values()[Lorg/godotengine/godot/input/InputEventRunnable$EventType;
    .registers 10

    .line 106
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->MOUSE:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v1, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->TOUCH:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v2, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->MAGNIFY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v3, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->PAN:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v4, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_BUTTON:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v5, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_AXIS:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v6, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_HAT:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v7, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_CONNECTION_CHANGED:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v8, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->KEY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    sget-object v9, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->SENSOR:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    filled-new-array/range {v0 .. v9}, [Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 107
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "MOUSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->MOUSE:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 108
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "TOUCH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->TOUCH:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 109
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "MAGNIFY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->MAGNIFY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 110
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "PAN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->PAN:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 111
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "JOYSTICK_BUTTON"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_BUTTON:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 112
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "JOYSTICK_AXIS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_AXIS:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 113
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "JOYSTICK_HAT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_HAT:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 114
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "JOYSTICK_CONNECTION_CHANGED"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->JOYSTICK_CONNECTION_CHANGED:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 115
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "KEY"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->KEY:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 116
    new-instance v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    const-string v1, "SENSOR"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->SENSOR:Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    .line 106
    invoke-static {}, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->$values()[Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->$VALUES:[Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/input/InputEventRunnable$EventType;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 106
    const-class v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/input/InputEventRunnable$EventType;
    .registers 1

    .line 106
    sget-object v0, Lorg/godotengine/godot/input/InputEventRunnable$EventType;->$VALUES:[Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    invoke-virtual {v0}, [Lorg/godotengine/godot/input/InputEventRunnable$EventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/godotengine/godot/input/InputEventRunnable$EventType;

    return-object v0
.end method
