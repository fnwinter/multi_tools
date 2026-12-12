.class public final Lcom/google/zxing/client/result/VINResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "VINResultParser.java"

.field private final static AZ09:Ljava/util/regex/Pattern;

.field private final static IOQ:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 1
  .line 31
    const-string v0, "[IOQ]"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VINResultParser;->IOQ:Ljava/util/regex/Pattern;
  .line 32
    const-string v0, "[A-Z0-9]{17}"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VINResultParser;->AZ09:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method private static checkChar(I)C
  .registers 2
    const/16 v0, 10
    if-ge p0, v0, :L0
    add-int/lit8 p0, p0, 48
    int-to-char p0, p0
    return p0
  :L0
    if-ne p0, v0, :L1
    const/16 p0, 88
    return p0
  :L1
  .line 112
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method private static checkChecksum(Ljava/lang/CharSequence;)Z
  .registers 6
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
  .line 65
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ge v1, v3, :L1
    add-int/lit8 v3, v1, 1
  .line 66
    invoke-static { v3 }, Lcom/google/zxing/client/result/VINResultParser;->vinPositionWeight(I)I
    move-result v4
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    invoke-static { v1 }, Lcom/google/zxing/client/result/VINResultParser;->vinCharValue(C)I
    move-result v1
    mul-int/2addr v4, v1
    add-int/2addr v2, v4
    move v1, v3
    goto :L0
  :L1
    const/16 v1, 8
  .line 68
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
  .line 69
    rem-int/lit8 v2, v2, 11
    invoke-static { v2 }, Lcom/google/zxing/client/result/VINResultParser;->checkChar(I)C
    move-result v1
    if-ne p0, v1, :L2
    const/4 v0, 1
  :L2
    return v0
.end method

.method private static countryCode(Ljava/lang/CharSequence;)Ljava/lang/String;
  .registers 11
    const/4 v0, 0
  .line 141
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
    const/4 v1, 1
  .line 142
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
    const/16 v1, 69
    const/16 v2, 51
    const/16 v3, 57
    const/16 v4, 65
    if-eq v0, v3, :L15
    const/16 v5, 84
  .line 143
    const-string v6, "DE"
    const/16 v7, 83
    if-eq v0, v7, :L13
    const/16 v8, 90
    const/16 v9, 82
    if-eq v0, v8, :L12
    const/16 v8, 87
    packed-switch v0, :L19
    packed-switch v0, :L20
    packed-switch v0, :L21
    goto/16 :L18
  :L0
    const/16 v0, 48
    if-eq p0, v0, :L1
    if-lt p0, v2, :L18
    if-gt p0, v3, :L18
  :L1
  .line 197
    const-string p0, "RU"
    return-object p0
  :L2
    return-object v6
  :L3
    const/16 v0, 70
    if-lt p0, v0, :L4
    if-gt p0, v9, :L4
  .line 187
    const-string p0, "FR"
    return-object p0
  :L4
    if-lt p0, v7, :L18
    if-gt p0, v8, :L18
  .line 190
    const-string p0, "ES"
    return-object p0
  :L5
    if-lt p0, v4, :L18
    if-gt p0, v1, :L18
  .line 174
    const-string p0, "IN"
    return-object p0
  :L6
  .line 171
    const-string p0, "CN"
    return-object p0
  :L7
    const/16 v0, 76
    if-lt p0, v0, :L18
    if-gt p0, v9, :L18
  .line 167
    const-string p0, "KO"
    return-object p0
  :L8
    if-lt p0, v4, :L18
    if-gt p0, v5, :L18
  .line 162
    const-string p0, "JP"
    return-object p0
  :L9
    if-lt p0, v4, :L18
    if-gt p0, v8, :L18
  .line 152
    const-string p0, "MX"
    return-object p0
  :L10
  .line 149
    const-string p0, "CA"
    return-object p0
  :L11
  .line 147
    const-string p0, "US"
    return-object p0
  :L12
    if-lt p0, v4, :L18
    if-gt p0, v9, :L18
  .line 202
    const-string p0, "IT"
    return-object p0
  :L13
    if-lt p0, v4, :L14
    const/16 v0, 77
    if-gt p0, v0, :L14
  .line 179
    const-string p0, "UK"
    return-object p0
  :L14
    const/16 v0, 78
    if-lt p0, v0, :L18
    if-gt p0, v5, :L18
    return-object v6
  :L15
    if-lt p0, v4, :L16
    if-le p0, v1, :L17
  :L16
    if-lt p0, v2, :L18
    if-gt p0, v3, :L18
  :L17
  .line 157
    const-string p0, "BR"
    return-object p0
  :L18
    const/4 p0, 0
    return-object p0
  :L19
  .packed-switch 49
    :L11
    :L10
    :L9
    :L11
    :L11
  .end packed-switch
  :L20
  .packed-switch 74
    :L8
    :L7
    :L6
    :L5
  .end packed-switch
  :L21
  .packed-switch 86
    :L3
    :L2
    :L0
  .end packed-switch
