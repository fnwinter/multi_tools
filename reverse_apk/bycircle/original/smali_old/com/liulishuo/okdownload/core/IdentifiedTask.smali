.class public abstract Lcom/liulishuo/okdownload/core/IdentifiedTask;
.super Ljava/lang/Object;
.source "IdentifiedTask.java"

.field public final static EMPTY_FILE:Ljava/io/File;

.field public final static EMPTY_URL:Ljava/lang/String; = ""

.method static constructor <clinit>()V
  .registers 2
  .line 27
    new-instance v0, Ljava/io/File;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/liulishuo/okdownload/core/IdentifiedTask;->EMPTY_FILE:Ljava/io/File;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compareIgnoreId(Lcom/liulishuo/okdownload/core/IdentifiedTask;)Z
  .registers 6
  .line 40
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getUrl()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getUrl()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 42
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getUrl()Ljava/lang/String;
    move-result-object v0
    const-string v2, ""
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getParentFile()Ljava/io/File;
    move-result-object v0
    sget-object v2, Lcom/liulishuo/okdownload/core/IdentifiedTask;->EMPTY_FILE:Ljava/io/File;
    invoke-virtual { v0, v2 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    goto :L4
  :L1
  .line 44
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getProvidedPathFile()Ljava/io/File;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getProvidedPathFile()Ljava/io/File;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/4 v2, 1
    if-eqz v0, :L2
    return v2
  :L2
  .line 46
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getParentFile()Ljava/io/File;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getParentFile()Ljava/io/File;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    return v1
  :L3
  .line 49
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getFilename()Ljava/lang/String;
    move-result-object v0
  .line 50
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getFilename()Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L4
    if-eqz v0, :L4
  .line 51
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L4
    move v1, v2
  :L4
    return v1
.end method

.method public abstract getFilename()Ljava/lang/String;
.end method

.method public abstract getId()I
.end method

.method public abstract getParentFile()Ljava/io/File;
.end method

.method protected abstract getProvidedPathFile()Ljava/io/File;
.end method

.method public abstract getUrl()Ljava/lang/String;
.end method
