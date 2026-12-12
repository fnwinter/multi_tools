.class public final Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2;->invoke()Landroid/animation/ValueAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2",
    "Landroid/animation/AnimatorListenerAdapter;",
    "onAnimationCancel",
    "",
    "animation",
    "Landroid/animation/Animator;",
    "onAnimationEnd",
    "TabLayout_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
  .line 1888
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 4
    const-string v0, "animation"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1890
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout;->_onAnimateValue(F)V
  .line 1891
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;->onAnimationEnd(Landroid/animation/Animator;)V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
    const-string v0, "animation"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1895
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabLayout;->_onAnimateEnd()V
    return-void
.end method
