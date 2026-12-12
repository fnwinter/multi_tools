.class Lcom/previewlibrary/wight/SmoothImageView$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmoothImageView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/wight/SmoothImageView;->startTransform()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/wight/SmoothImageView;

.method constructor <init>(Lcom/previewlibrary/wight/SmoothImageView;)V
  .registers 2
  .line 403
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .line 418
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { p1 }, Lcom/previewlibrary/wight/SmoothImageView;->access$200(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 419
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { p1 }, Lcom/previewlibrary/wight/SmoothImageView;->access$200(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
    move-result-object p1
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$300(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Status;
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;->onTransformCompleted(Lcom/previewlibrary/wight/SmoothImageView$Status;)V
  :L0
  .line 421
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { p1 }, Lcom/previewlibrary/wight/SmoothImageView;->access$300(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Status;
    move-result-object p1
    sget-object v0, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-ne p1, v0, :L1
  .line 422
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    sget-object v0, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_NORMAL:Lcom/previewlibrary/wight/SmoothImageView$Status;
    invoke-static { p1, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$302(Lcom/previewlibrary/wight/SmoothImageView;Lcom/previewlibrary/wight/SmoothImageView$Status;)Lcom/previewlibrary/wight/SmoothImageView$Status;
  :L1
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .line 406
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    sget v0, Lcom/previewlibrary/R$id;->item_image_key:I
    invoke-virtual { p1, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->getTag(I)Ljava/lang/Object;
    move-result-object p1
    if-eqz p1, :L0
  .line 407
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    sget v0, Lcom/previewlibrary/R$id;->item_image_key:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setTag(ILjava/lang/Object;)V
  .line 408
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$6;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { p1, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  :L0
    return-void
.end method
