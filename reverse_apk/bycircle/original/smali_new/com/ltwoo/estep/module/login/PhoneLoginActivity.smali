.class public final Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "PhoneLoginActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActLoginBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nPhoneLoginActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PhoneLoginActivity.kt\ncom/ltwoo/estep/module/login/PhoneLoginActivity\n+ 2 View.kt\nandroidx/core/view/ViewKt\n*L\n1#1,299:1\n255#2:300\n*S KotlinDebug\n*F\n+ 1 PhoneLoginActivity.kt\ncom/ltwoo/estep/module/login/PhoneLoginActivity\n*L\n150#1:300\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\t\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0012\u001a\u00020\u0013H\u0016J\u0008\u0010\u0014\u001a\u00020\u0013H\u0014J\u0010\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0006\u0010\u0018\u001a\u00020\u0013J\u001e\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u000b2\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u001cH\u0016J\u0008\u0010\u001e\u001a\u00020\u0013H\u0016J\u0008\u0010\u001f\u001a\u00020\u0013H\u0017J\u0008\u0010 \u001a\u00020\u0013H\u0002J\u0010\u0010!\u001a\u00020\u00132\u0006\u0010\"\u001a\u00020\u001dH\u0002J\u0010\u0010#\u001a\u00020\u00132\u0006\u0010$\u001a\u00020\u001dH\u0002J\u0008\u0010%\u001a\u00020\u0013H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006&"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/PhoneLoginActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActLoginBinding;",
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
    "onResume",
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
    "captcha",
    "showImgDialog",
    "base64Img",
    "sendSMS",
    "imgCode",
    "onDestroy",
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

