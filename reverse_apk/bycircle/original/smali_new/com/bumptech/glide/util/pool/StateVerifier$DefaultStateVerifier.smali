.class Lcom/bumptech/glide/util/pool/StateVerifier$DefaultStateVerifier;
.super Lcom/bumptech/glide/util/pool/StateVerifier;
.source "StateVerifier.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/util/pool/StateVerifier;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "DefaultStateVerifier"
.end annotation

.field private volatile isReleased:Z

.method constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 35
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/util/pool/StateVerifier;-><init>(Lcom/bumptech/glide/util/pool/StateVerifier$1;)V
    return-void
.end method

.method public setRecycled(Z)V
  .registers 2
  .line 46
    iput-boolean p1, p0, Lcom/bumptech/glide/util/pool/StateVerifier$DefaultStateVerifier;->isReleased:Z
    return-void
.end method

.method public throwIfRecycled()V
  .registers 3
  .line 39
    iget-boolean v0, p0, Lcom/bumptech/glide/util/pool/StateVerifier$DefaultStateVerifier;->isReleased:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 40
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Already released"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
