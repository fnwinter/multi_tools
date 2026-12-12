.class Lcom/previewlibrary/view/BasePhotoFragment$8;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
.source "BasePhotoFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/view/BasePhotoFragment;->transformIn()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/view/BasePhotoFragment;

.method constructor <init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
  .registers 2
  .line 263
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$8;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTransformCompleted(Lcom/previewlibrary/wight/SmoothImageView$Status;)V
  .registers 3
  .line 266
    iget-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$8;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    iget-object p1, p1, Lcom/previewlibrary/view/BasePhotoFragment;->rootView:Landroid/view/View;
    const/high16 v0, -256
    invoke-virtual { p1, v0 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method
