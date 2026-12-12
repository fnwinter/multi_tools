.class public final Lcom/google/zxing/client/result/EmailAddressResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "EmailAddressResultParser.java"

.field private final static COMMA:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 1
  .line 32
    const-string v0, ","
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/EmailAddressResultParser;->COMMA:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/EmailAddressParsedResult;
  .catch Ljava/lang/IllegalArgumentException; { :L3 .. :L4 } :L13
  .registers 12
  .line 36
    invoke-static { p1 }, Lcom/google/zxing/client/result/EmailAddressResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 37
    const-string v0, "mailto:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L2
    const-string v0, "MAILTO:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 78
    invoke-static { p1 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->isBasicallyValidEmailAddress(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    return-object v1
  :L1
  .line 81
    new-instance v0, Lcom/google/zxing/client/result/EmailAddressParsedResult;
    invoke-direct { v0, p1 }, Lcom/google/zxing/client/result/EmailAddressParsedResult;-><init>(Ljava/lang/String;)V
    return-object v0
  :L2
    const/4 v0, 7
  .line 39
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const/16 v2, 63
  .line 40
    invoke-virtual { v0, v2 }, Ljava/lang/String;->indexOf(I)I
    move-result v2
    if-ltz v2, :L3
    const/4 v3, 0
  .line 42
    invoke-virtual { v0, v3, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  :L3
  .line 45
    invoke-static { v0 }, Lcom/google/zxing/client/result/EmailAddressResultParser;->urlDecode(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L4
  .line 50
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L5
  .line 51
    sget-object v2, Lcom/google/zxing/client/result/EmailAddressResultParser;->COMMA:Ljava/util/regex/Pattern;
    invoke-virtual { v2, v0 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L5
    move-object v0, v1
  :L6
  .line 53
    invoke-static { p1 }, Lcom/google/zxing/client/result/EmailAddressResultParser;->parseNameValuePairs(Ljava/lang/String;)Ljava/util/Map;
    move-result-object p1
    if-eqz p1, :L11
    if-nez v0, :L7
  .line 60
    const-string v2, "to"
    invoke-interface { p1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L7
  .line 62
    sget-object v0, Lcom/google/zxing/client/result/EmailAddressResultParser;->COMMA:Ljava/util/regex/Pattern;
    invoke-virtual { v0, v2 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v0
  :L7
  .line 65
    const-string v2, "cc"
    invoke-interface { p1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L8
  .line 67
    sget-object v3, Lcom/google/zxing/client/result/EmailAddressResultParser;->COMMA:Ljava/util/regex/Pattern;
    invoke-virtual { v3, v2 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v2
    goto :L9
  :L8
    move-object v2, v1
  :L9
  .line 69
    const-string v3, "bcc"
    invoke-interface { p1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-eqz v3, :L10
  .line 71
    sget-object v1, Lcom/google/zxing/client/result/EmailAddressResultParser;->COMMA:Ljava/util/regex/Pattern;
    invoke-virtual { v1, v3 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v1
  :L10
  .line 73
    const-string v3, "subject"
    invoke-interface { p1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
  .line 74
    const-string v4, "body"
    invoke-interface { p1, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    move-object v9, p1
    move-object v5, v0
    move-object v7, v1
    move-object v6, v2
    move-object v8, v3
    goto :L12
  :L11
    move-object v5, v0
    move-object v6, v1
    move-object v7, v6
    move-object v8, v7
    move-object v9, v8
  :L12
  .line 76
    new-instance p1, Lcom/google/zxing/client/result/EmailAddressParsedResult;
    move-object v4, p1
    invoke-direct/range { v4 .. v9 }, Lcom/google/zxing/client/result/EmailAddressParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object p1
  :L13
    return-object v1
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/EmailAddressResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/EmailAddressParsedResult;
    move-result-object p1
    return-object p1
.end method
