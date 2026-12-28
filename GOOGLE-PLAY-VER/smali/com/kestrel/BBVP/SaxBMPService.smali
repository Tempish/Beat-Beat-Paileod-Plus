###### Class com.kestrel.BBVP.SaxBMPService (com.kestrel.BBVP.SaxBMPService)
.class public Lcom/kestrel/BBVP/SaxBMPService;
.super Ljava/lang/Object;
.source "SaxBMPService.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static readXML(Ljava/io/InputStream;)Ljava/util/List;
    .registers 5
    .param p0, "inStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/ButtonContact;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 12
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v2

    .line 13
    .local v2, "spf":Ljavax/xml/parsers/SAXParserFactory;
    invoke-virtual {v2}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1

    .line 17
    .local v1, "saxParser":Ljavax/xml/parsers/SAXParser;
    new-instance v0, Lcom/kestrel/BBVP/XMLContentHandler;

    invoke-direct {v0}, Lcom/kestrel/BBVP/XMLContentHandler;-><init>()V

    .line 18
    .local v0, "handler":Lcom/kestrel/BBVP/XMLContentHandler;
    invoke-virtual {v1, p0, v0}, Ljavax/xml/parsers/SAXParser;->parse(Ljava/io/InputStream;Lorg/xml/sax/helpers/DefaultHandler;)V

    .line 19
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 20
    invoke-virtual {v0}, Lcom/kestrel/BBVP/XMLContentHandler;->getPersons()Ljava/util/List;

    move-result-object v3

    return-object v3
.end method
