.class Lcom/previewlibrary/view/BasePhotoFragment$6;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
.source "BasePhotoFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/view/BasePhotoFragment;->initData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/view/BasePhotoFragment;

.method constructor <init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
  .registers 2
  .line 231
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$6;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAlphaChange(I)V
  .registers 4
    const/16 v0, 255
    const/16 v1, 8
    if-ne p1, v0, :L1
  .line 235
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$6;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-static { v0 }, Lcom/previewlibrary/view/BasePhotoFragment;->access$000(Lcom/previewlibrary/view/BasePhotoFragment;)Lcom/previewlibrary/enitity/IThumbViewInfo;
    move-result-object v0
    invoke-interface { v0 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getVideoUrl()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 236
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 237
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$6;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    goto :L2
  :L0
  .line 239
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$6;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    goto :L2
  :L1
  .line 242
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$6;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L2
  .line 244
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$6;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->rootView:Landroid/view/View;
    int-to-float p1, p1
    const/high16 v1, 17279
    div-float/2addr p1, v1
    const/high16 v1, -256
    invoke-static { p1, v1 }, Lcom/previewlibrary/view/BasePhotoFragment;->getColorWithAlpha(FI)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method
