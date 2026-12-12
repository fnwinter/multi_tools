.class Lcom/blankj/utilcode/util/TimeUtils$1;
.super Ljava/lang/ThreadLocal;
.source "TimeUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/TimeUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/ThreadLocal<",
    "Ljava/util/Map<",
    "Ljava/lang/String;",
    "Ljava/text/SimpleDateFormat;",
    ">;>;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/ThreadLocal;-><init>()V
    return-void
.end method

.method protected bridge synthetic initialValue()Ljava/lang/Object;
  .registers 2
  .line 32
    invoke-virtual { p0 }, Lcom/blankj/utilcode/util/TimeUtils$1;->initialValue()Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method

.method protected initialValue()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/text/SimpleDateFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 35
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    return-object v0
.end method
