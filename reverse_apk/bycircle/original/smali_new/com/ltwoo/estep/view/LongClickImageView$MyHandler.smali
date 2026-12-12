.class Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;
.super Landroid/os/Handler;
.source "LongClickImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/LongClickImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "MyHandler"
.end annotation

.field private final ref:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/ltwoo/estep/view/LongClickImageView;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/ltwoo/estep/view/LongClickImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "button"
    }
  .end annotation
  .registers 3
  .line 73
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
  .line 74
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;->ref:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "msg"
    }
  .end annotation
  .registers 3
  .line 78
    invoke-super { p0, p1 }, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
  .line 79
    iget-object p1, p0, Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;->ref:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/view/LongClickImageView;
    if-eqz p1, :L0
  .line 80
    invoke-static { p1 }, Lcom/ltwoo/estep/view/LongClickImageView;->\u002d$$Nest$fgetrepeatListener(Lcom/ltwoo/estep/view/LongClickImageView;)Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 81
    invoke-static { p1 }, Lcom/ltwoo/estep/view/LongClickImageView;->\u002d$$Nest$fgetrepeatListener(Lcom/ltwoo/estep/view/LongClickImageView;)Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;
    move-result-object p1
    invoke-interface { p1 }, Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;->repeatAction()V
  :L0
    return-void
.end method
