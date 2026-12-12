.class Lcom/luck/picture/lib/PictureSelectorFragment$3;
.super Lcom/luck/picture/lib/widget/TitleBar$OnTitleBarListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->initTitleBar()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 339
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/TitleBar$OnTitleBarListener;-><init>()V
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .line 354
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->isShowing()Z
    move-result v0
    if-eqz v0, :L0
  .line 355
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->dismiss()V
    goto :L1
  :L0
  .line 357
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onKeyBackFragmentFinish()V
  :L1
    return-void
.end method

.method public onShowAlbumPopWindow(Landroid/view/View;)V
  .registers 3
  .line 363
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->showAsDropDown(Landroid/view/View;)V
    return-void
.end method

.method public onTitleDoubleClick()V
  .registers 5
  .line 342
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$500(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isAutomaticTitleRecyclerTop:Z
    if-eqz v0, :L1
  .line 344
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$600(Lcom/luck/picture/lib/PictureSelectorFragment;)J
    move-result-wide v2
    sub-long/2addr v0, v2
    const/16 v2, 500
    int-to-long v2, v2
    cmp-long v0, v0, v2
    if-gez v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getItemCount()I
    move-result v0
    if-lez v0, :L0
  .line 345
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$700(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->scrollToPosition(I)V
    goto :L1
  :L0
  .line 347
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$602(Lcom/luck/picture/lib/PictureSelectorFragment;J)J
  :L1
    return-void
.end method
