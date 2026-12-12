.class Lcom/luck/picture/lib/PictureSelectorSystemFragment$5;
.super Landroidx/activity/result/contract/ActivityResultContract;
.source "PictureSelectorSystemFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/PictureSelectorSystemFragment;->createSingleDocuments()V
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
  .line 207
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorSystemFragment$5;->this$0:Lcom/luck/picture/lib/PictureSelectorSystemFragment;
    invoke-direct { p0 }, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V
    return-void
.end method

.method public bridge synthetic createIntent(Landroid/content/Context;Ljava/lang/Object;)Landroid/content/Intent;
  .registers 3
  .line 207
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$5;->createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    return-object p1
.end method

.method public createIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
  .registers 4
  .line 220
    new-instance p1, Landroid/content/Intent;
    const-string v0, "android.intent.action.PICK"
    invoke-direct { p1, v0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 221
    invoke-virtual { p1, p2 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    return-object p1
.end method

.method public parseResult(ILandroid/content/Intent;)Landroid/net/Uri;
  .registers 3
    if-nez p2, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 214
    invoke-virtual { p2 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic parseResult(ILandroid/content/Intent;)Ljava/lang/Object;
  .registers 3
  .line 207
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorSystemFragment$5;->parseResult(ILandroid/content/Intent;)Landroid/net/Uri;
    move-result-object p1
    return-object p1
.end method
