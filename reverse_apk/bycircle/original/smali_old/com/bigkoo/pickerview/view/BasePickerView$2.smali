.class Lcom/bigkoo/pickerview/view/BasePickerView$2;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Animation$AnimationListener;
.source "BasePickerView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bigkoo/pickerview/view/BasePickerView;->dismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bigkoo/pickerview/view/BasePickerView;

.method constructor <init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
  .registers 2
  .line 182
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$2;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
  .registers 2
  .line 190
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$2;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-virtual { p1 }, Lcom/bigkoo/pickerview/view/BasePickerView;->dismissImmediately()V
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
  .registers 2
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
  .registers 2
    return-void
.end method
