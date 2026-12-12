.class public final Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ResetPasswordActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->smsCheck(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/base/BaseBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/base/BaseBean;",
    "_onError",
    "",
    "message",
    "",
    "onSubscribe",
    "d",
    "Lio/reactivex/rxjava3/disposables/Disposable;",
    "_onNext",
    "t",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 213
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/base/BaseBean;)V
  .registers 6
    if-eqz p1, :L1
  .line 223
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 224
    iget v1, p1, Lcom/ltwoo/estep/base/BaseBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L0
  .line 225
    iget-object p1, p1, Lcom/ltwoo/estep/base/BaseBean;->data:Ljava/lang/Object;
    const-string v1, "null cannot be cast to non-null type kotlin.String"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/String;
  .line 226
    new-instance v1, Landroid/content/Intent;
    move-object v2, v0
    check-cast v2, Landroid/content/Context;
    const-class v3, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;
    invoke-direct { v1, v2, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 227
    const-string v2, "smsToken"
    invoke-virtual { v1, v2, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 226
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L0
  .line 229
    check-cast v0, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/base/BaseBean;->msg:Ljava/lang/String;
    invoke-virtual { p1 }, Ljava/lang/String;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 213
    check-cast p1, Lcom/ltwoo/estep/base/BaseBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1;->_onNext(Lcom/ltwoo/estep/base/BaseBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
