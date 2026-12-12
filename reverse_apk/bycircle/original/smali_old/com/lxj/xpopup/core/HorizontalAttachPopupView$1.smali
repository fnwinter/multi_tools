.class Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HorizontalAttachPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->doAttach()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;

.field final synthetic val$h:I

.field final synthetic val$isRTL:Z

.field final synthetic val$w:I

.method constructor <init>(Lcom/lxj/xpopup/core/HorizontalAttachPopupView;ZII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$h",
      "val$w",
      "val$isRTL"
    }
  .end annotation
  .registers 5
  .line 59
    iput-object p1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iput-boolean p2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->val$isRTL:Z
    iput p3, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->val$w:I
    iput p4, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->val$h:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 62
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->val$isRTL:Z
    if-eqz v0, :L2
  .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget-boolean v1, v0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    goto :L1
  :L0
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
  .line 64
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v2, v2, Landroid/graphics/PointF;->x:F
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
  :L1
    neg-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationX:F
    goto :L5
  :L2
  .line 66
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->access$000(Lcom/lxj/xpopup/core/HorizontalAttachPopupView;)Z
    move-result v1
    if-eqz v1, :L3
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->val$w:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    goto :L4
  :L3
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->x:F
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I
    int-to-float v2, v2
    add-float/2addr v1, v2
  :L4
    iput v1, v0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationX:F
  :L5
  .line 68
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget-object v1, v0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->val$h:I
    int-to-float v2, v2
    const/high16 v3, 16128
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    iput v1, v0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationY:F
  .line 69
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v1, v1, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationX:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 70
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    iget v1, v1, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->translationY:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 71
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView$1;->this$0:Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->initAndStartAnimation()V
    return-void
.end method
