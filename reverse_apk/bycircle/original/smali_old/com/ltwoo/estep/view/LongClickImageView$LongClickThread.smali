.class Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LongClickImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/LongClickImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "LongClickThread"
.end annotation

.field private num:I

.field final synthetic this$0:Lcom/ltwoo/estep/view/LongClickImageView;

.method private constructor <init>(Lcom/ltwoo/estep/view/LongClickImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 55
    iput-object p1, p0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;->this$0:Lcom/ltwoo/estep/view/LongClickImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/ltwoo/estep/view/LongClickImageView;Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread-IA;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;-><init>(Lcom/ltwoo/estep/view/LongClickImageView;)V
    return-void
.end method

.method public run()V
  .registers 5
  :L0
  .line 59
    iget-object v0, p0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;->this$0:Lcom/ltwoo/estep/view/LongClickImageView;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/LongClickImageView;->isPressed()Z
    move-result v0
    if-eqz v0, :L2
  .line 60
    iget v0, p0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;->num:I
    const/4 v1, 1
    add-int/2addr v0, v1
    iput v0, p0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;->num:I
  .line 61
    rem-int/lit8 v0, v0, 5
    if-nez v0, :L1
  .line 62
    iget-object v0, p0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;->this$0:Lcom/ltwoo/estep/view/LongClickImageView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LongClickImageView;->\u002d$$Nest$fgethandler(Lcom/ltwoo/estep/view/LongClickImageView;)Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;->sendEmptyMessage(I)Z
  :L1
  .line 64
    iget-object v0, p0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;->this$0:Lcom/ltwoo/estep/view/LongClickImageView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LongClickImageView;->\u002d$$Nest$fgetintervalTime(Lcom/ltwoo/estep/view/LongClickImageView;)J
    move-result-wide v0
    const-wide/16 v2, 5
    div-long/2addr v0, v2
    invoke-static { v0, v1 }, Landroid/os/SystemClock;->sleep(J)V
    goto :L0
  :L2
    return-void
.end method
