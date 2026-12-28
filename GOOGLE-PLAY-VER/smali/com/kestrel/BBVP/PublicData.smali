###### Class com.kestrel.BBVP.PublicData (com.kestrel.BBVP.PublicData)
.class public Lcom/kestrel/BBVP/PublicData;
.super Ljava/lang/Object;
.source "PublicData.java"


# static fields
.field public static BBVPseason:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static MD5CHECK:Z

.field public static autoplay:Z

.field public static bad:I

.field public static badblood:I

.field public static beat:F

.field public static belong:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static button:Ljava/lang/String;

.field public static buttoncheck:Z

.field public static checkpay:Z

.field public static combo:I

.field public static data_md5:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static debug:Z

.field public static delay:I

.field public static easy:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static easy_xml_md5:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static folder:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static gamedetail:Ljava/lang/String;

.field public static gameover:Z

.field public static good:I

.field public static goodblood:I

.field public static googleid:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static great:I

.field public static greatblood:I

.field public static hard:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static hard_xml_md5:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static host:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static hp:I

.field public static lianxian:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static lianxiannum:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static matter:I

.field public static maxcombo:I

.field public static miss:I

.field public static missblood:I

.field public static mode:Ljava/lang/String;

.field public static musicID:I

.field public static musicinformation:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static musicname:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static mv_md5:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static normal:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static normal_xml_md5:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static pay:Z

.field public static perfect:I

.field public static perfectblood:I

.field public static randommode:Z

.field public static score:I

.field public static signin:Z

.field public static soundname:Ljava/lang/String;

.field public static start:I

.field public static timecheck:Z

.field public static ttb:I

.field public static url:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static version:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 9
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->debug:Z

    .line 10
    sput-boolean v2, Lcom/kestrel/BBVP/PublicData;->pay:Z

    .line 11
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->buttoncheck:Z

    .line 12
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->timecheck:Z

    .line 13
    sput-boolean v2, Lcom/kestrel/BBVP/PublicData;->MD5CHECK:Z

    .line 16
    const/16 v0, 0x190

    sput v0, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 17
    const/4 v0, 0x3

    sput v0, Lcom/kestrel/BBVP/PublicData;->perfectblood:I

    .line 18
    const/4 v0, 0x2

    sput v0, Lcom/kestrel/BBVP/PublicData;->greatblood:I

    .line 19
    sput v2, Lcom/kestrel/BBVP/PublicData;->goodblood:I

    .line 20
    const/16 v0, 0x14

    sput v0, Lcom/kestrel/BBVP/PublicData;->badblood:I

    .line 21
    const/16 v0, 0x1e

    sput v0, Lcom/kestrel/BBVP/PublicData;->missblood:I

    .line 25
    sput-boolean v2, Lcom/kestrel/BBVP/PublicData;->checkpay:Z

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    .line 29
    const/4 v0, 0x0

    sput v0, Lcom/kestrel/BBVP/PublicData;->beat:F

    .line 30
    sput v1, Lcom/kestrel/BBVP/PublicData;->matter:I

    .line 31
    sput v1, Lcom/kestrel/BBVP/PublicData;->ttb:I

    .line 32
    sput v1, Lcom/kestrel/BBVP/PublicData;->start:I

    .line 33
    sput v1, Lcom/kestrel/BBVP/PublicData;->delay:I

    .line 34
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->randommode:Z

    .line 35
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->autoplay:Z

    .line 36
    const-string v0, ""

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->soundname:Ljava/lang/String;

    .line 37
    sput v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    .line 38
    const-string v0, "normal"

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    .line 39
    const-string v0, "glass"

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->button:Ljava/lang/String;

    .line 40
    sput v1, Lcom/kestrel/BBVP/PublicData;->version:I

    .line 41
    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 42
    sput v1, Lcom/kestrel/BBVP/PublicData;->perfect:I

    .line 43
    sput v1, Lcom/kestrel/BBVP/PublicData;->great:I

    .line 44
    sput v1, Lcom/kestrel/BBVP/PublicData;->good:I

    .line 45
    sput v1, Lcom/kestrel/BBVP/PublicData;->bad:I

    .line 46
    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 47
    sput v1, Lcom/kestrel/BBVP/PublicData;->score:I

    .line 48
    sput v1, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    .line 49
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->gameover:Z

    .line 50
    sput-boolean v1, Lcom/kestrel/BBVP/PublicData;->signin:Z

    .line 51
    const-string v0, ""

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->gamedetail:Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->musicname:Ljava/util/ArrayList;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->musicinformation:Ljava/util/ArrayList;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->easy:Ljava/util/ArrayList;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->normal:Ljava/util/ArrayList;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->hard:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->mv_md5:Ljava/util/ArrayList;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->easy_xml_md5:Ljava/util/ArrayList;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->normal_xml_md5:Ljava/util/ArrayList;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->hard_xml_md5:Ljava/util/ArrayList;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    .line 7
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static redownload()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 99
    const-string v0, ""

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->gamedetail:Ljava/lang/String;

    .line 100
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->host:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 101
    const-string v0, "normal"

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->mode:Ljava/lang/String;

    .line 102
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->googleid:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 103
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->BBVPseason:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 104
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->musicname:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 105
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->musicinformation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 106
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->url:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 110
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->folder:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 111
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->belong:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 112
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->easy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 113
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->normal:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 114
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->hard:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 115
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->mv_md5:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 116
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->easy_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 117
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->normal_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 118
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->hard_xml_md5:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 119
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->data_md5:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 120
    sput v1, Lcom/kestrel/BBVP/PublicData;->version:I

    .line 121
    sput v1, Lcom/kestrel/BBVP/PublicData;->musicID:I

    .line 122
    const/4 v0, 0x1

    sput-boolean v0, Lcom/kestrel/BBVP/PublicData;->checkpay:Z

    .line 123
    return-void
