.class public final Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;
.super Ljava/util/TimerTask;
.source "Shifter2900UpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
  }
  d2 = {
    "com/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1",
    "Ljava/util/TimerTask;",
    "run",
    "",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;

.method public static synthetic $r8$lambda$1_0sLG\u002d6z0y\u002djCDPija8yU9RNjo(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;->run$lambda$0(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
  .line 445
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method private final static run$lambda$0(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
  .registers 1
  .line 449
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->access$updateFinish(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
    return-void
.end method

.method public run()V
  .registers 3
  .line 447
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->access$getTAG$p(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "\u8d85\u65f6\uff01\uff01\u81ea\u52a8\u8df3\u8f6c\u81f3\u5e94\u7528\u7a0b\u5e8f\u6210\u529f"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 448
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
