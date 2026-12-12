.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;
.super Lcom/luck/picture/lib/widget/TitleBar$OnTitleBarListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->initTitleBar()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
  .registers 2
  .line 732
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/TitleBar$OnTitleBarListener;-><init>()V
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .line 735
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-boolean v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->isExternalPreview:Z
    if-eqz v0, :L1
  .line 736
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$700(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewZoomEffect:Z
    if-eqz v0, :L0
  .line 737
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->magicalView:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/magical/MagicalView;->backToMin()V
    return-void
  :L0
  .line 739
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$800(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
    return-void
  :L1
  .line 742
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-boolean v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->isInternalBottomPreview:Z
    if-nez v0, :L2
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$900(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewZoomEffect:Z
    if-eqz v0, :L2
  .line 743
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->magicalView:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/magical/MagicalView;->backToMin()V
    return-void
  :L2
  .line 745
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$1000(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
    return-void
.end method