.end method

.method public static reset()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 74
    sput v1, Lcom/kestrel/BBVP/PublicData;->delay:I

    .line 75
    const/4 v0, 0x0

    sput v0, Lcom/kestrel/BBVP/PublicData;->beat:F

    .line 76
    sput v1, Lcom/kestrel/BBVP/PublicData;->matter:I

    .line 77
    sput v1, Lcom/kestrel/BBVP/PublicData;->ttb:I

    .line 78
    sput v1, Lcom/kestrel/BBVP/PublicData;->start:I

    .line 79
    const-string v0, ""

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->soundname:Ljava/lang/String;

    .line 80
    sput v1, Lcom/kestrel/BBVP/PublicData;->combo:I

    .line 81
    sput v1, Lcom/kestrel/BBVP/PublicData;->perfect:I

    .line 82
    sput v1, Lcom/kestrel/BBVP/PublicData;->great:I

    .line 83
    sput v1, Lcom/kestrel/BBVP/PublicData;->good:I

    .line 84
    sput v1, Lcom/kestrel/BBVP/PublicData;->bad:I

    .line 85
    sput v1, Lcom/kestrel/BBVP/PublicData;->miss:I

    .line 86
    sput v1, Lcom/kestrel/BBVP/PublicData;->score:I

    .line 87
    sput v1, Lcom/kestrel/BBVP/PublicData;->maxcombo:I

    .line 88
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 89
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 90
    const/16 v0, 0x190

    sput v0, Lcom/kestrel/BBVP/PublicData;->hp:I

    .line 91
    const/4 v0, 0x3

    sput v0, Lcom/kestrel/BBVP/PublicData;->perfectblood:I

    .line 92
    const/4 v0, 0x2

    sput v0, Lcom/kestrel/BBVP/PublicData;->greatblood:I

    .line 93
    const/4 v0, 0x1

    sput v0, Lcom/kestrel/BBVP/PublicData;->goodblood:I

    .line 94
    const/16 v0, 0x14

    sput v0, Lcom/kestrel/BBVP/PublicData;->badblood:I

    .line 95
    const/16 v0, 0x1e

    sput v0, Lcom/kestrel/BBVP/PublicData;->missblood:I

    .line 96
    return-void
.end method
