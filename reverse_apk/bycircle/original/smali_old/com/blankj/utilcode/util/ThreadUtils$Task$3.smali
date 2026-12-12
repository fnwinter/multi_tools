.class Lcom/blankj/utilcode/util/ThreadUtils$Task$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ThreadUtils$Task;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ThreadUtils$Task;

.field final synthetic val$result:Ljava/lang/Object;

.method constructor <init>(Lcom/blankj/utilcode/util/ThreadUtils$Task;Ljava/lang/Object;)V
  .registers 3
  .line 1238
    iput-object p1, p0, Lcom/blankj/utilcode/util/ThreadUtils$Task$3;->this$0:Lcom/blankj/utilcode/util/ThreadUtils$Task;
    iput-object p2, p0, Lcom/blankj/utilcode/util/ThreadUtils$Task$3;->val$result:Ljava/lang/Object;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 1241
    iget-object v0, p0, Lcom/blankj/utilcode/util/ThreadUtils$Task$3;->this$0:Lcom/blankj/utilcode/util/ThreadUtils$Task;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ThreadUtils$Task$3;->val$result:Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils$Task;->onSuccess(Ljava/lang/Object;)V
  .line 1242
    iget-object v0, p0, Lcom/blankj/utilcode/util/ThreadUtils$Task$3;->this$0:Lcom/blankj/utilcode/util/ThreadUtils$Task;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/ThreadUtils$Task;->onDone()V
    return-void
.end method
