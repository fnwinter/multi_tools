.class Lcom/orhanobut/logger/LoggerPrinter;
.super Ljava/lang/Object;
.implements Lcom/orhanobut/logger/Printer;
.source "LoggerPrinter.java"

.field private final static JSON_INDENT:I = 2

.field private final localTag:Ljava/lang/ThreadLocal;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ThreadLocal<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final logAdapters:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/orhanobut/logger/LogAdapter;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    new-instance v0, Ljava/lang/ThreadLocal;
    invoke-direct { v0 }, Ljava/lang/ThreadLocal;-><init>()V
    iput-object v0, p0, Lcom/orhanobut/logger/LoggerPrinter;->localTag:Ljava/lang/ThreadLocal;
  .line 39
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/orhanobut/logger/LoggerPrinter;->logAdapters:Ljava/util/List;
    return-void
.end method

.method private varargs createMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
  .registers 4
    if-eqz p2, :L1
  .line 171
    array-length v0, p2
    if-nez v0, :L0
    goto :L1
  :L0
    invoke-static { p1, p2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  :L1
    return-object p1
.end method

.method private getTag()Ljava/lang/String;
  .registers 3
  .line 162
    iget-object v0, p0, Lcom/orhanobut/logger/LoggerPrinter;->localTag:Ljava/lang/ThreadLocal;
    invoke-virtual { v0 }, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-eqz v0, :L0
  .line 164
    iget-object v1, p0, Lcom/orhanobut/logger/LoggerPrinter;->localTag:Ljava/lang/ThreadLocal;
    invoke-virtual { v1 }, Ljava/lang/ThreadLocal;->remove()V
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private varargs declared-synchronized log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 6
    monitor-enter p0
  :L0
  .line 153
    invoke-direct { p0 }, Lcom/orhanobut/logger/LoggerPrinter;->getTag()Ljava/lang/String;
    move-result-object v0
  .line 154
    invoke-direct { p0, p3, p4 }, Lcom/orhanobut/logger/LoggerPrinter;->createMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p3
  .line 155
    invoke-virtual { p0, p1, v0, p3, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  :L1
  .line 156
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public addAdapter(Lcom/orhanobut/logger/LogAdapter;)V
  .registers 3
  .line 146
    iget-object v0, p0, Lcom/orhanobut/logger/LoggerPrinter;->logAdapters:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public clearLogAdapters()V
  .registers 2
  .line 142
    iget-object v0, p0, Lcom/orhanobut/logger/LoggerPrinter;->logAdapters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method

.method public d(Ljava/lang/Object;)V
  .registers 5
  .line 53
    invoke-static { p1 }, Lcom/orhanobut/logger/Utils;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    const/4 v0, 0
    new-array v0, v0, [Ljava/lang/Object;
    const/4 v1, 3
    const/4 v2, 0
    invoke-direct { p0, v1, v2, p1, v0 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs d(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 3
    const/4 v1, 0
  .line 49
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs e(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 4
    const/4 v0, 0
  .line 57
    invoke-virtual { p0, v0, p1, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 6
  .line 61
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs i(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 4
    const/4 v1, 0
  .line 69
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public json(Ljava/lang/String;)V
  .catch Lorg/json/JSONException; { :L1 .. :L4 } :L5
  .registers 6
  .line 81
    const-string v0, "Invalid Json"
    invoke-static { p1 }, Lcom/orhanobut/logger/Utils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
  .line 82
    const-string p1, "Empty/Null json content"
    invoke-virtual { p0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->d(Ljava/lang/Object;)V
    return-void
  :L0
    const/4 v1, 0
  :L1
  .line 86
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
  .line 87
    const-string/jumbo v2, "{"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 2
    if-eqz v2, :L2
  .line 88
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 89
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object p1
  .line 90
    invoke-virtual { p0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->d(Ljava/lang/Object;)V
    return-void
  :L2
  .line 93
    const-string v2, "["
    invoke-virtual { p1, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L3
  .line 94
    new-instance v2, Lorg/json/JSONArray;
    invoke-direct { v2, p1 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
  .line 95
    invoke-virtual { v2, v3 }, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;
    move-result-object p1
  .line 96
    invoke-virtual { p0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->d(Ljava/lang/Object;)V
    return-void
  :L3
  .line 99
    new-array p1, v1, [Ljava/lang/Object;
    invoke-virtual { p0, v0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  :L4
    goto :L6
  :L5
  .line 101
    new-array p1, v1, [Ljava/lang/Object;
    invoke-virtual { p0, v0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  :L6
    return-void
.end method

.method public declared-synchronized log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .catchall { :L0 .. :L5 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 7
    monitor-enter p0
    if-eqz p4, :L1
    if-eqz p3, :L1
  :L0
  .line 125
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string v0, " : "
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-static { p4 }, Lcom/orhanobut/logger/Utils;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
  :L1
    if-eqz p4, :L2
    if-nez p3, :L2
  .line 128
    invoke-static { p4 }, Lcom/orhanobut/logger/Utils;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object p3
  :L2
  .line 130
    invoke-static { p3 }, Lcom/orhanobut/logger/Utils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p4
    if-eqz p4, :L3
  .line 131
    const-string p3, "Empty/NULL log message"
  :L3
  .line 134
    iget-object p4, p0, Lcom/orhanobut/logger/LoggerPrinter;->logAdapters:Ljava/util/List;
    invoke-interface { p4 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p4
  :L4
    invoke-interface { p4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { p4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/orhanobut/logger/LogAdapter;
  .line 135
    invoke-interface { v0, p1, p2 }, Lcom/orhanobut/logger/LogAdapter;->isLoggable(ILjava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
  .line 136
    invoke-interface { v0, p1, p2, p3 }, Lcom/orhanobut/logger/LogAdapter;->log(ILjava/lang/String;Ljava/lang/String;)V
  :L5
    goto :L4
  :L6
  .line 139
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method public t(Ljava/lang/String;)Lcom/orhanobut/logger/Printer;
  .registers 3
    if-eqz p1, :L0
  .line 43
    iget-object v0, p0, Lcom/orhanobut/logger/LoggerPrinter;->localTag:Ljava/lang/ThreadLocal;
    invoke-virtual { v0, p1 }, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
  :L0
    return-object p0
.end method

.method public varargs v(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 2
    const/4 v1, 0
  .line 73
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs w(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 5
    const/4 v1, 0
  .line 65
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public varargs wtf(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 7
    const/4 v1, 0
  .line 77
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/orhanobut/logger/LoggerPrinter;->log(ILjava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public xml(Ljava/lang/String;)V
  .catch Ljavax/xml/transform/TransformerException; { :L0 .. :L1 } :L2
  .registers 6
  .line 106
    invoke-static { p1 }, Lcom/orhanobut/logger/Utils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 107
    const-string p1, "Empty/Null xml content"
    invoke-virtual { p0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->d(Ljava/lang/Object;)V
    return-void
  :L0
  .line 111
    new-instance v0, Ljavax/xml/transform/stream/StreamSource;
    new-instance v1, Ljava/io/StringReader;
    invoke-direct { v1, p1 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    invoke-direct { v0, v1 }, Ljavax/xml/transform/stream/StreamSource;-><init>(Ljava/io/Reader;)V
  .line 112
    new-instance p1, Ljavax/xml/transform/stream/StreamResult;
    new-instance v1, Ljava/io/StringWriter;
    invoke-direct { v1 }, Ljava/io/StringWriter;-><init>()V
    invoke-direct { p1, v1 }, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/Writer;)V
  .line 113
    invoke-static { }, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;
    move-result-object v1
    invoke-virtual { v1 }, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;
    move-result-object v1
  .line 114
    const-string v2, "indent"
    const-string/jumbo v3, "yes"
    invoke-virtual { v1, v2, v3 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 115
    const-string/jumbo v2, "{http://xml.apache.org/xslt}indent-amount"
    const-string v3, "2"
    invoke-virtual { v1, v2, v3 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 116
    invoke-virtual { v1, v0, p1 }, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
  .line 117
    invoke-virtual { p1 }, Ljavax/xml/transform/stream/StreamResult;->getWriter()Ljava/io/Writer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, ">"
    const-string v1, ">\n"
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->d(Ljava/lang/Object;)V
  :L1
    goto :L3
  :L2
    const/4 p1, 0
  .line 119
    new-array p1, p1, [Ljava/lang/Object;
    const-string v0, "Invalid xml"
    invoke-virtual { p0, v0, p1 }, Lcom/orhanobut/logger/LoggerPrinter;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  :L3
    return-void
.end method
