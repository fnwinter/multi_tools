.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$9;
.super Landroidx/activity/result/contract/ActivityResultContract;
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
    "Landroidx/activity/result/contract/ActivityResultContract<",
    "Ljava/lang/String;",
    "Landroid/net/Uri;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;

.method constructor <init>(Lcom/luck/picture/lib/PictureSelectorSystemFragment;)V
  .registers 2
  .line 306
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$9;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V
    return-void
.end method

.method public bridge synthetic createIntent(Landroid/content/Context;Ljava/lang/Object;)Landroid/content/Intent;
  .registers 3
  .line 306
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$9;->createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    return-object p1
.end method

.method public createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
  .registers 4
  .line 320
    const-string/jumbo p1, "video/*"
    invoke-static { p1, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p1
    const-string v0, "android.intent.action.PICK"
    if-eqz p1, :L0
  .line 321
    new-instance p1, Landroid/content/Intent;
    sget-object p2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-direct { p1, v0, p2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    return-object p1
  :L0
  .line 322
    const-string p1, "audio/*"
    invoke-static { p1, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L1
  .line 323
    new-instance p1, Landroid/content/Intent;
    sget-object p2, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-direct { p1, v0, p2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    return-object p1
  :L1
  .line 325
    new-instance p1, Landroid/content/Intent;
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-direct { p1, v0, p2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    return-object p1
.end method

.method public parseResult(ILandroid/content/Intent;)Landroid/net/Uri;
  .registers 3
    if-nez p2, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 313
    invoke-virtual { p2 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic parseResult(ILandroid/content/Intent;)Ljava/lang/Object;
  .registers 3
  .line 306
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$9;->parseResult(ILandroid/content/Intent;)Landroid/net/Uri;
    move-result-object p1
    return-object p1
.end method
