.class final Lcom/lxj/xpopup/util/XPopupUtils$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "XPopupUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/XPopupUtils;->saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

.field final synthetic val$uri:Ljava/lang/Object;

.method constructor <init>(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Landroid/content/Context;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      4112,
      4112
    }
    names = {
      "val$uri",
      "val$context",
      "val$imageLoader"
    }
  .end annotation
  .registers 4
  .line 414
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;
    iput-object p2, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    iput-object p3, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$uri:Ljava/lang/Object;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L32
  .catchall { :L3 .. :L4 } :L6
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L32
  .catchall { :L7 .. :L8 } :L8
  .catchall { :L9 .. :L10 } :L11
  .catch Ljava/lang/Exception; { :L12 .. :L18 } :L32
  .catchall { :L18 .. :L19 } :L24
  .catch Ljava/lang/Exception; { :L20 .. :L23 } :L32
  .catchall { :L25 .. :L26 } :L26
  .catchall { :L27 .. :L28 } :L29
  .catch Ljava/lang/Exception; { :L30 .. :L32 } :L32
  .registers 9
  .line 417
    const-string v0, "is_pending"
  .line 0
    const-string v1, "file://"
  .line 417
    iget-object v2, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;
    iget-object v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    iget-object v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$uri:Ljava/lang/Object;
    invoke-interface { v2, v3, v4 }, Lcom/lxj/xpopup/interfaces/XPopupImageLoader;->getImageFile(Landroid/content/Context;Ljava/lang/Object;)Ljava/io/File;
    move-result-object v2
    if-nez v2, :L0
  .line 419
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    sget v1, Lcom/lxj/xpopup/R$string;->xpopup_image_not_exist:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->access$200(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 423
    new-instance v3, Ljava/io/File;
    sget-object v4, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;
    invoke-static { v4 }, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object v4
    iget-object v5, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    invoke-virtual { v5 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v3, v4, v5 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 424
    invoke-virtual { v3 }, Ljava/io/File;->exists()Z
    move-result v4
    if-nez v4, :L1
    invoke-virtual { v3 }, Ljava/io/File;->mkdirs()Z
  :L1
  .line 425
    new-instance v4, Ljava/io/File;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    invoke-virtual { v5, v6, v7 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "."
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-static { v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getImageType(Ljava/io/File;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v4, v3, v5 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 426
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v5, 29
    if-ge v3, v5, :L14
  .line 427
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { v4 }, Ljava/io/File;->delete()Z
  :L2
  .line 428
    invoke-virtual { v4 }, Ljava/io/File;->createNewFile()Z
  .line 430
    new-instance v0, Ljava/io/FileOutputStream;
    invoke-direct { v0, v4 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  :L3
  .line 431
    new-instance v3, Ljava/io/FileInputStream;
    invoke-direct { v3, v2 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static { v0, v3 }, Lcom/lxj/xpopup/util/XPopupUtils;->access$300(Ljava/io/OutputStream;Ljava/io/InputStream;)Z
  :L4
  .line 432
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  .line 433
    new-instance v0, Landroid/content/Intent;
    const-string v2, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"
    invoke-direct { v0, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 434
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
  .line 435
    iget-object v1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    invoke-virtual { v1, v0 }, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
  :L5
    goto/16 :L22
  :L6
    move-exception v1
  :L7
  .line 430
    throw v1
  :L8
    move-exception v2
  :L9
  .line 432
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L10
    goto :L13
  :L11
    move-exception v0
  :L12
    invoke-virtual { v1, v0 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L13
    throw v2
  :L14
  .line 438
    new-instance v1, Landroid/content/ContentValues;
    invoke-direct { v1 }, Landroid/content/ContentValues;-><init>()V
  .line 439
    const-string v3, "_display_name"
    invoke-virtual { v4 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v3, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 440
    const-string v3, "mime_type"
    const-string v4, "image/*"
    invoke-virtual { v1, v3, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 442
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v3
    const-string v4, "mounted"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L15
  .line 443
    sget-object v3, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L16
  :L15
  .line 445
    sget-object v3, Landroid/provider/MediaStore$Images$Media;->INTERNAL_CONTENT_URI:Landroid/net/Uri;
  :L16
  .line 447
    const-string v4, "relative_path"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v6, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "/"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    invoke-virtual { v6 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v4, v5 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v4, 1
  .line 448
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v1, v0, v4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
  .line 449
    iget-object v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    invoke-virtual { v4, v3, v1 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v3
    if-nez v3, :L17
  .line 451
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    sget v1, Lcom/lxj/xpopup/R$string;->xpopup_saved_fail:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->access$200(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L17
  .line 455
    iget-object v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
  .line 456
    invoke-virtual { v4, v3 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v5
  :L18
  .line 457
    new-instance v6, Ljava/io/FileInputStream;
    invoke-direct { v6, v2 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static { v5, v6 }, Lcom/lxj/xpopup/util/XPopupUtils;->access$300(Ljava/io/OutputStream;Ljava/io/InputStream;)Z
  :L19
    if-eqz v5, :L21
  :L20
  .line 458
    invoke-virtual { v5 }, Ljava/io/OutputStream;->close()V
  :L21
  .line 460
    invoke-virtual { v1 }, Landroid/content/ContentValues;->clear()V
    const/4 v2, 0
  .line 461
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    const/4 v0, 0
  .line 463
    invoke-virtual { v4, v3, v1, v0, v0 }, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
  :L22
  .line 465
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    sget v1, Lcom/lxj/xpopup/R$string;->xpopup_saved_to_gallery:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->access$200(Landroid/content/Context;Ljava/lang/String;)V
  :L23
    goto :L33
  :L24
    move-exception v0
  :L25
  .line 456
    throw v0
  :L26
    move-exception v1
    if-eqz v5, :L31
  :L27
  .line 458
    invoke-virtual { v5 }, Ljava/io/OutputStream;->close()V
  :L28
    goto :L31
  :L29
    move-exception v2
  :L30
    invoke-virtual { v0, v2 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L31
    throw v1
  :L32
    move-exception v0
  .line 467
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 468
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$context:Landroid/content/Context;
    sget v1, Lcom/lxj/xpopup/R$string;->xpopup_saved_fail:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->access$200(Landroid/content/Context;Ljava/lang/String;)V
  :L33
    return-void
.end method
