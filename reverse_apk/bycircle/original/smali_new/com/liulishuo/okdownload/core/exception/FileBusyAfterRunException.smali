.class public Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;
.super Ljava/io/IOException;
.source "FileBusyAfterRunException.java"

.field public final static SIGNAL:Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;

.method static constructor <clinit>()V
  .registers 1
  .line 26
    new-instance v0, Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException$1;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException$1;-><init>()V
    sput-object v0, Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 23
    const-string v0, "File busy after run"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method synthetic constructor <init>(Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException$1;)V
  .registers 2
  .line 21
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;-><init>()V
    return-void
.end method
