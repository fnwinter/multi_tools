.class Lcom/blankj/utilcode/util/FileUtils$2;
.super Ljava/lang/Object;
.implements Ljava/io/FileFilter;
.source "FileUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/FileUtils;->deleteFilesInDir(Ljava/io/File;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 575
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public accept(Ljava/io/File;)Z
  .registers 2
  .line 578
    invoke-virtual { p1 }, Ljava/io/File;->isFile()Z
    move-result p1
    return p1
.end method
