.class Lcom/clj/fastble/scan/BleScanPresenter$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BleScanPresenter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/clj/fastble/scan/BleScanPresenter;->notifyScanStopped()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/clj/fastble/scan/BleScanPresenter;

.method constructor <init>(Lcom/clj/fastble/scan/BleScanPresenter;)V
  .registers 2
  .line 209
    iput-object p1, p0, Lcom/clj/fastble/scan/BleScanPresenter$6;->this$0:Lcom/clj/fastble/scan/BleScanPresenter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 212
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanPresenter$6;->this$0:Lcom/clj/fastble/scan/BleScanPresenter;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->access$100(Lcom/clj/fastble/scan/BleScanPresenter;)Ljava/util/List;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/scan/BleScanPresenter;->onScanFinished(Ljava/util/List;)V
    return-void
.end method
