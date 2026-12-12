.class Lcom/kongzue/dialogx/dialogs/BottomMenu$1;
.super Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu;->onDialogShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 511
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$1;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;-><init>()V
    return-void
.end method

.method public down(Landroid/view/MotionEvent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "event"
    }
  .end annotation
  .registers 3
  .line 514
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$1;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v0
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$002(Lcom/kongzue/dialogx/dialogs/BottomMenu;F)F
    return-void
.end method
