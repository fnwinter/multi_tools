.class Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1$1;
.super Ljava/lang/Object;
.implements Ljava/io/FilenameFilter;
.source "CacheDiskUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1;

.method constructor <init>(Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1;)V
  .registers 2
  .line 671
    iput-object p1, p0, Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1$1;->this$1:Lcom/blankj/utilcode/util/CacheDiskUtils$DiskCacheManager$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public accept(Ljava/io/File;Ljava/lang/String;)Z
  .registers 3
  .line 674
    const-string p1, "cdu_"
    invoke-virtual { p2, p1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p1
    return p1
.end method
