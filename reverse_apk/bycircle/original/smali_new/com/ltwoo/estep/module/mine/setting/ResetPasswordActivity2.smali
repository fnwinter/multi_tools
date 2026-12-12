.class public final Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "ResetPasswordActivity2.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016J\u0008\u0010\t\u001a\u00020\u0008H\u0016J\u0008\u0010\n\u001a\u00020\u0008H\u0017J\u0008\u0010\u000b\u001a\u00020\u0008H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;",
    "<init>",
    "()V",
    "smsToken",
    "",
    "initData",
    "",
    "initView",
    "initListener",
    "reset",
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

.field private smsToken:Ljava/lang/String;

.method public static synthetic $r8$lambda$4bjFIjyPJNaCBGBnGocqlKZekCg(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$eozNhS7BMntqgHqHUNu\u002d78w1VHk(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 21
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 23
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->smsToken:Ljava/lang/String;
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;Landroid/view/View;)V
  .registers 2
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;Landroid/view/View;)V
  .registers 2
  .line 37
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->reset()V
    return-void
.end method

.method private final reset()V
  .registers 6
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;->etPassword:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;->etPassword2:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
  .line 45
    const-string v2, ""
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    const-string v3, "getString(...)"
    if-eqz v2, :L0
  .line 46
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->password_cannot_be_empty:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 49
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 50
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->passwords_entered_no_same:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 53
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->checkPassword(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L2
  .line 54
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->register_password_require:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L2
  .line 57
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 58
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string v3, "smsToken"
    iget-object v4, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->smsToken:Ljava/lang/String;
    invoke-interface { v2, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 59
    invoke-static { v0 }, Lcom/blankj/utilcode/util/EncryptUtils;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v3, "encryptMD5ToString(...)"
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    const-string v4, "getDefault(...)"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, v3 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v3, "toLowerCase(...)"
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v3, "password"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 60
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->resetPassword(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 61
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 62
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 63
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$reset$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$reset$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;->btnConfirm:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 29
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpassword2Binding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->reset_password:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 30
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "smsToken"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity2;->smsToken:Ljava/lang/String;
    return-void
.end method
