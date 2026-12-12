.class public Lcom/google/zxing/common/MinimalECIInput;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/common/ECIInput;
.source "MinimalECIInput.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/common/MinimalECIInput$InputEdge;
  }
.end annotation

.field private final static COST_PER_ECI:I = 3

.field private final bytes:[I

.field private final fnc1:I

.method public constructor <init>(Ljava/lang/String;Ljava/nio/charset/Charset;I)V
  .registers 6
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    iput p3, p0, Lcom/google/zxing/common/MinimalECIInput;->fnc1:I
  .line 49
    new-instance v0, Lcom/google/zxing/common/ECIEncoderSet;
    invoke-direct { v0, p1, p2, p3 }, Lcom/google/zxing/common/ECIEncoderSet;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;I)V
  .line 50
    invoke-virtual { v0 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result p2
    const/4 v1, 1
    if-ne p2, v1, :L2
  .line 51
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p2
    new-array p2, p2, [I
    iput-object p2, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    const/4 p2, 0
  :L0
  .line 52
    iget-object v0, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    array-length v0, v0
    if-ge p2, v0, :L3
  .line 53
    invoke-virtual { p1, p2 }, Ljava/lang/String;->charAt(I)C
    move-result v0
  .line 54
    iget-object v1, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    if-ne v0, p3, :L1
    const/16 v0, 1000
  :L1
    aput v0, v1, p2
    add-int/lit8 p2, p2, 1
    goto :L0
  :L2
  .line 57
    invoke-static { p1, v0, p3 }, Lcom/google/zxing/common/MinimalECIInput;->encodeMinimally(Ljava/lang/String;Lcom/google/zxing/common/ECIEncoderSet;I)[I
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
  :L3
    return-void
.end method

.method static addEdge([[Lcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$InputEdge;)V
  .registers 5
  .line 233
    aget-object v0, p0, p1
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v1
    aget-object v0, v0, v1
    if-eqz v0, :L0
    aget-object v0, p0, p1
  .line 234
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v1
    aget-object v0, v0, v1
    invoke-static { v0 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$100(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v0
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$100(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v1
    if-le v0, v1, :L1
  :L0
  .line 235
    aget-object p0, p0, p1
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result p1
    aput-object p2, p0, p1
  :L1
    return-void
.end method

.method static addEdges(Ljava/lang/String;Lcom/google/zxing/common/ECIEncoderSet;[[Lcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$InputEdge;I)V
  .registers 21
    move-object/from16 v7, p1
    move/from16 v8, p3
    move-object v0, p0
    move/from16 v9, p5
  .line 246
    invoke-virtual { p0, v8 }, Ljava/lang/String;->charAt(I)C
    move-result v10
  .line 249
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v0
  .line 250
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/common/ECIEncoderSet;->getPriorityEncoderIndex()I
    move-result v1
    if-ltz v1, :L1
    if-eq v10, v9, :L0
  .line 251
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/common/ECIEncoderSet;->getPriorityEncoderIndex()I
    move-result v1
  .line 250
    invoke-virtual { v7, v10, v1 }, Lcom/google/zxing/common/ECIEncoderSet;->canEncode(CI)Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 252
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/common/ECIEncoderSet;->getPriorityEncoderIndex()I
    move-result v0
    add-int/lit8 v1, v0, 1
    move v11, v1
    goto :L2
  :L1
    const/4 v1, 0
    move v11, v0
    move v0, v1
  :L2
    move v12, v0
  :L3
    if-ge v12, v11, :L7
    if-eq v10, v9, :L5
  .line 257
    invoke-virtual { v7, v10, v12 }, Lcom/google/zxing/common/ECIEncoderSet;->canEncode(CI)Z
    move-result v0
    if-eqz v0, :L4
    goto :L5
  :L4
    move-object/from16 v0, p2
    goto :L6
  :L5
    add-int/lit8 v13, v8, 1
  .line 258
    new-instance v14, Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    const/4 v6, 0
    move-object v0, v14
    move v1, v10
    move-object/from16 v2, p1
    move v3, v12
    move-object/from16 v4, p4
    move/from16 v5, p5
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;-><init>(CLcom/google/zxing/common/ECIEncoderSet;ILcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$1;)V
    move-object/from16 v0, p2
    invoke-static { v0, v13, v14 }, Lcom/google/zxing/common/MinimalECIInput;->addEdge([[Lcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$InputEdge;)V
  :L6
    add-int/lit8 v12, v12, 1
    goto :L3
  :L7
    return-void
.end method

.method static encodeMinimally(Ljava/lang/String;Lcom/google/zxing/common/ECIEncoderSet;I)[I
  .registers 15
  .line 264
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v1, v0, 1
  .line 267
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v2
    const/4 v3, 2
    new-array v3, v3, [I
    const/4 v4, 1
    aput v2, v3, v4
    const/4 v2, 0
    aput v1, v3, v2
    const-class v1, Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    invoke-static { v1, v3 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [[Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    const/4 v8, 0
    const/4 v9, 0
    move-object v5, p0
    move-object v6, p1
    move-object v7, v1
    move v10, p2
  .line 268
    invoke-static/range { v5 .. v10 }, Lcom/google/zxing/common/MinimalECIInput;->addEdges(Ljava/lang/String;Lcom/google/zxing/common/ECIEncoderSet;[[Lcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$InputEdge;I)V
    move v3, v4
  :L0
    if-gt v3, v0, :L6
    move v11, v2
  :L1
  .line 271
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v5
    if-ge v11, v5, :L3
  .line 272
    aget-object v5, v1, v3
    aget-object v9, v5, v11
    if-eqz v9, :L2
    if-ge v3, v0, :L2
    move-object v5, p0
    move-object v6, p1
    move-object v7, v1
    move v8, v3
    move v10, p2
  .line 273
    invoke-static/range { v5 .. v10 }, Lcom/google/zxing/common/MinimalECIInput;->addEdges(Ljava/lang/String;Lcom/google/zxing/common/ECIEncoderSet;[[Lcom/google/zxing/common/MinimalECIInput$InputEdge;ILcom/google/zxing/common/MinimalECIInput$InputEdge;I)V
  :L2
    add-int/lit8 v11, v11, 1
    goto :L1
  :L3
    move v5, v2
  :L4
  .line 277
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v6
    if-ge v5, v6, :L5
    add-int/lit8 v6, v3, -1
  .line 278
    aget-object v6, v1, v6
    const/4 v7, 0
    aput-object v7, v6, v5
    add-int/lit8 v5, v5, 1
    goto :L4
  :L5
    add-int/lit8 v3, v3, 1
    goto :L0
  :L6
    const/4 p2, -1
    const v3, 2147483647
    move v5, v2
  :L7
  .line 283
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIEncoderSet;->length()I
    move-result v6
    if-ge v5, v6, :L9
  .line 284
    aget-object v6, v1, v0
    aget-object v6, v6, v5
    if-eqz v6, :L8
  .line 286
    invoke-static { v6 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$100(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v7
    if-ge v7, v3, :L8
  .line 287
    invoke-static { v6 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$100(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result p2
    move v3, p2
    move p2, v5
  :L8
    add-int/lit8 v5, v5, 1
    goto :L7
  :L9
    if-ltz p2, :L20
  .line 295
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
  .line 296
    aget-object v0, v1, v0
    aget-object p2, v0, p2
  :L10
    if-eqz p2, :L17
  .line 298
    invoke-virtual { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->isFNC1()Z
    move-result v0
    if-eqz v0, :L11
    const/16 v0, 1000
  .line 299
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p0, v2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    goto :L13
  :L11
  .line 301
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$300(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)C
    move-result v0
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v1
    invoke-virtual { p1, v0, v1 }, Lcom/google/zxing/common/ECIEncoderSet;->encode(CI)[B
    move-result-object v0
  .line 302
    array-length v1, v0
    sub-int/2addr v1, v4
  :L12
    if-ltz v1, :L13
  .line 303
    aget-byte v3, v0, v1
    and-int/lit16 v3, v3, 255
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { p0, v2, v3 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    add-int/lit8 v1, v1, -1
    goto :L12
  :L13
  .line 306
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$400(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    move-result-object v0
    if-nez v0, :L14
    move v0, v2
    goto :L15
  :L14
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$400(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v0
  :L15
  .line 307
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v1
    if-eq v0, v1, :L16
  .line 308
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$000(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/google/zxing/common/ECIEncoderSet;->getECIValue(I)I
    move-result v0
    add-int/lit16 v0, v0, 256
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p0, v2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L16
  .line 310
    invoke-static { p2 }, Lcom/google/zxing/common/MinimalECIInput$InputEdge;->access$400(Lcom/google/zxing/common/MinimalECIInput$InputEdge;)Lcom/google/zxing/common/MinimalECIInput$InputEdge;
    move-result-object p2
    goto :L10
  :L17
  .line 312
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result p1
    new-array p2, p1, [I
  :L18
    if-ge v2, p1, :L19
  .line 314
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    aput v0, p2, v2
    add-int/lit8 v2, v2, 1
    goto :L18
  :L19
    return-object p2
  :L20
  .line 293
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Failed to encode \""
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p2, "\""
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public charAt(I)C
  .registers 5
    if-ltz p1, :L3
  .line 104
    invoke-virtual { p0 }, Lcom/google/zxing/common/MinimalECIInput;->length()I
    move-result v0
    if-ge p1, v0, :L3
  .line 107
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/MinimalECIInput;->isECI(I)Z
    move-result v0
    if-nez v0, :L2
  .line 110
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/MinimalECIInput;->isFNC1(I)Z
    move-result v0
    if-eqz v0, :L0
    iget p1, p0, Lcom/google/zxing/common/MinimalECIInput;->fnc1:I
    goto :L1
  :L0
    iget-object v0, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    aget p1, v0, p1
  :L1
    int-to-char p1, p1
    return p1
  :L2
  .line 108
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "value at "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " is not a character but an ECI"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 105
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, ""
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getECIValue(I)I
  .registers 5
    if-ltz p1, :L1
  .line 202
    invoke-virtual { p0 }, Lcom/google/zxing/common/MinimalECIInput;->length()I
    move-result v0
    if-ge p1, v0, :L1
  .line 205
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/MinimalECIInput;->isECI(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 208
    iget-object v0, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    aget p1, v0, p1
    add-int/lit16 p1, p1, -256
    return p1
  :L0
  .line 206
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "value at "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " is not an ECI but a character"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 203
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, ""
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getFNC1Character()I
  .registers 2
  .line 62
    iget v0, p0, Lcom/google/zxing/common/MinimalECIInput;->fnc1:I
    return v0
.end method

.method public haveNCharacters(II)Z
  .registers 7
    add-int v0, p1, p2
    const/4 v1, 1
    sub-int/2addr v0, v1
  .line 76
    iget-object v2, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    array-length v2, v2
    const/4 v3, 0
    if-lt v0, v2, :L0
    return v3
  :L0
    move v0, v3
  :L1
    if-ge v0, p2, :L3
    add-int v2, p1, v0
  .line 80
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/MinimalECIInput;->isECI(I)Z
    move-result v2
    if-eqz v2, :L2
    return v3
  :L2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
    return v1
.end method

.method public isECI(I)Z
  .registers 5
    if-ltz p1, :L2
  .line 159
    invoke-virtual { p0 }, Lcom/google/zxing/common/MinimalECIInput;->length()I
    move-result v0
    if-ge p1, v0, :L2
  .line 162
    iget-object v0, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    aget p1, v0, p1
    const/16 v0, 255
    if-le p1, v0, :L0
    const/16 v0, 999
    if-gt p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
  :L2
  .line 160
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, ""
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public isFNC1(I)Z
  .registers 5
    if-ltz p1, :L2
  .line 177
    invoke-virtual { p0 }, Lcom/google/zxing/common/MinimalECIInput;->length()I
    move-result v0
    if-ge p1, v0, :L2
  .line 180
    iget-object v0, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    aget p1, v0, p1
    const/16 v0, 1000
    if-ne p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
  :L2
  .line 178
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, ""
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public length()I
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/google/zxing/common/MinimalECIInput;->bytes:[I
    array-length v0, v0
    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
  .registers 5
    if-ltz p1, :L3
    if-gt p1, p2, :L3
  .line 134
    invoke-virtual { p0 }, Lcom/google/zxing/common/MinimalECIInput;->length()I
    move-result v0
    if-gt p2, v0, :L3
  .line 137
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  :L0
    if-ge p1, p2, :L2
  .line 139
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/MinimalECIInput;->isECI(I)Z
    move-result v1
    if-nez v1, :L1
  .line 142
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/MinimalECIInput;->charAt(I)C
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
  .line 140
    new-instance p2, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "value at "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " is not a character but an ECI"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
  :L2
    return-object v0
  :L3
  .line 135
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 213
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 0
  :L0
  .line 214
    invoke-virtual { p0 }, Lcom/google/zxing/common/MinimalECIInput;->length()I
    move-result v2
    if-ge v1, v2, :L5
    if-lez v1, :L1
  .line 216
    const-string v2, ", "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 218
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/MinimalECIInput;->isECI(I)Z
    move-result v2
    if-eqz v2, :L2
  .line 219
    const-string v2, "ECI("
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 220
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/MinimalECIInput;->getECIValue(I)I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/16 v2, 41
  .line 221
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L4
  :L2
  .line 222
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/MinimalECIInput;->charAt(I)C
    move-result v2
    const/16 v3, 128
    if-ge v2, v3, :L3
    const/16 v2, 39
  .line 223
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 224
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/MinimalECIInput;->charAt(I)C
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 225
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L4
  :L3
  .line 227
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/MinimalECIInput;->charAt(I)C
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v1, v1, 1
    goto :L0
  :L5
  .line 230
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
