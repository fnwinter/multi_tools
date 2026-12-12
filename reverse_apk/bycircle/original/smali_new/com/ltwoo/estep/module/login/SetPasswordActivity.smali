.class public final Lcom/ltwoo/estep/module/login/SetPasswordActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "SetPasswordActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0002\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/SetPasswordActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "setPassword",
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

.method public static synthetic $r8$lambda$VuPvggAN2ayk9onKstnyQ7qDXtg(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$dToccZ75doX8nWWiBA_4mvgX5tk(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Landroid/view/View;)V
  .registers 2
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Landroid/view/View;)V
  .registers 2
  .line 36
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->setPassword()V
    return-void
.end method

.method private final setPassword()V
  .registers 7
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "data"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;
  .line 43
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->loginCode:Ljava/lang/String;
    const-string v3, "login_code"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;->etPassword:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;->etPassword2:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
  .line 48
    const-string v3, ""
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    const-string v5, "getString(...)"
    if-nez v4, :L3
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
    goto/16 :L3
  :L0
  .line 52
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
  .line 53
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->passwords_entered_twice_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 57
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->checkPassword(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L2
  .line 58
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->register_password_require:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L2
  .line 63
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 64
    move-object v3, v2
    check-cast v3, Ljava/util/Map;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/EncryptUtils;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v4, "encryptMD5ToString(...)"
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v4
    const-string v5, "getDefault(...)"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, v4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    const-string/jumbo v4, "toLowerCase(...)"
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v4, "password"
    invoke-interface { v3, v4, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 65
    const-string/jumbo v1, "token"
    iget-object v4, v0, Lcom/ltwoo/estep/module/login/LoginBean$DataBean;->token:Ljava/lang/String;
    invoke-interface { v3, v1, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 66
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v2 }, Lcom/ltwoo/estep/api/ApiService;->setPassword(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 67
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 68
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 69
    new-instance v2, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;
    invoke-direct { v2, p0, v0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity$setPassword$1;-><init>(Lcom/ltwoo/estep/module/login/SetPasswordActivity;Lcom/ltwoo/estep/module/login/LoginBean$DataBean;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
  :L3
  .line 49
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->password_cannot_be_empty:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/login/SetPasswordActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/login/SetPasswordActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;->btnConfirm:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/SetPasswordActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/login/SetPasswordActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 30
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/SetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputPasswordBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
.end method
