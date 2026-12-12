.class Lcom/baidu/bbalbscesium/d$a;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source ""

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/baidu/bbalbscesium/d;->a(Landroid/content/Context;Landroid/content/Intent;Z)Ljava/util/List;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Lcom/baidu/bbalbscesium/c;",
    ">;"
  }
.end annotation

.field final synthetic a:Lcom/baidu/bbalbscesium/d;

.method constructor <init>(Lcom/baidu/bbalbscesium/d;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/bbalbscesium/d$a;->a:Lcom/baidu/bbalbscesium/d;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public a(Lcom/baidu/bbalbscesium/c;Lcom/baidu/bbalbscesium/c;)I
  .registers 5
    iget v0, p2, Lcom/baidu/bbalbscesium/c;->b:I
    iget v1, p1, Lcom/baidu/bbalbscesium/c;->b:I
    sub-int/2addr v0, v1
    if-nez v0, :L2
    iget-boolean v1, p1, Lcom/baidu/bbalbscesium/c;->d:Z
    if-eqz v1, :L0
    iget-boolean v1, p2, Lcom/baidu/bbalbscesium/c;->d:Z
    if-eqz v1, :L0
    const/4 p1, 0
    return p1
  :L0
    iget-boolean p1, p1, Lcom/baidu/bbalbscesium/c;->d:Z
    if-eqz p1, :L1
    const/4 p1, -1
    return p1
  :L1
    iget-boolean p1, p2, Lcom/baidu/bbalbscesium/c;->d:Z
    if-eqz p1, :L2
    const/4 p1, 1
    return p1
  :L2
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
    check-cast p1, Lcom/baidu/bbalbscesium/c;
    check-cast p2, Lcom/baidu/bbalbscesium/c;
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/bbalbscesium/d$a;->a(Lcom/baidu/bbalbscesium/c;Lcom/baidu/bbalbscesium/c;)I
    move-result p1
    return p1
.end method
