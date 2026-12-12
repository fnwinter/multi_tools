.class Lcom/baidu/android/bbalbs/common/util/DeviceId$a;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source ""

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Lcom/baidu/bbalbscesium/h$a;)Ljava/lang/Runnable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic a:Lcom/baidu/bbalbscesium/h$a;

.field final synthetic b:Lcom/baidu/android/bbalbs/common/util/DeviceId;

.method constructor <init>(Lcom/baidu/android/bbalbs/common/util/DeviceId;Lcom/baidu/bbalbscesium/h$a;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;->b:Lcom/baidu/android/bbalbs/common/util/DeviceId;
    iput-object p2, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;->a:Lcom/baidu/bbalbscesium/h$a;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  :L0
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;->b:Lcom/baidu/android/bbalbs/common/util/DeviceId;
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;->a:Lcom/baidu/bbalbscesium/h$a;
    invoke-static { v0, v1 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Lcom/baidu/android/bbalbs/common/util/DeviceId;Lcom/baidu/bbalbscesium/h$a;)V
  :L1
    iget-object v0, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;->b:Lcom/baidu/android/bbalbs/common/util/DeviceId;
    invoke-static { v0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Lcom/baidu/android/bbalbs/common/util/DeviceId;)Lcom/baidu/bbalbscesium/h;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/h;->c()V
    return-void
  :L2
    move-exception v0
    iget-object v1, p0, Lcom/baidu/android/bbalbs/common/util/DeviceId$a;->b:Lcom/baidu/android/bbalbs/common/util/DeviceId;
    invoke-static { v1 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Lcom/baidu/android/bbalbs/common/util/DeviceId;)Lcom/baidu/bbalbscesium/h;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/h;->c()V
    throw v0
.end method
