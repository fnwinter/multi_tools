.class Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory$1;
.super Ljava/lang/Thread;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;

.method constructor <init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;Ljava/lang/Runnable;Ljava/lang/String;)V
  .registers 4
  .line 1128
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    invoke-direct { p0, p2, p3 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 1132
    invoke-super { p0 }, Ljava/lang/Thread;->run()V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 1134
    const-string v1, "ThreadUtils"
    const-string v2, "Request threw uncaught throwable"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    return-void
.end method
