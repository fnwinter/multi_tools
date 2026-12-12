.class final Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;
.super Ljava/lang/Object;
.source "DecodedBitStreamParser.java"

.field private final static ALPHANUMERIC_CHARS:[C

.field private final static GB2312_SUBSET:I = 1

.method static constructor <clinit>()V
  .registers 1
  .line 45
    const-string v0, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:"
  .line 46
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->ALPHANUMERIC_CHARS:[C
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static decode([BLcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Lcom/google/zxing/qrcode/decoder/Version;",
      "Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/DecoderResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L19 } :L32
  .registers 26
    move-object/from16 v0, p1
  .line 56
    new-instance v7, Lcom/google/zxing/common/BitSource;
    move-object/from16 v9, p0
    invoke-direct { v7, v9 }, Lcom/google/zxing/common/BitSource;-><init>([B)V
  .line 57
    new-instance v8, Ljava/lang/StringBuilder;
    const/16 v1, 50
    invoke-direct { v8, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 58
    new-instance v10, Ljava/util/ArrayList;
    const/4 v11, 1
    invoke-direct { v10, v11 }, Ljava/util/ArrayList;-><init>(I)V
    const/4 v1, 0
    const/4 v12, 0
    const/4 v2, -1
    move v13, v1
    move v14, v13
    move v15, v14
    move/from16 v16, v2
    move/from16 v17, v16
    move-object/from16 v18, v12
  :L0
  .line 71
    invoke-virtual { v7 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    const/4 v6, 4
    if-ge v1, v6, :L2
  .line 73
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Mode;->TERMINATOR:Lcom/google/zxing/qrcode/decoder/Mode;
  :L1
    move-object v5, v1
    goto :L3
  :L2
  .line 75
    invoke-virtual { v7, v6 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v1
    invoke-static { v1 }, Lcom/google/zxing/qrcode/decoder/Mode;->forBits(I)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v1
    goto :L1
  :L3
  .line 77
    sget-object v1, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    invoke-virtual { v5 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const/4 v4, 2
    const/4 v3, 3
    packed-switch v1, :L33
  .line 119
    invoke-virtual { v5, v0 }, Lcom/google/zxing/qrcode/decoder/Mode;->getCharacterCountBits(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result v1
    goto :L13
  :L4
  .line 110
    invoke-virtual { v7, v6 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v1
  .line 111
    invoke-virtual { v5, v0 }, Lcom/google/zxing/qrcode/decoder/Mode;->getCharacterCountBits(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result v2
    invoke-virtual { v7, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
    if-ne v1, v11, :L6
  .line 113
    invoke-static { v7, v8, v2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->decodeHanziSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;I)V
    goto :L6
  :L5
  .line 101
    invoke-static { v7 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->parseECIValue(Lcom/google/zxing/common/BitSource;)I
    move-result v1
  .line 102
    invoke-static { v1 }, Lcom/google/zxing/common/CharacterSetECI;->getCharacterSetECIByValue(I)Lcom/google/zxing/common/CharacterSetECI;
    move-result-object v18
    if-eqz v18, :L7
  :L6
    move/from16 v20, v3
    move/from16 v19, v4
    move-object v11, v5
    move/from16 v21, v6
    goto/16 :L18
  :L7
  .line 104
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
  :L8
  .line 91
    invoke-virtual { v7 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    const/16 v2, 16
    if-lt v1, v2, :L9
    const/16 v1, 8
  .line 96
    invoke-virtual { v7, v1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
  .line 97
    invoke-virtual { v7, v1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v1
    move/from16 v17, v1
    move/from16 v16, v2
    goto :L6
  :L9
  .line 92
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
  :L10
    move/from16 v20, v3
    move/from16 v19, v4
    move/from16 v21, v6
    move v13, v11
    move v15, v13
    goto :L12
  :L11
    move/from16 v20, v3
    move/from16 v19, v4
    move/from16 v21, v6
    move v13, v11
    move v14, v13
  :L12
    move-object v11, v5
    goto :L18
  :L13
  .line 119
    invoke-virtual { v7, v1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
  .line 120
    sget-object v1, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    invoke-virtual { v5 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v19
    aget v1, v1, v19
    if-eq v1, v11, :L17
    if-eq v1, v4, :L16
    if-eq v1, v3, :L15
    if-ne v1, v6, :L14
  .line 131
    invoke-static { v7, v8, v2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->decodeKanjiSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;I)V
    goto :L6
  :L14
  .line 134
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
  :L15
    move-object v1, v7
    move/from16 v19, v2
    move-object v2, v8
    move/from16 v20, v3
    move/from16 v3, v19
    move/from16 v19, v4
    move-object/from16 v4, v18
    move-object v11, v5
    move-object v5, v10
    move/from16 v21, v6
    move-object/from16 v6, p3
  .line 128
    invoke-static/range { v1 .. v6 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->decodeByteSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;ILcom/google/zxing/common/CharacterSetECI;Ljava/util/Collection;Ljava/util/Map;)V
    goto :L18
  :L16
    move v1, v2
    move/from16 v20, v3
    move/from16 v19, v4
    move-object v11, v5
    move/from16 v21, v6
  .line 125
    invoke-static { v7, v8, v1, v13 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->decodeAlphanumericSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;IZ)V
    goto :L18
  :L17
    move v1, v2
    move/from16 v20, v3
    move/from16 v19, v4
    move-object v11, v5
    move/from16 v21, v6
  .line 122
    invoke-static { v7, v8, v1 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->decodeNumericSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;I)V
  :L18
  .line 138
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Mode;->TERMINATOR:Lcom/google/zxing/qrcode/decoder/Mode;
  :L19
    if-ne v11, v1, :L31
    if-eqz v18, :L22
    if-eqz v14, :L20
    move/from16 v15, v21
    goto :L26
  :L20
    if-eqz v15, :L21
    const/4 v0, 6
    goto :L24
  :L21
    move/from16 v15, v19
    goto :L26
  :L22
    if-eqz v14, :L23
    move/from16 v15, v20
    goto :L26
  :L23
    if-eqz v15, :L25
    const/4 v0, 5
  :L24
    move v15, v0
    goto :L26
  :L25
    const/4 v15, 1
  :L26
  .line 163
    new-instance v0, Lcom/google/zxing/common/DecoderResult;
  .line 164
    invoke-virtual { v8 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 165
    invoke-interface { v10 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L27
    move-object v11, v12
    goto :L28
  :L27
    move-object v11, v10
  :L28
    if-nez p2, :L29
    goto :L30
  :L29
  .line 166
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->toString()Ljava/lang/String;
    move-result-object v2
    move-object v12, v2
  :L30
    move-object v8, v0
    move-object/from16 v9, p0
    move-object v10, v1
    move/from16 v13, v16
    move/from16 v14, v17
    invoke-direct/range { v8 .. v15 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;III)V
    return-object v0
  :L31
    const/4 v11, 1
    goto/16 :L0
  :L32
  .line 160
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
  :L33
  .packed-switch 5
    :L6
    :L11
    :L10
    :L8
    :L5
    :L4
  .end packed-switch
.end method

.method private static decodeAlphanumericSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;IZ)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
  .line 288
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
  :L0
    const/4 v1, 1
    if-le p2, v1, :L2
  .line 290
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    const/16 v2, 11
    if-lt v1, v2, :L1
  .line 293
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v1
  .line 294
    div-int/lit8 v2, v1, 45
    invoke-static { v2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result v2
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 295
    rem-int/lit8 v1, v1, 45
    invoke-static { v1 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p2, p2, -2
    goto :L0
  :L1
  .line 291
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L2
    if-ne p2, v1, :L4
  .line 300
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result p2
    const/4 v2, 6
    if-lt p2, v2, :L3
  .line 303
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result p0
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L4
  :L3
  .line 301
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L4
    if-eqz p3, :L8
  :L5
  .line 308
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result p0
    if-ge v0, p0, :L8
  .line 309
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result p0
    const/16 p2, 37
    if-ne p0, p2, :L7
  .line 310
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result p0
    sub-int/2addr p0, v1
    if-ge v0, p0, :L6
    add-int/lit8 p0, v0, 1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result p3
    if-ne p3, p2, :L6
  .line 312
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
    goto :L7
  :L6
    const/16 p0, 29
  .line 315
    invoke-virtual { p1, v0, p0 }, Ljava/lang/StringBuilder;->setCharAt(IC)V
  :L7
    add-int/lit8 v0, v0, 1
    goto :L5
  :L8
    return-void
.end method

.method private static decodeByteSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;ILcom/google/zxing/common/CharacterSetECI;Ljava/util/Collection;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitSource;",
      "Ljava/lang/StringBuilder;",
      "I",
      "Lcom/google/zxing/common/CharacterSetECI;",
      "Ljava/util/Collection<",
      "[B>;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 9
    mul-int/lit8 v0, p2, 8
  .line 253
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    if-gt v0, v1, :L4
  .line 257
    new-array v0, p2, [B
    const/4 v1, 0
  :L0
    if-ge v1, p2, :L1
    const/16 v2, 8
  .line 259
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
    int-to-byte v2, v2
    aput-byte v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    if-nez p3, :L2
  .line 268
    invoke-static { v0, p5 }, Lcom/google/zxing/common/StringUtils;->guessCharset([BLjava/util/Map;)Ljava/nio/charset/Charset;
    move-result-object p0
    goto :L3
  :L2
  .line 270
    invoke-virtual { p3 }, Lcom/google/zxing/common/CharacterSetECI;->getCharset()Ljava/nio/charset/Charset;
    move-result-object p0
  :L3
  .line 272
    new-instance p2, Ljava/lang/String;
    invoke-direct { p2, v0, p0 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 273
    invoke-interface { p4, v0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    return-void
  :L4
  .line 254
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static decodeHanziSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
  .line 178
    sget-object v0, Lcom/google/zxing/common/StringUtils;->GB2312_CHARSET:Ljava/nio/charset/Charset;
    if-eqz v0, :L5
    mul-int/lit8 v0, p2, 13
  .line 183
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    if-gt v0, v1, :L4
    mul-int/lit8 v0, p2, 2
  .line 189
    new-array v0, v0, [B
    const/4 v1, 0
  :L0
    if-lez p2, :L3
    const/16 v2, 13
  .line 193
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
  .line 194
    div-int/lit8 v3, v2, 96
    shl-int/lit8 v3, v3, 8
    rem-int/lit8 v2, v2, 96
    or-int/2addr v2, v3
    const/16 v3, 2560
    if-ge v2, v3, :L1
    const v3, 41377
    goto :L2
  :L1
    const v3, 42657
  :L2
    add-int/2addr v2, v3
    shr-int/lit8 v3, v2, 8
    and-int/lit16 v3, v3, 255
    int-to-byte v3, v3
  .line 202
    aput-byte v3, v0, v1
    add-int/lit8 v3, v1, 1
    and-int/lit16 v2, v2, 255
    int-to-byte v2, v2
  .line 203
    aput-byte v2, v0, v3
    add-int/lit8 v1, v1, 2
    add-int/lit8 p2, p2, -1
    goto :L0
  :L3
  .line 208
    new-instance p0, Ljava/lang/String;
    sget-object p2, Lcom/google/zxing/common/StringUtils;->GB2312_CHARSET:Ljava/nio/charset/Charset;
    invoke-direct { p0, v0, p2 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L4
  .line 184
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L5
  .line 180
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static decodeKanjiSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
  .line 214
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    if-eqz v0, :L5
    mul-int/lit8 v0, p2, 13
  .line 219
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    if-gt v0, v1, :L4
    mul-int/lit8 v0, p2, 2
  .line 225
    new-array v0, v0, [B
    const/4 v1, 0
  :L0
    if-lez p2, :L3
    const/16 v2, 13
  .line 229
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
  .line 230
    div-int/lit16 v3, v2, 192
    shl-int/lit8 v3, v3, 8
    rem-int/lit16 v2, v2, 192
    or-int/2addr v2, v3
    const/16 v3, 7936
    if-ge v2, v3, :L1
    const v3, 33088
    goto :L2
  :L1
    const v3, 49472
  :L2
    add-int/2addr v2, v3
    shr-int/lit8 v3, v2, 8
    int-to-byte v3, v3
  .line 238
    aput-byte v3, v0, v1
    add-int/lit8 v3, v1, 1
    int-to-byte v2, v2
  .line 239
    aput-byte v2, v0, v3
    add-int/lit8 v1, v1, 2
    add-int/lit8 p2, p2, -1
    goto :L0
  :L3
  .line 243
    new-instance p0, Ljava/lang/String;
    sget-object p2, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    invoke-direct { p0, v0, p2 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L4
  .line 220
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L5
  .line 216
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static decodeNumericSegment(Lcom/google/zxing/common/BitSource;Ljava/lang/StringBuilder;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 6
  :L0
    const/4 v0, 3
    const/16 v1, 10
    if-lt p2, v0, :L3
  .line 328
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v0
    if-lt v0, v1, :L2
  .line 331
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v0
    const/16 v2, 1000
    if-ge v0, v2, :L1
  .line 335
    div-int/lit8 v2, v0, 100
    invoke-static { v2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result v2
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 336
    div-int/lit8 v2, v0, 10
    rem-int/2addr v2, v1
    invoke-static { v2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 337
    rem-int/lit8 v0, v0, 10
    invoke-static { v0 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p2, p2, -3
    goto :L0
  :L1
  .line 333
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L2
  .line 329
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L3
    const/4 v0, 2
    if-ne p2, v0, :L6
  .line 342
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result p2
    const/4 v0, 7
    if-lt p2, v0, :L5
  .line 345
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result p0
    const/16 p2, 100
    if-ge p0, p2, :L4
  .line 349
    div-int/lit8 p2, p0, 10
    invoke-static { p2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 350
    rem-int/2addr p0, v1
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L9
  :L4
  .line 347
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L5
  .line 343
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L6
    const/4 v0, 1
    if-ne p2, v0, :L9
  .line 353
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result p2
    const/4 v0, 4
    if-lt p2, v0, :L8
  .line 356
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result p0
    if-ge p0, v1, :L7
  .line 360
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->toAlphaNumericChar(I)C
    move-result p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L9
  :L7
  .line 358
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L8
  .line 354
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L9
    return-void
.end method

.method private static parseECIValue(Lcom/google/zxing/common/BitSource;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
    const/16 v0, 8
  .line 365
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v1
    and-int/lit16 v2, v1, 128
    if-nez v2, :L0
    and-int/lit8 p0, v1, 127
    return p0
  :L0
    and-int/lit16 v2, v1, 192
    const/16 v3, 128
    if-ne v2, v3, :L1
  .line 372
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result p0
    and-int/lit8 v1, v1, 63
    shl-int/lit8 v0, v1, 8
    or-int/2addr p0, v0
    return p0
  :L1
    and-int/lit16 v0, v1, 224
    const/16 v2, 192
    if-ne v0, v2, :L2
    const/16 v0, 16
  .line 377
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result p0
    and-int/lit8 v1, v1, 31
    shl-int/lit8 v0, v1, 16
    or-int/2addr p0, v0
    return p0
  :L2
  .line 380
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static toAlphaNumericChar(I)C
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
  .line 277
    sget-object v0, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->ALPHANUMERIC_CHARS:[C
    array-length v1, v0
    if-ge p0, v1, :L0
  .line 280
    aget-char p0, v0, p0
    return p0
  :L0
  .line 278
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method
