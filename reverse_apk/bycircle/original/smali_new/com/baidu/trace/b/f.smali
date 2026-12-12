.class public final Lcom/baidu/trace/b/f;
.super Ljava/lang/Object;

.field private final static a:[B

.method static constructor <clinit>()V
  .registers 1
    const-string v0, "0123456789abcdef"
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/b/f;->a:[B
    return-void
.end method

.method private static a(C)I
  .registers 2
    const/16 v0, 97
    if-lt p0, v0, :L1
    add-int/lit8 p0, p0, -87
  :L0
    and-int/lit8 p0, p0, 15
    return p0
  :L1
    const/16 v0, 65
    if-lt p0, v0, :L2
    add-int/lit8 p0, p0, -55
    goto :L0
  :L2
    add-int/lit8 p0, p0, -48
    goto :L0
.end method

.method public static a([B)I
  .registers 5
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    move v1, v0
  :L1
    array-length v2, p0
    if-ge v0, v2, :L2
    array-length v2, p0
    add-int/lit8 v2, v2, -1
    sub-int/2addr v2, v0
    aget-byte v2, p0, v2
    and-int/lit16 v2, v2, 255
    array-length v3, p0
    add-int/lit8 v3, v3, -1
    sub-int/2addr v3, v0
    mul-int/lit8 v3, v3, 8
    shl-int/2addr v2, v3
    add-int/2addr v1, v2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return v1
.end method

.method public static a(B)Ljava/lang/String;
  .registers 9
    shr-int/lit8 v0, p0, 7
    and-int/lit8 v0, v0, 1
    int-to-byte v0, v0
    shr-int/lit8 v1, p0, 6
    and-int/lit8 v1, v1, 1
    int-to-byte v1, v1
    shr-int/lit8 v2, p0, 5
    and-int/lit8 v2, v2, 1
    int-to-byte v2, v2
    shr-int/lit8 v3, p0, 4
    and-int/lit8 v3, v3, 1
    int-to-byte v3, v3
    shr-int/lit8 v4, p0, 3
    and-int/lit8 v4, v4, 1
    int-to-byte v4, v4
    shr-int/lit8 v5, p0, 2
    and-int/lit8 v5, v5, 1
    int-to-byte v5, v5
    shr-int/lit8 v6, p0, 1
    and-int/lit8 v6, v6, 1
    int-to-byte v6, v6
    and-int/lit8 p0, p0, 1
    int-to-byte p0, p0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static a([BI)S
  .registers 4
    const/4 p1, 0
    if-eqz p0, :L1
    const/4 v0, 2
    array-length v1, p0
    if-le v0, v1, :L0
    goto :L1
  :L0
    aget-byte p1, p0, p1
    shl-int/lit8 p1, p1, 8
    const/4 v0, 1
    aget-byte p0, p0, v0
    and-int/lit16 p0, p0, 255
    or-int/2addr p0, p1
    int-to-short p0, p0
    return p0
  :L1
    return p1
.end method

.method public static a(Ljava/lang/String;)[B
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    new-array p0, p0, [B
    return-object p0
  :L0
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    return-object p0
.end method

.method public static b([BI)J
  .registers 7
    const-wide/16 v0, 0
    if-eqz p0, :L2
    array-length p1, p0
    const/4 v2, 4
    if-le v2, p1, :L0
    goto :L2
  :L0
    const/4 p1, 0
  :L1
    if-ge p1, v2, :L2
    const/16 v3, 8
    shl-long/2addr v0, v3
    aget-byte v3, p0, p1
    and-int/lit16 v3, v3, 255
    int-to-long v3, v3
    or-long/2addr v0, v3
    add-int/lit8 p1, p1, 1
    goto :L1
  :L2
    return-wide v0
.end method

.method public static b([B)Ljava/lang/String;
  .registers 2
    if-nez p0, :L0
    const-string p0, ""
    return-object p0
  :L0
    new-instance v0, Ljava/lang/String;
    invoke-direct { v0, p0 }, Ljava/lang/String;-><init>([B)V
    return-object v0
.end method

.method public static b(Ljava/lang/String;)[B
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L5
  .registers 6
    const/4 v0, 6
    new-array v1, v0, [B
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L0
    goto :L5
  :L0
    const-string v2, ":"
    invoke-virtual { p0, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p0
    array-length v2, p0
    if-gt v0, v2, :L1
    goto :L2
  :L1
    array-length v0, p0
  :L2
    const/4 v2, 0
  :L3
    if-ge v2, v0, :L5
    aget-object v3, p0, v2
    const/16 v4, 16
    invoke-static { v3, v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v3
    int-to-byte v3, v3
    aput-byte v3, v1, v2
  :L4
    add-int/lit8 v2, v2, 1
    goto :L3
  :L5
    return-object v1
.end method

.method public static c([B)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 7
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
    const/4 v1, 0
    move v2, v1
  :L1
    array-length v3, p0
    const-string v4, ":"
    if-ge v2, v3, :L2
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 255
    invoke-static { v3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p0
    if-lez p0, :L5
  :L3
    invoke-virtual { v0, v4 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { v0, v1, p0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  :L4
    return-object p0
  :L5
    return-object v0
.end method

.method public static c(Ljava/lang/String;)[B
  .registers 7
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    new-array p0, v1, [B
    return-object p0
  :L0
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    div-int/lit8 v0, v0, 2
    new-array v2, v0, [B
    move v3, v1
  :L1
    if-ge v1, v0, :L2
    add-int/lit8 v4, v3, 1
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    add-int/lit8 v3, v3, 2
    invoke-virtual { p0, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-static { v5 }, Lcom/baidu/trace/b/f;->a(C)I
    move-result v5
    shl-int/lit8 v5, v5, 4
    invoke-static { v4 }, Lcom/baidu/trace/b/f;->a(C)I
    move-result v4
    or-int/2addr v4, v5
    int-to-byte v4, v4
    aput-byte v4, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    return-object v2
.end method

.method public static d([B)Ljava/lang/String;
  .registers 6
    if-nez p0, :L0
    const-string p0, ""
    return-object p0
  :L0
    array-length v0, p0
    mul-int/lit8 v0, v0, 2
    new-array v0, v0, [B
    const/4 v1, 0
  :L1
    array-length v2, p0
    if-ge v1, v2, :L2
    mul-int/lit8 v2, v1, 2
    sget-object v3, Lcom/baidu/trace/b/f;->a:[B
    aget-byte v4, p0, v1
    shr-int/lit8 v4, v4, 4
    and-int/lit8 v4, v4, 15
    aget-byte v4, v3, v4
    aput-byte v4, v0, v2
    add-int/lit8 v2, v2, 1
    aget-byte v4, p0, v1
    and-int/lit8 v4, v4, 15
    aget-byte v3, v3, v4
    aput-byte v3, v0, v2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, v0 }, Ljava/lang/String;-><init>([B)V
    return-object p0
.end method
