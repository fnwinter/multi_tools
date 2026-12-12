.class Lcom/previewlibrary/view/BasePhotoFragment$5;
.super Ljava/lang/Object;
.implements Luk/co/senab2/photoview2/PhotoViewAttacher$OnPhotoTapListener;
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
  .line 216
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$5;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onOutsidePhotoTap()V
  .registers 1
    return-void
.end method

.method public onPhotoTap(Landroid/view/View;FF)V
  .registers 4
  .line 219
    iget-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$5;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object p1, p1, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { p1 }, Lcom/previewlibrary/wight/SmoothImageView;->checkMinScale()Z
    move-result p1
    if-eqz p1, :L0
  .line 220
    iget-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$5;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-virtual { p1 }, Lcom/previewlibrary/view/BasePhotoFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    check-cast p1, Lcom/previewlibrary/GPreviewActivity;
    invoke-virtual { p1 }, Lcom/previewlibrary/GPreviewActivity;->transformOut()V
  :L0
    return-void
.end method
