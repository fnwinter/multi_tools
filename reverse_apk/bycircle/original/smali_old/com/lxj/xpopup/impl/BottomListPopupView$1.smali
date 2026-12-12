.class Lcom/lxj/xpopup/impl/BottomListPopupView$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BottomListPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/BottomListPopupView;->onCreate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 70
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 2
  .line 73
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->dismiss()V
    return-void
.end method
