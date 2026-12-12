.class Lcom/baidu/lbsapi/auth/tracesdk/c$a;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/lbsapi/auth/tracesdk/c;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "a"
.end annotation

.method public static a([B)Ljava/lang/String;
  .registers 5
    const/16 v0, 16
    new-array v0, v0, [C
    fill-array-data v0, :L2
    new-instance v1, Ljava/lang/StringBuilder;
    array-length v2, p0
    shl-int/lit8 v2, v2, 1
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v2, 0
  :L0
    array-length v3, p0
    if-ge v2, v3, :L1
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 240
    shr-int/lit8 v3, v3, 4
    aget-char v3, v0, v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    aget-byte v3, p0, v2
    and-int/lit8 v3, v3, 15
    aget-char v3, v0, v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .array-data 2
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    65t 0t
    66t 0t
    67t 0t
    68t 0t
    69t 0t
    70t 0t
  .end array-data
.end method
