.class Lcom/lxj/xpopup/impl/PartShadowPopupView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PartShadowPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->initPopupContent()V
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
  .line 54
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V
    return-void
.end method
