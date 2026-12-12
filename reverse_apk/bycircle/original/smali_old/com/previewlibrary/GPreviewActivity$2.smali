.class Lcom/previewlibrary/GPreviewActivity$2;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "GPreviewActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/GPreviewActivity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/GPreviewActivity;

.method constructor <init>(Lcom/previewlibrary/GPreviewActivity;)V
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/previewlibrary/GPreviewActivity$2;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 3
  .line 187
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$2;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$200(Lcom/previewlibrary/GPreviewActivity;)Lcom/previewlibrary/wight/PhotoViewPager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 188
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$2;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$300(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
    move-result-object v0
    iget-object v1, p0, Lcom/previewlibrary/GPreviewActivity$2;->this$0:Lcom/previewlibrary/GPreviewActivity;
    iget v1, v1, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/view/BasePhotoFragment;
  .line 189
    invoke-virtual { v0 }, Lcom/previewlibrary/view/BasePhotoFragment;->transformIn()V
    return-void
.end method
