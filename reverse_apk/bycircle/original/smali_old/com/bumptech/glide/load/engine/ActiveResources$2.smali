.class Lcom/bumptech/glide/load/engine/ActiveResources$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ActiveResources.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bumptech/glide/load/engine/ActiveResources;-><init>(ZLjava/util/concurrent/Executor;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/load/engine/ActiveResources;

.method constructor <init>(Lcom/bumptech/glide/load/engine/ActiveResources;)V
  .registers 2
  .line 58
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/ActiveResources$2;->this$0:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 61
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources$2;->this$0:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/ActiveResources;->cleanReferenceQueue()V
    return-void
.end method
