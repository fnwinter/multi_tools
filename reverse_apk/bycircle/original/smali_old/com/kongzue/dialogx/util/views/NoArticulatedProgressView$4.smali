.class Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NoArticulatedProgressView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->warning()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;

.method constructor <init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 327
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 330
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->access$202(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;I)I
  .line 331
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    const/4 v1, 2
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->access$302(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;I)I
  .line 332
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v3, 16384
    invoke-direct { v2, v3 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-static { v0, v2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->access$402(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;Landroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
  .line 333
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;->this$0:Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->access$502(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;I)I
    return-void
.end method
