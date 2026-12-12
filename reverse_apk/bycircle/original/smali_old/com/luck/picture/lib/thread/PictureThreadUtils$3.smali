.class Lcom/luck/picture/lib/thread/PictureThreadUtils$3;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/Executor;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils;->getGlobalDeliver()Ljava/util/concurrent/Executor;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1378
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public execute(Ljava/lang/Runnable;)V
  .registers 2
  .line 1381
    invoke-static { p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
