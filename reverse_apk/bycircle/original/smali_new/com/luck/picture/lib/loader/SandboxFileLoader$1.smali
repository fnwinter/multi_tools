.class Lcom/luck/picture/lib/loader/SandboxFileLoader$1;
.super Ljava/lang/Object;
.implements Ljava/io/FileFilter;
.source "SandboxFileLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/loader/SandboxFileLoader;->loadInAppSandboxFile(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public accept(Ljava/io/File;)Z
  .registers 2
  .line 72
    invoke-virtual { p1 }, Ljava/io/File;->isDirectory()Z
    move-result p1
    xor-int/lit8 p1, p1, 1
    return p1
.end method
