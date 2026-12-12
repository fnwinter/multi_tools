.class final Lcom/kongzue/dialogx/util/WindowUtil$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WindowUtil.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/WindowUtil;->show(Landroid/app/Activity;Landroid/view/View;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$dialogView:Landroid/view/View;

.field final synthetic val$touchEnable:Z

.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      4112,
      4112
    }
    names = {
      "val$touchEnable",
      "val$dialogView",
      "val$activity"
    }
  .end annotation
  .registers 4
  .line 38
    iput-object p1, p0, Lcom/kongzue/dialogx/util/WindowUtil$1;->val$activity:Landroid/app/Activity;
    iput-object p2, p0, Lcom/kongzue/dialogx/util/WindowUtil$1;->val$dialogView:Landroid/view/View;
    iput-boolean p3, p0, Lcom/kongzue/dialogx/util/WindowUtil$1;->val$touchEnable:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 41
    iget-object v0, p0, Lcom/kongzue/dialogx/util/WindowUtil$1;->val$activity:Landroid/app/Activity;
    iget-object v1, p0, Lcom/kongzue/dialogx/util/WindowUtil$1;->val$dialogView:Landroid/view/View;
    iget-boolean v2, p0, Lcom/kongzue/dialogx/util/WindowUtil$1;->val$touchEnable:Z
    invoke-static { v0, v1, v2 }, Lcom/kongzue/dialogx/util/WindowUtil;->access$000(Landroid/app/Activity;Landroid/view/View;Z)V
    return-void
.end method
