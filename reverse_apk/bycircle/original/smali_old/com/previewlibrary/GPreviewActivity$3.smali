.class Lcom/previewlibrary/GPreviewActivity$3;
.super Ljava/lang/Object;
.implements Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
.source "GPreviewActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/GPreviewActivity;->transformOut()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/GPreviewActivity;

.method constructor <init>(Lcom/previewlibrary/GPreviewActivity;)V
  .registers 2
  .line 212
    iput-object p1, p0, Lcom/previewlibrary/GPreviewActivity$3;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTransformCompleted(Lcom/previewlibrary/wight/SmoothImageView$Status;)V
  .registers 3
  .line 215
    iget-object p1, p0, Lcom/previewlibrary/GPreviewActivity$3;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-virtual { p1 }, Lcom/previewlibrary/GPreviewActivity;->getViewPager()Lcom/previewlibrary/wight/PhotoViewPager;
    move-result-object p1
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->setEnabled(Z)V
  .line 216
    iget-object p1, p0, Lcom/previewlibrary/GPreviewActivity$3;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { p1 }, Lcom/previewlibrary/GPreviewActivity;->access$400(Lcom/previewlibrary/GPreviewActivity;)V
    return-void
.end method
