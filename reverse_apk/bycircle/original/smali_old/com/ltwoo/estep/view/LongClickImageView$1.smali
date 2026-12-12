.class Lcom/ltwoo/estep/view/LongClickImageView$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "LongClickImageView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/LongClickImageView;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/LongClickImageView;

.method constructor <init>(Lcom/ltwoo/estep/view/LongClickImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 44
    iput-object p1, p0, Lcom/ltwoo/estep/view/LongClickImageView$1;->this$0:Lcom/ltwoo/estep/view/LongClickImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 5
  .line 47
    new-instance p1, Ljava/lang/Thread;
    new-instance v0, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;
    iget-object v1, p0, Lcom/ltwoo/estep/view/LongClickImageView$1;->this$0:Lcom/ltwoo/estep/view/LongClickImageView;
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;-><init>(Lcom/ltwoo/estep/view/LongClickImageView;Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread-IA;)V
    invoke-direct { p1, v0 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { p1 }, Ljava/lang/Thread;->start()V
    const/4 p1, 1
    return p1
.end method
