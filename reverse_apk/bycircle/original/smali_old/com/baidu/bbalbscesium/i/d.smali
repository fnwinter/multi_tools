.class Lcom/baidu/bbalbscesium/i/d;
.super Ljava/lang/Object;
.source ""

.field private final static a:Z = false

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a([B[BI)V
  .registers 5
    if-ltz p2, :L4
    if-eqz p0, :L3
    array-length v0, p0
    if-eqz v0, :L3
    if-eqz p1, :L2
    array-length v0, p1
    if-eqz v0, :L2
    array-length v0, p0
    array-length v1, p1
    if-lt v0, v1, :L1
    array-length v0, p1
    add-int/2addr v0, p2
    array-length v1, p0
    if-lt v1, v0, :L0
    array-length v0, p1
    const/4 v1, 0
    invoke-static { p1, v1, p0, p2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
  :L0
    new-instance p2, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "start should be less than:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length p0, p0
    array-length p1, p1
    sub-int/2addr p0, p1
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p2, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
  :L1
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "dst array length should be longer than:"
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length p1, p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "src array should not be null or empty"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "dst array should not be null or empty"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L4
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "start should be more than zero!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static a([BI)[B
  .registers 3
    if-eqz p0, :L1
    array-length v0, p0
    if-eqz v0, :L1
    if-ltz p1, :L0
    invoke-static { p0, p1 }, Ljava/util/Arrays;->copyOf([BI)[B
    move-result-object p0
    return-object p0
  :L0
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "length should be more than zero!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "original array should not be null or empty"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
