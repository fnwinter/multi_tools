.class Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;

.field final synthetic val$throwable:Ljava/lang/Throwable;

.method constructor <init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;Ljava/lang/Throwable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 1246
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    iput-object p2, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;->val$throwable:Ljava/lang/Throwable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 1249
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;->val$throwable:Ljava/lang/Throwable;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->onFail(Ljava/lang/Throwable;)V
  .line 1250
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->onDone()V
    return-void
.end method
