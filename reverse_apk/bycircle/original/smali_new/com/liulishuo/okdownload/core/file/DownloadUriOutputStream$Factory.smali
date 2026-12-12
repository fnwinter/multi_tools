.class public Lcom/liulishuo/okdownload/core/file/DownloadUriOutputStream$Factory;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
.source "DownloadUriOutputStream.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/file/DownloadUriOutputStream;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 115
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create(Landroid/content/Context;Landroid/net/Uri;I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 5
  .line 126
    new-instance v0, Lcom/liulishuo/okdownload/core/file/DownloadUriOutputStream;
    invoke-direct { v0, p1, p2, p3 }, Lcom/liulishuo/okdownload/core/file/DownloadUriOutputStream;-><init>(Landroid/content/Context;Landroid/net/Uri;I)V
    return-object v0
.end method

.method public create(Landroid/content/Context;Ljava/io/File;I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 5
  .line 120
    new-instance v0, Lcom/liulishuo/okdownload/core/file/DownloadUriOutputStream;
    invoke-static { p2 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p2
    invoke-direct { v0, p1, p2, p3 }, Lcom/liulishuo/okdownload/core/file/DownloadUriOutputStream;-><init>(Landroid/content/Context;Landroid/net/Uri;I)V
    return-object v0
.end method

.method public supportSeek()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
