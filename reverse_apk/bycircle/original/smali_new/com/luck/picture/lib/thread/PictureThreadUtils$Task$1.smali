.class Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;
.super Ljava/util/TimerTask;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;

.method constructor <init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .registers 2
  .line 1210
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 1213
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->isDone()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->access$400(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 1214
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->access$500(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 1215
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->access$400(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
    move-result-object v0
    invoke-interface { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;->onTimeout()V
  .line 1216
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->onDone()V
  :L0
    return-void
.end method
