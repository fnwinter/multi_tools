.class Lcom/previewlibrary/view/BasePhotoFragment$2;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/loader/MySimpleTarget;
.source "BasePhotoFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/view/BasePhotoFragment;->initView(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/view/BasePhotoFragment;

.method constructor <init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
  .registers 2
  .line 142
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLoadFailed(Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .line 158
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->loading:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 159
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    if-eqz p1, :L0
  .line 161
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { v0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method public onResourceReady()V
  .registers 4
  .line 146
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->loading:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 147
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-static { v0 }, Lcom/previewlibrary/view/BasePhotoFragment;->access$000(Lcom/previewlibrary/view/BasePhotoFragment;)Lcom/previewlibrary/enitity/IThumbViewInfo;
    move-result-object v0
    invoke-interface { v0 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getVideoUrl()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 148
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 149
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 150
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->alpha(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    const-wide/16 v1, 1000
    invoke-virtual { v0, v1, v2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
    goto :L1
  :L0
  .line 152
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$2;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object v0, v0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-void
.end method
