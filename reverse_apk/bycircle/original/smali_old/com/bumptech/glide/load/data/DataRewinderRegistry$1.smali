.class Lcom/bumptech/glide/load/data/DataRewinderRegistry$1;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataRewinder$Factory;
.source "DataRewinderRegistry.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/data/DataRewinderRegistry;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataRewinder$Factory<",
    "Ljava/lang/Object;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build(Ljava/lang/Object;)Lcom/bumptech/glide/load/data/DataRewinder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      ")",
      "Lcom/bumptech/glide/load/data/DataRewinder<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 19
    new-instance v0, Lcom/bumptech/glide/load/data/DataRewinderRegistry$DefaultRewinder;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/data/DataRewinderRegistry$DefaultRewinder;-><init>(Ljava/lang/Object;)V
    return-object v0
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 25
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "Not implemented"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
