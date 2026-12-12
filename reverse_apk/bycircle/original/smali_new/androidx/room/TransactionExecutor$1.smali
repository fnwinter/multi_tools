.class Landroidx/room/TransactionExecutor$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TransactionExecutor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/room/TransactionExecutor;->execute(Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/TransactionExecutor;

.field final synthetic val$command:Ljava/lang/Runnable;

.method constructor <init>(Landroidx/room/TransactionExecutor;Ljava/lang/Runnable;)V
  .registers 3
  .line 43
    iput-object p1, p0, Landroidx/room/TransactionExecutor$1;->this$0:Landroidx/room/TransactionExecutor;
    iput-object p2, p0, Landroidx/room/TransactionExecutor$1;->val$command:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 47
    iget-object v0, p0, Landroidx/room/TransactionExecutor$1;->val$command:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 49
    iget-object v0, p0, Landroidx/room/TransactionExecutor$1;->this$0:Landroidx/room/TransactionExecutor;
    invoke-virtual { v0 }, Landroidx/room/TransactionExecutor;->scheduleNext()V
    return-void
  :L2
    move-exception v0
    iget-object v1, p0, Landroidx/room/TransactionExecutor$1;->this$0:Landroidx/room/TransactionExecutor;
    invoke-virtual { v1 }, Landroidx/room/TransactionExecutor;->scheduleNext()V
  .line 50
    throw v0
.end method
