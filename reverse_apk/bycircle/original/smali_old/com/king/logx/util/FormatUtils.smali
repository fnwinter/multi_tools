.class public final Lcom/king/logx/util/FormatUtils;
.super Ljava/lang/Object;
.source "FormatUtils.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000c\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\u0012\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0004H\u0007J\u001a\u0010\u0015\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0004H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R#\u0010\u000b\u001a\n \r*\u0004\u0018\u00010\u000c0\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0010\u0010\u0011\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0017"
  }
  d2 = {
    "Lcom/king/logx/util/FormatUtils;",
    "",
    "()V",
    "DEFAULT_INDENT_SPACES",
    "",
    "JSON_ARRAY_PREFIX",
    "",
    "JSON_OBJECT_PREFIX",
    "XSLT_INDENT_AMOUNT",
    "",
    "YES",
    "transformerFactory",
    "Ljavax/xml/transform/TransformerFactory;",
    "kotlin.jvm.PlatformType",
    "getTransformerFactory",
    "()Ljavax/xml/transform/TransformerFactory;",
    "transformerFactory$delegate",
    "Lkotlin/Lazy;",
    "formatJson",
    "json",
    "indentSpaces",
    "formatXml",
    "xml",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field private final static DEFAULT_INDENT_SPACES:I = 4

.field public final static INSTANCE:Lcom/king/logx/util/FormatUtils;

.field private final static JSON_ARRAY_PREFIX:C = '['

.field private final static JSON_OBJECT_PREFIX:C = '{'

.field private final static XSLT_INDENT_AMOUNT:Ljava/lang/String; = "{http://xml.apache.org/xslt}indent-amount"

.field private final static YES:Ljava/lang/String; = "yes"

.field private final static transformerFactory$delegate:Lkotlin/Lazy;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/king/logx/util/FormatUtils;
    invoke-direct { v0 }, Lcom/king/logx/util/FormatUtils;-><init>()V
    sput-object v0, Lcom/king/logx/util/FormatUtils;->INSTANCE:Lcom/king/logx/util/FormatUtils;
  .line 32
    sget-object v0, Lcom/king/logx/util/FormatUtils$transformerFactory$2;->INSTANCE:Lcom/king/logx/util/FormatUtils$transformerFactory$2;
    check-cast v0, Lkotlin/jvm/functions/Function0;
    invoke-static { v0 }, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;
    move-result-object v0
    sput-object v0, Lcom/king/logx/util/FormatUtils;->transformerFactory$delegate:Lkotlin/Lazy;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static formatJson(Ljava/lang/String;)Ljava/lang/String;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    const-string v0, "json"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 2
    const/4 v1, 0
    const/4 v2, 0
    invoke-static { p0, v2, v0, v1 }, Lcom/king/logx/util/FormatUtils;->formatJson$default(Ljava/lang/String;IILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public final static formatJson(Ljava/lang/String;I)Ljava/lang/String;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .catch Lorg/json/JSONException; { :L0 .. :L4 } :L4
  .registers 5
    const-string v0, "json"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 47
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    return-object p0
  :L0
  .line 50
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 51
    move-object v1, v0
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v1 }, Lkotlin/text/StringsKt;->first(Ljava/lang/CharSequence;)C
    move-result v1
    const/16 v2, 123
    if-ne v1, v2, :L1
  .line 52
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object p1
    goto :L2
  :L1
    const/16 v2, 91
    if-ne v1, v2, :L3
  .line 53
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1, v0 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;
    move-result-object p1
  :L2
  .line 49
    const-string/jumbo v0, "{\n            json.trim(\u2026}\n            }\n        }"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    move-object p0, p1
    goto :L5
  :L3
  .line 54
    new-instance p1, Lorg/json/JSONException;
    const-string v0, "Invalid JSON."
    invoke-direct { p1, v0 }, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    move-exception p1
  .line 58
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    check-cast p1, Ljava/lang/Throwable;
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/Object;
    const-string v2, "JSON formatting failed."
    invoke-virtual { v0, p1, v2, v1 }, Lcom/king/logx/LogX$Companion;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  :L5
    return-object p0
.end method

.method public static synthetic formatJson$default(Ljava/lang/String;IILjava/lang/Object;)Ljava/lang/String;
  .registers 4
    and-int/lit8 p2, p2, 2
    if-eqz p2, :L0
    const/4 p1, 4
  :L0
  .line 46
    invoke-static { p0, p1 }, Lcom/king/logx/util/FormatUtils;->formatJson(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public final static formatXml(Ljava/lang/String;)Ljava/lang/String;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    const-string/jumbo v0, "xml"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 2
    const/4 v1, 0
    const/4 v2, 0
    invoke-static { p0, v2, v0, v1 }, Lcom/king/logx/util/FormatUtils;->formatXml$default(Ljava/lang/String;IILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public final static formatXml(Ljava/lang/String;I)Ljava/lang/String;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .catch Ljavax/xml/transform/TransformerException; { :L0 .. :L1 } :L9
  .catchall { :L1 .. :L2 } :L5
  .catch Ljavax/xml/transform/TransformerException; { :L3 .. :L4 } :L9
  .catchall { :L6 .. :L7 } :L7
  .catch Ljavax/xml/transform/TransformerException; { :L8 .. :L9 } :L9
  .registers 7
    const-string/jumbo v0, "yes"
    const-string/jumbo v1, "xml"
    invoke-static { p0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 74
    move-object v1, p0
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v1 }, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    return-object p0
  :L0
  .line 77
    new-instance v1, Ljava/io/StringWriter;
    invoke-direct { v1 }, Ljava/io/StringWriter;-><init>()V
    check-cast v1, Ljava/io/Closeable;
  :L1
    move-object v2, v1
    check-cast v2, Ljava/io/StringWriter;
  .line 78
    sget-object v3, Lcom/king/logx/util/FormatUtils;->INSTANCE:Lcom/king/logx/util/FormatUtils;
    invoke-direct { v3 }, Lcom/king/logx/util/FormatUtils;->getTransformerFactory()Ljavax/xml/transform/TransformerFactory;
    move-result-object v3
    invoke-virtual { v3 }, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;
    move-result-object v3
  .line 79
    const-string v4, "omit-xml-declaration"
    invoke-virtual { v3, v4, v0 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 80
    const-string v4, "indent"
    invoke-virtual { v3, v4, v0 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 81
    const-string/jumbo v0, "{http://xml.apache.org/xslt}indent-amount"
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v3, v0, p1 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 82
    new-instance p1, Ljavax/xml/transform/stream/StreamSource;
    new-instance v0, Ljava/io/StringReader;
    invoke-direct { v0, p0 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    check-cast v0, Ljava/io/Reader;
    invoke-direct { p1, v0 }, Ljavax/xml/transform/stream/StreamSource;-><init>(Ljava/io/Reader;)V
    check-cast p1, Ljavax/xml/transform/Source;
    new-instance v0, Ljavax/xml/transform/stream/StreamResult;
    move-object v4, v2
    check-cast v4, Ljava/io/Writer;
    invoke-direct { v0, v4 }, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/Writer;)V
    check-cast v0, Ljavax/xml/transform/Result;
    invoke-virtual { v3, p1, v0 }, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
  .line 83
    invoke-virtual { v2 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "writer.toString()"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
  :L2
    const/4 v0, 0
  :L3
  .line 77
    invoke-static { v1, v0 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
  :L4
    move-object p0, p1
    goto :L10
  :L5
    move-exception p1
  :L6
    throw p1
  :L7
    move-exception v0
  :L8
    invoke-static { v1, p1 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    throw v0
  :L9
    move-exception p1
  .line 86
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    check-cast p1, Ljava/lang/Throwable;
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/Object;
    const-string v2, "XML transformation failed."
    invoke-virtual { v0, p1, v2, v1 }, Lcom/king/logx/LogX$Companion;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  :L10
    return-object p0
.end method

.method public static synthetic formatXml$default(Ljava/lang/String;IILjava/lang/Object;)Ljava/lang/String;
  .registers 4
    and-int/lit8 p2, p2, 2
    if-eqz p2, :L0
    const/4 p1, 4
  :L0
  .line 73
    invoke-static { p0, p1 }, Lcom/king/logx/util/FormatUtils;->formatXml(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private final getTransformerFactory()Ljavax/xml/transform/TransformerFactory;
  .registers 2
  .line 32
    sget-object v0, Lcom/king/logx/util/FormatUtils;->transformerFactory$delegate:Lkotlin/Lazy;
    invoke-interface { v0 }, Lkotlin/Lazy;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljavax/xml/transform/TransformerFactory;
    return-object v0
.end method
