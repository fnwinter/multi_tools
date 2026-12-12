.class Lcom/luck/picture/lib/magical/MagicalView$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MagicalView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/magical/MagicalView;->changeBackgroundViewAlpha(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/magical/MagicalView;

.field final synthetic val$isAlpha:Z

.method constructor <init>(Lcom/luck/picture/lib/magical/MagicalView;Z)V
  .registers 3
  .line 348
    iput-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$6;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    iput-boolean p2, p0, Lcom/luck/picture/lib/magical/MagicalView$6;->val$isAlpha:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .line 351
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$6;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/luck/picture/lib/magical/MagicalView;->access$1502(Lcom/luck/picture/lib/magical/MagicalView;Z)Z
  .line 352
    iget-boolean p1, p0, Lcom/luck/picture/lib/magical/MagicalView$6;->val$isAlpha:Z
    if-eqz p1, :L0
  .line 353
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$6;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-static { p1 }, Lcom/luck/picture/lib/magical/MagicalView;->access$1400(Lcom/luck/picture/lib/magical/MagicalView;)Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    move-result-object p1
    if-eqz p1, :L0
  .line 354
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$6;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-static { p1 }, Lcom/luck/picture/lib/magical/MagicalView;->access$1400(Lcom/luck/picture/lib/magical/MagicalView;)Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/luck/picture/lib/magical/OnMagicalViewCallback;->onMagicalViewFinish()V
  :L0
    return-void
.end method
