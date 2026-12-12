.class public final Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;
.super Landroid/os/CountDownTimer;
.source "StartUpActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/main/StartUpActivity;->initData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/ltwoo/estep/module/main/StartUpActivity$initData$1",
    "Landroid/os/CountDownTimer;",
    "onTick",
    "",
    "millisUntilFinished",
    "",
    "onFinish",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/main/StartUpActivity;)V
  .registers 6
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;
    const-wide/16 v0, 1000
    const-wide/16 v2, 500
  .line 26
    invoke-direct { p0, v0, v1, v2, v3 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 3
  .line 37
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/StartUpActivity;->finish()V
  .line 38
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-eqz v0, :L0
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    goto :L1
  :L0
  .line 41
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/StartUpActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/main/StartUpActivity;
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/login/GuideActivity;
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L1
    return-void
.end method

.method public onTick(J)V
  .registers 3
    return-void
.end method
