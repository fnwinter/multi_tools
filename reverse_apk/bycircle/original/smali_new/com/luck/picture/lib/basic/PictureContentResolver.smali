.class public final Lcom/luck/picture/lib/basic/PictureContentResolver;
.super Ljava/lang/Object;
.source "PictureContentResolver.java"

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static openInputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 25
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 27
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, 0
    return-object p0
.end method

.method public static openOutputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/OutputStream;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 41
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 43
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, 0
    return-object p0
.end method
