.class Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "PopupDrawerLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/widget/PopupDrawerLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

.method constructor <init>(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-direct { p0 }, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V
    return-void
.end method

.method private calcFraction(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "left",
      "dx"
    }
  .end annotation
  .registers 7
  .line 215
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->position:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    const/high16 v2, 16256
    if-ne v0, v1, :L0
  .line 216
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    add-int/2addr v1, p1
    int-to-float v1, v1
    mul-float/2addr v1, v2
    iget-object v3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v3, v3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v1, v3
    iput v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->fraction:F
  .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    neg-int v0, v0
    if-ne p1, v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
    sget-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;
    if-eq v0, v1, :L1
  .line 218
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    sget-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;
    iput-object v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
  .line 219
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object v0
    invoke-interface { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;->onClose()V
    goto :L1
  :L0
  .line 221
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->position:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Right:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne v0, v1, :L1
  .line 222
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result v1
    sub-int/2addr v1, p1
    int-to-float v1, v1
    mul-float/2addr v1, v2
    iget-object v3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v3, v3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v1, v3
    iput v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->fraction:F
  .line 223
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result v0
    if-ne p1, v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
    sget-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;
    if-eq v0, v1, :L1
  .line 224
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    sget-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;
    iput-object v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
  .line 225
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object v0
    invoke-interface { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;->onClose()V
  :L1
  .line 228
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object v0
    if-eqz v0, :L4
  .line 229
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget v1, v1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->fraction:F
    if-gez p2, :L2
    const/4 p2, 1
    goto :L3
  :L2
    const/4 p2, 0
  :L3
    invoke-interface { v0, p1, v1, p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;->onDrag(IFZ)V
  .line 230
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->fraction:F
    cmpl-float p1, p1, v2
    if-nez p1, :L4
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
    sget-object p2, Lcom/lxj/xpopup/enums/LayoutStatus;->Open:Lcom/lxj/xpopup/enums/LayoutStatus;
    if-eq p1, p2, :L4
  .line 231
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    sget-object p2, Lcom/lxj/xpopup/enums/LayoutStatus;->Open:Lcom/lxj/xpopup/enums/LayoutStatus;
    iput-object p2, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
  .line 232
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { p1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$100(Lcom/lxj/xpopup/widget/PopupDrawerLayout;)Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;
    move-result-object p1
    invoke-interface { p1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;->onOpen()V
  :L4
    return-void
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "child",
      "left",
      "dx"
    }
  .end annotation
  .registers 4
  .line 196
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->placeHolder:Landroid/view/View;
    if-ne p1, p3, :L0
    return p2
  :L0
  .line 197
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { p1, p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$000(Lcom/lxj/xpopup/widget/PopupDrawerLayout;I)I
    move-result p1
    return p1
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "child"
    }
  .end annotation
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "changedView",
      "left",
      "top",
      "dx",
      "dy"
    }
  .end annotation
  .registers 7
  .line 202
    invoke-super/range { p0 .. p5 }, Landroidx/customview/widget/ViewDragHelper$Callback;->onViewPositionChanged(Landroid/view/View;IIII)V
  .line 203
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->placeHolder:Landroid/view/View;
    if-ne p1, p3, :L0
  .line 204
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->placeHolder:Landroid/view/View;
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p2, p2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->placeHolder:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p2
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->placeHolder:Landroid/view/View;
    invoke-virtual { p3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p3
    const/4 p5, 0
    invoke-virtual { p1, p5, p5, p2, p3 }, Landroid/view/View;->layout(IIII)V
  .line 205
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p2, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getLeft()I
    move-result p2
    add-int/2addr p2, p4
    invoke-static { p1, p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->access$000(Lcom/lxj/xpopup/widget/PopupDrawerLayout;I)I
    move-result p1
  .line 206
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p2, p2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p3 }, Landroid/view/View;->getTop()I
    move-result p3
    iget-object p5, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p5, p5, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p5 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p5
    add-int/2addr p5, p1
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    invoke-virtual { p2, p1, p3, p5, v0 }, Landroid/view/View;->layout(IIII)V
  .line 207
    invoke-direct { p0, p1, p4 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->calcFraction(II)V
    goto :L1
  :L0
  .line 209
    invoke-direct { p0, p2, p4 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->calcFraction(II)V
  :L1
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "releasedChild",
      "xvel",
      "yvel"
    }
  .end annotation
  .registers 5
  .line 239
    invoke-super { p0, p1, p2, p3 }, Landroidx/customview/widget/ViewDragHelper$Callback;->onViewReleased(Landroid/view/View;FF)V
  .line 240
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->placeHolder:Landroid/view/View;
    if-ne p1, p3, :L1
    const/4 p3, 0
    cmpl-float p3, p2, p3
    if-nez p3, :L1
  .line 241
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-boolean p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->isDismissOnTouchOutside:Z
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->close()V
  :L0
    return-void
  :L1
  .line 244
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    if-ne p1, p3, :L2
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-boolean p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->isToLeft:Z
    if-eqz p3, :L2
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-boolean p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->canChildScrollLeft:Z
    if-nez p3, :L2
    const/high16 p3, -15366
    cmpg-float p3, p2, p3
    if-gez p3, :L2
  .line 245
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->close()V
    return-void
  :L2
  .line 251
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->position:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v0, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne p3, v0, :L6
    const/high16 p3, -15238
    cmpg-float p2, p2, p3
    if-gez p2, :L4
  .line 253
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p2, p2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p2
  :L3
    neg-int p2, p2
    goto :L9
  :L4
  .line 255
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p2, p2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p2
    neg-int p2, p2
    div-int/lit8 p2, p2, 2
  .line 256
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p3 }, Landroid/view/View;->getLeft()I
    move-result p3
    if-ge p3, p2, :L5
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p2, p2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p2
    goto :L3
  :L5
    const/4 p2, 0
    goto :L9
  :L6
    const/high16 p3, 17530
    cmpl-float p2, p2, p3
    if-lez p2, :L7
  .line 260
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result p2
    goto :L9
  :L7
  .line 262
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result p2
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p3
    div-int/lit8 p3, p3, 2
    sub-int/2addr p2, p3
  .line 263
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p3
    if-ge p3, p2, :L8
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result p2
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p3
    sub-int/2addr p2, p3
    goto :L9
  :L8
    iget-object p2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { p2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result p2
  :L9
  .line 266
    iget-object p3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p3, p3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    invoke-virtual { p3, v0, p2, p1 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
  .line 267
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "i"
    }
  .end annotation
  .registers 4
  .line 187
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-boolean p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->enableDrag:Z
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/4 p2, 1
    invoke-virtual { p1, p2 }, Landroidx/customview/widget/ViewDragHelper;->continueSettling(Z)Z
    move-result p1
    if-nez p1, :L0
    iget-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$1;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object p1, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->status:Lcom/lxj/xpopup/enums/LayoutStatus;
    sget-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;
    if-eq p1, v0, :L0
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    return p2
.end method
