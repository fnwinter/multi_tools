.class public final Lcom/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "InputVerifyActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobileLogin()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/login/LoginBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/login/LoginBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1;->this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;
  .line 250
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/login/LoginBean;)V
  .registers 7
    if-eqz p1, :L4
  .line 260
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1;->this$0:Lcom/ltwoo/estep/module/login/InputVerifyActivity;
  .line 261
    iget v1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->code:I
    const/16 v2, 200
    if-eq v1, v2, :L1
    const/16 v2, 202
    if-eq v1, v2, :L0
  .line 284
    sget p1, Lcom/ltwoo/estep/R$string;->please_enter_correct_verification_code:I
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v1, "getString(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->loginErrorToast(Ljava/lang/String;)V
    return-void
  :L0
  .line 281
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->msg:Ljava/lang/String;
    const-string v1, "msg"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->loginErrorToast(Ljava/lang/String;)V
    return-void
  :L1
  .line 263
    const-string v1, "term"
    invoke-static { v1 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "agree_term"
    const/4 v3, 1
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Z)Z
  .line 264
    iget-object v1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget v1, v1, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->isPassword:I
    const-string v2, "account"
    if-ne v1, v3, :L2
  .line 266
    new-instance v1, Landroid/content/Intent;
    move-object v3, v0
    check-cast v3, Landroid/content/Context;
    const-class v4, Lcom/ltwoo/estep/module/login/SetPasswordActivity;
    invoke-direct { v1, v3, v4 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 267
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getMobile()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 268
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    check-cast p1, Landroid/os/Parcelable;
    const-string v2, "data"
    invoke-virtual { v1, v2, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    move-result-object p1
  .line 265
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->startActivity(Landroid/content/Intent;)V
    goto :L3
  :L2
  .line 270
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    iget-object v3, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->userImg:Ljava/lang/String;
    const-string v4, "avatar"
    invoke-virtual { v1, v4, v3 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 271
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getMobile()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 272
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    iget-object v2, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->nickName:Ljava/lang/String;
    const-string v3, "nickName"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 273
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    iget-object v2, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->loginCode:Ljava/lang/String;
    const-string v3, "login_code"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 274
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->token:Ljava/lang/String;
    const-string/jumbo v2, "token"
    invoke-virtual { v1, v2, p1 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 275
    invoke-static { }, Lcom/blankj/utilcode/util/ActivityUtils;->finishAllActivities()V
  .line 276
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L3
  .line 278
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->finish()V
  :L4
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 250
    check-cast p1, Lcom/ltwoo/estep/module/login/LoginBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1;->_onNext(Lcom/ltwoo/estep/module/login/LoginBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
