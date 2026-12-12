.class public final Lcom/google/zxing/common/StringUtils;
.super Ljava/lang/Object;
.source "StringUtils.java"

.field private final static ASSUME_SHIFT_JIS:Z = false

.field private final static EUC_JP:Ljava/nio/charset/Charset;

.field public final static GB2312:Ljava/lang/String; = "GB2312"

.field public final static GB2312_CHARSET:Ljava/nio/charset/Charset;

.field private final static PLATFORM_DEFAULT_ENCODING:Ljava/nio/charset/Charset;

.field public final static SHIFT_JIS:Ljava/lang/String; = "SJIS"

.field public final static SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;

.method static constructor <clinit>()V
  .catch Ljava/nio/charset/UnsupportedCharsetException; { :L0 .. :L1 } :L2
  .catch Ljava/nio/charset/UnsupportedCharsetException; { :L4 .. :L5 } :L6
  .catch Ljava/nio/charset/UnsupportedCharsetException; { :L8 .. :L9 } :L9
  .registers 3
  .line 34
    invoke-static { }, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/common/StringUtils;->PLATFORM_DEFAULT_ENCODING:Ljava/nio/charset/Charset;
    const/4 v0, 0
  :L0
  .line 39
    const-string v1, "SJIS"
    invoke-static { v1 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v1
  :L1
    goto :L3
  :L2
    move-object v1, v0
  :L3
  .line 44
    sput-object v1, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
  :L4
  .line 50
    const-string v1, "GB2312"
    invoke-static { v1 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v1
  :L5
    goto :L7
  :L6
    move-object v1, v0
  :L7
  .line 55
    sput-object v1, Lcom/google/zxing/common/StringUtils;->GB2312_CHARSET:Ljava/nio/charset/Charset;
  :L8
  .line 61
    const-string v1, "EUC_JP"
    invoke-static { v1 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
  :L9
  .line 66
    sput-object v0, Lcom/google/zxing/common/StringUtils;->EUC_JP:Ljava/nio/charset/Charset;
  .line 68
    sget-object v1, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    if-eqz v1, :L10
    sget-object v2, Lcom/google/zxing/common/StringUtils;->PLATFORM_DEFAULT_ENCODING:Ljava/nio/charset/Charset;
  .line 69
    invoke-virtual { v1, v2 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L11
  :L10
    if-eqz v0, :L12
    sget-object v1, Lcom/google/zxing/common/StringUtils;->PLATFORM_DEFAULT_ENCODING:Ljava/nio/charset/Charset;
  .line 70
    invoke-virtual { v0, v1 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L12
  :L11
    const/4 v0, 1
    goto :L13
  :L12
    const/4 v0, 0
  :L13
    sput-boolean v0, Lcom/google/zxing/common/StringUtils;->ASSUME_SHIFT_JIS:Z
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 76
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static guessCharset([BLjava/util/Map;)Ljava/nio/charset/Charset;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Ljava/nio/charset/Charset;"
    }
  .end annotation
  .registers 23
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    if-eqz v1, :L0
  .line 109
    sget-object v2, Lcom/google/zxing/DecodeHintType;->CHARACTER_SET:Lcom/google/zxing/DecodeHintType;
    invoke-interface { v1, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  .line 110
    sget-object v0, Lcom/google/zxing/DecodeHintType;->CHARACTER_SET:Lcom/google/zxing/DecodeHintType;
    invoke-interface { v1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    return-object v0
  :L0
  .line 114
    array-length v1, v0
    const/4 v2, 2
    const/4 v3, 1
    const/4 v4, 0
    if-le v1, v2, :L3
    aget-byte v1, v0, v4
    const/4 v5, -2
    const/4 v6, -1
    if-ne v1, v5, :L1
    aget-byte v7, v0, v3
    if-eq v7, v6, :L2
  :L1
    if-ne v1, v6, :L3
    aget-byte v1, v0, v3
    if-ne v1, v5, :L3
  :L2
  .line 117
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_16:Ljava/nio/charset/Charset;
    return-object v0
  :L3
  .line 122
    array-length v1, v0
  .line 124
    sget-object v5, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    if-eqz v5, :L4
    move v5, v3
    goto :L5
  :L4
    move v5, v4
  :L5
  .line 138
    array-length v6, v0
    const/4 v7, 3
    if-le v6, v7, :L6
    aget-byte v6, v0, v4
    const/16 v8, -17
    if-ne v6, v8, :L6
    aget-byte v6, v0, v3
    const/16 v8, -69
    if-ne v6, v8, :L6
    aget-byte v6, v0, v2
    const/16 v8, -65
    if-ne v6, v8, :L6
    move v6, v3
    goto :L7
  :L6
    move v6, v4
  :L7
    move v2, v4
    move v9, v2
    move v10, v9
    move v11, v10
    move v12, v11
    move v13, v12
    move v14, v13
    move v15, v14
    move/from16 v16, v15
    move/from16 v17, v16
    move/from16 v18, v17
    move v8, v5
    move v5, v3
  :L8
    if-ge v9, v1, :L35
    if-nez v3, :L9
    if-nez v8, :L9
    if-eqz v5, :L35
  :L9
  .line 147
    aget-byte v7, v0, v9
    and-int/lit16 v0, v7, 255
    if-eqz v5, :L12
    if-lez v10, :L13
    and-int/lit16 v7, v7, 128
    if-nez v7, :L11
    move/from16 v19, v3
  :L10
    const/4 v5, 0
    goto :L18
  :L11
    add-int/lit8 v10, v10, -1
  :L12
    move/from16 v19, v3
    goto :L18
  :L13
    move/from16 v19, v3
    and-int/lit16 v3, v7, 128
    if-eqz v3, :L18
    and-int/lit8 v3, v7, 64
    if-nez v3, :L14
    goto :L10
  :L14
    add-int/lit8 v3, v10, 1
    and-int/lit8 v20, v7, 32
    if-nez v20, :L16
    add-int/lit8 v12, v12, 1
  :L15
    move v10, v3
    goto :L18
  :L16
    add-int/lit8 v3, v10, 2
    and-int/lit8 v20, v7, 16
    if-nez v20, :L17
    add-int/lit8 v13, v13, 1
    goto :L15
  :L17
    add-int/lit8 v10, v10, 3
    and-int/lit8 v3, v7, 8
    if-nez v3, :L10
    add-int/lit8 v14, v14, 1
  :L18
    const/16 v3, 160
    const/16 v7, 127
    if-eqz v19, :L21
    if-le v0, v7, :L19
    if-ge v0, v3, :L19
    const/4 v3, 0
    goto :L22
  :L19
    const/16 v3, 159
    if-le v0, v3, :L21
    const/16 v3, 192
    if-lt v0, v3, :L20
    const/16 v3, 215
    if-eq v0, v3, :L20
    const/16 v3, 247
    if-ne v0, v3, :L21
  :L20
    add-int/lit8 v16, v16, 1
  :L21
    move/from16 v3, v19
  :L22
    if-eqz v8, :L33
    if-lez v11, :L24
    move/from16 v19, v3
    const/16 v3, 64
    if-lt v0, v3, :L32
    if-eq v0, v7, :L32
    const/16 v3, 252
    if-le v0, v3, :L23
    goto :L32
  :L23
    add-int/lit8 v11, v11, -1
    goto :L34
  :L24
    move/from16 v19, v3
    const/16 v3, 128
    if-eq v0, v3, :L32
    const/16 v3, 160
    if-eq v0, v3, :L32
    const/16 v7, 239
    if-le v0, v7, :L25
    goto :L32
  :L25
    if-le v0, v3, :L28
    const/16 v3, 224
    if-ge v0, v3, :L28
    add-int/lit8 v2, v2, 1
    add-int/lit8 v0, v18, 1
    if-le v0, v15, :L26
    move v15, v0
    move/from16 v18, v15
    goto :L27
  :L26
    move/from16 v18, v0
  :L27
    const/16 v17, 0
    goto :L34
  :L28
    const/16 v3, 127
    if-le v0, v3, :L30
    add-int/lit8 v11, v11, 1
    add-int/lit8 v0, v17, 1
    if-le v0, v4, :L29
    move v4, v0
    move/from16 v17, v4
    goto :L31
  :L29
    move/from16 v17, v0
    goto :L31
  :L30
    const/16 v17, 0
  :L31
    const/16 v18, 0
    goto :L34
  :L32
    const/4 v8, 0
    goto :L34
  :L33
    move/from16 v19, v3
  :L34
    add-int/lit8 v9, v9, 1
    move-object/from16 v0, p0
    move/from16 v3, v19
    const/4 v7, 3
    goto/16 :L8
  :L35
    move/from16 v19, v3
    if-eqz v5, :L36
    if-lez v10, :L36
    const/4 v5, 0
  :L36
    if-eqz v8, :L37
    if-lez v11, :L37
    const/4 v8, 0
  :L37
    if-eqz v5, :L39
    if-nez v6, :L38
    add-int/2addr v12, v13
    add-int/2addr v12, v14
    if-lez v12, :L39
  :L38
  .line 232
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    return-object v0
  :L39
    if-eqz v8, :L41
  .line 235
    sget-boolean v0, Lcom/google/zxing/common/StringUtils;->ASSUME_SHIFT_JIS:Z
    if-nez v0, :L40
    const/4 v0, 3
    if-ge v15, v0, :L40
    if-lt v4, v0, :L41
  :L40
  .line 236
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    return-object v0
  :L41
    if-eqz v19, :L45
    if-eqz v8, :L45
    const/4 v0, 2
    if-ne v15, v0, :L42
    if-eq v2, v0, :L43
  :L42
    mul-int/lit8 v0, v16, 10
    if-lt v0, v1, :L44
  :L43
  .line 244
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    return-object v0
  :L44
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    return-object v0
  :L45
    if-eqz v19, :L46
  .line 250
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    return-object v0
  :L46
    if-eqz v8, :L47
  .line 253
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    return-object v0
  :L47
    if-eqz v5, :L48
  .line 256
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    return-object v0
  :L48
  .line 259
    sget-object v0, Lcom/google/zxing/common/StringUtils;->PLATFORM_DEFAULT_ENCODING:Ljava/nio/charset/Charset;
    return-object v0
.end method

.method public static guessEncoding([BLjava/util/Map;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 2
  .line 86
    invoke-static { p0, p1 }, Lcom/google/zxing/common/StringUtils;->guessCharset([BLjava/util/Map;)Ljava/nio/charset/Charset;
    move-result-object p0
  .line 87
    sget-object p1, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    invoke-virtual { p0, p1 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
  .line 88
    const-string p0, "SJIS"
    return-object p0
  :L0
  .line 90
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { p0, p1 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L1
  .line 91
    const-string p0, "UTF8"
    return-object p0
  :L1
  .line 93
    sget-object p1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-virtual { p0, p1 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
  .line 94
    const-string p0, "ISO8859_1"
    return-object p0
  :L2
  .line 96
    invoke-virtual { p0 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
