.class public final Lcom/baidu/trace/b/j;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/b/j$a;,
    Lcom/baidu/trace/b/j$b;
  }
.end annotation

.field private final static a:Ljava/text/SimpleDateFormat;

.field private static b:Lcom/baidu/trace/b/j$a;

.field private static c:Lcom/baidu/trace/b/j$a;

.field private static d:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-MM-dd HH-mm-ss-SSS"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/baidu/trace/b/j;->a:Ljava/text/SimpleDateFormat;
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-MM-dd"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/b/j;->b:Lcom/baidu/trace/b/j$a;
    sput-object v0, Lcom/baidu/trace/b/j;->c:Lcom/baidu/trace/b/j$a;
    sput-object v0, Lcom/baidu/trace/b/j;->d:Ljava/lang/String;
    return-void
.end method

.method public static a()V
  .registers 0
    return-void
.end method

.method public static a(Landroid/content/Context;)V
  .registers 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L1
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object p0
    goto :L2
  :L0
    invoke-virtual { p0 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/b/j;->d:Ljava/lang/String;
    return-void
  :L1
    invoke-static { }, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
  :L2
    sput-object p0, Lcom/baidu/trace/b/j;->d:Ljava/lang/String;
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
    sget-object v0, Lcom/baidu/trace/b/j$b;->b:Lcom/baidu/trace/b/j$b;
    sget-object v1, Lcom/baidu/trace/b/k;->a:[I
    invoke-virtual { v0 }, Lcom/baidu/trace/b/j$b;->ordinal()I
    move-result v0
    aget v0, v1, v0
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-eq v0, v1, :L0
    goto :L4
  :L0
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L4
  :L1
    invoke-static { p0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L4
  :L2
    invoke-static { p0, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    goto :L4
  :L3
    invoke-static { p0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    const-string p1, "Error"
    invoke-virtual { p1, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    return-void
.end method
