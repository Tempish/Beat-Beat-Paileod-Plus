###### Class org.anddev.andengine.util.SystemUtils (org.anddev.andengine.util.SystemUtils)
.class public Lorg/anddev/andengine/util/SystemUtils;
.super Ljava/lang/Object;
.source "SystemUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
    }
.end annotation


# static fields
.field private static final BOGOMIPS_PATTERN:Ljava/lang/String; = "BogoMIPS[\\s]*:[\\s]*(\\d+\\.\\d+)[\\s]*\n"

.field private static final MEMFREE_PATTERN:Ljava/lang/String; = "MemFree[\\s]*:[\\s]*(\\d+)[\\s]*kB\n"

.field private static final MEMTOTAL_PATTERN:Ljava/lang/String; = "MemTotal[\\s]*:[\\s]*(\\d+)[\\s]*kB\n"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCPUBogoMips()F
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 85
    const-string v2, "/proc/cpuinfo"

    const-string v3, "BogoMIPS[\\s]*:[\\s]*(\\d+\\.\\d+)[\\s]*\n"

    const/16 v4, 0x3e8

    invoke-static {v2, v3, v4}, Lorg/anddev/andengine/util/SystemUtils;->matchSystemFile(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/regex/MatchResult;

    move-result-object v1

    .line 88
    .local v1, "matchResult":Ljava/util/regex/MatchResult;
    :try_start_a
    invoke-interface {v1}, Ljava/util/regex/MatchResult;->groupCount()I

    move-result v2

    if-lez v2, :cond_1a

    .line 89
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/regex/MatchResult;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    return v2

    .line 91
    :cond_1a
    new-instance v2, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v2}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>()V

    throw v2
    :try_end_20
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_20} :catch_20

    .line 93
    :catch_20
    move-exception v0

    .line 94
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v2, v0}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static getCPUFrequencyCurrent()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 139
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq"

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->readSystemFileAsInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getCPUFrequencyMax()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 155
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->readSystemFileAsInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getCPUFrequencyMaxScaling()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 171
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq"

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->readSystemFileAsInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getCPUFrequencyMin()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 147
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_min_freq"

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->readSystemFileAsInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getCPUFrequencyMinScaling()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 163
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq"

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->readSystemFileAsInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getMemoryFree()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 121
    const-string v2, "/proc/meminfo"

    const-string v3, "MemFree[\\s]*:[\\s]*(\\d+)[\\s]*kB\n"

    const/16 v4, 0x3e8

    invoke-static {v2, v3, v4}, Lorg/anddev/andengine/util/SystemUtils;->matchSystemFile(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/regex/MatchResult;

    move-result-object v1

    .line 124
    .local v1, "matchResult":Ljava/util/regex/MatchResult;
    :try_start_a
    invoke-interface {v1}, Ljava/util/regex/MatchResult;->groupCount()I

    move-result v2

    if-lez v2, :cond_1a

    .line 125
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/regex/MatchResult;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    return v2

    .line 127
    :cond_1a
    new-instance v2, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v2}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>()V

    throw v2
    :try_end_20
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_20} :catch_20

    .line 129
    :catch_20
    move-exception v0

    .line 130
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v2, v0}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static getMemoryTotal()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 103
    const-string v2, "/proc/meminfo"

    const-string v3, "MemTotal[\\s]*:[\\s]*(\\d+)[\\s]*kB\n"

    const/16 v4, 0x3e8

    invoke-static {v2, v3, v4}, Lorg/anddev/andengine/util/SystemUtils;->matchSystemFile(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/regex/MatchResult;

    move-result-object v1

    .line 106
    .local v1, "matchResult":Ljava/util/regex/MatchResult;
    :try_start_a
    invoke-interface {v1}, Ljava/util/regex/MatchResult;->groupCount()I

    move-result v2

    if-lez v2, :cond_1a

    .line 107
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/regex/MatchResult;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    return v2

    .line 109
    :cond_1a
    new-instance v2, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v2}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>()V

    throw v2
    :try_end_20
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_20} :catch_20

    .line 111
    :catch_20
    move-exception v0

    .line 112
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v2, v0}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method private static getPackageInfo(Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .registers 5
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 61
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_c} :catch_e

    move-result-object v1

    .line 64
    :goto_d
    return-object v1

    .line 62
    :catch_e
    move-exception v0

    .line 63
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/Throwable;)V

    .line 64
    const/4 v1, 0x0

    goto :goto_d
.end method

