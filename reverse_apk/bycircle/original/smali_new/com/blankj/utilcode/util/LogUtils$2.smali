.class Lcom/blankj/utilcode/util/LogUtils$2;
.super Ljava/lang/Object;
.implements Ljava/io/FilenameFilter;
.source "LogUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/LogUtils;->getLogFiles()Ljava/util/List;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 241
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public accept(Ljava/io/File;Ljava/lang/String;)Z
  .registers 3
  .line 244
    invoke-static { p2 }, Lcom/blankj/utilcode/util/LogUtils;->access$400(Ljava/lang/String;)Z
    move-result p1
    return p1
.end method
