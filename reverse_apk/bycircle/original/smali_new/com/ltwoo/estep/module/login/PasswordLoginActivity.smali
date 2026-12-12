.class public final Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "PasswordLoginActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/login/PasswordLoginActivity$NoUnderlineSpan;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010\t\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001#B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0012\u001a\u00020\u0013H\u0016J\u001e\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u000b2\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0017H\u0016J\u0008\u0010\u0019\u001a\u00020\u0013H\u0016J\u0008\u0010\u001a\u001a\u00020\u0013H\u0017J\u0008\u0010\u001b\u001a\u00020\u0013H\u0002J\u000e\u0010\u001c\u001a\u00020\u00132\u0006\u0010\u001d\u001a\u00020\u0018J\u0010\u0010\u001e\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020 H\u0002J\u0006\u0010!\u001a\u00020\u0013J\u0008\u0010\"\u001a\u00020\u0013H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006$"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/PasswordLoginActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;",
    "<init>",
    "()V",
    "isCheck",
    "",
    "()Z",
    "setCheck",
    "(Z)V",
    "login_error_num",
    "",
    "getLogin_error_num",
    "()I",
    "setLogin_error_num",
    "(I)V",
    "timer",
    "Landroid/os/CountDownTimer;",
    "initData",
    "",
    "onPermissionsDenied",
    "requestCode",
    "perms",
    "",
    "",
    "initView",
    "initListener",
    "login",
    "loginErrorToast",
    "msg",
    "startTimer",
    "remainingTime",
    "",
    "enableLogin",
    "onDestroy",
    "NoUnderlineSpan",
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

.field private isCheck:Z

.field private login_error_num:I

.field private timer:Landroid/os/CountDownTimer;

.method public static synthetic $r8$lambda$\u002d88OvLcLngnlXXfHwzyG6PIQWWo(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$5dz0W1YH\u002dCvo\u002dLCf\u002dna7FSPeKVY(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$_kUEoYapQwE3\u002dd8bXLekOl3aokQ(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$hWcKk97fpf7LR5_B2nMnP8ErnhI(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->initListener$lambda$5(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$no9k5RnxNmGL9MTlE7F0HQkE3Z0(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->initListener$lambda$3(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$pVXNx6LNtD7UJhagynYPbnt8l68(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->initListener$lambda$4(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
  .registers 1
  .line 32
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    return-object p0
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
  .line 66
    check-cast p0, Landroid/content/Context;
    const-class p1, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 4
  .line 69
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 70
    sget v0, Lcom/ltwoo/estep/R$string;->user_agreement_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 71
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_1_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 69
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 4
  .line 74
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 75
    sget v0, Lcom/ltwoo/estep/R$string;->privacy_policy_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 76
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_2_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 74
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 79
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    if-eqz p1, :L0
  .line 80
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->ivCheck:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_uncheck:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L1
  :L0
  .line 82
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->ivCheck:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L1
  .line 84
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    xor-int/lit8 p1, p1, 1
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 2
  .line 86
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$5(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 88
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    if-eqz p1, :L0
  .line 89
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login()V
    return-void
  :L0
  .line 91
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->check_term_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method private final login()V
  .registers 7
  .line 99
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->etAccount:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 100
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->etPassword:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
  .line 101
    const-string v2, ""
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    const-string v4, "getString(...)"
    if-eqz v3, :L0
  .line 102
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 105
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 106
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->password_cannot_be_empty:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 109
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 110
    move-object v3, v2
    check-cast v3, Ljava/util/Map;
    const-string v4, "account"
    invoke-interface { v3, v4, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 111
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
  .line 112
    const-string/jumbo v1, "type"
    const-string v4, "1"
    invoke-interface { v3, v1, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 113
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v2 }, Lcom/ltwoo/estep/api/ApiService;->login(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 114
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 115
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 116
    new-instance v2, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;
    invoke-direct { v2, p0, v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$login$1;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;Ljava/lang/String;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final startTimer(J)V
  .registers 4
  .line 192
    new-instance v0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;
    invoke-direct { v0, p1, p2, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;-><init>(JLcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
  .line 202
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$startTimer$1;->start()Landroid/os/CountDownTimer;
    move-result-object p1
  .line 192
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->timer:Landroid/os/CountDownTimer;
    return-void
.end method

.method public final enableLogin()V
  .registers 4
  .line 206
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 207
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->login_txt:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 208
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const/4 v0, 0
  .line 209
    iput v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
  .line 210
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_num"
    iget v2, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
    return-void
.end method

.method public final getLogin_error_num()I
  .registers 2
  .line 34
    iget v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
    return v0
.end method

.method public initData()V
  .registers 5
  .line 40
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "login_error_num"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
  .line 41
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_last_time"
    invoke-virtual { v0, v1 }, Lcom/tencent/mmkv/MMKV;->decodeLong(Ljava/lang/String;)J
    move-result-wide v0
  .line 42
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isTimeDifferenceGreaterThanFiveMinutes(J)Z
    move-result v2
    if-eqz v2, :L0
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    return-void
  :L0
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const v2, 300000
    int-to-long v2, v2
    add-long/2addr v0, v2
  .line 48
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 49
    invoke-direct { p0, v0, v1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->startTimer(J)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->tvSkip:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->tvTerm1:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 73
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->tvTerm2:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 78
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->ivCheck:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
    const-wide/16 v2, 500
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 86
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 87
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 4
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 58
    const-string v0, "term"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "agree_term"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeBool(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->ivCheck:Landroid/widget/ImageView;
    iget-boolean v1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    if-eqz v1, :L0
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    goto :L1
  :L0
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_uncheck:I
  :L1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    return-void
.end method

.method public final isCheck()Z
  .registers 2
  .line 33
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    return v0
.end method

.method public final loginErrorToast(Ljava/lang/String;)V
  .registers 6
    const-string v0, "msg"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 175
    iget v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
  .line 176
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "login_error_num"
    iget v3, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
  .line 177
    iget v1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
    const/4 v2, 5
    if-lt v1, v2, :L0
  .line 178
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    const-string v0, "login_error_last_time"
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    invoke-virtual { p1, v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;J)Z
  .line 179
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->login_falied_many_times:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    const-wide/32 v0, 300000
  .line 181
    invoke-direct { p0, v0, v1 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->startTimer(J)V
  .line 183
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 184
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    return-void
  :L0
  .line 187
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 224
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 225
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->timer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 226
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
    const/4 v0, 0
  .line 227
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->timer:Landroid/os/CountDownTimer;
  :L0
    return-void
.end method

.method public onPermissionsDenied(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public final setCheck(Z)V
  .registers 2
  .line 33
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->isCheck:Z
    return-void
.end method

.method public final setLogin_error_num(I)V
  .registers 2
  .line 34
    iput p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;->login_error_num:I
    return-void
.end method
