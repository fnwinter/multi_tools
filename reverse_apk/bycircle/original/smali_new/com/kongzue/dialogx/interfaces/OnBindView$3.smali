.class Lcom/kongzue/dialogx/interfaces/OnBindView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "OnBindView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/OnBindView;->waitBind(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;

.field final synthetic val$dialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;

.field final synthetic val$parentView:Landroid/view/ViewGroup;

.method constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/ViewGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$parentView",
      "val$dialog"
    }
  .end annotation
  .registers 4
  .line 207
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iput-object p2, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->val$dialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    iput-object p3, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->val$parentView:Landroid/view/ViewGroup;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 210
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L1
  .line 211
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->val$dialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    if-nez v0, :L0
  .line 212
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->val$parentView:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;)V
    return-void
  :L0
  .line 214
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v2, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;->val$parentView:Landroid/view/ViewGroup;
    invoke-virtual { v1, v2, v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L1
    return-void
.end method
