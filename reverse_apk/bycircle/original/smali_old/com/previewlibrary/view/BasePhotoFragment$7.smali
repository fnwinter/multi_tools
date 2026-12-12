.class Lcom/previewlibrary/view/BasePhotoFragment$7;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;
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
  .line 248
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$7;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTransformOut()V
  .registers 2
  .line 251
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$7;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-virtual { v0 }, Lcom/previewlibrary/view/BasePhotoFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/GPreviewActivity;
    invoke-virtual { v0 }, Lcom/previewlibrary/GPreviewActivity;->transformOut()V
    return-void
.end method
