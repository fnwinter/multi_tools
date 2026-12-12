.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$17;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnCallbackListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->startZoomEffect(Lcom/luck/picture/lib/entity/LocalMedia;)V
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

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
  .registers 2
  .line 1190
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic onCall(Ljava/lang/Object;)V
  .registers 2
  .line 1190
    check-cast p1, [I
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$17;->onCall([I)V
    return-void
.end method

.method public onCall([I)V
  .registers 3
  .line 1193
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$17;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->access$2500(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;[I)V
    return-void
.end method
