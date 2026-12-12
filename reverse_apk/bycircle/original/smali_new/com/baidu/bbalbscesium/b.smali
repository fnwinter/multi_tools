.class public Lcom/baidu/bbalbscesium/b;
.super Ljava/lang/Object;
.implements Lcom/baidu/bbalbscesium/j/b$a;
.source ""

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public a()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/j/a;",
      ">;"
    }
  .end annotation
  .registers 3
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    new-instance v1, Lcom/baidu/bbalbscesium/j/d;
    invoke-direct { v1 }, Lcom/baidu/bbalbscesium/j/d;-><init>()V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    new-instance v1, Lcom/baidu/bbalbscesium/j/c;
    invoke-direct { v1 }, Lcom/baidu/bbalbscesium/j/c;-><init>()V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method