.method public static synthetic $r8$lambda$5G2L5dlaIrPmqV3DkAxw1LBI24A(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$7(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Bqw\u002dxDucVX7XrLstZWf_G3etjDE(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$EOOOa5Sj\u002djy4l9ttIBiFrPaMdw4(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$4(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$VLu54h0oAneGJmIwXN6TYTYa8zw(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$adHKSzaBvjUx9M9nu\u002daRivuPWmk(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$e3U\u002drobq\u002d\u002dfQBY9n2u41_0KZzYU(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$5(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$k5b8FSD4Bfnwksf_1Rho9zGr3Eo(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$8(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$tS_LQIjrpetoKDwq1s0aKxB3aEc(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$6(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$vA30aXuYlY34_LHs12wp0wrIHEQ(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->initListener$lambda$3(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 40
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)Lcom/ltwoo/estep/databinding/ActLoginBinding;
  .registers 1
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    return-object p0
.end method

.method public final static synthetic access$sendSMS(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Ljava/lang/String;)V
  .registers 2
  .line 40
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->sendSMS(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$showImgDialog(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Ljava/lang/String;)V
  .registers 2
  .line 40
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->showImgDialog(Ljava/lang/String;)V
    return-void
.end method

.method private final captcha()V
  .registers 5
  .line 168
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->etAccount:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 169
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 170
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 173
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 174
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string v3, "mobile"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 175
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->captcha(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 176
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 177
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 178
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$captcha$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$captcha$1;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
  .line 115
    check-cast p0, Landroid/content/Context;
    const-class p1, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 4
  .line 119
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 120
    sget v0, Lcom/ltwoo/estep/R$string;->user_agreement_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 121
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_1_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 118
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 4
  .line 126
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 127
    sget v0, Lcom/ltwoo/estep/R$string;->privacy_policy_title:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 128
    const-string/jumbo v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getTerm_2_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 125
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 132
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    if-eqz p1, :L0
  .line 133
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;->ivCheck:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_uncheck:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L1
  :L0
  .line 135
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;->ivCheck:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L1
  .line 137
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    xor-int/lit8 p1, p1, 1
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 2
  .line 139
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$5(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 142
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    if-eqz p1, :L0
  .line 144
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->captcha()V
    return-void
  :L0
  .line 146
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->check_term_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method private final static initListener$lambda$6(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 150
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;->llOtherLoginFun:Landroid/widget/LinearLayout;
    const-string v0, "llOtherLoginFun"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/view/View;
  .line 300
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    if-nez p1, :L0
  .line 151
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->llOtherLoginFun:Landroid/widget/LinearLayout;
    const/16 p1, 8
    invoke-virtual { p0, p1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
  :L0
  .line 153
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->llOtherLoginFun:Landroid/widget/LinearLayout;
    const/4 p1, 0
    invoke-virtual { p0, p1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
.end method

.method private final static initListener$lambda$7(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 157
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  .line 158
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$8(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Landroid/view/View;)V
  .registers 3
  .line 161
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/login/EmailLoginActivity;
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  .line 162
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->finish()V
    return-void
.end method

.method private final sendSMS(Ljava/lang/String;)V
  .registers 7
  .line 246
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->etAccount:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 247
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 248
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 251
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 252
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string/jumbo v3, "type"
    const-string v4, "2"
    invoke-interface { v2, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 253
    const-string v3, "mobile"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 254
    const-string v3, "imageCode"
    invoke-interface { v2, v3, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 255
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLoginBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCode()Ljava/lang/String;
    move-result-object p1
    const-string v3, "country"
    invoke-interface { v2, v3, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 256
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v1 }, Lcom/ltwoo/estep/api/ApiService;->sendSMS(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 257
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 258
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 259
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$sendSMS$1;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;Ljava/lang/String;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final showImgDialog(Ljava/lang/String;)V
  .registers 5
  .line 210
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 211
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 212
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_image_verification_input:I
    new-instance v2, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$showImgDialog$1;
    invoke-direct { v2, p1, p0, v1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$showImgDialog$1;-><init>(Ljava/lang/String;Lcom/ltwoo/estep/module/login/PhoneLoginActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 242
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final startTimer(J)V
  .registers 4
  .line 66
    new-instance v0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$startTimer$1;
    invoke-direct { v0, p1, p2, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$startTimer$1;-><init>(JLcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
  .line 76
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$startTimer$1;->start()Landroid/os/CountDownTimer;
    move-result-object p1
  .line 66
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->timer:Landroid/os/CountDownTimer;
    return-void
.end method

.method public final enableLogin()V
  .registers 4
  .line 80
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 81
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->get_verification_code:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 82
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const/4 v0, 0
  .line 83
    iput v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->login_error_num:I
  .line 84
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_num"
    iget v2, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->login_error_num:I
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
    return-void
.end method

.method public final getLogin_error_num()I
  .registers 2
  .line 42
    iget v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->login_error_num:I
    return v0
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 114
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->tvSkip:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->tvTerm1:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 124
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->tvTerm2:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 131
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->ivCheck:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    const-wide/16 v2, 500
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 139
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 141
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 149
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->llOtherLogin:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda6;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda6;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 156
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->llPwdLogin:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda7;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 160
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->llEmailLogin:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda8;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/module/login/PhoneLoginActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 4
  .line 91
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 92
    const-string v0, "term"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "agree_term"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->decodeBool(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
  .line 93
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->ivCheck:Landroid/widget/ImageView;
    iget-boolean v1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    if-eqz v1, :L0
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    goto :L1
  :L0
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_uncheck:I
  :L1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 95
    const-string v0, "language"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v1
    const-string v2, "SP_LANGUAGE"
    invoke-virtual { v0, v2, v1 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L6
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/16 v2, 3246
    if-eq v1, v2, :L4
    const/16 v2, 3886
    if-eq v1, v2, :L2
    goto :L6
  :L2
    const-string/jumbo v1, "zh"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    goto :L6
  :L3
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->CHINESE_SIMPLIFIED:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .line 98
    sget v0, Lcom/ltwoo/estep/R$string;->country_or_region:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->setDialogTitle(Ljava/lang/String;)V
    return-void
  :L4
  .line 95
    const-string v1, "es"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    goto :L6
  :L5
  .line 101
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->SPANISH:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .line 102
    sget v0, Lcom/ltwoo/estep/R$string;->country_or_region:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->setDialogTitle(Ljava/lang/String;)V
    return-void
  :L6
  .line 105
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .line 107
    sget v0, Lcom/ltwoo/estep/R$string;->country_or_region:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->setDialogTitle(Ljava/lang/String;)V
    return-void
.end method

.method public final isCheck()Z
  .registers 2
  .line 41
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    return v0
.end method

.method protected onDestroy()V
  .registers 2
  .line 293
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 294
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->timer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 295
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
    const/4 v0, 0
  .line 296
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->timer:Landroid/os/CountDownTimer;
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

.method protected onResume()V
  .registers 5
  .line 51
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onResume()V
  .line 52
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "login_error_num"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->login_error_num:I
  .line 53
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_last_time"
    invoke-virtual { v0, v1 }, Lcom/tencent/mmkv/MMKV;->decodeLong(Ljava/lang/String;)J
    move-result-wide v0
  .line 54
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isTimeDifferenceGreaterThanFiveMinutes(J)Z
    move-result v2
    if-eqz v2, :L0
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    return-void
  :L0
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActLoginBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActLoginBinding;->btnSendCode:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const v2, 300000
    int-to-long v2, v2
    add-long/2addr v0, v2
  .line 60
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 61
    invoke-direct { p0, v0, v1 }, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->startTimer(J)V
    return-void
.end method

.method public final setCheck(Z)V
  .registers 2
  .line 41
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->isCheck:Z
    return-void
.end method

.method public final setLogin_error_num(I)V
  .registers 2
  .line 42
    iput p1, p0, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;->login_error_num:I
    return-void
.end method
