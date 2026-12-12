.class public Lcom/baidu/bbalbscesium/o/a;
.super Ljava/lang/Object;
.source ""

.field public final static d:Ljava/lang/String; = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567="

.field public final static e:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUV="

.field private a:Ljava/lang/String;

.field private b:Z

.field private c:Z

.method public constructor <init>(Ljava/lang/String;ZZ)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/bbalbscesium/o/a;->a:Ljava/lang/String;
    iput-boolean p2, p0, Lcom/baidu/bbalbscesium/o/a;->b:Z
    iput-boolean p3, p0, Lcom/baidu/bbalbscesium/o/a;->c:Z
    return-void
.end method

.method private static a(I)I
  .registers 4
    const/4 v0, 1
    if-eq p0, v0, :L4
    const/4 v1, 2
    const/4 v2, 4
    if-eq p0, v1, :L3
    const/4 v1, 3
    if-eq p0, v1, :L2
    if-eq p0, v2, :L1
    const/4 v0, 5
    if-eq p0, v0, :L0
    const/4 p0, -1
    return p0
  :L0
    const/4 p0, 0
    return p0
  :L1
    return v0
  :L2
    return v1
  :L3
    return v2
  :L4
    const/4 p0, 6
    return p0
.end method

.method private static b(I)I
  .registers 4
    if-eqz p0, :L4
    const/4 v0, 4
    const/4 v1, 1
    if-eq p0, v1, :L3
    const/4 v2, 3
    if-eq p0, v2, :L2
    if-eq p0, v0, :L1
    const/4 v0, 6
    if-eq p0, v0, :L0
    const/4 p0, -1
    return p0
  :L0
    return v1
  :L1
    const/4 p0, 2
    return p0
  :L2
    return v2
  :L3
    return v0
  :L4
    const/4 p0, 5
    return p0
.end method

