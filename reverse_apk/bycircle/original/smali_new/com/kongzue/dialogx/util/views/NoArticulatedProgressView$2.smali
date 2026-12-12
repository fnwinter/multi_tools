.class Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "NoArticulatedProgressView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->init(Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 119
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$2;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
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
  .line 122
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$2;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-static { v0, p1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->access$102(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;F)F
    return-void
.end method
