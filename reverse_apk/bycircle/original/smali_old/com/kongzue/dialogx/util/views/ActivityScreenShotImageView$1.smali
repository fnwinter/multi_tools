.class Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ActivityScreenShotImageView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->doScreenshotActivityAndZoom()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;

.field final synthetic val$contentView:Landroid/view/View;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$contentView"
    }
  .end annotation
  .registers 3
  .line 119
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;->this$0:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    iput-object p2, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;->val$contentView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 123
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;->this$0:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;->val$contentView:Landroid/view/View;
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->access$000(Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;Landroid/view/View;)V
  .line 124
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;->this$0:Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->access$102(Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;Z)Z
    return-void
.end method
