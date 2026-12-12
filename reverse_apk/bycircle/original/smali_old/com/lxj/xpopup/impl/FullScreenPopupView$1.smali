.class Lcom/lxj/xpopup/impl/FullScreenPopupView$1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "FullScreenPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/FullScreenPopupView;->doStatusBarColorTransform(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/FullScreenPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 82
    iput-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;->this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;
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
  .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;->this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    iput p1, v0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->currColor:I
  .line 86
    iget-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;->this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/impl/FullScreenPopupView;->postInvalidate()V
    return-void
.end method
