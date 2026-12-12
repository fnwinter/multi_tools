.class Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory$1;
.super Ljava/lang/Thread;
.source "ThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;

.method constructor <init>(Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;Ljava/lang/Runnable;Ljava/lang/String;)V
  .registers 4
  .line 1132
    iput-object p1, p0, Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory$1;->this$0:Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;
    invoke-direct { p0, p2, p3 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 1136
    invoke-super { p0 }, Ljava/lang/Thread;->run()V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 1138
    const-string v1, "ThreadUtils"
    const-string v2, "Request threw uncaught throwable"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    return-void
.end method
