.class public Lcom/baidu/bbalbscesium/k/b/b;
.super Ljava/lang/Object;
.implements Lcom/baidu/bbalbscesium/k/b/d;
.source ""

.field public final static b:I = 16

.field public final static c:I = 64

.field public final static d:I = 8

.field public final static e:I = 32

.field private final static f:[I

.field public final static g:I = 32

.field private final a:I

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 16
    new-array v0, v0, [B
    fill-array-data v0, :L0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/k/b/b;->c([B)[I
    move-result-object v0
    sput-object v0, Lcom/baidu/bbalbscesium/k/b/b;->f:[I
    return-void
  :L0
  .array-data 1
    101t
    120t
    112t
    97t
    110t
    100t
    32t
    51t
    50t
    45t
    98t
    121t
    116t
    101t
    32t
    107t
  .end array-data
.end method

.method public constructor <init>(I)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/baidu/bbalbscesium/k/b/b;->a:I
    return-void
.end method

.method private static a(II)I
  .registers 3
    shl-int v0, p0, p1
    neg-int p1, p1
    ushr-int/2addr p0, p1
    or-int/2addr p0, v0
    return p0
.end method

.method private a([B[BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/GeneralSecurityException;
    }
  .end annotation
  .registers 11
    invoke-virtual { p4 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    div-int/lit8 v1, v0, 64
    add-int/lit8 v2, v1, 1
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L2
    iget v4, p0, Lcom/baidu/bbalbscesium/k/b/b;->a:I
    add-int/2addr v4, v3
    invoke-virtual { p0, p1, p2, v4 }, Lcom/baidu/bbalbscesium/k/b/b;->a([B[BI)Ljava/nio/ByteBuffer;
    move-result-object v4
    const/16 v5, 64
    if-ne v3, v1, :L1
    rem-int/lit8 v5, v0, 64
  :L1
    invoke-static { p3, p4, v4, v5 }, Lcom/baidu/bbalbscesium/k/b/a;->a(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;I)V
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    return-void
.end method

.method static a([I)V
  .registers 17
    move-object/from16 v0, p0
    const/4 v1, 0
    move v2, v1
  :L0
    const/16 v3, 10
    if-ge v2, v3, :L1
    const/4 v4, 4
    const/16 v5, 8
    const/16 v6, 12
    invoke-static { v0, v1, v4, v5, v6 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    const/4 v7, 1
    const/4 v8, 5
    const/16 v9, 9
    const/16 v10, 13
    invoke-static { v0, v7, v8, v9, v10 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    const/4 v11, 2
    const/4 v12, 6
    const/16 v13, 14
    invoke-static { v0, v11, v12, v3, v13 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    const/4 v14, 3
    const/4 v15, 7
    const/16 v4, 11
    const/16 v9, 15
    invoke-static { v0, v14, v15, v4, v9 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    invoke-static { v0, v1, v8, v3, v9 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    invoke-static { v0, v7, v12, v4, v6 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    invoke-static { v0, v11, v15, v5, v10 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    const/16 v3, 9
    const/4 v4, 4
    invoke-static { v0, v14, v4, v3, v13 }, Lcom/baidu/bbalbscesium/k/b/b;->a([IIIII)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-void
.end method

.method static a([IIIII)V
  .registers 7
    aget v0, p0, p1
    aget v1, p0, p2
    add-int/2addr v0, v1
    aput v0, p0, p1
    aget v1, p0, p4
    xor-int/2addr v0, v1
    const/16 v1, 16
    invoke-static { v0, v1 }, Lcom/baidu/bbalbscesium/k/b/b;->a(II)I
    move-result v0
    aput v0, p0, p4
    aget v1, p0, p3
    add-int/2addr v1, v0
    aput v1, p0, p3
    aget v0, p0, p2
    xor-int/2addr v0, v1
    const/16 v1, 12
    invoke-static { v0, v1 }, Lcom/baidu/bbalbscesium/k/b/b;->a(II)I
    move-result v0
    aput v0, p0, p2
    aget v1, p0, p1
    add-int/2addr v1, v0
    aput v1, p0, p1
    aget p1, p0, p4
    xor-int/2addr p1, v1
    const/16 v0, 8
    invoke-static { p1, v0 }, Lcom/baidu/bbalbscesium/k/b/b;->a(II)I
    move-result p1
    aput p1, p0, p4
    aget p4, p0, p3
    add-int/2addr p4, p1
    aput p4, p0, p3
    aget p1, p0, p2
    xor-int/2addr p1, p4
    const/4 p3, 7
    invoke-static { p1, p3 }, Lcom/baidu/bbalbscesium/k/b/b;->a(II)I
    move-result p1
    aput p1, p0, p2
    return-void
.end method

.method static a([I[I)V
  .registers 5
    sget-object v0, Lcom/baidu/bbalbscesium/k/b/b;->f:[I
    array-length v1, v0
    const/4 v2, 0
    invoke-static { v0, v2, p0, v2, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    array-length v0, v0
    const/16 v1, 8
    invoke-static { p1, v2, p0, v0, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
.end method

.method static c([B)[I
  .registers 2
    invoke-static { p0 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p0
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { p0, v0 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/nio/IntBuffer;->remaining()I
    move-result v0
    new-array v0, v0, [I
    invoke-virtual { p0, v0 }, Ljava/nio/IntBuffer;->get([I)Ljava/nio/IntBuffer;
    return-object v0
.end method

.method a()I
  .registers 2
    const/16 v0, 12
    return v0
.end method

.method a([B[BI)Ljava/nio/ByteBuffer;
  .registers 7
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/k/b/b;->c([B)[I
    move-result-object p1
    invoke-static { p2 }, Lcom/baidu/bbalbscesium/k/b/b;->c([B)[I
    move-result-object p2
    invoke-virtual { p0, p1, p2, p3 }, Lcom/baidu/bbalbscesium/k/b/b;->a([I[II)[I
    move-result-object p1
    invoke-virtual { p1 }, [I->clone()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, [I
    invoke-static { p2 }, Lcom/baidu/bbalbscesium/k/b/b;->a([I)V
    const/4 p3, 0
    move v0, p3
  :L0
    array-length v1, p1
    if-ge v0, v1, :L1
    aget v1, p1, v0
    aget v2, p2, v0
    add-int/2addr v1, v2
    aput v1, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    const/16 p2, 64
    invoke-static { p2 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object p2
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { p2, v0 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;
    move-result-object v0
    const/16 v1, 16
    invoke-virtual { v0, p1, p3, v1 }, Ljava/nio/IntBuffer;->put([III)Ljava/nio/IntBuffer;
    return-object p2
.end method

.method a(Ljava/nio/ByteBuffer;[B[B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/GeneralSecurityException;
    }
  .end annotation
  .registers 6
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result v1
    sub-int/2addr v0, v1
    array-length v1, p2
    if-lt v0, v1, :L1
    if-nez p3, :L0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result p3
    new-array p3, p3, [B
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    invoke-virtual { v0, p3 }, Ljava/util/Random;->nextBytes([B)V
  :L0
    invoke-virtual { p1, p3 }, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;
    invoke-static { }, Lcom/baidu/bbalbscesium/k/c/b;->b()[B
    move-result-object v0
    invoke-static { p2 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p2
    invoke-direct { p0, p3, v0, p1, p2 }, Lcom/baidu/bbalbscesium/k/b/b;->a([B[BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    return-void
  :L1
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "data output is too small"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method a(Ljava/nio/ByteBuffer;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/GeneralSecurityException;
    }
  .end annotation
  .registers 5
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result v1
    if-lt v0, v1, :L0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result v0
    new-array v0, v0, [B
    invoke-virtual { p1, v0 }, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v1
    invoke-static { v1 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v1
    invoke-static { }, Lcom/baidu/bbalbscesium/k/c/b;->a()[B
    move-result-object v2
    invoke-direct { p0, v0, v2, v1, p1 }, Lcom/baidu/bbalbscesium/k/b/b;->a([B[BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    invoke-virtual { v1 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object p1
    return-object p1
  :L0
    new-instance p1, Ljava/security/GeneralSecurityException;
    const-string v0, "data too short"
    invoke-direct { p1, v0 }, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public a([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/GeneralSecurityException;
    }
  .end annotation
  .registers 2
    invoke-static { p1 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/k/b/b;->a(Ljava/nio/ByteBuffer;)[B
    move-result-object p1
    return-object p1
.end method

.method public a([B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/GeneralSecurityException;
    }
  .end annotation
  .registers 6
    array-length v0, p1
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result v1
    const v2, 2147483647
    sub-int/2addr v2, v1
    if-gt v0, v2, :L0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result v0
    array-length v1, p1
    add-int/2addr v0, v1
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual { p0, v0, p1, p2 }, Lcom/baidu/bbalbscesium/k/b/b;->a(Ljava/nio/ByteBuffer;[B[B)V
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object p1
    return-object p1
  :L0
    new-instance p1, Ljava/security/GeneralSecurityException;
    const-string p2, "data too long"
    invoke-direct { p1, p2 }, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method a([I[II)[I
  .registers 6
    array-length v0, p1
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/b/b;->a()I
    move-result v1
    div-int/lit8 v1, v1, 4
    if-ne v0, v1, :L0
    const/16 v0, 16
    new-array v0, v0, [I
    invoke-static { v0, p2 }, Lcom/baidu/bbalbscesium/k/b/b;->a([I[I)V
    const/16 p2, 12
    aput p3, v0, p2
    array-length p2, p1
    const/4 p3, 0
    const/16 v1, 13
    invoke-static { p1, p3, v0, v1, p2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v0
  :L0
    new-instance p2, Ljava/lang/IllegalArgumentException;
    array-length p1, p1
    mul-int/lit8 p1, p1, 32
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p3, "need 96-bit param, but got a %d-bit param"
    invoke-static { p3, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public b([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/GeneralSecurityException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    invoke-virtual { p0, p1, v0 }, Lcom/baidu/bbalbscesium/k/b/b;->a([B[B)[B
    move-result-object p1
    return-object p1
.end method
