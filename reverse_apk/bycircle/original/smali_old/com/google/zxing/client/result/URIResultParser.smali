.class public final Lcom/google/zxing/client/result/URIResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "URIResultParser.java"

.field private final static ALLOWED_URI_CHARS_PATTERN:Ljava/util/regex/Pattern;

.field private final static URL_WITHOUT_PROTOCOL_PATTERN:Ljava/util/regex/Pattern;

.field private final static URL_WITH_PROTOCOL_PATTERN:Ljava/util/regex/Pattern;

.field private final static USER_IN_HOST:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 1
  .line 31
    const-string v0, "[-._~:/?#\\[\\]@!$&'()*+,;=%A-Za-z0-9]+"
  .line 32
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/URIResultParser;->ALLOWED_URI_CHARS_PATTERN:Ljava/util/regex/Pattern;
  .line 33
    const-string v0, ":/*([^/@]+)@[^/]+"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/URIResultParser;->USER_IN_HOST:Ljava/util/regex/Pattern;
  .line 35
    const-string v0, "[a-zA-Z][a-zA-Z0-9+-.]+:"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/URIResultParser;->URL_WITH_PROTOCOL_PATTERN:Ljava/util/regex/Pattern;
  .line 36
    const-string v0, "([a-zA-Z0-9\\-]+\\.){1,6}[a-zA-Z]{2,}(:\\d{1,5})?(/|\\?|$)"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/URIResultParser;->URL_WITHOUT_PROTOCOL_PATTERN:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method static isBasicallyValidURI(Ljava/lang/String;)Z
  .registers 5
  .line 69
    const-string v0, " "
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 73
    sget-object v0, Lcom/google/zxing/client/result/URIResultParser;->URL_WITH_PROTOCOL_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 74
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L1
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
    if-nez v0, :L1
    return v3
  :L1
  .line 77
    sget-object v0, Lcom/google/zxing/client/result/URIResultParser;->URL_WITHOUT_PROTOCOL_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 78
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->start()I
    move-result p0
    if-nez p0, :L2
    move v1, v3
  :L2
    return v1
.end method

.method static isPossiblyMaliciousURI(Ljava/lang/String;)Z
  .registers 2
  .line 65
    sget-object v0, Lcom/google/zxing/client/result/URIResultParser;->ALLOWED_URI_CHARS_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lcom/google/zxing/client/result/URIResultParser;->USER_IN_HOST:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/URIResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/URIParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/URIParsedResult;
  .registers 5
  .line 43
    invoke-static { p1 }, Lcom/google/zxing/client/result/URIResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 46
    const-string v0, "URL:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L3
    const-string v0, "URI:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
  .line 49
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
  .line 50
    invoke-static { p1 }, Lcom/google/zxing/client/result/URIResultParser;->isBasicallyValidURI(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
    invoke-static { p1 }, Lcom/google/zxing/client/result/URIResultParser;->isPossiblyMaliciousURI(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 53
    new-instance v0, Lcom/google/zxing/client/result/URIParsedResult;
    invoke-direct { v0, p1, v1 }, Lcom/google/zxing/client/result/URIParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L2
    return-object v1
  :L3
  .line 47
    new-instance v0, Lcom/google/zxing/client/result/URIParsedResult;
    const/4 v2, 4
    invoke-virtual { p1, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1, v1 }, Lcom/google/zxing/client/result/URIParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method
