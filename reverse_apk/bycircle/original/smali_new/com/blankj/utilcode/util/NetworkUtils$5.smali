.class Lcom/blankj/utilcode/util/NetworkUtils$5;
.super Lcom/blankj/utilcode/util/Utils$Task;
.source "NetworkUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/NetworkUtils;->getIPAddressAsync(ZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/blankj/utilcode/util/Utils$Task<",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.field final synthetic val$useIPv4:Z

.method constructor <init>(Lcom/blankj/utilcode/util/Utils$Consumer;Z)V
  .registers 3
  .line 530
    iput-boolean p2, p0, Lcom/blankj/utilcode/util/NetworkUtils$5;->val$useIPv4:Z
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/Utils$Task;-><init>(Lcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 530
    invoke-virtual { p0 }, Lcom/blankj/utilcode/util/NetworkUtils$5;->doInBackground()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public doInBackground()Ljava/lang/String;
  .registers 2
  .line 534
    iget-boolean v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$5;->val$useIPv4:Z
    invoke-static { v0 }, Lcom/blankj/utilcode/util/NetworkUtils;->getIPAddress(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