.method public a([B)Ljava/lang/String;
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v2 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/4 v3, 0
    move v4, v3
  :L0
    array-length v5, v1
    const/4 v6, 4
    add-int/2addr v5, v6
    const/4 v7, 5
    div-int/2addr v5, v7
    if-ge v4, v5, :L10
    new-array v5, v7, [S
    move v8, v3
    move v9, v7
  :L1
    if-ge v8, v7, :L4
    mul-int/lit8 v10, v4, 5
    add-int/2addr v10, v8
    array-length v11, v1
    if-ge v10, v11, :L2
    aget-byte v10, v1, v10
    and-int/lit16 v10, v10, 255
    int-to-short v10, v10
    aput-short v10, v5, v8
    goto :L3
  :L2
    aput-short v3, v5, v8
    add-int/lit8 v9, v9, -1
  :L3
    add-int/lit8 v8, v8, 1
    goto :L1
  :L4
    invoke-static { v9 }, Lcom/baidu/bbalbscesium/o/a;->a(I)I
    move-result v7
    aget-short v8, v5, v3
    shr-int/lit8 v9, v8, 3
    and-int/lit8 v9, v9, 31
    int-to-byte v10, v9
    and-int/lit8 v8, v8, 7
    const/4 v9, 2
    shl-int/2addr v8, v9
    const/4 v11, 1
    aget-short v12, v5, v11
    shr-int/lit8 v13, v12, 6
    const/4 v14, 3
    and-int/2addr v13, v14
    or-int/2addr v8, v13
    int-to-byte v8, v8
    shr-int/lit8 v13, v12, 1
    and-int/lit8 v13, v13, 31
    int-to-byte v13, v13
    and-int/2addr v12, v11
    shl-int/2addr v12, v6
    aget-short v9, v5, v9
    shr-int/lit8 v15, v9, 4
    and-int/lit8 v15, v15, 15
    or-int/2addr v12, v15
    int-to-byte v15, v12
    and-int/lit8 v9, v9, 15
    shl-int/2addr v9, v11
    aget-short v12, v5, v14
    shr-int/lit8 v16, v12, 7
    and-int/lit8 v11, v16, 1
    or-int/2addr v9, v11
    int-to-byte v9, v9
    shr-int/lit8 v11, v12, 2
    and-int/lit8 v11, v11, 31
    int-to-byte v11, v11
    and-int/2addr v12, v14
    shl-int/2addr v12, v14
    aget-short v5, v5, v6
    shr-int/lit8 v6, v5, 5
    and-int/lit8 v6, v6, 7
    or-int/2addr v6, v12
    int-to-byte v6, v6
    and-int/lit8 v5, v5, 31
    int-to-byte v5, v5
    move/from16 v16, v11
    move v11, v8
    move v12, v13
    move v13, v15
    move v14, v9
    move/from16 v15, v16
    move/from16 v16, v6
    move/from16 v17, v5
    filled-new-array/range { v10 .. v17 }, [I
    move-result-object v5
    move v6, v3
  :L5
    const/16 v8, 8
    rsub-int/lit8 v9, v7, 8
    if-ge v6, v9, :L7
    iget-object v8, v0, Lcom/baidu/bbalbscesium/o/a;->a:Ljava/lang/String;
    aget v9, v5, v6
    invoke-virtual { v8, v9 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    iget-boolean v9, v0, Lcom/baidu/bbalbscesium/o/a;->c:Z
    if-eqz v9, :L6
    invoke-static { v8 }, Ljava/lang/Character;->toLowerCase(C)C
    move-result v8
  :L6
    invoke-virtual { v2, v8 }, Ljava/io/ByteArrayOutputStream;->write(I)V
    add-int/lit8 v6, v6, 1
    goto :L5
  :L7
    iget-boolean v5, v0, Lcom/baidu/bbalbscesium/o/a;->b:Z
    if-eqz v5, :L9
  :L8
    if-ge v9, v8, :L9
    const/16 v5, 61
    invoke-virtual { v2, v5 }, Ljava/io/ByteArrayOutputStream;->write(I)V
    add-int/lit8 v9, v9, 1
    goto :L8
  :L9
    add-int/lit8 v4, v4, 1
    goto/16 :L0
  :L10
    new-instance v1, Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/String;-><init>([B)V
    return-object v1
.end method

.method public a(Ljava/lang/String;)[B
  .catch Ljava/io/IOException; { :L12 .. :L13 } :L14
  .registers 22
    move-object/from16 v0, p0
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    invoke-virtual/range { p1 .. p1 }, Ljava/lang/String;->getBytes()[B
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0
    move v5, v4
  :L0
    if-ge v5, v3, :L2
    aget-byte v6, v2, v5
    int-to-char v6, v6
    invoke-static { v6 }, Ljava/lang/Character;->isWhitespace(C)Z
    move-result v7
    if-nez v7, :L1
    invoke-static { v6 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v6
    int-to-byte v6, v6
    invoke-virtual { v1, v6 }, Ljava/io/ByteArrayOutputStream;->write(I)V
  :L1
    add-int/lit8 v5, v5, 1
    goto :L0
  :L2
    iget-boolean v2, v0, Lcom/baidu/bbalbscesium/o/a;->b:Z
    const/16 v3, 61
    const/4 v5, 0
    const/16 v6, 8
    if-eqz v2, :L3
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v2
    rem-int/2addr v2, v6
    if-eqz v2, :L4
    return-object v5
  :L3
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v2
    rem-int/2addr v2, v6
    if-eqz v2, :L4
    invoke-virtual { v1, v3 }, Ljava/io/ByteArrayOutputStream;->write(I)V
    goto :L3
  :L4
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v2
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->reset()V
    new-instance v7, Ljava/io/DataOutputStream;
    invoke-direct { v7, v1 }, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    move v8, v4
  :L5
    array-length v9, v2
    div-int/2addr v9, v6
    if-ge v8, v9, :L15
    new-array v9, v6, [S
    move v10, v4
    move v11, v6
  :L6
    if-ge v10, v6, :L9
    mul-int/lit8 v12, v8, 8
    add-int/2addr v12, v10
    aget-byte v12, v2, v12
    int-to-char v13, v12
    if-ne v13, v3, :L7
    goto :L9
  :L7
    iget-object v13, v0, Lcom/baidu/bbalbscesium/o/a;->a:Ljava/lang/String;
    invoke-virtual { v13, v12 }, Ljava/lang/String;->indexOf(I)I
    move-result v12
    int-to-short v12, v12
    aput-short v12, v9, v10
    if-gez v12, :L8
    return-object v5
  :L8
    add-int/lit8 v11, v11, -1
    add-int/lit8 v10, v10, 1
    goto :L6
  :L9
    invoke-static { v11 }, Lcom/baidu/bbalbscesium/o/a;->b(I)I
    move-result v10
    if-gez v10, :L10
    return-object v5
  :L10
    aget-short v11, v9, v4
    const/4 v12, 3
    shl-int/2addr v11, v12
    const/4 v13, 1
    aget-short v14, v9, v13
    shr-int/lit8 v15, v14, 2
    or-int/2addr v11, v15
    and-int/2addr v14, v12
    const/4 v15, 6
    shl-int/2addr v14, v15
    const/16 v16, 2
    aget-short v17, v9, v16
    shl-int/lit8 v13, v17, 1
    or-int/2addr v13, v14
    aget-short v12, v9, v12
    shr-int/lit8 v14, v12, 4
    or-int/2addr v13, v14
    and-int/lit8 v12, v12, 15
    const/4 v14, 4
    shl-int/2addr v12, v14
    aget-short v14, v9, v14
    shr-int/lit8 v17, v14, 1
    and-int/lit8 v17, v17, 15
    or-int v12, v12, v17
    const/16 v17, 7
    shl-int/lit8 v14, v14, 7
    const/16 v18, 5
    aget-short v19, v9, v18
    shl-int/lit8 v16, v19, 2
    or-int v14, v14, v16
    aget-short v15, v9, v15
    shr-int/lit8 v16, v15, 3
    or-int v14, v14, v16
    and-int/lit8 v15, v15, 7
    shl-int/lit8 v15, v15, 5
    aget-short v9, v9, v17
    or-int/2addr v9, v15
    filled-new-array { v11, v13, v12, v14, v9 }, [I
    move-result-object v9
    move v11, v4
  :L11
    if-ge v11, v10, :L14
  :L12
    aget v12, v9, v11
    and-int/lit16 v12, v12, 255
    int-to-byte v12, v12
    invoke-virtual { v7, v12 }, Ljava/io/DataOutputStream;->writeByte(I)V
  :L13
    add-int/lit8 v11, v11, 1
    goto :L11
  :L14
    add-int/lit8 v8, v8, 1
    goto :L5
  :L15
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v1
    return-object v1
.end method
