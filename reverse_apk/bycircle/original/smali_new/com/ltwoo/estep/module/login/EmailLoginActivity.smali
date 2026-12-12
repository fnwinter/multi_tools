.class public final Lcom/ltwoo/estep/module/login/EmailLoginActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "EmailLoginActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/login/EmailLoginActivity$NoUnderlineSpan;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001!B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u0016H\u0002J\u0006\u0010\u0017\u001a\u00020\u0013J\u001e\u0010\u0018\u001a\u00020\u00132\u0006\u0010\u0019\u001a\u00020\u000b2\u000c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u001bH\u0016J\u0008\u0010\u001d\u001a\u00020\u0013H\u0016J\u0008\u0010\u001e\u001a\u00020\u0013H\u0017J\u0008\u0010\u001f\u001a\u00020\u0013H\u0002J\u0008\u0010 \u001a\u00020\u0013H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/EmailLoginActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;",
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
    "startTimer",
    "remainingTime",
    "",
    "enableLogin",
    "onPermissionsDenied",
    "requestCode",
    "perms",
    "",
    "",
    "initView",
    "initListener",
    "sendCode",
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

.method public static synthetic $r8$lambda$L9fAPZ71o4bBQzWXAv9LKzt__HY(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$XGKFjT8MPwv8C6Ye_\u002dd7\u002djsuDn0(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->initListener$lambda$5(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$eJpqevN9\u002dehiQpGKSqBRaGQ1Yr8(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->initListener$lambda$3(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$mDu9MAug785v3vnHz85vDCbuyFI(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ooRIPTSOOvex8\u002dzanBvB6yfIAa0(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->initListener$lambda$4(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$z8BS534vCdGABIk995TMIs\u002dYr94(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
  .registers 1
  .line 32
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    return-object p0
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
  .line 87
    check-cast p0, Landroid/content/Context;
    const-class p1, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 4
  .line 90
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 91
    sget v0, Lcom/ltwoo/estep/R$string;->user_agreement_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 92
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_1_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 90
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 4
  .line 95
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 96
    sget v0, Lcom/ltwoo/estep/R$string;->privacy_policy_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 97
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_2_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 95
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 100
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
    if-eqz p1, :L0
  .line 101
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->ivCheck:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_uncheck:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L1
  :L0
  .line 103
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->ivCheck:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L1
  .line 105
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
    xor-int/lit8 p1, p1, 1
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 2
  .line 107
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$5(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 109
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
    if-eqz p1, :L0
  .line 110
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->sendCode()V
    return-void
  :L0
  .line 112
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->check_term_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method private final sendCode()V
  .registers 5
  .line 120
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->etAccount:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 121
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    const-string v2, "getString(...)"
    if-eqz v1, :L0
  .line 122
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->email_address_cannot_be_empty:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 125
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isEmail(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L1
  .line 126
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->incorrect_email_format:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 129
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 130
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string v3, "mail"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 131
    sget-object v2, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v2
    invoke-interface { v2, v1 }, Lcom/ltwoo/estep/api/ApiService;->sendMail(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 132
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 133
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v1
  .line 134
    new-instance v2, Lcom/ltwoo/estep/module/login/EmailLoginActivity$sendCode$1;
    invoke-direct { v2, p0, v0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$sendCode$1;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;Ljava/lang/String;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final startTimer(J)V
  .registers 4
  .line 53
    new-instance v0, Lcom/ltwoo/estep/module/login/EmailLoginActivity$startTimer$1;
    invoke-direct { v0, p1, p2, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$startTimer$1;-><init>(JLcom/ltwoo/estep/module/login/EmailLoginActivity;)V
  .line 63
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$startTimer$1;->start()Landroid/os/CountDownTimer;
    move-result-object p1
  .line 53
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->timer:Landroid/os/CountDownTimer;
    return-void
.end method

.method public final enableLogin()V
  .registers 4
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->get_verification_code:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const/4 v0, 0
  .line 70
    iput v0, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->login_error_num:I
  .line 71
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_num"
    iget v2, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->login_error_num:I
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
    return-void
.end method

.method public final getLogin_error_num()I
  .registers 2
  .line 34
    iget v0, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->login_error_num:I
    return v0
.end method

.method public initData()V
  .registers 5
  .line 39
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "login_error_num"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->login_error_num:I
  .line 40
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_last_time"
    invoke-virtual { v0, v1 }, Lcom/tencent/mmkv/MMKV;->decodeLong(Ljava/lang/String;)J
    move-result-wide v0
  .line 41
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isTimeDifferenceGreaterThanFiveMinutes(J)Z
    move-result v2
    if-eqz v2, :L0
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    return-void
  :L0
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const v2, 300000
    int-to-long v2, v2
    add-long/2addr v0, v2
  .line 47
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 48
    invoke-direct { p0, v0, v1 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->startTimer(J)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 86
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->tvSkip:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 89
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->tvTerm1:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 94
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->tvTerm2:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 99
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->ivCheck:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V
    const-wide/16 v2, 500
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 107
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 108
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->btnLogin:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 4
  .line 78
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 79
    const-string v0, "term"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "agree_term"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeBool(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
  .line 80
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;->ivCheck:Landroid/widget/ImageView;
    iget-boolean v1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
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
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
    return v0
.end method

.method protected onDestroy()V
  .registers 2
  .line 177
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 178
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->timer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 179
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
    const/4 v0, 0
  .line 180
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->timer:Landroid/os/CountDownTimer;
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
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->isCheck:Z
    return-void
.end method

.method public final setLogin_error_num(I)V
  .registers 2
  .line 34
    iput p1, p0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;->login_error_num:I
    return-void
.end method
