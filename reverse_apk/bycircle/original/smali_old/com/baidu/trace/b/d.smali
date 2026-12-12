.class public final Lcom/baidu/trace/b/d;
.super Ljava/lang/Object;

.field private static a:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private static a([BI)Ljava/lang/String;
  .registers 14
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 1
    invoke-static { p0, v1, p1 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v2
    add-int/lit8 v3, p1, 1
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "\n"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v4, 0
  :L0
    if-ge v4, v2, :L1
    const/4 v6, 6
    invoke-static { p0, v6, v3 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v6
    invoke-static { v6 }, Lcom/baidu/trace/b/f;->c([B)Ljava/lang/String;
    move-result-object v6
    add-int/lit8 v7, v3, 6
    invoke-static { p0, v1, v7 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v7
    invoke-static { v7 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v7
    add-int/lit8 v8, v3, 7
    invoke-static { p0, v1, v8 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v8
    invoke-static { v8 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v8
    add-int/lit8 v3, v3, 8
    invoke-static { p0, v8, v3 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/trace/b/f;->b([B)Ljava/lang/String;
    move-result-object v9
    add-int/2addr v3, v8
    invoke-static { p0, v1, v3 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v10
    invoke-static { v10 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v10
    add-int/2addr v3, v1
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v11, " "
    invoke-virtual { v6, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    sub-int/2addr v3, p1
    sput v3, Lcom/baidu/trace/b/d;->a:I
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method protected static a([B)V
  .registers 21
    move-object/from16 v0, p0
    if-eqz v0, :L8
    array-length v1, v0
    if-gtz v1, :L0
    goto/16 :L8
  :L0
    const/4 v1, 0
    aget-byte v2, v0, v1
    invoke-static { v2 }, Lcom/baidu/trace/b/f;->a(B)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 3
    const/4 v4, 4
    invoke-virtual { v2, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    const-string v5, "1"
    invoke-virtual { v3, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    const/4 v6, 1
    const-string v7, " "
    const/4 v8, 2
    if-eqz v3, :L3
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { v0, v6, v6 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v9
    invoke-virtual { v3, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v10
    const-string v11, "\n"
    invoke-virtual { v10, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v10, v1
    move v12, v8
  :L1
    if-ge v10, v9, :L2
    invoke-static { v0, v6, v12 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v13
    invoke-static { v13 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v13
    add-int/lit8 v12, v12, 1
    invoke-static { v0, v13, v12 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v14
    invoke-static { v14 }, Lcom/baidu/trace/b/f;->b([B)Ljava/lang/String;
    move-result-object v14
    add-int/2addr v12, v13
    invoke-static { v0, v8, v12 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v13
    invoke-static { v13, v1 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v13
    add-int/2addr v12, v8
    invoke-static { v0, v13, v12 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v15
    invoke-static { v15 }, Lcom/baidu/trace/b/f;->b([B)Ljava/lang/String;
    move-result-object v15
    add-int/2addr v12, v13
    invoke-virtual { v3, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v13
    invoke-virtual { v13, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v13
    invoke-virtual { v13, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v13
    invoke-virtual { v13, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v10, v10, 1
    goto :L1
  :L2
    add-int/lit8 v3, v12, -1
    sput v3, Lcom/baidu/trace/b/d;->a:I
    goto :L4
  :L3
    move v12, v8
  :L4
    const/4 v3, 5
    invoke-virtual { v2, v4, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v9, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :L5
    invoke-static { v0, v6, v12 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v9
    add-int/lit8 v10, v12, 1
    invoke-static { v0, v8, v10 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v10
    invoke-static { v10, v1 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v10
    add-int/lit8 v11, v12, 3
    invoke-static { v0, v6, v11 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v11
    invoke-static { v11, v1 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v11
    add-int/lit8 v13, v12, 4
    invoke-static { v0, v8, v13 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v13
    invoke-static { v13, v1 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v13
    add-int/lit8 v14, v12, 6
    invoke-static { v0, v8, v14 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v14
    invoke-static { v14, v1 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v1
    add-int/lit8 v14, v12, 8
    invoke-static { v0, v4, v14 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v14
    invoke-static { v14, v4 }, Lcom/baidu/trace/b/f;->b([BI)J
    move-result-wide v14
    const-wide/32 v16, 600000
    div-long v14, v14, v16
    long-to-double v14, v14
    add-int/lit8 v8, v12, 12
    invoke-static { v0, v4, v8 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v8
    invoke-static { v8, v4 }, Lcom/baidu/trace/b/f;->b([BI)J
    move-result-wide v18
    div-long v3, v18, v16
    long-to-double v3, v3
    div-int/lit16 v13, v13, 360
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v11 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v13 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3, v4 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v14, v15 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    add-int/lit8 v12, v12, 16
  :L5
    const/4 v1, 6
    const/4 v3, 5
    invoke-virtual { v2, v3, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
    invoke-static { v0, v12 }, Lcom/baidu/trace/b/d;->a([BI)Ljava/lang/String;
    sget v3, Lcom/baidu/trace/b/d;->a:I
    add-int/2addr v12, v3
  :L6
    const/4 v3, 7
    invoke-virtual { v2, v1, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
    invoke-static { v0, v6, v12 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v1
    add-int/lit8 v4, v12, 1
    invoke-static { v0, v6, v4 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v4
    add-int/lit8 v6, v12, 2
    const/4 v8, 2
    invoke-static { v0, v8, v6 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v6
    invoke-static { v6 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v6
    add-int/lit8 v9, v12, 4
    invoke-static { v0, v8, v9 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v9
    add-int/lit8 v10, v12, 6
    invoke-static { v0, v8, v10 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v10
    invoke-static { v10 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v10
    add-int/lit8 v11, v12, 8
    invoke-static { v0, v8, v11 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v11
    invoke-static { v11 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v11
    add-int/lit8 v13, v12, 10
    invoke-static { v0, v8, v13 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v13
    invoke-static { v13 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v13
    add-int/lit8 v14, v12, 12
    invoke-static { v0, v8, v14 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v14
    invoke-static { v14 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v14
    add-int/lit8 v15, v12, 14
    invoke-static { v0, v8, v15 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v15
    invoke-static { v15 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v15
    add-int/lit8 v3, v12, 16
    invoke-static { v0, v8, v3 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v3
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v11 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v13 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v15 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    add-int/lit8 v12, v12, 18
  :L7
    const/16 v1, 8
    const/4 v3, 7
    invoke-virtual { v2, v3, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
    invoke-static { v0, v12 }, Lcom/baidu/trace/b/d;->b([BI)Ljava/lang/String;
  :L8
    return-void
.end method

.method private static a([BII)[B
  .registers 6
    const/4 v0, 0
    if-eqz p0, :L3
    array-length v1, p0
    if-lez v1, :L3
    if-lez p1, :L3
    if-gez p2, :L0
    goto :L3
  :L0
    new-array v1, p1, [B
  :L1
    if-ge v0, p1, :L2
    array-length v2, p0
    if-ge p2, v2, :L2
    aget-byte v2, p0, p2
    aput-byte v2, v1, v0
    add-int/lit8 v0, v0, 1
    add-int/lit8 p2, p2, 1
    goto :L1
  :L2
    return-object v1
  :L3
    new-array p0, v0, [B
    return-object p0
.end method

.method private static b([BI)Ljava/lang/String;
  .registers 11
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 1
    invoke-static { p0, v1, p1 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v2
    add-int/lit8 v3, p1, 1
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "\n"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v4, 0
  :L0
    if-ge v4, v2, :L1
    const/4 v6, 6
    invoke-static { p0, v6, v3 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v6
    invoke-static { v6 }, Lcom/baidu/trace/b/f;->c([B)Ljava/lang/String;
    move-result-object v6
    add-int/lit8 v7, v3, 6
    invoke-static { p0, v1, v7 }, Lcom/baidu/trace/b/d;->a([BII)[B
    move-result-object v7
    invoke-static { v7 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v7
    add-int/lit8 v3, v3, 7
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, " "
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    sub-int/2addr v3, p1
    sput v3, Lcom/baidu/trace/b/d;->a:I
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
