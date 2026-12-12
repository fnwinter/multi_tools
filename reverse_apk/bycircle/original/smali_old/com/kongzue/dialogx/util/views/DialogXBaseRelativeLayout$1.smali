.class Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "DialogXBaseRelativeLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 160
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;->this$0:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 3
  .line 164
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;->this$0:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(Landroid/view/WindowInsets;)V
    return-void
.end method
