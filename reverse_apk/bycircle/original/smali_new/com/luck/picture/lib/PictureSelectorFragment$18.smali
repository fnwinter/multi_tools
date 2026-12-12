.class Lcom/luck/picture/lib/PictureSelectorFragment$18;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->addRecyclerAction()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 889
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$18;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onScrollStateChanged(I)V
  .registers 3
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 898
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$18;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$5000(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    return-void
  :L0
    if-nez p1, :L1
  .line 900
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$18;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$5100(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  :L1
    return-void
.end method

.method public onScrolled(II)V
  .registers 3
  .line 892
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$18;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$4900(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    return-void
.end method
