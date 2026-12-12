.class Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->cancel(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;

.method constructor <init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .registers 2
  .line 1271
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$5;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 1274
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$5;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->onCancel()V
  .line 1275
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$5;->this$0:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->onDone()V
    return-void
.end method
