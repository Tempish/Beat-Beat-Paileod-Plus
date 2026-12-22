###### Class org.godotengine.godot.io.file.FileAccessFlags (org.godotengine.godot.io.file.FileAccessFlags)
.class public final enum Lorg/godotengine/godot/io/file/FileAccessFlags;
.super Ljava/lang/Enum;
.source "FileAccessFlags.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;,
        Lorg/godotengine/godot/io/file/FileAccessFlags$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/io/file/FileAccessFlags;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0080\u0081\u0002\u0018\u0000 \u00102\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0010B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u000c\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\u000fR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000b\u00a8\u0006\u0011"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/FileAccessFlags;",
        "",
        "nativeValue",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getNativeValue",
        "()I",
        "READ",
        "WRITE",
        "READ_WRITE",
        "WRITE_READ",
        "getMode",
        "",
        "shouldTruncate",
        "",
        "Companion",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lorg/godotengine/godot/io/file/FileAccessFlags;

.field public static final Companion:Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;

.field public static final enum READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

.field public static final enum READ_WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

.field public static final enum WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

.field public static final enum WRITE_READ:Lorg/godotengine/godot/io/file/FileAccessFlags;


# instance fields
.field private final nativeValue:I


# direct methods
.method private static final synthetic $values()[Lorg/godotengine/godot/io/file/FileAccessFlags;
    .registers 4

    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    sget-object v2, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ_WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    sget-object v3, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE_READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    filled-new-array {v0, v1, v2, v3}, [Lorg/godotengine/godot/io/file/FileAccessFlags;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 41
    new-instance v0, Lorg/godotengine/godot/io/file/FileAccessFlags;

    const-string v1, "READ"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/godotengine/godot/io/file/FileAccessFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    .line 47
    new-instance v0, Lorg/godotengine/godot/io/file/FileAccessFlags;

    const-string v1, "WRITE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lorg/godotengine/godot/io/file/FileAccessFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    .line 53
    new-instance v0, Lorg/godotengine/godot/io/file/FileAccessFlags;

    const-string v1, "READ_WRITE"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lorg/godotengine/godot/io/file/FileAccessFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ_WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    .line 60
    new-instance v0, Lorg/godotengine/godot/io/file/FileAccessFlags;

    const-string v1, "WRITE_READ"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v3, v2}, Lorg/godotengine/godot/io/file/FileAccessFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE_READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-static {}, Lorg/godotengine/godot/io/file/FileAccessFlags;->$values()[Lorg/godotengine/godot/io/file/FileAccessFlags;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->$VALUES:[Lorg/godotengine/godot/io/file/FileAccessFlags;

    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->$VALUES:[Lorg/godotengine/godot/io/file/FileAccessFlags;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->Companion:Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "nativeValue"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/godotengine/godot/io/file/FileAccessFlags;->nativeValue:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/godotengine/godot/io/file/FileAccessFlags;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 87
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/io/file/FileAccessFlags;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 87
    check-cast v0, Lorg/godotengine/godot/io/file/FileAccessFlags;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/io/file/FileAccessFlags;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->$VALUES:[Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 87
    check-cast v0, [Lorg/godotengine/godot/io/file/FileAccessFlags;

    return-object v0
.end method


# virtual methods
.method public final getMode()Ljava/lang/String;
    .registers 3

    .line 63
    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1a

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 66
    :pswitch_11
    const-string v0, "rw"

    goto :goto_19

    .line 65
    :pswitch_14
    const-string v0, "w"

    goto :goto_19

    .line 64
    :pswitch_17
    const-string v0, "r"

    .line 63
    :goto_19
    return-object v0

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_11
    .end packed-switch
.end method

.method public final getNativeValue()I
    .registers 2

    .line 36
    iget v0, p0, Lorg/godotengine/godot/io/file/FileAccessFlags;->nativeValue:I

    return v0
.end method

.method public final shouldTruncate()Z
    .registers 3

    .line 71
    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_16

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 73
    :pswitch_11
    const/4 v0, 0x1

    goto :goto_14

    .line 72
    :pswitch_13
    const/4 v0, 0x0

    .line 71
    :goto_14
    return v0

    nop

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_13
        :pswitch_11
        :pswitch_13
        :pswitch_11
    .end packed-switch
.end method

###### Class org.godotengine.godot.io.file.FileAccessFlags.Companion (org.godotengine.godot.io.file.FileAccessFlags$Companion)
.class public final Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;
.super Ljava/lang/Object;
.source "FileAccessFlags.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/FileAccessFlags;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;",
        "",
        "<init>",
        "()V",
        "fromNativeModeFlags",
        "Lorg/godotengine/godot/io/file/FileAccessFlags;",
        "modeFlag",
        "",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/file/FileAccessFlags$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromNativeModeFlags(I)Lorg/godotengine/godot/io/file/FileAccessFlags;
    .registers 5
    .param p1, "modeFlag"    # I

    .line 79
    invoke-static {}, Lorg/godotengine/godot/io/file/FileAccessFlags;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/enums/EnumEntries;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/io/file/FileAccessFlags;

    .line 80
    .local v1, "flag":Lorg/godotengine/godot/io/file/FileAccessFlags;
    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->getNativeValue()I

    move-result v2

    if-ne v2, p1, :cond_8

    .line 81
    return-object v1

    .line 84
    .end local v1    # "flag":Lorg/godotengine/godot/io/file/FileAccessFlags;
    :cond_1b
    const/4 v0, 0x0

    return-object v0
.end method

###### Class org.godotengine.godot.io.file.FileAccessFlags.WhenMappings (org.godotengine.godot.io.file.FileAccessFlags$WhenMappings)
.class public final synthetic Lorg/godotengine/godot/io/file/FileAccessFlags$WhenMappings;
.super Ljava/lang/Object;
.source "FileAccessFlags.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/FileAccessFlags;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/godotengine/godot/io/file/FileAccessFlags;->values()[Lorg/godotengine/godot/io/file/FileAccessFlags;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    move-exception v1

    :goto_12
    :try_start_12
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    move-exception v1

    :goto_1d
    :try_start_1d
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ_WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception v1

    :goto_28
    :try_start_28
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE_READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v1

    :goto_33
    sput-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
