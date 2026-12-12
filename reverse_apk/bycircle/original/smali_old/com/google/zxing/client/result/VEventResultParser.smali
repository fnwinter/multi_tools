.class public final Lcom/google/zxing/client/result/VEventResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "VEventResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method private static matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
    const/4 v0, 1
    const/4 v1, 0
  .line 94
    invoke-static { p0, p1, v0, v1 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object p0
    if-eqz p0, :L1
  .line 95
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
    goto :L2
  :L1
    const/4 p0, 0
  :L2
    return-object p0
.end method

.method private static matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)[Ljava/lang/String;
  .registers 6
    const/4 v0, 1
    const/4 v1, 0
  .line 99
    invoke-static { p0, p1, v0, v1 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object p0
    if-eqz p0, :L3
  .line 100
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
    goto :L3
  :L0
  .line 103
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result p1
  .line 104
    new-array v0, p1, [Ljava/lang/String;
    move v2, v1
  :L1
    if-ge v2, p1, :L2
  .line 106
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    aput-object v3, v0, v2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v0
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method private static stripMailto(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    if-eqz p0, :L1
  .line 112
    const-string v0, "mailto:"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "MAILTO:"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
    const/4 v0, 7
  .line 113
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/CalendarParsedResult;
  .catch Ljava/lang/NumberFormatException; { :L5 .. :L6 } :L9
  .catch Ljava/lang/IllegalArgumentException; { :L7 .. :L8 } :L9
  .registers 18
  .line 33
    invoke-static/range { p1 .. p1 }, Lcom/google/zxing/client/result/VEventResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object v0
  .line 34
    const-string v1, "BEGIN:VEVENT"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    if-gez v1, :L0
    return-object v2
  :L0
  .line 39
    const-string v1, "SUMMARY"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 40
    const-string v1, "DTSTART"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    if-nez v5, :L1
    return-object v2
  :L1
  .line 44
    const-string v1, "DTEND"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
  .line 45
    const-string v1, "DURATION"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
  .line 46
    const-string v1, "LOCATION"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
  .line 47
    const-string v1, "ORGANIZER"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/google/zxing/client/result/VEventResultParser;->stripMailto(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
  .line 49
    const-string v1, "ATTENDEE"
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v10
    const/4 v1, 0
    if-eqz v10, :L3
    move v3, v1
  :L2
  .line 51
    array-length v11, v10
    if-ge v3, v11, :L3
  .line 52
    aget-object v11, v10, v3
    invoke-static { v11 }, Lcom/google/zxing/client/result/VEventResultParser;->stripMailto(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    aput-object v11, v10, v3
    add-int/lit8 v3, v3, 1
    goto :L2
  :L3
  .line 55
    const-string v3, "DESCRIPTION"
    invoke-static { v3, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
  .line 57
    const-string v3, "GEO"
    invoke-static { v3, v0 }, Lcom/google/zxing/client/result/VEventResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L4
    const-wide/high16 v0, 32760
    move-wide v12, v0
    move-wide v14, v12
    goto :L7
  :L4
    const/16 v3, 59
  .line 64
    invoke-virtual { v0, v3 }, Ljava/lang/String;->indexOf(I)I
    move-result v3
    if-gez v3, :L5
    return-object v2
  :L5
  .line 69
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v12
    add-int/lit8 v3, v3, 1
  .line 70
    invoke-virtual { v0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v0
  :L6
    move-wide v14, v0
  :L7
  .line 77
    new-instance v0, Lcom/google/zxing/client/result/CalendarParsedResult;
    move-object v3, v0
    invoke-direct/range { v3 .. v15 }, Lcom/google/zxing/client/result/CalendarParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;DD)V
  :L8
    return-object v0
  :L9
    return-object v2
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/VEventResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/CalendarParsedResult;
    move-result-object p1
    return-object p1
.end method
