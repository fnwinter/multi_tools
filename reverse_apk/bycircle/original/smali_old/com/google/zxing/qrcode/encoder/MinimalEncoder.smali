.class final Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;,
    Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;,
    Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  }
.end annotation

.field private final ecLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;

.field private final encoders:Lcom/google/zxing/common/ECIEncoderSet;

.field private final isGS1:Z

.field private final stringToEncode:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/nio/charset/Charset;ZLcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)V
  .registers 6
  .line 93
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 94
    iput-object p1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
  .line 95
    iput-boolean p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->isGS1:Z
  .line 96
    new-instance p3, Lcom/google/zxing/common/ECIEncoderSet;
    const/4 v0, -1
    invoke-direct { p3, p1, p2, v0 }, Lcom/google/zxing/common/ECIEncoderSet;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;I)V
    iput-object p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
  .line 97
    iput-object p4, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->ecLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    return-void
.end method

.method static synthetic access$1100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
  .registers 1
  .line 58
    iget-object p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->ecLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    return-object p0
.end method

.method static synthetic access$500(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Ljava/lang/String;
  .registers 1
  .line 58
    iget-object p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    return-object p0
.end method

.method static synthetic access$600(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/common/ECIEncoderSet;
  .registers 1
  .line 58
    iget-object p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    return-object p0
.end method

.method static synthetic access$900(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Z
  .registers 1
  .line 58
    iget-boolean p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->isGS1:Z
    return p0
.end method

.method static encode(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/Version;Ljava/nio/charset/Charset;ZLcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 6
  .line 119
    new-instance v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
    invoke-direct { v0, p0, p2, p3, p4 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;ZLcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)V
    invoke-virtual { v0, p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encode(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    move-result-object p0
    return-object p0
.end method

.method static getCompactedOrdinal(Lcom/google/zxing/qrcode/decoder/Mode;)I
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 197
    sget-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const/4 v2, 1
    if-eq v1, v2, :L4
    const/4 v0, 2
    if-eq v1, v0, :L3
    const/4 v2, 3
    if-eq v1, v2, :L2
    const/4 v0, 4
    if-ne v1, v0, :L1
    return v2
  :L1
  .line 207
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Illegal mode "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
    return v0
  :L3
    return v2
  :L4
    return v0
.end method

.method static getVersion(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;)Lcom/google/zxing/qrcode/decoder/Version;
  .registers 2
  .line 158
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize:[I
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->ordinal()I
    move-result p0
    aget p0, v0, p0
    const/4 v0, 1
    if-eq p0, v0, :L1
    const/4 v0, 2
    if-eq p0, v0, :L0
    const/16 p0, 40
  .line 165
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    return-object p0
  :L0
    const/16 p0, 26
  .line 162
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    return-object p0
  :L1
    const/16 p0, 9
  .line 160
    invoke-static { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    return-object p0
.end method

.method static getVersionSize(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .registers 3
  .line 153
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result v0
    const/16 v1, 9
    if-gt v0, v1, :L0
    sget-object p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->SMALL:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    goto :L2
  :L0
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result p0
    const/16 v0, 26
    if-gt p0, v0, :L1
    sget-object p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->MEDIUM:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    goto :L2
  :L1
    sget-object p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->LARGE:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  :L2
    return-object p0
.end method

.method static isAlphanumeric(C)Z
  .registers 2
  .line 178
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->getAlphanumericCode(I)I
    move-result p0
    const/4 v0, -1
    if-eq p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static isDoubleByteKanji(C)Z
  .registers 1
  .line 174
    invoke-static { p0 }, Ljava/lang/String;->valueOf(C)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->isOnlyDoubleByteKanji(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method static isNumeric(C)Z
  .registers 2
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v0, 57
    if-gt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method addEdge([[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  .registers 6
  .line 212
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$000(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v0
    add-int/2addr p2, v0
  .line 213
    aget-object p1, p1, p2
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result p2
    aget-object p1, p1, p2
  .line 214
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object p2
    invoke-static { p2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getCompactedOrdinal(Lcom/google/zxing/qrcode/decoder/Mode;)I
    move-result p2
  .line 215
    aget-object v0, p1, p2
    if-eqz v0, :L0
    invoke-static { v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v0
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v1
    if-le v0, v1, :L1
  :L0
  .line 216
    aput-object p3, p1, p2
  :L1
    return-void
.end method

.method addEdges(Lcom/google/zxing/qrcode/decoder/Version;[[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  .registers 21
    move-object/from16 v9, p0
    move-object/from16 v10, p2
    move/from16 v11, p3
  .line 222
    iget-object v0, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    invoke-virtual { v0 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v0
  .line 223
    iget-object v1, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    invoke-virtual { v1 }, Lcom/google/zxing/common/ECIEncoderSet;->getPriorityEncoderIndex()I
    move-result v1
    if-ltz v1, :L0
  .line 224
    iget-object v2, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    iget-object v3, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v3, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-virtual { v2, v3, v1 }, Lcom/google/zxing/common/ECIEncoderSet;->canEncode(CI)Z
    move-result v2
    if-eqz v2, :L0
    add-int/lit8 v0, v1, 1
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    move v12, v0
    move v13, v1
  :L2
    if-ge v13, v12, :L4
  .line 230
    iget-object v0, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    iget-object v1, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    invoke-virtual { v0, v1, v13 }, Lcom/google/zxing/common/ECIEncoderSet;->canEncode(CI)Z
    move-result v0
    if-eqz v0, :L3
  .line 231
    new-instance v14, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v5, 1
    const/4 v8, 0
    move-object v0, v14
    move-object/from16 v1, p0
    move/from16 v3, p3
    move v4, v13
    move-object/from16 v6, p4
    move-object/from16 v7, p1
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;)V
    invoke-virtual { v9, v10, v11, v14 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->addEdge([[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  :L3
    add-int/lit8 v13, v13, 1
    goto :L2
  :L4
  .line 235
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->KANJI:Lcom/google/zxing/qrcode/decoder/Mode;
    iget-object v1, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    invoke-virtual { v9, v0, v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
    move-result v0
    if-eqz v0, :L5
  .line 236
    new-instance v12, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->KANJI:Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v5, 1
    const/4 v8, 0
    const/4 v4, 0
    move-object v0, v12
    move-object/from16 v1, p0
    move/from16 v3, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p1
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;)V
    invoke-virtual { v9, v10, v11, v12 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->addEdge([[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  :L5
  .line 239
    iget-object v0, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v12
  .line 240
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    iget-object v1, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    invoke-virtual { v9, v0, v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
    move-result v0
    const/4 v13, 2
    const/4 v14, 1
    if-eqz v0, :L9
  .line 241
    new-instance v15, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    add-int/lit8 v0, v11, 1
    if-ge v0, v12, :L7
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    iget-object v3, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
  .line 242
    invoke-virtual { v3, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-virtual { v9, v1, v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
    move-result v0
    if-nez v0, :L6
    goto :L7
  :L6
    move v5, v13
    goto :L8
  :L7
    move v5, v14
  :L8
    const/4 v8, 0
    const/4 v4, 0
    move-object v0, v15
    move-object/from16 v1, p0
    move/from16 v3, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p1
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;)V
  .line 241
    invoke-virtual { v9, v10, v11, v15 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->addEdge([[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  :L9
  .line 245
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    iget-object v1, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    invoke-virtual { v9, v0, v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
    move-result v0
    if-eqz v0, :L15
  .line 246
    new-instance v15, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    sget-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    add-int/lit8 v0, v11, 1
    if-ge v0, v12, :L13
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    iget-object v3, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
  .line 247
    invoke-virtual { v3, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-virtual { v9, v1, v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
    move-result v0
    if-nez v0, :L10
    goto :L13
  :L10
    add-int/lit8 v0, v11, 2
    if-ge v0, v12, :L12
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    iget-object v3, v9, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
  .line 248
    invoke-virtual { v3, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-virtual { v9, v1, v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
    move-result v0
    if-nez v0, :L11
    goto :L12
  :L11
    const/4 v0, 3
    move v5, v0
    goto :L14
  :L12
    move v5, v13
    goto :L14
  :L13
    move v5, v14
  :L14
    const/4 v8, 0
    const/4 v4, 0
    move-object v0, v15
    move-object/from16 v1, p0
    move/from16 v3, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p1
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Mode;IIILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;)V
  .line 246
    invoke-virtual { v9, v10, v11, v15 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->addEdge([[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  :L15
    return-void
.end method

.method canEncode(Lcom/google/zxing/qrcode/decoder/Mode;C)Z
  .registers 5
  .line 182
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 1
    if-eq p1, v0, :L3
    const/4 v1, 2
    if-eq p1, v1, :L2
    const/4 v1, 3
    if-eq p1, v1, :L1
    const/4 p2, 4
    if-eq p1, p2, :L0
    const/4 p1, 0
    return p1
  :L0
    return v0
  :L1
  .line 185
    invoke-static { p2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->isNumeric(C)Z
    move-result p1
    return p1
  :L2
  .line 184
    invoke-static { p2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->isAlphanumeric(C)Z
    move-result p1
    return p1
  :L3
  .line 183
    invoke-static { p2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->isDoubleByteKanji(C)Z
    move-result p1
    return p1
.end method

.method encode(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 10
    if-nez p1, :L4
    const/4 p1, 3
  .line 124
    new-array v0, p1, [Lcom/google/zxing/qrcode/decoder/Version;
    sget-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->SMALL:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    invoke-static { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getVersion(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v1
    const/4 v2, 0
    aput-object v1, v0, v2
    sget-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->MEDIUM:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .line 125
    invoke-static { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getVersion(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v1
    const/4 v3, 1
    aput-object v1, v0, v3
    sget-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->LARGE:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
  .line 126
    invoke-static { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getVersion(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v1
    const/4 v4, 2
    aput-object v1, v0, v4
  .line 127
    new-array v1, p1, [Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    aget-object v5, v0, v2
    invoke-virtual { p0, v5 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encodeSpecificVersion(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    move-result-object v5
    aput-object v5, v1, v2
    aget-object v5, v0, v3
  .line 128
    invoke-virtual { p0, v5 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encodeSpecificVersion(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    move-result-object v5
    aput-object v5, v1, v3
    aget-object v3, v0, v4
  .line 129
    invoke-virtual { p0, v3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encodeSpecificVersion(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    move-result-object v3
    aput-object v3, v1, v4
    const v3, 2147483647
    const/4 v4, -1
  :L0
    if-ge v2, p1, :L2
  .line 133
    aget-object v5, v1, v2
    invoke-virtual { v5 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getSize()I
    move-result v5
  .line 134
    aget-object v6, v0, v2
    iget-object v7, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->ecLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    invoke-static { v5, v6, v7 }, Lcom/google/zxing/qrcode/encoder/Encoder;->willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    move-result v6
    if-eqz v6, :L1
    if-ge v5, v3, :L1
    move v4, v2
    move v3, v5
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    if-ltz v4, :L3
  .line 142
    aget-object p1, v1, v4
    return-object p1
  :L3
  .line 140
    new-instance p1, Lcom/google/zxing/WriterException;
    const-string v0, "Data too big for any version"
    invoke-direct { p1, v0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 144
    invoke-virtual { p0, p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encodeSpecificVersion(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    move-result-object v0
  .line 145
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getSize()I
    move-result v1
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getVersion()Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v2
    invoke-static { v2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getVersionSize(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    move-result-object v2
    invoke-static { v2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getVersion(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v2
    iget-object v3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->ecLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    invoke-static { v1, v2, v3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    move-result v1
    if-eqz v1, :L5
    return-object v0
  :L5
  .line 146
    new-instance v0, Lcom/google/zxing/WriterException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Data too big for version"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method encodeSpecificVersion(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 13
  .line 363
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v1, v0, 1
  .line 371
    iget-object v2, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    invoke-virtual { v2 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v2
    const/4 v3, 3
    new-array v3, v3, [I
    const/4 v4, 2
    const/4 v5, 4
    aput v5, v3, v4
    const/4 v4, 1
    aput v2, v3, v4
    const/4 v2, 0
    aput v1, v3, v2
    const-class v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    invoke-static { v1, v3 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    const/4 v3, 0
  .line 372
    invoke-virtual { p0, p1, v1, v2, v3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->addEdges(Lcom/google/zxing/qrcode/decoder/Version;[[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  :L0
    if-gt v4, v0, :L6
    move v3, v2
  :L1
  .line 375
    iget-object v6, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    invoke-virtual { v6 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v6
    if-ge v3, v6, :L5
    move v6, v2
  :L2
    if-ge v6, v5, :L4
  .line 377
    aget-object v7, v1, v4
    aget-object v7, v7, v3
    aget-object v7, v7, v6
    if-eqz v7, :L3
    if-ge v4, v0, :L3
  .line 378
    invoke-virtual { p0, p1, v1, v4, v7 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->addEdges(Lcom/google/zxing/qrcode/decoder/Version;[[[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;ILcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  :L3
    add-int/lit8 v6, v6, 1
    goto :L2
  :L4
    add-int/lit8 v3, v3, 1
    goto :L1
  :L5
    add-int/lit8 v4, v4, 1
    goto :L0
  :L6
    const/4 v3, -1
    const v4, 2147483647
    move v7, v2
    move v6, v4
    move v4, v3
  :L7
  .line 387
    iget-object v8, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encoders:Lcom/google/zxing/common/ECIEncoderSet;
    invoke-virtual { v8 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v8
    if-ge v7, v8, :L11
    move v8, v2
  :L8
    if-ge v8, v5, :L10
  .line 389
    aget-object v9, v1, v0
    aget-object v9, v9, v7
    aget-object v9, v9, v8
    if-eqz v9, :L9
  .line 391
    invoke-static { v9 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v10
    if-ge v10, v6, :L9
  .line 392
    invoke-static { v9 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$300(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v6
    move v3, v7
    move v4, v8
  :L9
    add-int/lit8 v8, v8, 1
    goto :L8
  :L10
    add-int/lit8 v7, v7, 1
    goto :L7
  :L11
    if-ltz v3, :L12
  .line 402
    new-instance v2, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    aget-object v0, v1, v0
    aget-object v0, v0, v3
    aget-object v0, v0, v4
    invoke-direct { v2, p0, p1, v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
    return-object v2
  :L12
  .line 400
    new-instance p1, Lcom/google/zxing/WriterException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Internal error: failed to encode \""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->stringToEncode:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\""
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
