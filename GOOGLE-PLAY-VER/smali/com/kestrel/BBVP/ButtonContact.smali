###### Class com.kestrel.BBVP.ButtonContact (com.kestrel.BBVP.ButtonContact)
.class public Lcom/kestrel/BBVP/ButtonContact;
.super Ljava/lang/Object;
.source "ButtonContact.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private Delay:I

.field private id0:I

.field private id1:I

.field private id2:I

.field private id3:I

.field private matter1:I

.field private matter2:I

.field private matter3:I

.field private matter4:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method public constructor <init>(IIIIIIIII)V
    .registers 10
    .param p1, "delay"    # I
    .param p2, "matter1"    # I
    .param p3, "matter2"    # I
    .param p4, "matter3"    # I
    .param p5, "matter4"    # I
    .param p6, "id0"    # I
    .param p7, "id1"    # I
    .param p8, "id2"    # I
    .param p9, "id3"    # I

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->Delay:I

    .line 24
    iput p2, p0, Lcom/kestrel/BBVP/ButtonContact;->matter1:I

    .line 25
    iput p3, p0, Lcom/kestrel/BBVP/ButtonContact;->matter2:I

    .line 26
    iput p4, p0, Lcom/kestrel/BBVP/ButtonContact;->matter3:I

    .line 27
    iput p5, p0, Lcom/kestrel/BBVP/ButtonContact;->matter4:I

    .line 28
    iput p6, p0, Lcom/kestrel/BBVP/ButtonContact;->id0:I

    .line 29
    iput p7, p0, Lcom/kestrel/BBVP/ButtonContact;->id1:I

    .line 30
    iput p8, p0, Lcom/kestrel/BBVP/ButtonContact;->id2:I

    .line 31
    iput p9, p0, Lcom/kestrel/BBVP/ButtonContact;->id3:I

    .line 32
    return-void
.end method


# virtual methods
.method public getdelay()I
    .registers 2

    .prologue
    .line 35
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->Delay:I

    return v0
.end method

.method public getid0()I
    .registers 2

    .prologue
    .line 43
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->id0:I

    return v0
.end method

.method public getid1()I
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->id1:I

    return v0
.end method

.method public getid2()I
    .registers 2

    .prologue
    .line 69
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->id2:I

    return v0
.end method

.method public getid3()I
    .registers 2

    .prologue
    .line 82
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->id3:I

    return v0
.end method

.method public getmatter1()I
    .registers 2

    .prologue
    .line 50
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->matter1:I

    return v0
.end method

.method public getmatter2()I
    .registers 2

    .prologue
    .line 63
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->matter2:I

    return v0
.end method

.method public getmatter3()I
    .registers 2

    .prologue
    .line 76
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->matter3:I

    return v0
.end method

.method public getmatter4()I
    .registers 2

    .prologue
    .line 89
    iget v0, p0, Lcom/kestrel/BBVP/ButtonContact;->matter4:I

    return v0
.end method

.method public setdelay(I)V
    .registers 2
    .param p1, "delay"    # I

    .prologue
    .line 39
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->Delay:I

    .line 40
    return-void
.end method

.method public setid0(I)V
    .registers 2
    .param p1, "id0"    # I

    .prologue
    .line 46
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->id0:I

    .line 47
    return-void
.end method

.method public setid1(I)V
    .registers 2
    .param p1, "id1"    # I

    .prologue
    .line 59
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->id1:I

    .line 60
    return-void
.end method

.method public setid2(I)V
    .registers 2
    .param p1, "id2"    # I

    .prologue
    .line 72
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->id2:I

    .line 73
    return-void
.end method

.method public setid3(I)V
    .registers 2
    .param p1, "id3"    # I

    .prologue
    .line 85
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->id3:I

    .line 86
    return-void
.end method

.method public setmatter1(I)V
    .registers 2
    .param p1, "matter1"    # I

    .prologue
    .line 53
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->matter1:I

    .line 54
    return-void
.end method

.method public setmatter2(I)V
    .registers 2
    .param p1, "matter2"    # I

    .prologue
    .line 66
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->matter2:I

    .line 67
    return-void
.end method

.method public setmatter3(I)V
    .registers 2
    .param p1, "matter3"    # I

    .prologue
    .line 79
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->matter3:I

    .line 80
    return-void
.end method

.method public setmatter4(I)V
    .registers 2
    .param p1, "matter4"    # I

    .prologue
    .line 92
    iput p1, p0, Lcom/kestrel/BBVP/ButtonContact;->matter4:I

    .line 93
    return-void
.end method
