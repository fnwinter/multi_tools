.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$7;
.super Landroidx/activity/result/contract/ActivityResultContract;
.source "PictureSelectorSystemFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorSystemFragment;->createMultipleContents()V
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
  .line 249
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$7;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V
    return-void
.end method

.method public bridge synthetic createIntent(Landroid/content/Context;Ljava/lang/Object;)Landroid/content/Intent;
  .registers 3
  .line 249
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$7;->createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    return-object p1
.end method

.method public createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
  .registers 4
  .line 275
    const-string p1, "video/*"
    invoke-static { p1, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p1
    const-string v0, "android.intent.action.PICK"
    if-eqz p1, :L0
  .line 276
    new-instance p1, Landroid/content/Intent;
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-direct { p1, v0, p2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    goto :L2
  :L0
  .line 277
    const-string p1, "audio/*"
    invoke-static { p1, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L1
  .line 278
    new-instance p1, Landroid/content/Intent;
    sget-object p2, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-direct { p1, v0, p2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    goto :L2
  :L1
  .line 280
    new-instance p1, Landroid/content/Intent;
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-direct { p1, v0, p2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  :L2
  .line 282
    const-string p2, "android.intent.extra.ALLOW_MULTIPLE"
    const/4 v0, 1
    invoke-virtual { p1, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    return-object p1
.end method

.method public bridge synthetic parseResult(ILandroid/content/Intent;)Ljava/lang/Object;
  .registers 3
  .line 249
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$7;->parseResult(ILandroid/content/Intent;)Ljava/util/List;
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
  .line 253
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    if-nez p2, :L0
    return-object p1
  :L0
  .line 257
    invoke-virtual { p2 }, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;
    move-result-object v0
    if-eqz v0, :L2
  .line 258
    invoke-virtual { p2 }, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;
    move-result-object p2
  .line 259
    invoke-virtual { p2 }, Landroid/content/ClipData;->getItemCount()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L3
  .line 261
    invoke-virtual { p2, v1 }, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;
    move-result-object v2
  .line 262
    invoke-virtual { v2 }, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;
    move-result-object v2
  .line 263
    invoke-interface { p1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 265
    invoke-virtual { p2 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L3
  .line 266
    invoke-virtual { p2 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object p2
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    return-object p1
.end method
