.class Lcom/kongzue/dialogx/interfaces/OnBindView$1;
.super Ljava/lang/Thread;
.source "OnBindView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(IZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;

.field final synthetic val$layoutResId:I

.method constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$layoutResId"
    }
  .end annotation
  .registers 3
  .line 48
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iput p2, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->val$layoutResId:I
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L3 } :L2
  .registers 7
  .line 51
    invoke-super { p0 }, Ljava/lang/Thread;->run()V
  .line 52
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    monitor-enter v0
  :L0
  .line 53
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v2
    iget v3, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->val$layoutResId:I
    new-instance v4, Landroid/widget/RelativeLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v5
    invoke-direct { v4, v5 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0
    invoke-virtual { v2, v3, v4, v5 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v2
    iput-object v2, v1, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
  .line 54
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-static { v1 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->access$000(Lcom/kongzue/dialogx/interfaces/OnBindView;)Ljava/lang/Runnable;
    move-result-object v1
    if-eqz v1, :L1
  .line 55
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-static { v1 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->access$000(Lcom/kongzue/dialogx/interfaces/OnBindView;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-interface { v1 }, Ljava/lang/Runnable;->run()V
  .line 56
    iget-object v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->this$0:Lcom/kongzue/dialogx/interfaces/OnBindView;
    const/4 v2, 0
    invoke-static { v1, v2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->access$002(Lcom/kongzue/dialogx/interfaces/OnBindView;Ljava/lang/Runnable;)Ljava/lang/Runnable;
  :L1
  .line 58
    monitor-exit v0
    return-void
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
.end method