.method public static getPackageVersionCode(Landroid/content/Context;)I
    .registers 2
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 52
    invoke-static {p0}, Lorg/anddev/andengine/util/SystemUtils;->getPackageInfo(Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    return v0
.end method

.method public static getPackageVersionName(Landroid/content/Context;)Ljava/lang/String;
    .registers 2
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 56
    invoke-static {p0}, Lorg/anddev/andengine/util/SystemUtils;->getPackageInfo(Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public static hasSystemFeature(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 10
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pFeature"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 70
    :try_start_1
    const-class v2, Landroid/content/pm/PackageManager;

    const-string v4, "hasSystemFeature"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Ljava/lang/String;

    aput-object v7, v5, v6

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 71
    .local v0, "PackageManager_hasSystemFeatures":Ljava/lang/reflect/Method;
    if-nez v0, :cond_15

    move v2, v3

    .line 73
    .end local v0    # "PackageManager_hasSystemFeatures":Ljava/lang/reflect/Method;
    :goto_14
    return v2

    .line 71
    .restart local v0    # "PackageManager_hasSystemFeatures":Ljava/lang/reflect/Method;
    :cond_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_28} :catch_2a

    move-result v2

    goto :goto_14

    .line 72
    .end local v0    # "PackageManager_hasSystemFeatures":Ljava/lang/reflect/Method;
    :catch_2a
    move-exception v1

    .local v1, "t":Ljava/lang/Throwable;
    move v2, v3

    .line 73
    goto :goto_14
.end method

.method public static isAndroidVersionOrHigher(I)Z
    .registers 2
    .param p0, "pBuildVersionCode"    # I

    .prologue
    .line 81
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-lt v0, p0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static matchSystemFile(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/regex/MatchResult;
    .registers 13
    .param p0, "pSystemFile"    # Ljava/lang/String;
    .param p1, "pPattern"    # Ljava/lang/String;
    .param p2, "pHorizon"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v5, 0x0

    .line 175
    const/4 v1, 0x0

    .line 177
    .local v1, "in":Ljava/io/InputStream;
    :try_start_3
    new-instance v6, Ljava/lang/ProcessBuilder;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "/system/bin/cat"

    aput-object v9, v7, v8

    const/4 v8, 0x1

    aput-object p0, v7, v8

    invoke-direct {v6, v7}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 179
    .local v3, "process":Ljava/lang/Process;
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 180
    new-instance v4, Ljava/util/Scanner;

    invoke-direct {v4, v1}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V

    .line 182
    .local v4, "scanner":Ljava/util/Scanner;
    invoke-virtual {v4, p1, p2}, Ljava/util/Scanner;->findWithinHorizon(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_30

    .line 183
    .local v2, "matchFound":Z
    :goto_26
    if-eqz v2, :cond_32

    .line 184
    invoke-virtual {v4}, Ljava/util/Scanner;->match()Ljava/util/regex/MatchResult;
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_2b} :catch_38
    .catchall {:try_start_3 .. :try_end_2b} :catchall_3f

    move-result-object v5

    .line 191
    invoke-static {v1}, Lorg/anddev/andengine/util/StreamUtils;->close(Ljava/io/Closeable;)V

    .line 184
    return-object v5

    .end local v2    # "matchFound":Z
    :cond_30
    move v2, v5

    .line 182
    goto :goto_26

    .line 186
    .restart local v2    # "matchFound":Z
    :cond_32
    :try_start_32
    new-instance v5, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v5}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>()V

    throw v5
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_38} :catch_38
    .catchall {:try_start_32 .. :try_end_38} :catchall_3f

    .line 188
    .end local v2    # "matchFound":Z
    .end local v3    # "process":Ljava/lang/Process;
    .end local v4    # "scanner":Ljava/util/Scanner;
    :catch_38
    move-exception v0

    .line 189
    .local v0, "e":Ljava/io/IOException;
    :try_start_39
    new-instance v5, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v5, v0}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>(Ljava/lang/Throwable;)V

    throw v5
    :try_end_3f
    .catchall {:try_start_39 .. :try_end_3f} :catchall_3f

    .line 190
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_3f
    move-exception v5

    .line 191
    invoke-static {v1}, Lorg/anddev/andengine/util/StreamUtils;->close(Ljava/io/Closeable;)V

    .line 192
    throw v5
.end method

.method private static readSystemFileAsInt(Ljava/lang/String;)I
    .registers 9
    .param p0, "pSystemFile"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
        }
    .end annotation

    .prologue
    .line 196
    const/4 v2, 0x0

    .line 198
    .local v2, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v4, Ljava/lang/ProcessBuilder;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "/system/bin/cat"

    aput-object v7, v5, v6

    const/4 v6, 0x1

    aput-object p0, v5, v6

    invoke-direct {v4, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 200
    .local v3, "process":Ljava/lang/Process;
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 201
    invoke-static {v2}, Lorg/anddev/andengine/util/StreamUtils;->readFully(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 202
    .local v0, "content":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_20} :catch_25
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_20} :catch_31
    .catchall {:try_start_1 .. :try_end_20} :catchall_2c

    move-result v4

    .line 208
    invoke-static {v2}, Lorg/anddev/andengine/util/StreamUtils;->close(Ljava/io/Closeable;)V

    .line 202
    return v4

    .line 203
    .end local v0    # "content":Ljava/lang/String;
    .end local v3    # "process":Ljava/lang/Process;
    :catch_25
    move-exception v1

    .line 204
    .local v1, "e":Ljava/io/IOException;
    :try_start_26
    new-instance v4, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v4, v1}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_2c
    .catchall {:try_start_26 .. :try_end_2c} :catchall_2c

    .line 207
    .end local v1    # "e":Ljava/io/IOException;
    :catchall_2c
    move-exception v4

    .line 208
    invoke-static {v2}, Lorg/anddev/andengine/util/StreamUtils;->close(Ljava/io/Closeable;)V

    .line 209
    throw v4

    .line 205
    :catch_31
    move-exception v1

    .line 206
    .local v1, "e":Ljava/lang/NumberFormatException;
    :try_start_32
    new-instance v4, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;

    invoke-direct {v4, v1}, Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_38
    .catchall {:try_start_32 .. :try_end_38} :catchall_2c
.end method

###### Class org.anddev.andengine.util.SystemUtils.SystemUtilsException (org.anddev.andengine.util.SystemUtils$SystemUtilsException)
.class public Lorg/anddev/andengine/util/SystemUtils$SystemUtilsException;
.super Ljava/lang/Exception;
.source "SystemUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/SystemUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SystemUtilsException"
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x64b4352ba09be04cL


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 227
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 229
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 2
    .param p1, "pThrowable"    # Ljava/lang/Throwable;

    .prologue
    .line 232
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 233
    return-void
.end method
