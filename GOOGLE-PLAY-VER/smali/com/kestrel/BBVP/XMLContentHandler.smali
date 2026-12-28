###### Class com.kestrel.BBVP.XMLContentHandler (com.kestrel.BBVP.XMLContentHandler)
.class public Lcom/kestrel/BBVP/XMLContentHandler;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "XMLContentHandler.java"


# instance fields
.field private buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

.field private buttoncontacts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/ButtonContact;",
            ">;"
        }
    .end annotation
.end field

.field private preTag:Ljava/lang/String;

.field private temp:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 10
    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    .line 12
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    .line 10
    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 7
    .param p1, "ch"    # [C
    .param p2, "start"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .prologue
    .line 24
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v1, :cond_28

    .line 25
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    .line 26
    .local v0, "date":Ljava/lang/String;
    const-string v1, "m1"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 27
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    .line 56
    .end local v0    # "date":Ljava/lang/String;
    :cond_28
    :goto_28
    return-void

    .line 28
    .restart local v0    # "date":Ljava/lang/String;
    :cond_29
    const-string v1, "m2"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 29
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_28

    .line 30
    :cond_49
    const-string v1, "m3"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 31
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_28

    .line 32
    :cond_69
    const-string v1, "m4"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 33
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_28

    .line 34
    :cond_89
    const-string v1, "beat"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a9

    .line 35
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_28

    .line 36
    :cond_a9
    const-string v1, "ttb"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ca

    .line 37
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 38
    :cond_ca
    const-string v1, "start"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_eb

    .line 39
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 40
    :cond_eb
    const-string v1, "delay"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10c

    .line 41
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 42
    :cond_10c
    const-string v1, "soundname"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12d

    .line 43
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 44
    :cond_12d
    const-string v1, "l0"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14e

    .line 45
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 46
    :cond_14e
    const-string v1, "l1"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16f

    .line 47
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 48
    :cond_16f
    const-string v1, "l2"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_190

    .line 49
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 50
    :cond_190
    const-string v1, "l3"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    .line 51
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28

    .line 52
    :cond_1b1
    const-string v1, "l4"

    iget-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 53
    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_28
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "localName"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 78
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_1c

    const-string v0, "beat"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 79
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    sput v0, Lcom/kestrel/BBVP/PublicData;->beat:F

    .line 80
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    .line 118
    :cond_19
    :goto_19
    iput-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    .line 119
    return-void

    .line 81
    :cond_1c
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_35

    const-string v0, "ttb"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 82
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kestrel/BBVP/PublicData;->ttb:I

    .line 83
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_19

    .line 84
    :cond_35
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_4e

    const-string v0, "start"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 85
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kestrel/BBVP/PublicData;->start:I

    .line 86
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_19

    .line 87
    :cond_4e
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_67

    const-string v0, "delay"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 88
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kestrel/BBVP/PublicData;->delay:I

    .line 89
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_19

    .line 90
    :cond_67
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_83

    const-string v0, "soundname"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 91
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    sput-object v0, Lcom/kestrel/BBVP/PublicData;->soundname:Ljava/lang/String;

    .line 93
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto :goto_19

    .line 94
    :cond_83
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_a0

    const-string v0, "m1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 95
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setmatter1(I)V

    .line 96
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_19

    .line 97
    :cond_a0
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_bd

    const-string v0, "m2"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 98
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setmatter2(I)V

    .line 99
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_19

    .line 100
    :cond_bd
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_da

    const-string v0, "m3"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da

    .line 101
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setmatter3(I)V

    .line 102
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_19

    .line 103
    :cond_da
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_f7

    const-string v0, "m4"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 104
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setmatter4(I)V

    .line 105
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_19

    .line 106
    :cond_f7
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_118

    const-string v0, "l0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_118

    .line 107
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_19

    .line 109
    :cond_118
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_139

    const-string v0, "l1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_139

    .line 110
    sget-object v0, Lcom/kestrel/BBVP/PublicData;->lianxian:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->temp:Ljava/lang/String;

    goto/16 :goto_19

    .line 112
    :cond_139
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_150

    const-string v0, "postion"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_150

    .line 113
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontacts:Ljava/util/List;

    iget-object v1, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    iput-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    goto/16 :goto_19

    .line 115
    :cond_150
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    if-eqz v0, :cond_19

    const-string v0, "information"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_164

    const-string v0, "lianxian"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 116
    :cond_164
    iput-object v2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    goto/16 :goto_19
.end method

.method public getPersons()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/ButtonContact;",
            ">;"
        }
    .end annotation

    .prologue
    .line 123
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontacts:Ljava/util/List;

    return-object v0
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .prologue
    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontacts:Ljava/util/List;

    .line 20
    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 7
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "localName"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "attributes"    # Lorg/xml/sax/Attributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .prologue
    .line 60
    const-string v0, "postion"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "information"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "lianxian"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 61
    :cond_18
    new-instance v0, Lcom/kestrel/BBVP/ButtonContact;

    invoke-direct {v0}, Lcom/kestrel/BBVP/ButtonContact;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    .line 62
    const-string v0, "postion"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    const-string v1, "id"

    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setdelay(I)V

    .line 63
    :cond_36
    const-string v0, "lianxian"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    sget-object v0, Lcom/kestrel/BBVP/PublicData;->lianxiannum:Ljava/util/ArrayList;

    const-string v1, "num"

    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    :cond_51
    :goto_51
    iput-object p2, p0, Lcom/kestrel/BBVP/XMLContentHandler;->preTag:Ljava/lang/String;

    .line 74
    return-void

    .line 64
    :cond_54
    const-string v0, "m1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 65
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    const-string v1, "id"

    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setid0(I)V

    goto :goto_51

    .line 66
    :cond_6c
    const-string v0, "m2"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 67
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    const-string v1, "id"

    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setid1(I)V

    goto :goto_51

    .line 68
    :cond_84
    const-string v0, "m3"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 69
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    const-string v1, "id"

    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setid2(I)V

    goto :goto_51

    .line 70
    :cond_9c
    const-string v0, "m4"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 71
    iget-object v0, p0, Lcom/kestrel/BBVP/XMLContentHandler;->buttoncontact:Lcom/kestrel/BBVP/ButtonContact;

    const-string v1, "id"

    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/ButtonContact;->setid3(I)V

    goto :goto_51
.end method
