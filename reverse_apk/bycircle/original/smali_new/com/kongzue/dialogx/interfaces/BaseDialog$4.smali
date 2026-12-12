.class final Lcom/kongzue/dialogx/interfaces/BaseDialog$4;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ActivityRunnable;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/BaseDialog;->show(Landroid/app/Activity;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$baseDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      4112
    }
    names = {
      "val$view",
      "val$baseDialog"
    }
  .end annotation
  .registers 3
  .line 288
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$4;->val$baseDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    iput-object p2, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$4;->val$view:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 5
  .line 291
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$4;->val$baseDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    new-instance v1, Ljava/lang/ref/WeakReference;
    move-object v2, p1
    check-cast v2, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    invoke-direct { v1, v2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;->floatingWindowActivity:Ljava/lang/ref/WeakReference;
  .line 292
    invoke-virtual { p1 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout;
    if-nez p1, :L0
    return-void
  :L0
  .line 296
    new-instance v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$4$1;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog$4$1;-><init>(Lcom/kongzue/dialogx/interfaces/BaseDialog$4;Landroid/widget/FrameLayout;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method
