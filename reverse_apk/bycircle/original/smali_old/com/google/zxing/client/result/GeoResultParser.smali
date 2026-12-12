.class public final Lcom/google/zxing/client/result/GeoResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "GeoResultParser.java"

.field private final static GEO_URL_PATTERN:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 2
  .line 34
    const-string v0, "geo:([\\-0-9.]+),([\\-0-9.]+)(?:,([\\-0-9.]+))?(?:\\?(.*))?"
    const/4 v1, 2
  .line 35
    invoke-static { v0, v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/GeoResultParser;->GEO_URL_PATTERN:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/GeoParsedResult;
  .catch Ljava/lang/NumberFormatException; { :L1 .. :L5 } :L8
  .registers 14
  .line 39
    invoke-static { p1 }, Lcom/google/zxing/client/result/GeoResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 40
    sget-object v0, Lcom/google/zxing/client/result/GeoResultParser;->GEO_URL_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
  .line 41
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
    const/4 v0, 4
  .line 45
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v9
    const/4 v0, 1
  :L1
  .line 51
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v3
    const-wide v5, 4636033603912859648L
    cmpl-double v0, v3, v5
    if-gtz v0, :L8
    const-wide v5, -4587338432941916160L
    cmpg-double v0, v3, v5
    if-gez v0, :L2
    goto :L8
  :L2
    const/4 v0, 2
  .line 55
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v5
    const-wide v7, 4640537203540230144L
    cmpl-double v0, v5, v7
    if-gtz v0, :L8
    const-wide v7, -4582834833314545664L
    cmpg-double v0, v5, v7
    if-gez v0, :L3
    goto :L8
  :L3
    const/4 v0, 3
  .line 59
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v2
    const-wide/16 v7, 0
    if-nez v2, :L4
    goto :L7
  :L4
  .line 62
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v10
  :L5
    cmpg-double p1, v10, v7
    if-gez p1, :L6
    return-object v1
  :L6
    move-wide v7, v10
  :L7
  .line 70
    new-instance p1, Lcom/google/zxing/client/result/GeoParsedResult;
    move-object v2, p1
    invoke-direct/range { v2 .. v9 }, Lcom/google/zxing/client/result/GeoParsedResult;-><init>(DDDLjava/lang/String;)V
    return-object p1
  :L8
    return-object v1
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 32
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/GeoResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/GeoParsedResult;
    move-result-object p1
    return-object p1
.end method
