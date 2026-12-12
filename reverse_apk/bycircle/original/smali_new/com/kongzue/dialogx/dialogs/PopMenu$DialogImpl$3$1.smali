.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3$1;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/util/ObjectRunnable<",
    "Ljava/lang/Float;",
    ">;"
  }
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 341
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run(Ljava/lang/Float;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
  .line 344
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v0
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    return-void
.end method

.method public bridge synthetic run(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 341
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3$1;->run(Ljava/lang/Float;)V
    return-void
.end method
