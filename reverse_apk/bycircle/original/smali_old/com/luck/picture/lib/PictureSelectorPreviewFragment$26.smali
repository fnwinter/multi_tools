.class Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnCallbackListener;
.source "PictureSelectorPreviewFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->getImageRealSizeFromMedia(Lcom/luck/picture/lib/entity/LocalMedia;ZLcom/luck/picture/lib/interfaces/OnCallbackListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
    "Lcom/luck/picture/lib/entity/MediaExtraInfo;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;

.field final synthetic val$call:Lcom/luck/picture/lib/interfaces/OnCallbackListener;

.field final synthetic val$media:Lcom/luck/picture/lib/entity/LocalMedia;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorPreviewFragment;Lcom/luck/picture/lib/entity/LocalMedia;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .line 1551
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->this$0:Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    iput-object p3, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$call:Lcom/luck/picture/lib/interfaces/OnCallbackListener;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCall(Lcom/luck/picture/lib/entity/MediaExtraInfo;)V
  .registers 4
  .line 1554
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getWidth()I
    move-result v0
    if-lez v0, :L0
  .line 1555
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getWidth()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setWidth(I)V
  :L0
  .line 1557
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getHeight()I
    move-result v0
    if-lez v0, :L1
  .line 1558
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/MediaExtraInfo;->getHeight()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setHeight(I)V
  :L1
  .line 1560
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$call:Lcom/luck/picture/lib/interfaces/OnCallbackListener;
    if-eqz p1, :L2
  .line 1561
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->val$media:Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getHeight()I
    move-result v1
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/luck/picture/lib/interfaces/OnCallbackListener;->onCall(Ljava/lang/Object;)V
  :L2
    return-void
.end method

.method public bridge synthetic onCall(Ljava/lang/Object;)V
  .registers 2
  .line 1551
    check-cast p1, Lcom/luck/picture/lib/entity/MediaExtraInfo;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment$26;->onCall(Lcom/luck/picture/lib/entity/MediaExtraInfo;)V
    return-void
.end method
