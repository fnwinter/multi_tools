.class Lcom/luck/picture/lib/PictureSelectorFragment$17;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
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
  .line 874
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onScrollFast()V
  .registers 3
  .line 877
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$4500(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->imageEngine:Lcom/luck/picture/lib/engine/ImageEngine;
    if-eqz v0, :L0
  .line 878
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$4600(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->imageEngine:Lcom/luck/picture/lib/engine/ImageEngine;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/luck/picture/lib/engine/ImageEngine;->pauseRequests(Landroid/content/Context;)V
  :L0
    return-void
.end method

.method public onScrollSlow()V
  .registers 3
  .line 884
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$4700(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->imageEngine:Lcom/luck/picture/lib/engine/ImageEngine;
    if-eqz v0, :L0
  .line 885
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$4800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->imageEngine:Lcom/luck/picture/lib/engine/ImageEngine;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/luck/picture/lib/engine/ImageEngine;->resumeRequests(Landroid/content/Context;)V
  :L0
    return-void
.end method
