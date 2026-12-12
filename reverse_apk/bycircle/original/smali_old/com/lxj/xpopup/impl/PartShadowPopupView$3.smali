.class Lcom/lxj/xpopup/impl/PartShadowPopupView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PartShadowPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 121
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 124
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-static { v0 }, Lcom/lxj/xpopup/impl/PartShadowPopupView;->access$000(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
  .line 125
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
    return-void
.end method
