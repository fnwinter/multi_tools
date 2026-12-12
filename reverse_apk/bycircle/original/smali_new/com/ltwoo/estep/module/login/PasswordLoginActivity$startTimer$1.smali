.class public final Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;
.super Landroid/os/CountDownTimer;
.source "PasswordLoginActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->startTimer(J)V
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
    "com/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;

.method constructor <init>(JLcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
  .registers 6
    iput-object p3, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;->this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
    const-wide/16 v0, 1000
  .line 192
    invoke-direct { p0, p1, p2, v0, v1 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 2
  .line 200
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;->this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->enableLogin()V
    return-void
.end method

.method public onTick(J)V
  .registers 6
  .line 195
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;->this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->access$getBinding(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    const/16 v1, 1000
    int-to-long v1, v1
    div-long/2addr p1, v1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " s"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
