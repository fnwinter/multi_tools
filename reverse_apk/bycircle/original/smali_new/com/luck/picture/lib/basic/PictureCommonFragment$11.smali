.class Lcom/luck/picture/lib/basic/PictureCommonFragment$11;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnCallbackListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;->onOldCompress(Ljava/util/ArrayList;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnCallbackListener<",
    "Ljava/util/ArrayList<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    ">;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment;)V
  .registers 2
  .line 1492
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$11;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic onCall(Ljava/lang/Object;)V
  .registers 2
  .line 1492
    check-cast p1, Ljava/util/ArrayList;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment$11;->onCall(Ljava/util/ArrayList;)V
    return-void
.end method

.method public onCall(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 1495
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$11;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onResultEvent(Ljava/util/ArrayList;)V
    return-void
.end method
