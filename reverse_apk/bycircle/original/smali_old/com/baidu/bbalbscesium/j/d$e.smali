.class Lcom/baidu/bbalbscesium/j/d$e;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "e"
.end annotation

.field a:[B

.field b:B

.field c:[B

.method public constructor <init>([BB[B)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d$e;->a:[B
    iput-byte p2, p0, Lcom/baidu/bbalbscesium/j/d$e;->b:B
    iput-object p3, p0, Lcom/baidu/bbalbscesium/j/d$e;->c:[B
    return-void
.end method

.method public static a(Lcom/baidu/bbalbscesium/h$a;)Lcom/baidu/bbalbscesium/j/d$e;
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L5
  .registers 6
    const-string v0, "UTF-8"
    const/4 v1, 0
  :L0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->b()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;)[B
    move-result-object v2
    array-length v3, v2
    const/16 v4, 16
    if-le v3, v4, :L1
    return-object v1
  :L1
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->e()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v3
    const/4 v4, 0
    aget-byte v3, v3, v4
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->c()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :L2
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->c()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
    goto :L3
  :L2
    move-object p0, v1
  :L3
    new-instance v0, Lcom/baidu/bbalbscesium/j/d$e;
    invoke-direct { v0, v2, v3, p0 }, Lcom/baidu/bbalbscesium/j/d$e;-><init>([BB[B)V
  :L4
    return-object v0
  :L5
    return-object v1
.end method

.method public a()Lcom/baidu/bbalbscesium/h$a;
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 8
    const-string v0, "UTF-8"
    const/4 v1, 0
  :L0
    iget-object v2, p0, Lcom/baidu/bbalbscesium/j/d$e;->a:[B
    const-string v3, ""
    const/4 v4, 1
    invoke-static { v2, v3, v4 }, Lcom/baidu/bbalbscesium/m/c;->a([BLjava/lang/String;Z)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/String;
    iget-byte v5, p0, Lcom/baidu/bbalbscesium/j/d$e;->b:B
    new-array v4, v4, [B
    const/4 v6, 0
    aput-byte v5, v4, v6
    invoke-direct { v3, v4, v0 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    iget-object v4, p0, Lcom/baidu/bbalbscesium/j/d$e;->c:[B
    if-eqz v4, :L1
    new-instance v4, Ljava/lang/String;
    iget-object v5, p0, Lcom/baidu/bbalbscesium/j/d$e;->c:[B
    invoke-direct { v4, v5, v0 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    goto :L2
  :L1
    move-object v4, v1
  :L2
    invoke-static { v2, v3, v4 }, Lcom/baidu/bbalbscesium/h;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
  :L3
    return-object v0
  :L4
    return-object v1
.end method
