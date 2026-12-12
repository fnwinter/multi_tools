.class Lcom/blankj/utilcode/util/ThreadUtils$3;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/Executor;
.source "ThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ThreadUtils;->getGlobalDeliver()Ljava/util/concurrent/Executor;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1382
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public execute(Ljava/lang/Runnable;)V
  .registers 2
  .line 1385
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
