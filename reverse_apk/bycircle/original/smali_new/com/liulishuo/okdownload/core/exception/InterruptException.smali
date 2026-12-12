.class public Lcom/liulishuo/okdownload/core/exception/InterruptException;
.super Ljava/io/IOException;
.source "InterruptException.java"

.field public final static SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;

.method static constructor <clinit>()V
  .registers 1
  .line 26
    new-instance v0, Lcom/liulishuo/okdownload/core/exception/InterruptException$1;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/exception/InterruptException$1;-><init>()V
    sput-object v0, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 23
    const-string v0, "Interrupted"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method synthetic constructor <init>(Lcom/liulishuo/okdownload/core/exception/InterruptException$1;)V
  .registers 2
  .line 21
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/exception/InterruptException;-><init>()V
    return-void
.end method
