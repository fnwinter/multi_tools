.class Lcom/lxj/xpopup/core/DrawerPopupView$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "DrawerPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/DrawerPopupView;->doStatusBarColorTransform(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 138
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$3;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 3
  .line 141
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$3;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    iput p1, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->currColor:I
  .line 142
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$3;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/DrawerPopupView;->postInvalidate()V
    return-void
.end method
