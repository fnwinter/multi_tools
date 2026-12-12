.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$24;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnCallbackListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->changeMagicalViewParams(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
    "[I>;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.field final synthetic val$position:I

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 1496
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$24;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iput p2, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$24;->val$position:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic onCall(Ljava/lang/Object;)V
  .registers 2
  .line 1496
    check-cast p1, [I
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$24;->onCall([I)V
    return-void
.end method

.method public onCall([I)V
  .registers 5
  .line 1499
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$24;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    const/4 v1, 0
    aget v1, p1, v1
    const/4 v2, 1
    aget p1, p1, v2
    iget v2, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$24;->val$position:I
    invoke-static { v0, v1, p1, v2 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$4200(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;III)V
    return-void
.end method
