.class public Lcom/luck/picture/lib/utils/IntentUtils;
.super Ljava/lang/Object;
.source "IntentUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static startSystemPlayerVideo(Landroid/content/Context;Ljava/lang/String;)V
  .registers 6
  .line 20
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.VIEW"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 21
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 1
    if-nez v1, :L1
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasHttp(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
    goto :L2
  :L1
    move v1, v2
  :L2
  .line 23
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z
    move-result v3
    if-eqz v3, :L4
    if-eqz v1, :L3
  .line 24
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    goto :L8
  :L3
    new-instance v1, Ljava/io/File;
    invoke-direct { v1, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { v1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p1
    goto :L8
  :L4
  .line 25
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isMaxN()Z
    move-result v3
    if-eqz v3, :L6
    if-eqz v1, :L5
  .line 26
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    goto :L8
  :L5
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ".luckProvider"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/io/File;
    invoke-direct { v3, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { p0, v1, v3 }, Lcom/luck/picture/lib/basic/PictureFileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;
    move-result-object p1
    goto :L8
  :L6
    if-eqz v1, :L7
  .line 28
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    goto :L8
  :L7
    new-instance v1, Ljava/io/File;
    invoke-direct { v1, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { v1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p1
  :L8
    const v1, 268468224
  .line 30
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 31
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 32
    const-string/jumbo v1, "video/*"
    invoke-virtual { v0, p1, v1 }, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
  .line 33
    invoke-virtual { p0, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
