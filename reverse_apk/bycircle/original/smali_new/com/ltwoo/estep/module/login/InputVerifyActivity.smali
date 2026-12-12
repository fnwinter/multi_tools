.class public final Lcom/ltwoo/estep/module/login/InputVerifyActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "InputVerifyActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0010\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010!\u001a\u00020\"H\u0016J\u0010\u0010#\u001a\u00020\"2\u0006\u0010$\u001a\u00020%H\u0002J\u0008\u0010&\u001a\u00020\"H\u0016J\u0008\u0010'\u001a\u00020\"H\u0016J\u0008\u0010(\u001a\u00020\"H\u0002J\u0010\u0010)\u001a\u00020\"2\u0006\u0010*\u001a\u00020\u0006H\u0002J\u0010\u0010+\u001a\u00020\"2\u0006\u0010,\u001a\u00020\u0006H\u0002J\u0008\u0010-\u001a\u00020\"H\u0002J\u0008\u0010.\u001a\u00020\"H\u0002J\u000e\u0010/\u001a\u00020\"2\u0006\u00100\u001a\u00020\u0006J\u0008\u00101\u001a\u00020\"H\u0002J\u0008\u00102\u001a\u00020\"H\u0003J\u0006\u00103\u001a\u00020\"J\u0008\u00104\u001a\u00020\"H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\u0008\"\u0004\u0008\r\u0010\nR\u001a\u0010\u000e\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0008\"\u0004\u0008\u0010\u0010\nR\u001a\u0010\u0011\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0008\"\u0004\u0008\u0013\u0010\nR\u001a\u0010\u0014\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u001a\u0010\u0019\u001a\u00020\u001aX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001eR\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00065"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/InputVerifyActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;",
    "<init>",
    "()V",
    "mobile",
    "",
    "getMobile",
    "()Ljava/lang/String;",
    "setMobile",
    "(Ljava/lang/String;)V",
    "country",
    "getCountry",
    "setCountry",
    "email",
    "getEmail",
    "setEmail",
    "smsCode",
    "getSmsCode",
    "setSmsCode",
    "isMobileLogin",
    "",
    "()Z",
    "setMobileLogin",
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
    "initView",
    "initListener",
    "captcha",
    "showImgDialog",
    "base64Img",
    "sendSMS",
    "imgCode",
    "mobileLogin",
    "emailLogin",
    "loginErrorToast",
    "msg",
    "sendEmail",
    "smsTiming",
    "enableLogin",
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

.field private country:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private isMobileLogin:Z

.field private login_error_num:I

.field private mobile:Ljava/lang/String;

.field private smsCode:Ljava/lang/String;

.field private timer:Landroid/os/CountDownTimer;

