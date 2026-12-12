.class final Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils$NoLock;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/locks/Lock;
.source "TransformationUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "NoLock"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 634
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public lock()V
  .registers 1
    return-void
.end method

.method public lockInterruptibly()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .registers 1
    return-void
.end method

.method public newCondition()Ljava/util/concurrent/locks/Condition;
  .registers 3
  .line 664
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "Should not be called"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public tryLock()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public tryLock(JLjava/util/concurrent/TimeUnit;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .registers 4
    const/4 p1, 1
    return p1
.end method

.method public unlock()V
  .registers 1
    return-void
.end method
