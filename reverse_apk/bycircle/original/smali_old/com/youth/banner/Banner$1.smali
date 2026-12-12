.class Lcom/youth/banner/Banner$1;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "Banner.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/youth/banner/Banner;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/youth/banner/Banner;

.method constructor <init>(Lcom/youth/banner/Banner;)V
  .registers 2
  .line 433
    iput-object p1, p0, Lcom/youth/banner/Banner$1;->this$0:Lcom/youth/banner/Banner;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V
    return-void
.end method

.method public onChanged()V
  .registers 3
  .line 436
    iget-object v0, p0, Lcom/youth/banner/Banner$1;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getItemCount()I
    move-result v0
    const/4 v1, 1
    if-gt v0, v1, :L0
  .line 437
    iget-object v0, p0, Lcom/youth/banner/Banner$1;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->stop()Lcom/youth/banner/Banner;
    goto :L1
  :L0
  .line 439
    iget-object v0, p0, Lcom/youth/banner/Banner$1;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->start()Lcom/youth/banner/Banner;
  :L1
  .line 441
    iget-object v0, p0, Lcom/youth/banner/Banner$1;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->setIndicatorPageChange()Lcom/youth/banner/Banner;
    return-void
.end method
