.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$3;
.super Landroidx/activity/result/contract/ActivityResultContract;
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
    "Landroidx/activity/result/contract/ActivityResultContract<",
    "Ljava/lang/String;",
    "Ljava/util/List<",
    "Landroid/net/Uri;",
    ">;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
  .registers 2
  .line 155
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$3;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V
    return-void
.end method

.method public bridge synthetic createIntent(Landroid/content/Context;Ljava/lang/Object;)Landroid/content/Intent;
  .registers 3
  .line 155
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$3;->createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    return-object p1
.end method

.method public createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
  .registers 5
  .line 180
    new-instance p1, Landroid/content/Intent;
    const-string v0, "android.intent.action.PICK"
    invoke-direct { p1, v0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 181
    const-string v0, "android.intent.extra.ALLOW_MULTIPLE"
    const/4 v1, 1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
  .line 182
    invoke-virtual { p1, p2 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    return-object p1
.end method

.method public bridge synthetic parseResult(ILandroid/content/Intent;)Ljava/lang/Object;
  .registers 3
  .line 155
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$3;->parseResult(ILandroid/content/Intent;)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public parseResult(ILandroid/content/Intent;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Landroid/content/Intent;",
      ")",
      "Ljava/util/List<",
      "Landroid/net/Uri;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 159
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    if-nez p2, :L0
    return-object p1
  :L0
  .line 163
    invoke-virtual { p2 }, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;
    move-result-object v0
    if-eqz v0, :L2
  .line 164
    invoke-virtual { p2 }, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;
    move-result-object p2
  .line 165
    invoke-virtual { p2 }, Landroid/content/ClipData;->getItemCount()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L3
  .line 167
    invoke-virtual { p2, v1 }, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;
    move-result-object v2
  .line 168
    invoke-virtual { v2 }, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;
    move-result-object v2
  .line 169
    invoke-interface { p1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 171
    invoke-virtual { p2 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L3
  .line 172
    invoke-virtual { p2 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object p2
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    return-object p1
.end method
