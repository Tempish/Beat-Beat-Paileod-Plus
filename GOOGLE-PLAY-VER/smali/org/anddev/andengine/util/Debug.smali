###### Class org.anddev.andengine.util.Debug (org.anddev.andengine.util.Debug)
.class public Lorg/anddev/andengine/util/Debug;
.super Ljava/lang/Object;
.source "Debug.java"

# interfaces
.implements Lorg/anddev/andengine/util/constants/Constants;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/util/Debug$DebugLevel;
    }
.end annotation


# static fields
.field private static sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field private static sDebugTag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 23
    const-string v0, "AndEngine"

    sput-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    .line 24
    sget-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->VERBOSE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sput-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 14
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .registers 2
    .param p0, "pMessage"    # Ljava/lang/String;

    .prologue
    .line 72
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/Debug;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p0, "pMessage"    # Ljava/lang/String;
    .param p1, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 76
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->DEBUG:Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, v1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->access$2(Lorg/anddev/andengine/util/Debug$DebugLevel;Lorg/anddev/andengine/util/Debug$DebugLevel;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 77
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    :cond_f
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .registers 2
    .param p0, "pMessage"    # Ljava/lang/String;

    .prologue
    .line 110
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 111
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p0, "pMessage"    # Ljava/lang/String;
    .param p1, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 118
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->ERROR:Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, v1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->access$2(Lorg/anddev/andengine/util/Debug$DebugLevel;Lorg/anddev/andengine/util/Debug$DebugLevel;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 119
    if-nez p1, :cond_17

    .line 120
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    invoke-static {v0, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    :cond_16
    :goto_16
    return-void

    .line 122
    :cond_17
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_16
.end method

.method public static e(Ljava/lang/Throwable;)V
    .registers 2
    .param p0, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 114
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    invoke-static {v0, p0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 115
    return-void
.end method

.method public static getDebugLevel()Lorg/anddev/andengine/util/Debug$DebugLevel;
    .registers 1

    .prologue
    .line 43
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    return-object v0
.end method

.method public static getDebugTag()Ljava/lang/String;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    return-object v0
.end method

.method public static i(Ljava/lang/String;)V
    .registers 2
    .param p0, "pMessage"    # Ljava/lang/String;

    .prologue
    .line 82
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/Debug;->i(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p0, "pMessage"    # Ljava/lang/String;
    .param p1, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 86
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->INFO:Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, v1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->access$2(Lorg/anddev/andengine/util/Debug$DebugLevel;Lorg/anddev/andengine/util/Debug$DebugLevel;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 87
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    :cond_f
    return-void
.end method

.method public static setDebugLevel(Lorg/anddev/andengine/util/Debug$DebugLevel;)V
    .registers 3
    .param p0, "pDebugLevel"    # Lorg/anddev/andengine/util/Debug$DebugLevel;

    .prologue
    .line 47
    if-nez p0, :cond_a

    .line 48
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "pDebugLevel must not be null!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_a
    sput-object p0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 51
    return-void
.end method

.method public static setDebugTag(Ljava/lang/String;)V
    .registers 1
    .param p0, "pDebugTag"    # Ljava/lang/String;

    .prologue
    .line 39
    sput-object p0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public static v(Ljava/lang/String;)V
    .registers 2
    .param p0, "pMessage"    # Ljava/lang/String;

    .prologue
    .line 62
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/Debug;->v(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p0, "pMessage"    # Ljava/lang/String;
    .param p1, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 66
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->VERBOSE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, v1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->access$2(Lorg/anddev/andengine/util/Debug$DebugLevel;Lorg/anddev/andengine/util/Debug$DebugLevel;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 67
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    :cond_f
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .registers 2
    .param p0, "pMessage"    # Ljava/lang/String;

    .prologue
    .line 92
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/Debug;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 93
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p0, "pMessage"    # Ljava/lang/String;
    .param p1, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 100
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugLevel:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->WARNING:Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, v1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->access$2(Lorg/anddev/andengine/util/Debug$DebugLevel;Lorg/anddev/andengine/util/Debug$DebugLevel;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 101
    if-nez p1, :cond_17

    .line 102
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    invoke-static {v0, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    :cond_16
    :goto_16
    return-void

    .line 104
    :cond_17
    sget-object v0, Lorg/anddev/andengine/util/Debug;->sDebugTag:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_16
.end method

.method public static w(Ljava/lang/Throwable;)V
    .registers 2
    .param p0, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 96
    const-string v0, ""

    invoke-static {v0, p0}, Lorg/anddev/andengine/util/Debug;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 97
    return-void
.end method

###### Class org.anddev.andengine.util.Debug.DebugLevel (org.anddev.andengine.util.Debug$DebugLevel)
.class public final enum Lorg/anddev/andengine/util/Debug$DebugLevel;
.super Ljava/lang/Enum;
.source "Debug.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/Debug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DebugLevel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lorg/anddev/andengine/util/Debug$DebugLevel;",
        ">;",
        "Ljava/lang/Comparable",
        "<",
        "Lorg/anddev/andengine/util/Debug$DebugLevel;",
        ">;"
    }
.end annotation


# static fields
.field public static ALL:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field public static final enum DEBUG:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field private static final synthetic ENUM$VALUES:[Lorg/anddev/andengine/util/Debug$DebugLevel;

.field public static final enum ERROR:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field public static final enum INFO:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field public static final enum NONE:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field public static final enum VERBOSE:Lorg/anddev/andengine/util/Debug$DebugLevel;

.field public static final enum WARNING:Lorg/anddev/andengine/util/Debug$DebugLevel;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 132
    new-instance v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    const-string v1, "NONE"

    invoke-direct {v0, v1, v3}, Lorg/anddev/andengine/util/Debug$DebugLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->NONE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 133
    new-instance v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    const-string v1, "ERROR"

    invoke-direct {v0, v1, v4}, Lorg/anddev/andengine/util/Debug$DebugLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->ERROR:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 134
    new-instance v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    const-string v1, "WARNING"

    invoke-direct {v0, v1, v5}, Lorg/anddev/andengine/util/Debug$DebugLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->WARNING:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 135
    new-instance v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    const-string v1, "INFO"

    invoke-direct {v0, v1, v6}, Lorg/anddev/andengine/util/Debug$DebugLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->INFO:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 136
    new-instance v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    const-string v1, "DEBUG"

    invoke-direct {v0, v1, v7}, Lorg/anddev/andengine/util/Debug$DebugLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->DEBUG:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 137
    new-instance v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    const-string v1, "VERBOSE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lorg/anddev/andengine/util/Debug$DebugLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->VERBOSE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    const/4 v0, 0x6

    new-array v0, v0, [Lorg/anddev/andengine/util/Debug$DebugLevel;

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->NONE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    aput-object v1, v0, v3

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->ERROR:Lorg/anddev/andengine/util/Debug$DebugLevel;

    aput-object v1, v0, v4

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->WARNING:Lorg/anddev/andengine/util/Debug$DebugLevel;

    aput-object v1, v0, v5

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->INFO:Lorg/anddev/andengine/util/Debug$DebugLevel;

    aput-object v1, v0, v6

    sget-object v1, Lorg/anddev/andengine/util/Debug$DebugLevel;->DEBUG:Lorg/anddev/andengine/util/Debug$DebugLevel;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lorg/anddev/andengine/util/Debug$DebugLevel;->VERBOSE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    aput-object v2, v0, v1

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->ENUM$VALUES:[Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 139
    sget-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->VERBOSE:Lorg/anddev/andengine/util/Debug$DebugLevel;

    sput-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->ALL:Lorg/anddev/andengine/util/Debug$DebugLevel;

    .line 131
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .prologue
    .line 131
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$2(Lorg/anddev/andengine/util/Debug$DebugLevel;Lorg/anddev/andengine/util/Debug$DebugLevel;)Z
    .registers 3

    .prologue
    .line 141
    invoke-direct {p0, p1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->isSameOrLessThan(Lorg/anddev/andengine/util/Debug$DebugLevel;)Z

    move-result v0

    return v0
.end method

.method private isSameOrLessThan(Lorg/anddev/andengine/util/Debug$DebugLevel;)Z
    .registers 3
    .param p1, "pDebugLevel"    # Lorg/anddev/andengine/util/Debug$DebugLevel;

    .prologue
    .line 142
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/Debug$DebugLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/anddev/andengine/util/Debug$DebugLevel;
    .registers 2

    .prologue
    .line 1
    const-class v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/util/Debug$DebugLevel;

    return-object v0
.end method

.method public static values()[Lorg/anddev/andengine/util/Debug$DebugLevel;
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lorg/anddev/andengine/util/Debug$DebugLevel;->ENUM$VALUES:[Lorg/anddev/andengine/util/Debug$DebugLevel;

    array-length v1, v0

    new-array v2, v1, [Lorg/anddev/andengine/util/Debug$DebugLevel;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
