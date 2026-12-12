.class Lcom/luck/picture/lib/basic/PictureCommonFragment$14$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/interfaces/OnKeyValueResultCallbackListener;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment$14;->doInBackground()Ljava/util/ArrayList;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$14;

.method constructor <init>(Lcom/luck/picture/lib/basic/PictureCommonFragment$14;)V
  .registers 2
  .line 1742
    iput-object p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$14$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$14;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCallback(Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 1745
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1748
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$14$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$14;
    iget-object v0, v0, Lcom/luck/picture/lib/basic/PictureCommonFragment$14;->val$queue:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/entity/LocalMedia;
    if-eqz v0, :L3
  .line 1750
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->getSandboxPath()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
  .line 1751
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setSandboxPath(Ljava/lang/String;)V
  :L1
  .line 1753
    iget-object v1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$14$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$14;
    iget-object v1, v1, Lcom/luck/picture/lib/basic/PictureCommonFragment$14;->this$0:Lcom/luck/picture/lib/basic/PictureCommonFragment;
    iget-object v1, v1, Lcom/luck/picture/lib/basic/PictureCommonFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isCheckOriginalImage:Z
    if-eqz v1, :L2
  .line 1754
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setOriginalPath(Ljava/lang/String;)V
  .line 1755
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    xor-int/lit8 p2, p2, 1
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setOriginal(Z)V
  :L2
  .line 1757
    iget-object p2, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$14$1;->this$1:Lcom/luck/picture/lib/basic/PictureCommonFragment$14;
    iget-object p2, p2, Lcom/luck/picture/lib/basic/PictureCommonFragment$14;->val$queue:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual { p2, p1 }, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return-void
.end method
