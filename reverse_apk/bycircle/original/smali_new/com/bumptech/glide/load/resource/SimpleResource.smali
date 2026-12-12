.class public Lcom/bumptech/glide/load/resource/SimpleResource;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/Resource;
.source "SimpleResource.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "TT;>;"
  }
.end annotation

.field protected final data:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TT;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 2
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 19
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/SimpleResource;->data:Ljava/lang/Object;
    return-void
.end method

.method public final get()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/SimpleResource;->data:Ljava/lang/Object;
    return-object v0
.end method

.method public getResourceClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 26
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/SimpleResource;->data:Ljava/lang/Object;
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    return-object v0
.end method

.method public final getSize()I
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public recycle()V
  .registers 1
    return-void
.end method
