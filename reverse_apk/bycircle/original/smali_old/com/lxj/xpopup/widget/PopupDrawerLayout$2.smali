.class Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopupDrawerLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/widget/PopupDrawerLayout;->open()V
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
  .line 304
    iput-object p1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 307
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v0, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->dragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v1, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v1, v1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    iget-object v2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v2, v2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->position:Lcom/lxj/xpopup/enums/PopupPosition;
    sget-object v3, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;
    const/4 v4, 0
    if-ne v2, v3, :L0
    move v2, v4
    goto :L1
  :L0
    iget-object v2, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v2, v2, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v2
    iget-object v3, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    iget-object v3, v3, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->mChild:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    sub-int/2addr v2, v3
  :L1
    invoke-virtual { v0, v1, v2, v4 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
  .line 308
    iget-object v0, p0, Lcom/lxj/xpopup/widget/PopupDrawerLayout$2;->this$0:Lcom/lxj/xpopup/widget/PopupDrawerLayout;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method
