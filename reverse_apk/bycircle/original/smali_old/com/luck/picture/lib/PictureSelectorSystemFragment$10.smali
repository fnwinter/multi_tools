.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;
.super Ljava/lang/Object;
.implements Landroidx/activity/result/ActivityResultCallback;
.source "PictureSelectorSystemFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorSystemFragment;->createContent()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroidx/activity/result/ActivityResultCallback<",
    "Landroid/net/Uri;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
  .registers 2
  .line 329
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onActivityResult(Landroid/net/Uri;)V
  .registers 4
    if-nez p1, :L0
  .line 333
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->onKeyBackFragmentFinish()V
    goto :L4
  :L0
  .line 335
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$900(Lcom/luck/picture/lib/PictureSelectorSystemFragment;Ljava/lang/String;)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object p1
  .line 336
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getRealPath()Ljava/lang/String;
    move-result-object v0
  :L2
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setPath(Ljava/lang/String;)V
  .line 337
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->confirmSelect(Lcom/luck/picture/lib/entity/LocalMedia;Z)I
    move-result p1
    if-nez p1, :L3
  .line 339
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-static { p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->access$1000(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
    goto :L4
  :L3
  .line 341
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment;->onKeyBackFragmentFinish()V
  :L4
    return-void
.end method

.method public bridge synthetic onActivityResult(Ljava/lang/Object;)V
  .registers 2
  .line 329
    check-cast p1, Landroid/net/Uri;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$10;->onActivityResult(Landroid/net/Uri;)V
    return-void
.end method
