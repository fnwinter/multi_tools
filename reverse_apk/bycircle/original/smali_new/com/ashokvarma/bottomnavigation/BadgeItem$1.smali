.class Lcom/ashokvarma/bottomnavigation/BadgeItem$1;
.super Ljava/lang/Object;
.implements Landroidx/core/view/ViewPropertyAnimatorListener;
.source "BadgeItem.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ashokvarma/bottomnavigation/BadgeItem;->hide(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ashokvarma/bottomnavigation/BadgeItem;

.method constructor <init>(Lcom/ashokvarma/bottomnavigation/BadgeItem;)V
  .registers 2
  .line 262
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem$1;->this$0:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/view/View;)V
  .registers 3
    const/16 v0, 8
  .line 275
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/View;)V
  .registers 3
    const/16 v0, 8
  .line 270
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method public onAnimationStart(Landroid/view/View;)V
  .registers 2
    return-void
.end method
