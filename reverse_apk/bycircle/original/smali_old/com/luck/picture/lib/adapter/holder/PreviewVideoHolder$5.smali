.class Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$5;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnPlayerListener;
.source "PreviewVideoHolder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
  .registers 2
  .line 177
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$5;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPlayerEnd()V
  .registers 2
  .line 195
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$5;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-static { v0 }, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->access$100(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
    return-void
.end method

.method public onPlayerError()V
  .registers 2
  .line 180
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$5;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-static { v0 }, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->access$100(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
    return-void
.end method

.method public onPlayerLoading()V
  .registers 3
  .line 190
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$5;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    iget-object v0, v0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->progress:Landroid/widget/ProgressBar;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
    return-void
.end method

.method public onPlayerReady()V
  .registers 2
  .line 185
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder$5;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    invoke-static { v0 }, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->access$200(Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;)V
    return-void
.end method
