.class final Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;
.super Ljava/lang/Object;
.source "Code128Writer.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/oned/Code128Writer;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "MinimalEncoder"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;,
    Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
  }
.end annotation

.field final static synthetic $assertionsDisabled:Z = false

.field final static A:Ljava/lang/String; = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_\u0000\u0001\u0002\u0003\u0004\u0005\u0006\u0007\u0008\t\n\u000b\u000c\r\u000e\u000f\u0010\u0011\u0012\u0013\u0014\u0015\u0016\u0017\u0018\u0019\u001a\u001b\u001c\u001d\u001e\u001f\u00ff"

.field final static B:Ljava/lang/String; = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\u00ff"

.field private final static CODE_SHIFT:I = 98

.field private memoizedCost:[[I

.field private minPath:[[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;

.method static constructor <clinit>()V
  .registers 1
  .line 365
    const-class v0, Lcom/google/zxing/oned/Code128Writer;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 365
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/zxing/oned/Code128Writer$1;)V
  .registers 2
  .line 365
    invoke-direct { p0 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;-><init>()V
    return-void
.end method

.method static synthetic access$100(Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;Ljava/lang/String;)[Z
  .registers 2
  .line 365
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->encode(Ljava/lang/String;)[Z
    move-result-object p0
    return-object p0
.end method

.method private static addPattern(Ljava/util/Collection;I[I[II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "[I>;I[I[II)V"
    }
  .end annotation
  .registers 6
  .line 463
    sget-object v0, Lcom/google/zxing/oned/Code128Reader;->CODE_PATTERNS:[[I
    aget-object v0, v0, p1
    invoke-interface { p0, v0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    const/4 p0, 0
    if-eqz p4, :L0
  .line 465
    aget p4, p3, p0
    add-int/lit8 p4, p4, 1
    aput p4, p3, p0
  :L0
  .line 467
    aget p4, p2, p0
    aget p3, p3, p0
    mul-int/2addr p1, p3
    add-int/2addr p4, p1
    aput p4, p2, p0
    return-void
.end method

.method private canEncode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)Z
  .registers 12
  .line 475
    invoke-interface { p1, p3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
  .line 476
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$1;->$SwitchMap$com$google$zxing$oned$Code128Writer$MinimalEncoder$Charset:[I
    invoke-virtual { p2 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->ordinal()I
    move-result p2
    aget p2, v1, p2
    const/16 v1, 244
    const/16 v2, 243
    const/16 v3, 242
    const/16 v4, 241
    const/4 v5, 0
    const/4 v6, 1
    if-eq p2, v6, :L6
    const/4 v7, 2
    if-eq p2, v7, :L3
    const/4 v1, 3
    if-eq p2, v1, :L0
    return v5
  :L0
    if-eq v0, v4, :L2
    add-int/2addr p3, v6
  .line 488
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p2
    if-ge p3, p2, :L1
  .line 489
    invoke-static { v0 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->isDigit(C)Z
    move-result p2
    if-eqz p2, :L1
  .line 490
    invoke-interface { p1, p3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p1
    invoke-static { p1 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->isDigit(C)Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    return v5
  :L2
    return v6
  :L3
    if-eq v0, v4, :L5
    if-eq v0, v3, :L5
    if-eq v0, v2, :L5
    if-eq v0, v1, :L5
  .line 482
    const-string p1, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\u00ff"
  .line 486
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result p1
    if-ltz p1, :L4
    goto :L5
  :L4
    return v5
  :L5
    return v6
  :L6
    if-eq v0, v4, :L8
    if-eq v0, v3, :L8
    if-eq v0, v2, :L8
    if-eq v0, v1, :L8
  .line 477
    const-string p1, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_\u0000\u0001\u0002\u0003\u0004\u0005\u0006\u0007\u0008\t\n\u000b\u000c\r\u000e\u000f\u0010\u0011\u0012\u0013\u0014\u0015\u0016\u0017\u0018\u0019\u001a\u001b\u001c\u001d\u001e\u001f\u00ff"
  .line 481
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result p1
    if-ltz p1, :L7
    goto :L8
  :L7
    return v5
  :L8
    return v6
.end method

.method private encode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)I
  .registers 16
  .line 500
    iget-object v0, p0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->memoizedCost:[[I
    invoke-virtual { p2 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->ordinal()I
    move-result v1
    aget-object v0, v0, v1
    aget v0, v0, p3
    if-lez v0, :L0
    return v0
  :L0
  .line 506
    sget-object v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    add-int/lit8 v1, p3, 1
  .line 507
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    const/4 v3, 0
    const/4 v4, 1
    if-lt v1, v2, :L1
    move v2, v4
    goto :L2
  :L1
    move v2, v3
  :L2
    const/4 v5, 2
  .line 509
    new-array v6, v5, [Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    sget-object v7, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->A:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    aput-object v7, v6, v3
    sget-object v7, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->B:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    aput-object v7, v6, v4
    const v7, 2147483647
    move v8, v7
  :L3
    if-gt v3, v4, :L11
  .line 511
    aget-object v9, v6, v3
    invoke-direct { p0, p1, v9, p3 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->canEncode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)Z
    move-result v9
    if-eqz v9, :L10
  .line 513
    sget-object v9, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
  .line 514
    aget-object v10, v6, v3
    if-eq p2, v10, :L4
  .line 516
    invoke-virtual { v10 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-static { v9 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->valueOf(Ljava/lang/String;)Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    move-result-object v9
    move v10, v5
    goto :L5
  :L4
    move v10, v4
  :L5
    if-nez v2, :L6
  .line 519
    aget-object v11, v6, v3
    invoke-direct { p0, p1, v11, v1 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->encode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)I
    move-result v11
    add-int/2addr v10, v11
  :L6
    if-ge v10, v8, :L7
    move-object v0, v9
    move v8, v10
  :L7
    add-int/lit8 v9, v3, 1
  .line 526
    rem-int/2addr v9, v5
    aget-object v9, v6, v9
    if-ne p2, v9, :L10
  .line 528
    sget-object v9, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->SHIFT:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    if-nez v2, :L8
  .line 530
    invoke-direct { p0, p1, p2, v1 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->encode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)I
    move-result v10
    add-int/2addr v10, v5
    goto :L9
  :L8
    move v10, v5
  :L9
    if-ge v10, v8, :L10
    move-object v0, v9
    move v8, v10
  :L10
    add-int/lit8 v3, v3, 1
    goto :L3
  :L11
  .line 539
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    invoke-direct { p0, p1, v1, p3 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->canEncode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)Z
    move-result v1
    if-eqz v1, :L17
  .line 541
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
  .line 542
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-eq p2, v2, :L12
  .line 544
    sget-object v1, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    move v2, v5
    goto :L13
  :L12
    move v2, v4
  :L13
  .line 546
    invoke-interface { p1, p3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    const/16 v6, 241
    if-ne v3, v6, :L14
    goto :L15
  :L14
    move v4, v5
  :L15
    add-int/2addr v4, p3
  .line 547
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ge v4, v3, :L16
  .line 548
    sget-object v3, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    invoke-direct { p0, p1, v3, v4 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->encode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)I
    move-result v3
    add-int/2addr v2, v3
  :L16
    if-ge v2, v8, :L17
    move-object v0, v1
    move v8, v2
  :L17
    if-eq v8, v7, :L18
  .line 558
    iget-object p1, p0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->memoizedCost:[[I
    invoke-virtual { p2 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->ordinal()I
    move-result v1
    aget-object p1, p1, v1
    aput v8, p1, p3
  .line 559
    iget-object p1, p0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->minPath:[[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    invoke-virtual { p2 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->ordinal()I
    move-result p2
    aget-object p1, p1, p2
    aput-object v0, p1, p3
    return v8
  :L18
  .line 556
    new-instance p2, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Bad character in input: ASCII value="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-interface { p1, p3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method private encode(Ljava/lang/String;)[Z
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 383
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
    const/4 v3, 2
    new-array v4, v3, [I
    const/4 v5, 1
    aput v2, v4, v5
    const/4 v2, 0
    const/4 v6, 4
    aput v6, v4, v2
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v7, v4 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [[I
    iput-object v4, v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->memoizedCost:[[I
  .line 384
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v4
    new-array v7, v3, [I
    aput v4, v7, v5
    aput v6, v7, v2
    const-class v4, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    invoke-static { v4, v7 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    iput-object v4, v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->minPath:[[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
  .line 386
    sget-object v4, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    invoke-direct { v0, v1, v4, v2 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->encode(Ljava/lang/CharSequence;Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;I)I
  .line 388
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 389
    filled-new-array { v2 }, [I
    move-result-object v7
  .line 390
    filled-new-array { v5 }, [I
    move-result-object v8
  .line 391
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v9
  .line 392
    sget-object v10, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->NONE:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    move v11, v2
  :L0
    if-ge v11, v9, :L26
  .line 394
    iget-object v12, v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->minPath:[[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    invoke-virtual { v10 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->ordinal()I
    move-result v13
    aget-object v12, v12, v13
    aget-object v12, v12, v11
  .line 395
    sget-object v13, Lcom/google/zxing/oned/Code128Writer$1;->$SwitchMap$com$google$zxing$oned$Code128Writer$MinimalEncoder$Latch:[I
    invoke-virtual { v12 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->ordinal()I
    move-result v14
    aget v13, v13, v14
    const/16 v14, 100
    const/16 v15, 101
    if-eq v13, v5, :L8
    if-eq v13, v3, :L5
    move/from16 v16, v2
    const/4 v2, 3
    if-eq v13, v2, :L2
    if-eq v13, v6, :L1
    goto :L12
  :L1
    const/16 v2, 98
  .line 409
    invoke-static { v4, v2, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
    goto :L12
  :L2
  .line 405
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-nez v11, :L3
    const/16 v10, 105
    goto :L4
  :L3
    const/16 v10, 99
  :L4
  .line 406
    invoke-static { v4, v10, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
    goto :L11
  :L5
    move/from16 v16, v2
  .line 401
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->B:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-nez v11, :L6
    const/16 v10, 104
    goto :L7
  :L6
    move v10, v14
  :L7
  .line 402
    invoke-static { v4, v10, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
    goto :L11
  :L8
    move/from16 v16, v2
  .line 397
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->A:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-nez v11, :L9
    const/16 v10, 103
    goto :L10
  :L9
    move v10, v15
  :L10
  .line 398
    invoke-static { v4, v10, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
  :L11
    move-object v10, v2
  :L12
  .line 412
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->C:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    const/16 v13, 102
    if-ne v10, v2, :L14
  .line 413
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v12, 241
    if-ne v2, v12, :L13
  .line 414
    invoke-static { v4, v13, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
    goto :L25
  :L13
    add-int/lit8 v2, v11, 2
  .line 416
    invoke-virtual { v1, v11, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    invoke-static { v4, v2, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
    add-int/lit8 v2, v11, 1
    if-ge v2, v9, :L25
    move v11, v2
    goto :L25
  :L14
  .line 424
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    packed-switch v2, :L27
  .line 443
    invoke-virtual { v1, v11 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    add-int/lit8 v14, v2, -32
    goto :L21
  :L15
  .line 435
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->A:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-ne v10, v2, :L16
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->SHIFT:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    if-ne v12, v2, :L17
  :L16
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->B:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-ne v10, v2, :L21
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->SHIFT:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    if-ne v12, v2, :L21
  :L17
    move v14, v15
    goto :L21
  :L18
    const/16 v14, 96
    goto :L21
  :L19
    const/16 v14, 97
    goto :L21
  :L20
    move v14, v13
  :L21
  .line 445
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->A:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-ne v10, v2, :L22
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->SHIFT:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    if-ne v12, v2, :L23
  :L22
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;->B:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Charset;
    if-ne v10, v2, :L24
    sget-object v2, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;->SHIFT:Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    if-ne v12, v2, :L24
  :L23
    if-gez v14, :L24
    add-int/lit8 v14, v14, 96
  :L24
  .line 450
    invoke-static { v4, v14, v7, v8, v11 }, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->addPattern(Ljava/util/Collection;I[I[II)V
  :L25
    add-int/2addr v11, v5
    move/from16 v2, v16
    goto/16 :L0
  :L26
    move/from16 v16, v2
    const/4 v1, 0
  .line 453
    move-object v2, v1
    check-cast v2, [[I
    iput-object v1, v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->memoizedCost:[[I
  .line 454
    move-object v2, v1
    check-cast v2, [[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
    iput-object v1, v0, Lcom/google/zxing/oned/Code128Writer$MinimalEncoder;->minPath:[[Lcom/google/zxing/oned/Code128Writer$MinimalEncoder$Latch;
  .line 455
    aget v1, v7, v16
    invoke-static { v4, v1 }, Lcom/google/zxing/oned/Code128Writer;->produceResult(Ljava/util/Collection;I)[Z
    move-result-object v1
    return-object v1
  :L27
  .packed-switch 241
    :L20
    :L19
    :L18
    :L15
  .end packed-switch
.end method

.method private static isDigit(C)Z
  .registers 2
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v0, 57
    if-gt p0, v0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method
