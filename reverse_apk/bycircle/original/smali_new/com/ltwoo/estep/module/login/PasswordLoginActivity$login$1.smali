.class public final Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "PasswordLoginActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login()V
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
    "com/ltwoo/estep/module/login/PasswordLoginActivity$login$1",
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

.field final synthetic $account:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Ljava/lang/String;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;->this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;->$account:Ljava/lang/String;
  .line 116
    check-cast p1, Landroid/content/Context;
    const/4 p2, 1
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/login/LoginBean;)V
  .registers 7
    if-eqz p1, :L2
  .line 126
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;->$account:Ljava/lang/String;
    iget-object v1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;->this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
  .line 127
    iget v2, p1, Lcom/ltwoo/estep/module/login/LoginBean;->code:I
    const/16 v3, 200
    if-eq v2, v3, :L1
    const/16 v0, 202
    if-eq v2, v0, :L0
  .line 166
    sget p1, Lcom/ltwoo/estep/R$string;->please_enter_the_correct_password:I
    invoke-virtual { v1, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "getString(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->loginErrorToast(Ljava/lang/String;)V
    return-void
  :L0
  .line 163
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->msg:Ljava/lang/String;
    const-string v0, "msg"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->loginErrorToast(Ljava/lang/String;)V
    return-void
  :L1
  .line 129
    const-string v2, "error_login"
    invoke-static { v2 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v2
    const-string v3, "login_error_num"
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
  .line 131
    const-string v2, "term"
    invoke-static { v2 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v2
    const-string v3, "agree_term"
    const/4 v4, 1
    invoke-virtual { v2, v3, v4 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Z)Z
  .line 132
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v2
    iget-object v3, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->userImg:Ljava/lang/String;
    const-string v4, "avatar"
    invoke-virtual { v2, v4, v3 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 133
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v2
    const-string v3, "account"
    invoke-virtual { v2, v3, v0 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 134
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    iget-object v2, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->nickName:Ljava/lang/String;
    const-string v3, "nickName"
    invoke-virtual { v0, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 135
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    iget-object v2, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->loginCode:Ljava/lang/String;
    const-string v3, "login_code"
    invoke-virtual { v0, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 136
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean;->data:Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->token:Ljava/lang/String;
    const-string/jumbo v2, "token"
    invoke-virtual { v0, v2, p1 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 137
    invoke-static { }, Lcom/blankj/utilcode/util/ActivityUtils;->finishAllActivities()V
  .line 138
    move-object p1, v1
    check-cast p1, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  .line 160
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->finish()V
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 116
    check-cast p1, Lcom/ltwoo/estep/module/login/LoginBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;->_onNext(Lcom/ltwoo/estep/module/login/LoginBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
