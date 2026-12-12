.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;
.super Ljava/lang/Object;
.implements Landroidx/activity/result/ActivityResultCallback;
.source "PictureSelectorSystemFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorSystemFragment;->createMultipleDocuments()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroidx/activity/result/ActivityResultCallback<",
    "Ljava/util/List<",
    "Landroid/net/Uri;",
    ">;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
  .registers 2
  .line 185
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic onActivityResult(Ljava/lang/Object;)V
  .registers 2
  .line 185
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;->onActivityResult(Ljava/util/List;)V
    return-void
.end method

.method public onActivityResult(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/net/Uri;",
      ">;)V"
    }
  .end annotation
  .registers 5
    if-eqz p1, :L5
  .line 188
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L5
  :L0
    const/4 v0, 0
  :L1
  .line 191
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L4
  .line 192
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/net/Uri;
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$100(Lcom/luck/picture/lib/PictureSelectorSystemFragment;Ljava/lang/String;)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v1
  .line 193
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v2
    if-eqz v2, :L2
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v2
    goto :L3
  :L2
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getRealPath()Ljava/lang/String;
    move-result-object v2
  :L3
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setPath(Ljava/lang/String;)V
  .line 194
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-static { v2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$200(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v2
    invoke-virtual { v2, v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->addSelectResult(Lcom/luck/picture/lib/entity/LocalMedia;)V
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
  .line 196
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$300(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
    goto :L6
  :L5
  .line 189
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$4;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->onKeyBackFragmentFinish()V
  :L6
    return-void
.end method
