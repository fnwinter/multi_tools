.class Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MultiPointOutputStream.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->cancelAsync()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;

.method constructor <init>(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;)V
  .registers 2
  .line 143
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$2;->this$0:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 145
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$2;->this$0:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->cancel()V
    return-void
.end method
