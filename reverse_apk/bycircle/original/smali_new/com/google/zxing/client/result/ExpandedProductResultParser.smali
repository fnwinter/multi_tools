.class public final Lcom/google/zxing/client/result/ExpandedProductResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "ExpandedProductResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method private static findAIvalue(ILjava/lang/String;)Ljava/lang/String;
  .registers 6
  .line 176
    invoke-virtual { p1, p0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    const/16 v1, 40
    const/4 v2, 0
    if-eq v0, v1, :L0
    return-object v2
  :L0
    add-int/lit8 p0, p0, 1
  .line 182
    invoke-virtual { p1, p0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  .line 184
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v0, 0
  :L1
  .line 185
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-ge v0, v1, :L5
  .line 186
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    const/16 v3, 41
    if-ne v1, v3, :L2
  .line 188
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    const/16 v3, 48
    if-lt v1, v3, :L4
    const/16 v3, 57
    if-le v1, v3, :L3
    goto :L4
  :L3
  .line 193
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
    return-object v2
  :L5
  .line 195
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static findValue(ILjava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 199
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 200
    invoke-virtual { p1, p0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    const/4 p1, 0
  :L0
  .line 202
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    if-ge p1, v1, :L4
  .line 203
    invoke-virtual { p0, p1 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    const/16 v2, 40
    if-ne v1, v2, :L2
  .line 207
    invoke-static { p1, p0 }, Lcom/google/zxing/client/result/ExpandedProductResultParser;->findAIvalue(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L1
    goto :L4
  :L1
  .line 210
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L3
  :L2
  .line 212
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L3
    add-int/lit8 p1, p1, 1
    goto :L0
  :L4
  .line 215
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ExpandedProductParsedResult;
  .registers 25
  .line 45
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v0
  .line 46
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_EXPANDED:Lcom/google/zxing/BarcodeFormat;
    const/4 v2, 0
    if-eq v0, v1, :L0
    return-object v2
  :L0
  .line 50
    invoke-static/range { p1 .. p1 }, Lcom/google/zxing/client/result/ExpandedProductResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object v4
  .line 65
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    move-object v5, v2
    move-object v6, v5
    move-object v7, v6
    move-object v8, v7
    move-object v9, v8
    move-object v10, v9
    move-object v11, v10
    move-object v12, v11
    move-object v13, v12
    move-object v14, v13
    move-object v15, v14
    move-object/from16 v16, v15
    move-object/from16 v17, v16
    move-object/from16 v18, v17
    const/4 v3, 0
  :L1
  .line 69
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v2
    if-ge v3, v2, :L88
  .line 70
    invoke-static { v3, v4 }, Lcom/google/zxing/client/result/ExpandedProductResultParser;->findAIvalue(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-nez v2, :L2
    return-object v18
  :L2
  .line 76
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v19
    const/16 v20, 2
    add-int/lit8 v19, v19, 2
    add-int v3, v3, v19
  .line 77
    invoke-static { v3, v4 }, Lcom/google/zxing/client/result/ExpandedProductResultParser;->findValue(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 78
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v19
    add-int v3, v3, v19
  .line 80
    invoke-virtual { v2 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { v2 }, Ljava/lang/String;->hashCode()I
    move-result v19
    move/from16 v21, v3
    const/16 v22, -1
    sparse-switch v19, :L89
  :L3
    move/from16 v20, v22
    goto/16 :L73
  :L4
    const-string v3, "3933"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L5
    goto :L3
  :L5
    const/16 v20, 34
    goto/16 :L73
  :L6
    const-string v3, "3932"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L7
    goto :L3
  :L7
    const/16 v20, 33
    goto/16 :L73
  :L8
    const-string v3, "3931"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L9
    goto :L3
  :L9
    const/16 v20, 32
    goto/16 :L73
  :L10
    const-string v3, "3930"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L11
    goto :L3
  :L11
    const/16 v20, 31
    goto/16 :L73
  :L12
    const-string v3, "3923"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L13
    goto :L3
  :L13
    const/16 v20, 30
    goto/16 :L73
  :L14
    const-string v3, "3922"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L15
    goto :L3
  :L15
    const/16 v20, 29
    goto/16 :L73
  :L16
    const-string v3, "3921"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L17
    goto :L3
  :L17
    const/16 v20, 28
    goto/16 :L73
  :L18
    const-string v3, "3920"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L19
    goto :L3
  :L19
    const/16 v20, 27
    goto/16 :L73
  :L20
    const-string v3, "3209"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L21
    goto :L3
  :L21
    const/16 v20, 26
    goto/16 :L73
  :L22
    const-string v3, "3208"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L23
    goto/16 :L3
  :L23
    const/16 v20, 25
    goto/16 :L73
  :L24
    const-string v3, "3207"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L25
    goto/16 :L3
  :L25
    const/16 v20, 24
    goto/16 :L73
  :L26
    const-string v3, "3206"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L27
    goto/16 :L3
  :L27
    const/16 v20, 23
    goto/16 :L73
  :L28
    const-string v3, "3205"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L29
    goto/16 :L3
  :L29
    const/16 v20, 22
    goto/16 :L73
  :L30
    const-string v3, "3204"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L31
    goto/16 :L3
  :L31
    const/16 v20, 21
    goto/16 :L73
  :L32
    const-string v3, "3203"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L33
    goto/16 :L3
  :L33
    const/16 v20, 20
    goto/16 :L73
  :L34
    const-string v3, "3202"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L35
    goto/16 :L3
  :L35
    const/16 v20, 19
    goto/16 :L73
  :L36
    const-string v3, "3201"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L37
    goto/16 :L3
  :L37
    const/16 v20, 18
    goto/16 :L73
  :L38
    const-string v3, "3200"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L39
    goto/16 :L3
  :L39
    const/16 v20, 17
    goto/16 :L73
  :L40
    const-string v3, "3109"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L41
    goto/16 :L3
  :L41
    const/16 v20, 16
    goto/16 :L73
  :L42
    const-string v3, "3108"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L43
    goto/16 :L3
  :L43
    const/16 v20, 15
    goto/16 :L73
  :L44
    const-string v3, "3107"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L45
    goto/16 :L3
  :L45
    const/16 v20, 14
    goto/16 :L73
  :L46
    const-string v3, "3106"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L47
    goto/16 :L3
  :L47
    const/16 v20, 13
    goto/16 :L73
  :L48
    const-string v3, "3105"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L49
    goto/16 :L3
  :L49
    const/16 v20, 12
    goto/16 :L73
  :L50
    const-string v3, "3104"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L51
    goto/16 :L3
  :L51
    const/16 v20, 11
    goto/16 :L73
  :L52
    const-string v3, "3103"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L53
    goto/16 :L3
  :L53
    const/16 v20, 10
    goto/16 :L73
  :L54
    const-string v3, "3102"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L55
    goto/16 :L3
  :L55
    const/16 v20, 9
    goto/16 :L73
  :L56
    const-string v3, "3101"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L57
    goto/16 :L3
  :L57
    const/16 v20, 8
    goto/16 :L73
  :L58
    const-string v3, "3100"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L59
    goto/16 :L3
  :L59
    const/16 v20, 7
    goto :L73
  :L60
    const-string v3, "17"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L61
    goto/16 :L3
  :L61
    const/16 v20, 6
    goto :L73
  :L62
    const-string v3, "15"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L63
    goto/16 :L3
  :L63
    const/16 v20, 5
    goto :L73
  :L64
    const-string v3, "13"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L65
    goto/16 :L3
  :L65
    const/16 v20, 4
    goto :L73
  :L66
    const-string v3, "11"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L67
    goto/16 :L3
  :L67
    const/16 v20, 3
    goto :L73
  :L68
    const-string v3, "10"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L73
    goto/16 :L3
  :L69
    const-string v3, "01"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L70
    goto/16 :L3
  :L70
    const/16 v20, 1
    goto :L73
  :L71
    const-string v3, "00"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L72
    goto/16 :L3
  :L72
    const/16 v20, 0
  :L73
    packed-switch v20, :L90
  .line 153
    invoke-interface { v0, v2, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-object/from16 v19, v0
    const/4 v0, 0
    goto/16 :L87
  :L74
  .line 141
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v3
    const/4 v15, 4
    if-ge v3, v15, :L75
    return-object v18
  :L75
    const/4 v3, 3
  .line 147
    invoke-virtual { v1, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v15
    move-object/from16 v19, v0
    const/4 v0, 0
  .line 148
    invoke-virtual { v1, v0, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v17
  .line 149
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v16
    goto :L87
  :L76
    move-object/from16 v19, v0
    const/4 v0, 0
    const/4 v3, 3
  .line 135
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v16
    move-object v15, v1
    goto :L87
  :L77
    move-object/from16 v19, v0
    const/4 v0, 0
    const/4 v3, 3
  .line 128
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v14
  .line 129
    const-string v13, "LB"
    goto :L79
  :L78
    move-object/from16 v19, v0
    const/4 v0, 0
    const/4 v3, 3
  .line 114
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v14
  .line 115
    const-string v13, "KG"
  :L79
    move-object v12, v1
    goto :L87
  :L80
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v11, v1
    goto :L87
  :L81
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v10, v1
    goto :L87
  :L82
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v9, v1
    goto :L87
  :L83
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v8, v1
    goto :L87
  :L84
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v7, v1
    goto :L87
  :L85
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v5, v1
    goto :L87
  :L86
    move-object/from16 v19, v0
    const/4 v0, 0
    move-object v6, v1
  :L87
    move-object/from16 v0, v19
    move/from16 v3, v21
    goto/16 :L1
  :L88
    move-object/from16 v19, v0
  .line 158
    new-instance v3, Lcom/google/zxing/client/result/ExpandedProductParsedResult;
    move-object/from16 v18, v19
    invoke-direct/range { v3 .. v18 }, Lcom/google/zxing/client/result/ExpandedProductParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    return-object v3
  :L89
  .sparse-switch
    1536 -> :L71
    1537 -> :L69
    1567 -> :L68
    1568 -> :L66
    1570 -> :L64
    1572 -> :L62
    1574 -> :L60
    1567966 -> :L58
    1567967 -> :L56
    1567968 -> :L54
    1567969 -> :L52
    1567970 -> :L50
    1567971 -> :L48
    1567972 -> :L46
    1567973 -> :L44
    1567974 -> :L42
    1567975 -> :L40
    1568927 -> :L38
    1568928 -> :L36
    1568929 -> :L34
    1568930 -> :L32
    1568931 -> :L30
    1568932 -> :L28
    1568933 -> :L26
    1568934 -> :L24
    1568935 -> :L22
    1568936 -> :L20
    1575716 -> :L18
    1575717 -> :L16
    1575718 -> :L14
    1575719 -> :L12
    1575747 -> :L10
    1575748 -> :L8
    1575749 -> :L6
    1575750 -> :L4
  .end sparse-switch
  :L90
  .packed-switch 0
    :L86
    :L85
    :L84
    :L83
    :L82
    :L81
    :L80
    :L78
    :L78
    :L78
    :L78
    :L78
    :L78
    :L78
    :L78
    :L78
    :L78
    :L77
    :L77
    :L77
    :L77
    :L77
    :L77
    :L77
    :L77
    :L77
    :L77
    :L76
    :L76
    :L76
    :L76
    :L74
    :L74
    :L74
    :L74
  .end packed-switch
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 41
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/ExpandedProductResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ExpandedProductParsedResult;
    move-result-object p1
    return-object p1
.end method
