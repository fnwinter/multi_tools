.class public Lcom/socks/library/klog/XmlLog;
.super Ljava/lang/Object;
.source "XmlLog.java"

.method public constructor <init>()V
  .registers 1
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static formatXML(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 45
    new-instance v0, Ljavax/xml/transform/stream/StreamSource;
    new-instance v1, Ljava/io/StringReader;
    invoke-direct { v1, p0 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    invoke-direct { v0, v1 }, Ljavax/xml/transform/stream/StreamSource;-><init>(Ljava/io/Reader;)V
  .line 46
    new-instance v1, Ljavax/xml/transform/stream/StreamResult;
    new-instance v2, Ljava/io/StringWriter;
    invoke-direct { v2 }, Ljava/io/StringWriter;-><init>()V
    invoke-direct { v1, v2 }, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/Writer;)V
  .line 47
    invoke-static { }, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;
    move-result-object v2
    invoke-virtual { v2 }, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;
    move-result-object v2
  .line 48
    const-string v3, "indent"
    const-string/jumbo v4, "yes"
    invoke-virtual { v2, v3, v4 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 49
    const-string/jumbo v3, "{http://xml.apache.org/xslt}indent-amount"
    const-string v4, "2"
    invoke-virtual { v2, v3, v4 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 50
    invoke-virtual { v2, v0, v1 }, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
  .line 51
    invoke-virtual { v1 }, Ljavax/xml/transform/stream/StreamResult;->getWriter()Ljava/io/Writer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, ">"
    const-string v2, ">\n"
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception v0
  .line 53
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    return-object p0
.end method

.method public static printXml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 8
    if-eqz p1, :L0
  .line 27
    invoke-static { p1 }, Lcom/socks/library/klog/XmlLog;->formatXML(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 28
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, "\n"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    goto :L1
  :L0
  .line 30
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "Log with null object"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L1
    const/4 p2, 1
  .line 33
    invoke-static { p0, p2 }, Lcom/socks/library/KLogUtil;->printLine(Ljava/lang/String;Z)V
  .line 34
    sget-object p2, Lcom/socks/library/KLog;->LINE_SEPARATOR:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 35
    array-length p2, p1
    const/4 v0, 0
    move v1, v0
  :L2
    if-ge v1, p2, :L4
    aget-object v2, p1, v1
  .line 36
    invoke-static { v2 }, Lcom/socks/library/KLogUtil;->isEmpty(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L3
  .line 37
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "\u2551 "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { p0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
  .line 40
    invoke-static { p0, v0 }, Lcom/socks/library/KLogUtil;->printLine(Ljava/lang/String;Z)V
    return-void
.end method
