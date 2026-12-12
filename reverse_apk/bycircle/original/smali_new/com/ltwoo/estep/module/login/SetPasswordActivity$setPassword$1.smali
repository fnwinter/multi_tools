.class public final Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "SetPasswordActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/login/SetPasswordActivity;->setPassword()V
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
    "com/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1",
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

.field final synthetic $data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/SetPasswordActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Lcom/ltwoo/estep/module/login/LoginBean$DataBean;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;->this$0:Lcom/ltwoo/estep/module/login/SetPasswordActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;->$data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
  .line 69
    check-cast p1, Landroid/content/Context;
    const/4 p2, 1
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/base/BaseBean;)V
  .registers 8
    if-eqz p1, :L1
  .line 79
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;->this$0:Lcom/ltwoo/estep/module/login/SetPasswordActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;->$data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
  .line 80
    iget p1, p1, Lcom/ltwoo/estep/base/BaseBean;->code:I
    const/16 v2, 200
    if-ne p1, v2, :L0
  .line 81
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
    const-string v2, "account"
    invoke-virtual { p1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 82
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v3
    const-string v4, "avatar"
    iget-object v5, v1, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->userImg:Ljava/lang/String;
    invoke-virtual { v3, v4, v5 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 83
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v3
    invoke-virtual { v3, v2, p1 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 84
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    const-string v2, "nickName"
    iget-object v3, v1, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->nickName:Ljava/lang/String;
    invoke-virtual { p1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 85
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    const-string/jumbo v2, "token"
    iget-object v1, v1, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->token:Ljava/lang/String;
    invoke-virtual { p1, v2, v1 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 86
    invoke-static { }, Lcom/blankj/utilcode/util/ActivityUtils;->finishAllActivities()V
  .line 87
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  .line 88
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->finish()V
    return-void
  :L0
  .line 90
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->please_enter_the_correct_password:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 69
    check-cast p1, Lcom/ltwoo/estep/base/BaseBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;->_onNext(Lcom/ltwoo/estep/base/BaseBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
