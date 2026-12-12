.class Lcom/kongzue/dialogx/util/views/ProgressView$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ProgressView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/views/ProgressView;->warning()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/ProgressView;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 359
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView$6;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 362
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView$6;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v2, 16384
    invoke-direct { v1, v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    const/4 v2, 2
    invoke-static { v0, v2, v1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->access$200(Lcom/kongzue/dialogx/util/views/ProgressView;ILandroid/view/animation/Interpolator;)V
    return-void
.end method
