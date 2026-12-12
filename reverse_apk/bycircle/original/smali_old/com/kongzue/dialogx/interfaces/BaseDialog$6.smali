.class final Lcom/kongzue/dialogx/interfaces/BaseDialog$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/BaseDialog;->dismiss(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$dialogView:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "val$dialogView"
    }
  .end annotation
  .registers 2
  .line 380
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;->val$dialogView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 383
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;->val$dialogView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;->val$dialogView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/view/ViewGroup;
    if-nez v0, :L0
    goto :L1
  :L0
  .line 389
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;->val$dialogView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;->val$dialogView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    goto :L3
  :L1
  .line 384
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->access$100()Ljava/lang/ref/WeakReference;
    move-result-object v0
    if-nez v0, :L2
    return-void
  :L2
  .line 387
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->access$100()Ljava/lang/ref/WeakReference;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/BaseDialog$6;->val$dialogView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
  :L3
  .line 391
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->access$200()V
    return-void
.end method