.method public static synthetic $r8$lambda$ESNRm3Vy072GNzxWXRY3LpzD6xA(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Tj79_0dpmlmMZkHc7MUewScaVqQ(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$W0xfZ3h4mx5vnnT2sdi8C9sbVVI(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$xMEJ\u002dqfloGpglSDV\u002dK34GmrUFtQ(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsTiming$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 35
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 36
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
  .line 37
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->country:Ljava/lang/String;
  .line 39
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
  .line 41
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    const/4 v0, 1
  .line 43
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->isMobileLogin:Z
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
  .registers 1
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    return-object p0
.end method

.method public final static synthetic access$sendSMS(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Ljava/lang/String;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->sendSMS(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$showImgDialog(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Ljava/lang/String;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->showImgDialog(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$smsTiming(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
  .registers 1
  .line 35
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsTiming()V
    return-void
.end method

.method private final captcha()V
  .registers 5
  .line 121
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 122
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "mobile"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 123
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->captcha(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 124
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 125
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 126
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$captcha$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$captcha$1;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final emailLogin()V
  .registers 5
  .line 293
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    const-string v2, "getString(...)"
    if-eqz v0, :L0
  .line 294
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->enter_your_email:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 297
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 298
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->notify_code_null_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 301
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 302
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "account"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 303
    const-string/jumbo v2, "type"
    const-string v3, "2"
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 304
    const-string v2, "code"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 305
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->login(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 306
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 307
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 308
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$emailLogin$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$emailLogin$1;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
  .registers 2
  .line 93
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
  .registers 2
  .line 95
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->isMobileLogin:Z
    if-eqz p1, :L0
  .line 96
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->captcha()V
    return-void
  :L0
  .line 98
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->sendEmail()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/login/InputVerifyActivity;Landroid/view/View;)V
  .registers 2
  .line 102
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->isMobileLogin:Z
    if-eqz p1, :L0
  .line 103
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobileLogin()V
    return-void
  :L0
  .line 105
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->emailLogin()V
    return-void
.end method

.method private final mobileLogin()V
  .registers 5
  .line 235
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    const-string v2, "getString(...)"
    if-eqz v0, :L0
  .line 236
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 239
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 240
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->notify_code_null_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 243
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 244
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "account"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 245
    const-string/jumbo v2, "type"
    const-string v3, "0"
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 246
    const-string v2, "code"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 247
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->login(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 248
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 249
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 250
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final sendEmail()V
  .registers 5
  .line 369
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
  .line 370
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    const-string v2, "getString(...)"
    if-eqz v1, :L0
  .line 371
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->email_address_cannot_be_empty:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 374
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isEmail(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L1
  .line 375
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->incorrect_email_format:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 378
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 379
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string v3, "mail"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 380
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->sendMail(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 381
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 382
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 383
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$sendEmail$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$sendEmail$1;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final sendSMS(Ljava/lang/String;)V
  .registers 6
  .line 193
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 194
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 197
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 198
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string/jumbo v2, "type"
    const-string v3, "2"
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 199
    const-string v2, "mobile"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 200
    const-string v2, "country"
    iget-object v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->country:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 201
    const-string v2, "imageCode"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 202
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->sendSMS(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 203
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 204
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 205
    new-instance v0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$sendSMS$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$sendSMS$1;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final showImgDialog(Ljava/lang/String;)V
  .registers 5
  .line 157
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 158
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 159
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_image_verification_input:I
    new-instance v2, Lcom/ltwoo/estep/module/login/InputVerifyActivity$showImgDialog$1;
    invoke-direct { v2, p1, p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$showImgDialog$1;-><init>(Ljava/lang/String;Lcom/ltwoo/estep/module/login/InputVerifyActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 189
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final smsTiming()V
  .registers 5
  .line 416
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;
    invoke-direct { v0 }, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V
    const/16 v1, 60
    iput v1, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 417
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, v0, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v2, v3, v1 }, Lcom/ltwoo/estep/utils/RxTimerUtil;->interval(JLcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
    return-void
.end method

.method private final static smsTiming$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
  .registers 6
  .line 418
    iget v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    const/4 v1, 1
    sub-int/2addr v0, v1
    iput v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 419
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->tvResend:Landroid/widget/TextView;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 420
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->tvResend:Landroid/widget/TextView;
    iget v2, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "s"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 421
    iget p0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    if-nez p0, :L0
  .line 422
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->tvResend:Landroid/widget/TextView;
    invoke-virtual { p0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 423
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->tvResend:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->resend:I
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 424
    invoke-static { }, Lcom/ltwoo/estep/utils/RxTimerUtil;->cancel()V
  :L0
    return-void
.end method

.method private final startTimer(J)V
  .registers 4
  .line 65
    new-instance v0, Lcom/ltwoo/estep/module/login/InputVerifyActivity$startTimer$1;
    invoke-direct { v0, p1, p2, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$startTimer$1;-><init>(JLcom/ltwoo/estep/module/login/InputVerifyActivity;)V
  .line 75
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$startTimer$1;->start()Landroid/os/CountDownTimer;
    move-result-object p1
  .line 65
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->timer:Landroid/os/CountDownTimer;
    return-void
.end method

.method public final enableLogin()V
  .registers 4
  .line 430
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 431
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->confirm:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 432
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const/4 v0, 0
  .line 433
    iput v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
  .line 434
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_num"
    iget v2, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
    invoke-virtual { v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
    return-void
.end method

.method public final getCountry()Ljava/lang/String;
  .registers 2
  .line 37
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->country:Ljava/lang/String;
    return-object v0
.end method

.method public final getEmail()Ljava/lang/String;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
    return-object v0
.end method

.method public final getLogin_error_num()I
  .registers 2
  .line 45
    iget v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
    return v0
.end method

.method public final getMobile()Ljava/lang/String;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    return-object v0
.end method

.method public final getSmsCode()Ljava/lang/String;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    return-object v0
.end method

.method public initData()V
  .registers 5
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "type"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "mobile"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->isMobileLogin:Z
  .line 53
    const-string v2, ""
    if-eqz v0, :L3
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    move-object v0, v2
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "country"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L1
    goto :L2
  :L1
    move-object v2, v0
  :L2
    iput-object v2, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->country:Ljava/lang/String;
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->textView24:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->textView24:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L6
  :L3
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "email"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L4
    goto :L5
  :L4
    move-object v2, v0
  :L5
    iput-object v2, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->textView24:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->textView24:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L6
  .line 61
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsTiming()V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 93
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 94
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->tvResend:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 101
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 108
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;
    new-instance v1, Lcom/ltwoo/estep/module/login/InputVerifyActivity$initListener$4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity$initListener$4;-><init>(Lcom/ltwoo/estep/module/login/InputVerifyActivity;)V
    check-cast v1, Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    invoke-virtual { v0, v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setOnInputListener(Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;)V
    return-void
.end method

.method public initView()V
  .registers 5
  .line 79
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "login_error_num"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
  .line 80
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v1, "login_error_last_time"
    invoke-virtual { v0, v1 }, Lcom/tencent/mmkv/MMKV;->decodeLong(Ljava/lang/String;)J
    move-result-wide v0
  .line 81
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isTimeDifferenceGreaterThanFiveMinutes(J)Z
    move-result v2
    if-eqz v2, :L0
  .line 82
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 83
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    return-void
  :L0
  .line 85
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 86
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const v2, 300000
    int-to-long v2, v2
    add-long/2addr v0, v2
  .line 87
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 88
    invoke-direct { p0, v0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->startTimer(J)V
    return-void
.end method

.method public final isMobileLogin()Z
  .registers 2
  .line 43
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->isMobileLogin:Z
    return v0
.end method

.method public final loginErrorToast(Ljava/lang/String;)V
  .registers 6
    const-string v0, "msg"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 351
    iget v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
  .line 352
    const-string v0, "error_login"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    const-string v2, "login_error_num"
    iget v3, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
    invoke-virtual { v1, v2, v3 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z
  .line 353
    iget v1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
    const/4 v2, 5
    if-lt v1, v2, :L0
  .line 354
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    const-string v0, "login_error_last_time"
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    invoke-virtual { p1, v0, v1, v2 }, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;J)Z
  .line 355
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->login_falied_many_times:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    const-wide/32 v0, 300000
  .line 357
    invoke-direct { p0, v0, v1 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->startTimer(J)V
  .line 359
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 360
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    return-void
  :L0
  .line 363
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 439
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 440
    iget-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->timer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 441
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
    const/4 v0, 0
  .line 442
    iput-object v0, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->timer:Landroid/os/CountDownTimer;
  :L0
    return-void
.end method

.method public final setCountry(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->country:Ljava/lang/String;
    return-void
.end method

.method public final setEmail(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->email:Ljava/lang/String;
    return-void
.end method

.method public final setLogin_error_num(I)V
  .registers 2
  .line 45
    iput p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->login_error_num:I
    return-void
.end method

.method public final setMobile(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->mobile:Ljava/lang/String;
    return-void
.end method

.method public final setMobileLogin(Z)V
  .registers 2
  .line 43
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->isMobileLogin:Z
    return-void
.end method

.method public final setSmsCode(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/InputVerifyActivity;->smsCode:Ljava/lang/String;
    return-void
.end method
