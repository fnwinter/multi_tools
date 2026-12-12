.class public final Lcom/google/zxing/oned/Code128Writer;
.super Lcom/google/zxing/oned/OneDimensionalCodeWriter;
.source "Code128Writer.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;,
    Lcom/google/zxing/oned/Code128Writer$CType;
  }
.end annotation

.field private final static CODE_CODE_A:I = 101

.field private final static CODE_CODE_B:I = 100

.field private final static CODE_CODE_C:I = 99

.field private final static CODE_FNC_1:I = 102

.field private final static CODE_FNC_2:I = 97

.field private final static CODE_FNC_3:I = 96

.field private final static CODE_FNC_4_A:I = 101

.field private final static CODE_FNC_4_B:I = 100

.field private final static CODE_START_A:I = 103

.field private final static CODE_START_B:I = 104

.field private final static CODE_START_C:I = 105

.field private final static CODE_STOP:I = 106

.field private final static ESCAPE_FNC_1:C = '\u00f1'

.field private final static ESCAPE_FNC_2:C = '\u00f2'

.field private final static ESCAPE_FNC_3:C = '\u00f3'

.field private final static ESCAPE_FNC_4:C = '\u00f4'

.method public constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDimensionalCodeWriter;-><init>()V
    return-void
.end method

.method private static check(Ljava/lang/String;Ljava/util/Map;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)I"
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    const/4 v1, -1
    if-eqz p1, :L10
  .line 87
    sget-object v2, Lcom/google/zxing/EncodeHintType;->FORCE_CODE_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p1, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L10
  .line 88
    sget-object v2, Lcom/google/zxing/EncodeHintType;->FORCE_CODE_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
  .line 89
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v2
    packed-switch v2, :L23
    goto :L6
  :L0
    const-string v2, "C"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
    goto :L6
  :L1
    const/4 v1, 2
    goto :L6
  :L2
    const-string v2, "B"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L3
    goto :L6
  :L3
    const/4 v1, 1
    goto :L6
  :L4
    const-string v2, "A"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    goto :L6
  :L5
    move v1, v0
  :L6
    packed-switch v1, :L24
  .line 100
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unsupported code set hint: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L7
    const/16 v1, 99
    goto :L10
  :L8
    const/16 v1, 100
    goto :L10
  :L9
    const/16 v1, 101
  :L10
  .line 105
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p1
  :L11
    if-ge v0, p1, :L22
  .line 107
    invoke-virtual { p0, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 127
    packed-switch v2, :L25
    if-gt v2, v3, :L21
  :L12
    packed-switch v1, :L26
    goto :L20
  :L13
    const/16 v4, 95
    if-le v2, v4, :L20
    if-le v2, v3, :L14
    goto :L20
  :L14
  .line 129
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Bad character in input for forced code set A: ASCII value="
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L15
    const/16 v3, 32
    if-lt v2, v3, :L16
    goto :L20
  :L16
  .line 135
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Bad character in input for forced code set B: ASCII value="
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L17
    const/16 v4, 48
    if-lt v2, v4, :L19
    const/16 v4, 57
    if-le v2, v4, :L18
    if-le v2, v3, :L19
  :L18
    const/16 v3, 242
    if-eq v2, v3, :L19
    const/16 v3, 243
    if-eq v2, v3, :L19
    const/16 v3, 244
    if-eq v2, v3, :L19
    goto :L20
  :L19
  .line 141
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Bad character in input for forced code set C: ASCII value="
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L20
    add-int/lit8 v0, v0, 1
    goto :L11
  :L21
  .line 121
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Bad character in input: ASCII value="
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L22
    return v1
  :L23
  .packed-switch 65
    :L4
    :L2
    :L0
  .end packed-switch
  :L24
  .packed-switch 0
    :L9
    :L8
    :L7
  .end packed-switch
  :L25
  .packed-switch 241
    :L12
    :L12
    :L12
    :L12
  .end packed-switch
  :L26
  .packed-switch 99
    :L17
    :L15
    :L13
  .end packed-switch
.end method

.method private static chooseCode(Ljava/lang/CharSequence;II)I
  .registers 7
  .line 301
    invoke-static { p0, p1 }, Lcom/google/zxing/oned/Code128Writer;->findCType(Ljava/lang/CharSequence;I)Lcom/google/zxing/oned/Code128Writer$CType;
    move-result-object v0
  .line 302
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$CType;->ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;
    const/16 v2, 101
    const/16 v3, 100
    if-ne v0, v1, :L1
    if-ne p2, v2, :L0
    return v2
  :L0
    return v3
  :L1
  .line 308
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$CType;->UNCODABLE:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne v0, v1, :L4
  .line 309
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-ge p1, v0, :L3
  .line 310
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
    const/16 p1, 32
    if-lt p0, p1, :L2
    if-ne p2, v2, :L3
    const/16 p1, 96
    if-lt p0, p1, :L2
    const/16 p1, 241
    if-lt p0, p1, :L3
    const/16 p1, 244
    if-gt p0, p1, :L3
  :L2
    return v2
  :L3
    return v3
  :L4
    if-ne p2, v2, :L5
  .line 318
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$CType;->FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne v0, v1, :L5
    return v2
  :L5
    const/16 v1, 99
    if-ne p2, v1, :L6
    return v1
  :L6
    if-ne p2, v3, :L15
  .line 325
    sget-object p2, Lcom/google/zxing/oned/Code128Writer$CType;->FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne v0, p2, :L7
    return v3
  :L7
    add-int/lit8 p2, p1, 2
  .line 329
    invoke-static { p0, p2 }, Lcom/google/zxing/oned/Code128Writer;->findCType(Ljava/lang/CharSequence;I)Lcom/google/zxing/oned/Code128Writer$CType;
    move-result-object p2
  .line 330
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->UNCODABLE:Lcom/google/zxing/oned/Code128Writer$CType;
    if-eq p2, v0, :L14
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne p2, v0, :L8
    goto :L14
  :L8
  .line 333
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne p2, v0, :L10
    add-int/lit8 p1, p1, 3
  .line 334
    invoke-static { p0, p1 }, Lcom/google/zxing/oned/Code128Writer;->findCType(Ljava/lang/CharSequence;I)Lcom/google/zxing/oned/Code128Writer$CType;
    move-result-object p0
  .line 335
    sget-object p1, Lcom/google/zxing/oned/Code128Writer$CType;->TWO_DIGITS:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne p0, p1, :L9
    return v1
  :L9
    return v3
  :L10
    add-int/lit8 p1, p1, 4
  :L11
  .line 344
    invoke-static { p0, p1 }, Lcom/google/zxing/oned/Code128Writer;->findCType(Ljava/lang/CharSequence;I)Lcom/google/zxing/oned/Code128Writer$CType;
    move-result-object p2
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$CType;->TWO_DIGITS:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne p2, v0, :L12
    add-int/lit8 p1, p1, 2
    goto :L11
  :L12
  .line 347
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne p2, p0, :L13
    return v3
  :L13
    return v1
  :L14
    return v3
  :L15
  .line 353
    sget-object p2, Lcom/google/zxing/oned/Code128Writer$CType;->FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne v0, p2, :L16
    add-int/lit8 p1, p1, 1
  .line 354
    invoke-static { p0, p1 }, Lcom/google/zxing/oned/Code128Writer;->findCType(Ljava/lang/CharSequence;I)Lcom/google/zxing/oned/Code128Writer$CType;
    move-result-object v0
  :L16
  .line 356
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->TWO_DIGITS:Lcom/google/zxing/oned/Code128Writer$CType;
    if-ne v0, p0, :L17
    return v1
  :L17
    return v3
.end method

.method private static encodeFast(Ljava/lang/String;I)[Z
  .registers 12
  .line 150
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 152
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    const/4 v2, 0
    const/4 v3, 1
    move v4, v2
    move v5, v4
    move v6, v3
  :L0
    if-ge v2, v0, :L18
    const/4 v7, -1
    if-ne p1, v7, :L1
  .line 162
    invoke-static { p0, v2, v5 }, Lcom/google/zxing/oned/Code128Writer;->chooseCode(Ljava/lang/CharSequence;II)I
    move-result v7
    goto :L2
  :L1
    move v7, p1
  :L2
    const/16 v8, 100
    const/16 v9, 101
    if-ne v7, v5, :L11
  .line 172
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    packed-switch v7, :L19
    if-eq v5, v8, :L9
    if-eq v5, v9, :L8
    add-int/lit8 v7, v2, 1
    if-eq v7, v0, :L7
    add-int/lit8 v8, v2, 2
  .line 208
    invoke-virtual { p0, v2, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v8
    move v2, v7
    goto :L10
  :L3
    if-ne v5, v9, :L10
    move v8, v9
    goto :L10
  :L4
    const/16 v8, 96
    goto :L10
  :L5
    const/16 v8, 97
    goto :L10
  :L6
    const/16 v8, 102
    goto :L10
  :L7
  .line 206
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Bad number of characters for digit only encoding."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L8
  .line 193
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    add-int/lit8 v8, v7, -32
    if-gez v8, :L10
    add-int/lit8 v8, v7, 64
    goto :L10
  :L9
  .line 200
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    add-int/lit8 v8, v7, -32
  :L10
    add-int/2addr v2, v3
    goto :L17
  :L11
    if-nez v5, :L15
    if-eq v7, v8, :L13
    if-eq v7, v9, :L12
    const/16 v5, 105
    goto :L14
  :L12
    const/16 v5, 103
    goto :L14
  :L13
    const/16 v5, 104
  :L14
    move v8, v5
    goto :L16
  :L15
    move v8, v7
  :L16
    move v5, v7
  :L17
  .line 238
    sget-object v7, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    aget-object v7, v7, v8
    invoke-interface { v1, v7 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    mul-int/2addr v8, v6
    add-int/2addr v4, v8
    if-eqz v2, :L0
    add-int/lit8 v6, v6, 1
    goto :L0
  :L18
  .line 246
    invoke-static { v1, v4 }, Lcom/google/zxing/oned/Code128Writer;->produceResult(Ljava/util/Collection;I)[Z
    move-result-object p0
    return-object p0
  :L19
  .packed-switch 241
    :L6
    :L5
    :L4
    :L3
  .end packed-switch
.end method

.method private static findCType(Ljava/lang/CharSequence;I)Lcom/google/zxing/oned/Code128Writer$CType;
  .registers 6
  .line 279
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-lt p1, v0, :L0
  .line 281
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->UNCODABLE:Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
  :L0
  .line 283
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    const/16 v2, 241
    if-ne v1, v2, :L1
  .line 285
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->FNC_1:Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
  :L1
    const/16 v2, 48
    if-lt v1, v2, :L6
    const/16 v3, 57
    if-le v1, v3, :L2
    goto :L6
  :L2
    add-int/lit8 p1, p1, 1
    if-lt p1, v0, :L3
  .line 291
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
  :L3
  .line 293
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
    if-lt p0, v2, :L5
    if-le p0, v3, :L4
    goto :L5
  :L4
  .line 297
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->TWO_DIGITS:Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
  :L5
  .line 295
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->ONE_DIGIT:Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
  :L6
  .line 288
    sget-object p0, Lcom/google/zxing/oned/Code128Writer$CType;->UNCODABLE:Lcom/google/zxing/oned/Code128Writer$CType;
    return-object p0
.end method

.method static produceResult(Ljava/util/Collection;I)[Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "[I>;I)[Z"
    }
  .end annotation
  .registers 8
  .line 251
    rem-int/lit8 p1, p1, 103
    if-ltz p1, :L5
  .line 255
    sget-object v0, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    aget-object p1, v0, p1
    invoke-interface { p0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 258
    sget-object p1, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    const/16 v0, 106
    aget-object p1, p1, v0
    invoke-interface { p0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 262
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v0, 0
    move v1, v0
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [I
  .line 263
    array-length v3, v2
    move v4, v0
  :L1
    if-ge v4, v3, :L0
    aget v5, v2, v4
    add-int/2addr v1, v5
    add-int/lit8 v4, v4, 1
    goto :L1
  :L2
  .line 269
    new-array p1, v1, [Z
  .line 271
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [I
    const/4 v2, 1
  .line 272
    invoke-static { p1, v0, v1, v2 }, Lcom/google/zxing/oned/Code128Writer;->appendPattern([ZI[IZ)I
    move-result v1
    add-int/2addr v0, v1
    goto :L3
  :L4
    return-object p1
  :L5
  .line 253
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Unable to compute a valid input checksum"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public encode(Ljava/lang/String;)[Z
  .registers 3
    const/4 v0, 0
  .line 70
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/Code128Writer;->encode(Ljava/lang/String;Ljava/util/Map;)[Z
    move-result-object p1
    return-object p1
.end method

.method public encode(Ljava/lang/String;Ljava/util/Map;)[Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)[Z"
    }
  .end annotation
  .registers 5
  .line 76
    invoke-static { p1, p2 }, Lcom/google/zxing/oned/Code128Writer;->check(Ljava/lang/String;Ljava/util/Map;)I
    move-result v0
    if-eqz p2, :L0
  .line 78
    sget-object v1, Lcom/google/zxing/EncodeHintType;->CODE128_COMPACT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    sget-object v1, Lcom/google/zxing/EncodeHintType;->CODE128_COMPACT:Lcom/google/zxing/EncodeHintType;
  .line 79
    invoke-interface { p2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L0
  .line 81
    new-instance p2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;
    const/4 v0, 0
    invoke-direct { p2, v0 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;-><init>(Lcom/google/zxing/oned/Code128Writer$1;)V
    invoke-static { p2, p1 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->access$100(Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;Ljava/lang/String;)[Z
    move-result-object p1
    return-object p1
  :L0
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/Code128Writer;->encodeFast(Ljava/lang/String;I)[Z
    move-result-object p1
    return-object p1
.end method

.method protected getSupportedWriteFormats()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 65
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
