.class Lcom/luck/picture/lib/magical/MagicalView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MagicalView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/magical/MagicalView;->backToMinWithoutView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/magical/MagicalView;

.method constructor <init>(Lcom/luck/picture/lib/magical/MagicalView;)V
  .registers 2
  .line 320
    iput-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$4;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 2
  .line 323
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$4;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-static { p1 }, Lcom/luck/picture/lib/magical/MagicalView;->access$1400(Lcom/luck/picture/lib/magical/MagicalView;)Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    move-result-object p1
    if-eqz p1, :L0
  .line 324
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$4;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-static { p1 }, Lcom/luck/picture/lib/magical/MagicalView;->access$1400(Lcom/luck/picture/lib/magical/MagicalView;)Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/luck/picture/lib/magical/OnMagicalViewCallback;->onMagicalViewFinish()V
  :L0
    return-void
.end method
