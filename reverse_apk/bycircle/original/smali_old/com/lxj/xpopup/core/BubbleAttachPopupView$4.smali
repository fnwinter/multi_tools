.class Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BubbleAttachPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/BubbleAttachPopupView;->doAttach()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;

.field final synthetic val$isRTL:Z

.field final synthetic val$rect:Landroid/graphics/Rect;

.method constructor <init>(Lcom/lxj/xpopup/core/BubbleAttachPopupView;Landroid/graphics/Rect;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$isRTL",
      "val$rect"
    }
  .end annotation
  .registers 4
  .line 192
    iput-object p1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iput-object p2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iput-boolean p3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$isRTL:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 195
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    return-void
  :L0
  .line 197
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z
    if-eqz v0, :L1
  .line 198
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    int-to-float v3, v3
    add-float/2addr v1, v3
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v3 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v3, v2
    sub-float/2addr v1, v3
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    goto/16 :L5
  :L1
  .line 200
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$isRTL:Z
    if-eqz v0, :L3
  .line 201
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
    if-eqz v0, :L2
  .line 202
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/BubbleLayout;->getShadowRadius()I
    move-result v2
    sub-int/2addr v1, v2
    neg-int v1, v1
    int-to-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    goto :L5
  :L2
  .line 204
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    add-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/BubbleLayout;->getShadowRadius()I
    move-result v2
    add-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    sub-int/2addr v1, v2
    neg-int v1, v1
    int-to-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    goto :L5
  :L3
  .line 207
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
    if-eqz v0, :L4
  .line 208
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->right:I
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    add-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/BubbleLayout;->getShadowRadius()I
    move-result v2
    add-int/2addr v1, v2
    int-to-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    goto :L5
  :L4
  .line 210
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    add-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/BubbleLayout;->getShadowRadius()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
  :L5
  .line 215
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUpToTarget()Z
    move-result v0
    if-eqz v0, :L6
  .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetY:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationY:F
    goto :L7
  :L6
  .line 219
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetY:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    iput v1, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationY:F
  :L7
  .line 223
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowUpToTarget()Z
    move-result v0
    if-eqz v0, :L8
  .line 224
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    sget-object v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->BOTTOM:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLook(Lcom/lxj/xpopup/widget/BubbleLayout$Look;)V
    goto :L9
  :L8
  .line 226
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    sget-object v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->TOP:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLook(Lcom/lxj/xpopup/widget/BubbleLayout$Look;)V
  :L9
  .line 229
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z
    if-eqz v0, :L10
  .line 230
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookPositionCenter(Z)V
    goto/16 :L13
  :L10
  .line 232
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$isRTL:Z
    const/4 v1, 0
    if-eqz v0, :L12
  .line 233
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-boolean v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->isShowLeft:Z
    if-eqz v0, :L11
  .line 234
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v2, v2, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    neg-float v2, v2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->width()I
    move-result v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    int-to-float v3, v3
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget v3, v3, Lcom/lxj/xpopup/widget/BubbleLayout;->mLookWidth:I
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    add-float/2addr v2, v3
    float-to-int v2, v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookPosition(I)V
    goto :L13
  :L11
  .line 236
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v2
    div-int/lit8 v2, v2, 2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->defaultOffsetX:I
    sub-int/2addr v2, v3
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget v3, v3, Lcom/lxj/xpopup/widget/BubbleLayout;->mLookWidth:I
    div-int/lit8 v3, v3, 2
    add-int/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookPosition(I)V
    goto :L13
  :L12
  .line 239
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget-object v2, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->val$rect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->width()I
    move-result v3
    div-int/lit8 v3, v3, 2
    sub-int/2addr v2, v3
    int-to-float v2, v2
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v3, v3, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    iget v3, v3, Lcom/lxj/xpopup/widget/BubbleLayout;->mLookWidth:I
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    sub-float/2addr v2, v3
    float-to-int v2, v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/widget/BubbleLayout;->setLookPosition(I)V
  :L13
  .line 242
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->bubbleContainer:Lcom/lxj/xpopup/widget/BubbleLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/BubbleLayout;->invalidate()V
  .line 244
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v1, v1, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationX:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 245
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    iget v1, v1, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->translationY:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 246
    iget-object v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView$4;->this$0:Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/core/BubbleAttachPopupView;->initAndStartAnimation()V
    return-void
.end method
