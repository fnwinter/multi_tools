.class Lcom/luck/picture/lib/PictureSelectorFragment$4;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;
.source "PictureSelectorFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorFragment;->initAlbumListPopWindow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 2
  .line 373
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismissPopupWindow()V
  .registers 3
  .line 383
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$1100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlySandboxDir:Z
    if-nez v0, :L0
  .line 384
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$1000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/TitleBar;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/TitleBar;->getImageArrow()Landroid/widget/ImageView;
    move-result-object v0
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/AnimUtils;->rotateArrow(Landroid/widget/ImageView;Z)V
  :L0
    return-void
.end method

.method public onShowPopupWindow()V
  .registers 3
  .line 376
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$900(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlySandboxDir:Z
    if-nez v0, :L0
  .line 377
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-static { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->access$1000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/TitleBar;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/TitleBar;->getImageArrow()Landroid/widget/ImageView;
    move-result-object v0
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/AnimUtils;->rotateArrow(Landroid/widget/ImageView;Z)V
  :L0
    return-void
.end method
