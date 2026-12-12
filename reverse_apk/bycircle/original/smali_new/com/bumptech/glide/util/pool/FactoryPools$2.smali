.class Lcom/bumptech/glide/util/pool/FactoryPools$2;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/util/pool/FactoryPools$Factory;
.source "FactoryPools.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bumptech/glide/util/pool/FactoryPools;->threadSafeList(I)Landroidx/core/util/Pools$Pool;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/util/pool/FactoryPools$Factory<",
    "Ljava/util/List<",
    "TT;>;>;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 88
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic create()Ljava/lang/Object;
  .registers 2
  .line 88
    invoke-virtual { p0 }, Lcom/bumptech/glide/util/pool/FactoryPools$2;->create()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public create()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 92
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method
