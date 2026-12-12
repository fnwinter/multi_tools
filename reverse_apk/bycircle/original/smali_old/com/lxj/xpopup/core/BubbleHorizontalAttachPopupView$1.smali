.class Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BubbleHorizontalAttachPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->doAttach()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;

.field final synthetic val$isRTL:Z

.method constructor <init>(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$isRTL"
    }
  .end annotation
  .registers 3
  .line 51
    iput-object p1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iput-boolean p2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->val$isRTL:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 54
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 56
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->val$isRTL:Z
    if-eqz v0, :L3
  .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-boolean v1, v0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    goto :L2
  :L1
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
  .line 58
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
  :L2
    neg-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationX:F
    goto :L6
  :L3
  .line 60
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->access$000(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;)Z
    move-result v1
    if-eqz v1, :L4
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    goto :L5
  :L4
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    add-float/2addr v1, v2
  :L5
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationX:F
  :L6
  .line 62
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget-object v1, v0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 16128
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->defaultOffsetY:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->translationY:F
  .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;->access$100(Lcom/lxj/xpopup/core/BubbleHorizontalAttachPopupView;)V
    return-void
.end method
