.class Lcom/luck/picture/lib/basic/PictureCommonFragment$15$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnCallbackIndexListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment$15;->doInBackground()Ljava/util/ArrayList;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/interfaces/OnCallbackIndexListener<",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$15;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment$15;)V
  .registers 2
  .line 1789
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$15$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$15;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCall(Lcom/luck/picture/lib/entity/LocalMedia;I)V
  .registers 4
  .line 1792
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$15$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$15;
    iget-object v0, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment$15;->val$result:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 1793
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getSandboxPath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setSandboxPath(Ljava/lang/String;)V
  .line 1794
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$15$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$15;
    iget-object v0, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment$15;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v0, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isCheckOriginalImage:Z
    if-eqz v0, :L0
  .line 1795
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getOriginalPath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setOriginalPath(Ljava/lang/String;)V
  .line 1796
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getOriginalPath()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    xor-int/lit8 p1, p1, 1
    invoke-virtual { p2, p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setOriginal(Z)V
  :L0
    return-void
.end method

.method public bridge synthetic onCall(Ljava/lang/Object;I)V
  .registers 3
  .line 1789
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/basic/PictureCommonFragment$15$1;->onCall(Lcom/luck/picture/lib/entity/LocalMedia;I)V
    return-void
.end method
