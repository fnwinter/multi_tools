.class Lcom/luck/picture/lib/magical/MagicalView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MagicalView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/magical/MagicalView;->beginShow(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/magical/MagicalView;

.method constructor <init>(Lcom/luck/picture/lib/magical/MagicalView;)V
  .registers 2
  .line 217
    iput-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$2;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 2
  .line 220
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView$2;->this$0:Lcom/luck/picture/lib/magical/MagicalView;
    invoke-static { p1 }, Lcom/luck/picture/lib/magical/MagicalView;->access$900(Lcom/luck/picture/lib/magical/MagicalView;)V
    return-void
.end method
