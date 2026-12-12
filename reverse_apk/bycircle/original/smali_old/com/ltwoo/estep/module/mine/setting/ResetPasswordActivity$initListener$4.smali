.class public final Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;
.super Ljava/lang/Object;
.implements Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
.source "ResetPasswordActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4",
    "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;",
    "onComplete",
    "",
    "code",
    "",
    "onInput",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 71
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
  .registers 4
    const-string v0, "code"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 73
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/KeyboardUtils;->hideSoftInput(Landroid/app/Activity;)V
  .line 74
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnConfirm:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 75
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnConfirm:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$setSmsCode$p(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
    return-void
.end method

.method public onInput()V
  .registers 1
    return-void
.end method
