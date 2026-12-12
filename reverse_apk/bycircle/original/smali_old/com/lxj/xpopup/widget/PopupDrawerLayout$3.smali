.class Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopupDrawerLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/widget/PopupDrawerLayout;->close()V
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
  .line 319
    iput-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 322
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->abort()V
  .line 323
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v1, v1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    iget-object v2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v2, v2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->position:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v3, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    if-ne v2, v3, :L0
    iget-object v2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v2, v2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    neg-int v2, v2
    goto :L1
  :L0
    iget-object v2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->getMeasuredWidth()I
    move-result v2
  :L1
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
  .line 324
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$3;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method
