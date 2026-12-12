.class Lcom/baidu/bbalbscesium/j/a$a;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/a;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Lcom/baidu/bbalbscesium/j/a;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public a(Lcom/baidu/bbalbscesium/j/a;Lcom/baidu/bbalbscesium/j/a;)I
  .registers 7
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/j/a;->b()J
    move-result-wide v0
    invoke-virtual { p2 }, Lcom/baidu/bbalbscesium/j/a;->b()J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-eqz v0, :L2
    if-lez v0, :L0
    const/4 p1, -1
    goto :L1
  :L0
    const/4 p1, 1
  :L1
    return p1
  :L2
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/j/a;->a()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2 }, Lcom/baidu/bbalbscesium/j/a;->a()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result p1
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
    check-cast p1, Lcom/baidu/bbalbscesium/j/a;
    check-cast p2, Lcom/baidu/bbalbscesium/j/a;
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/bbalbscesium/j/a$a;->a(Lcom/baidu/bbalbscesium/j/a;Lcom/baidu/bbalbscesium/j/a;)I
    move-result p1
    return p1
.end method
