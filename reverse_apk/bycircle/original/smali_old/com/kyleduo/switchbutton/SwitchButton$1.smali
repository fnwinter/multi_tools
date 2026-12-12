.class Lcom/kyleduo/switchbutton/SwitchButton$1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "SwitchButton.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kyleduo/switchbutton/SwitchButton;->init(Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kyleduo/switchbutton/SwitchButton;

.method constructor <init>(Lcom/kyleduo/switchbutton/SwitchButton;)V
  .registers 2
  .line 135
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton$1;->this$0:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 138
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton$1;->this$0:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-static { v0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->access$000(Lcom/kyleduo/switchbutton/SwitchButton;F)V
    return-void
.end method
