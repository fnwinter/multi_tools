.class Lcom/kongzue/dialogx/util/views/ProgressView$1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "ProgressView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/views/ProgressView;->init(Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/ProgressView;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 115
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView$1;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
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
  .line 118
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView$1;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-static { v0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->access$002(Lcom/kongzue/dialogx/util/views/ProgressView;F)F
  .line 119
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView$1;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->invalidate()V
    return-void
.end method
