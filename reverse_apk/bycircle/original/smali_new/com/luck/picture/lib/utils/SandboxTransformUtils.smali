.class public Lcom/luck/picture/lib/utils/SandboxTransformUtils;
.super Ljava/lang/Object;
.source "SandboxTransformUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static copyPathToSandbox(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 29
    const-string v0, ""
    invoke-static { p0, p1, p2, v0 }, Lcom/luck/picture/lib/utils/SandboxTransformUtils;->copyPathToSandbox(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static copyPathToSandbox(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L5
  .registers 6
    const/4 v0, 0
  :L0
  .line 43
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasHttp(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    return-object v0
  :L1
  .line 47
    invoke-static { p0, p2, p3 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->createFilePath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  .line 48
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result p3
    if-eqz p3, :L2
  .line 49
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openInputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p0
    goto :L3
  :L2
  .line 51
    new-instance p0, Ljava/io/FileInputStream;
    invoke-direct { p0, p1 }, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
  :L3
  .line 53
    new-instance p1, Ljava/io/FileOutputStream;
    invoke-direct { p1, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->writeFileFromIS(Ljava/io/InputStream;Ljava/io/OutputStream;)Z
    move-result p0
  :L4
    if-eqz p0, :L6
    return-object p2
  :L5
    move-exception p0
  .line 58
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L6
    return-object v0
.end method
