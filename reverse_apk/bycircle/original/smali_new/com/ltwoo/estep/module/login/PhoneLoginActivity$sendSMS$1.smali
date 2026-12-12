.class public final Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "PhoneLoginActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->sendSMS(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;",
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

.field final synthetic $account:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/PhoneLoginActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Ljava/lang/String;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;->this$0:Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;->$account:Ljava/lang/String;
  .line 259
    check-cast p1, Landroid/content/Context;
    const/4 p2, 1
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;)V
  .registers 7
    if-eqz p1, :L2
  .line 269
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;->this$0:Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;->$account:Ljava/lang/String;
  .line 270
    iget v2, p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;->code:I
    const/16 v3, 200
    const-string v4, "getString(...)"
    if-eq v2, v3, :L1
    const/16 v1, 202
    if-eq v2, v1, :L0
  .line 283
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 280
    check-cast v0, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;->msg:Ljava/lang/String;
    const-string v1, "msg"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 272
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$string;->send_success:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 273
    new-instance v2, Landroid/content/Intent;
    const-class v3, Lcom/ltwoo/estep/module/login/InputVerifyActivity;
    invoke-direct { v2, p1, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 274
    const-string/jumbo p1, "type"
    const-string v3, "mobile"
    invoke-virtual { v2, p1, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 275
    invoke-virtual { p1, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 276
    invoke-static { v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->access$getBinding(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)Lcom/ltwoo/estep/databinding/ActLoginBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLoginBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCode()Ljava/lang/String;
    move-result-object v1
    const-string v2, "country"
    invoke-virtual { p1, v2, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 273
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->startActivity(Landroid/content/Intent;)V
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 259
    check-cast p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;->_onNext(Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
