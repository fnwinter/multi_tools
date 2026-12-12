.class Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$6;
.super Landroid/view/ViewOutlineProvider;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->refreshView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 668
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "outline"
    }
  .end annotation
  .registers 9
  .line 671
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v4
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v5, p1, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p2
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Outline;->setRoundRect(IIIIF)V
    return-void
.end method
