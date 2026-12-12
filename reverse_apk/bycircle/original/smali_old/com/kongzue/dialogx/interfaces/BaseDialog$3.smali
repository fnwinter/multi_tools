.class final Lcom/kongzue/dialogx/interfaces/BaseDialog$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/BaseDialog;->show(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "val$view"
    }
  .end annotation
  .registers 2
  .line 221
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 224
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->access$100()Ljava/lang/ref/WeakReference;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    if-ne v0, v1, :L0
  .line 225
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string/jumbo v1, "\u5df2\u5904\u4e8e\u663e\u793a\u72b6\u6001\uff0c\u8bf7\u52ff\u91cd\u590d\u6267\u884c show() \u6307\u4ee4\u3002"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 228
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
  .line 229
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L1
  .line 231
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->access$100()Ljava/lang/ref/WeakReference;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$3;->val$view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    return-void
.end method
