###### Class org.anddev.andengine.util.SimplePreferences (org.anddev.andengine.util.SimplePreferences)
.class public Lorg/anddev/andengine/util/SimplePreferences;
.super Ljava/lang/Object;
.source "SimplePreferences.java"

# interfaces
.implements Lorg/anddev/andengine/util/constants/Constants;


# static fields
.field private static EDITORINSTANCE:Landroid/content/SharedPreferences$Editor;

.field private static INSTANCE:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAccessCount(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4
    .param p0, "pCtx"    # Landroid/content/Context;
    .param p1, "pKey"    # Ljava/lang/String;

    .prologue
    .line 74
    invoke-static {p0}, Lorg/anddev/andengine/util/SimplePreferences;->getInstance(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getEditorInstance(Landroid/content/Context;)Landroid/content/SharedPreferences$Editor;
    .registers 2
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 41
    sget-object v0, Lorg/anddev/andengine/util/SimplePreferences;->EDITORINSTANCE:Landroid/content/SharedPreferences$Editor;

    if-nez v0, :cond_e

    .line 42
    invoke-static {p0}, Lorg/anddev/andengine/util/SimplePreferences;->getInstance(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lorg/anddev/andengine/util/SimplePreferences;->EDITORINSTANCE:Landroid/content/SharedPreferences$Editor;

    .line 44
    :cond_e
    sget-object v0, Lorg/anddev/andengine/util/SimplePreferences;->EDITORINSTANCE:Landroid/content/SharedPreferences$Editor;

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 2
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 34
    sget-object v0, Lorg/anddev/andengine/util/SimplePreferences;->INSTANCE:Landroid/content/SharedPreferences;

    if-nez v0, :cond_a

    .line 35
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lorg/anddev/andengine/util/SimplePreferences;->INSTANCE:Landroid/content/SharedPreferences;

    .line 37
    :cond_a
    sget-object v0, Lorg/anddev/andengine/util/SimplePreferences;->INSTANCE:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public static incrementAccessCount(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pKey"    # Ljava/lang/String;

    .prologue
    .line 60
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/anddev/andengine/util/SimplePreferences;->incrementAccessCount(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static incrementAccessCount(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 7
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pKey"    # Ljava/lang/String;
    .param p2, "pIncrement"    # I

    .prologue
    .line 64
    invoke-static {p0}, Lorg/anddev/andengine/util/SimplePreferences;->getInstance(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 65
    .local v2, "prefs":Landroid/content/SharedPreferences;
    const/4 v3, 0x0

    invoke-interface {v2, p1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 67
    .local v0, "accessCount":I
    add-int v1, v0, p2

    .line 68
    .local v1, "newAccessCount":I
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 70
    return v1
.end method