.end method

.method private static modelYear(C)I
  .registers 2
    const/16 v0, 69
    if-lt p0, v0, :L0
    const/16 v0, 72
    if-gt p0, v0, :L0
    add-int/lit16 p0, p0, 1915
    return p0
  :L0
    const/16 v0, 74
    if-lt p0, v0, :L1
    const/16 v0, 78
    if-gt p0, v0, :L1
    add-int/lit16 p0, p0, 1914
    return p0
  :L1
    const/16 v0, 80
    if-ne p0, v0, :L2
    const/16 p0, 1993
    return p0
  :L2
    const/16 v0, 82
    if-lt p0, v0, :L3
    const/16 v0, 84
    if-gt p0, v0, :L3
    add-int/lit16 p0, p0, 1912
    return p0
  :L3
    const/16 v0, 86
    if-lt p0, v0, :L4
    const/16 v0, 89
    if-gt p0, v0, :L4
    add-int/lit16 p0, p0, 1911
    return p0
  :L4
    const/16 v0, 49
    if-lt p0, v0, :L5
    const/16 v0, 57
    if-gt p0, v0, :L5
    add-int/lit16 p0, p0, 1952
    return p0
  :L5
    const/16 v0, 65
    if-lt p0, v0, :L6
    const/16 v0, 68
    if-gt p0, v0, :L6
    add-int/lit16 p0, p0, 1945
    return p0
  :L6
  .line 137
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method private static vinCharValue(C)I
  .registers 3
    const/16 v0, 65
    const/16 v1, 73
    if-lt p0, v0, :L0
    if-gt p0, v1, :L0
    add-int/lit8 p0, p0, -64
    return p0
  :L0
    const/16 v0, 74
    if-lt p0, v0, :L1
    const/16 v0, 82
    if-gt p0, v0, :L1
    sub-int/2addr p0, v1
    return p0
  :L1
    const/16 v0, 83
    if-lt p0, v0, :L2
    const/16 v0, 90
    if-gt p0, v0, :L2
    add-int/lit8 p0, p0, -81
    return p0
  :L2
    const/16 v0, 48
    if-lt p0, v0, :L3
    const/16 v1, 57
    if-gt p0, v1, :L3
    sub-int/2addr p0, v0
    return p0
  :L3
  .line 86
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method private static vinPositionWeight(I)I
  .registers 4
    const/4 v0, 1
    const/16 v1, 9
    if-lt p0, v0, :L0
    const/4 v0, 7
    if-gt p0, v0, :L0
    sub-int/2addr v1, p0
    return v1
  :L0
    const/16 v0, 8
    const/16 v2, 10
    if-ne p0, v0, :L1
    return v2
  :L1
    if-ne p0, v1, :L2
    const/4 p0, 0
    return p0
  :L2
    if-lt p0, v2, :L3
    const/16 v0, 17
    if-gt p0, v0, :L3
    rsub-int/lit8 p0, p0, 19
    return p0
  :L3
  .line 102
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/VINResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/VINParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/VINParsedResult;
  .catch Ljava/lang/IllegalArgumentException; { :L1 .. :L3 } :L4
  .registers 15
  .line 36
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v0
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_39:Lcom/google/zxing/BarcodeFormat;
    const/4 v2, 0
    if-eq v0, v1, :L0
    return-object v2
  :L0
  .line 39
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p1
  .line 40
    sget-object v0, Lcom/google/zxing/client/result/VINResultParser;->IOQ:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
    const-string v0, ""
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
  .line 41
    sget-object p1, Lcom/google/zxing/client/result/VINResultParser;->AZ09:Ljava/util/regex/Pattern;
    invoke-virtual { p1, v4 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p1
    if-nez p1, :L1
    return-object v2
  :L1
  .line 45
    invoke-static { v4 }, Lcom/google/zxing/client/result/VINResultParser;->checkChecksum(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L2
    return-object v2
  :L2
    const/4 p1, 0
    const/4 v0, 3
  .line 48
    invoke-virtual { v4, p1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
  .line 49
    new-instance p1, Lcom/google/zxing/client/result/VINParsedResult;
    const/16 v1, 9
  .line 51
    invoke-virtual { v4, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    const/16 v3, 17
  .line 52
    invoke-virtual { v4, v1, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v7
  .line 53
    invoke-static { v5 }, Lcom/google/zxing/client/result/VINResultParser;->countryCode(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v8
    const/16 v3, 8
  .line 54
    invoke-virtual { v4, v0, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
  .line 55
    invoke-virtual { v4, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/client/result/VINResultParser;->modelYear(C)I
    move-result v10
    const/16 v0, 10
  .line 56
    invoke-virtual { v4, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v11
    const/16 v0, 11
  .line 57
    invoke-virtual { v4, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v12
    move-object v3, p1
    invoke-direct/range { v3 .. v12 }, Lcom/google/zxing/client/result/VINParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/String;)V
  :L3
    return-object p1
  :L4
    return-object v2
.end method
