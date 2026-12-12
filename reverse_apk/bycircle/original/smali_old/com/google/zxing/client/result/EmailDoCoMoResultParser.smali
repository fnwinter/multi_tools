.class public final Lcom/google/zxing/client/result/EmailDoCoMoResultParser;
.super Lcom/google/zxing/client/result/AbstractDoCoMoResultParser;
.source "EmailDoCoMoResultParser.java"

.field private final static ATEXT_ALPHANUMERIC:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 1
  .line 32
    const-string v0, "[a-zA-Z0-9@.!#$%&'*+\\-/=?^_`{|}~]+"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->ATEXT_ALPHANUMERIC:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Lcom/google/zxing/client/result/AbstractDoCoMoResultParser;-><init>()V
    return-void
.end method

.method static isBasicallyValidEmailAddress(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 61
    sget-object v0, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->ATEXT_ALPHANUMERIC:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v0
    if-eqz v0, :L0
    const/16 v0, 64
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result p0
    if-ltz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/EmailAddressParsedResult;
  .registers 10
  .line 36
    invoke-static { p1 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 37
    const-string v0, "MATMSG:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 40
    const-string v0, "TO:"
    invoke-static { v0, p1 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->matchDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    if-nez v3, :L1
    return-object v1
  :L1
  .line 44
    array-length v0, v3
    const/4 v2, 0
    move v4, v2
  :L2
    if-ge v4, v0, :L4
    aget-object v5, v3, v4
  .line 45
    invoke-static { v5 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->isBasicallyValidEmailAddress(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :L3
    return-object v1
  :L3
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
  .line 49
    const-string v0, "SUB:"
    invoke-static { v0, p1, v2 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->matchSingleDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v6
  .line 50
    const-string v0, "BODY:"
    invoke-static { v0, p1, v2 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->matchSingleDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v7
  .line 51
    new-instance p1, Lcom/google/zxing/client/result/EmailAddressParsedResult;
    const/4 v4, 0
    const/4 v5, 0
    move-object v2, p1
    invoke-direct/range { v2 .. v7 }, Lcom/google/zxing/client/result/EmailAddressParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object p1
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/EmailAddressParsedResult;
    move-result-object p1
    return-object p1
.end method
