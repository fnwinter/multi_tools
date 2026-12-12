.class Lcom/kongzue/dialogx/util/views/ProgressView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ProgressView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/util/views/ProgressView;->drawDoneMark(ILandroid/graphics/Canvas;)V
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
  .line 238
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView$3;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 241
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView$3;->this$0:Lcom/kongzue/dialogx/util/views/ProgressView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->performHapticFeedback(I)Z
    return-void
.end method
