.class public final Lcom/ltwoo/estep/module/login/InputVerifyActivity$initListener$4;
.super Ljava/lang/Object;
.implements Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
.source "InputVerifyActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/login/InputVerifyActivity;->initListener()V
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
    "com/ltwoo/estep/module/login/InputVerifyActivity$initListener$4",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;
  .line 108
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
  .registers 3
    const-string v0, "code"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 110
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/KeyboardUtils;->hideSoftInput(Landroid/app/Activity;)V
  .line 111
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$initListener$4;->this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->setSmsCode(Ljava/lang/String;)V
    return-void
.end method

.method public onInput()V
  .registers 1
    return-void
.end method
