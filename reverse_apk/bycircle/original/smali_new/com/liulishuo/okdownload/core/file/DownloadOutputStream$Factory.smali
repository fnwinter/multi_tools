.class public interface abstract Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
.super Ljava/lang/Object;
.source "DownloadOutputStream.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "Factory"
.end annotation

.method public abstract create(Landroid/content/Context;Landroid/net/Uri;I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
.end method

.method public abstract create(Landroid/content/Context;Ljava/io/File;I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
.end method

.method public abstract supportSeek()Z
.end method
