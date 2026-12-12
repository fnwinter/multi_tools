.class Lcom/blankj/utilcode/util/NetworkUtils$4;
.super Lcom/blankj/utilcode/util/Utils$Task;
.source "NetworkUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/NetworkUtils;->isWifiAvailableAsync(Lcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/blankj/utilcode/util/Utils$Task<",
    "Ljava/lang/Boolean;",
    ">;"
  }
.end annotation

.method constructor <init>(Lcom/blankj/utilcode/util/Utils$Consumer;)V
  .registers 2
  .line 403
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/Utils$Task;-><init>(Lcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method public doInBackground()Ljava/lang/Boolean;
  .registers 2
  .line 407
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isWifiAvailable()Z
    move-result v0
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
  .registers 2
  .line 403
    invoke-virtual { p0 }, Lcom/blankj/utilcode/util/NetworkUtils$4;->doInBackground()Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
.end method
