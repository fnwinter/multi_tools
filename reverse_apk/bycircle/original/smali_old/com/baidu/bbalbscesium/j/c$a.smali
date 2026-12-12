.class Lcom/baidu/bbalbscesium/j/c$a;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/c;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "a"
.end annotation

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static a(Lcom/baidu/bbalbscesium/n/a$a;Lcom/baidu/bbalbscesium/n/a;)Z
  .registers 3
  :L0
    if-eqz p0, :L2
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/n/a$a;->b()Ljava/io/File;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/j/c$a;->a(Ljava/io/File;)Z
    move-result v0
    if-nez v0, :L1
    const/4 p0, 0
    return p0
  :L1
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/n/a$a;->d()Lcom/baidu/bbalbscesium/n/a$a;
    move-result-object p0
    goto :L0
  :L2
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/n/a;->a()Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/j/c$a;->a(Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method private static a(Ljava/io/File;)Z
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  :L0
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;
    move-result-object v0
    iget v0, v0, Landroid/system/StructStat;->st_mode:I
    and-int/lit8 v1, v0, 1
    const/4 v2, 1
    if-nez v1, :L1
    or-int/2addr v0, v2
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
  :L1
    return v2
  :L2
    const/4 p0, 0
    return p0
.end method
