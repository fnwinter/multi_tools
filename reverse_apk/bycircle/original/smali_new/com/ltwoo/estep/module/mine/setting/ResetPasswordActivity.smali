.class public final Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "ResetPasswordActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\t\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0008\u001a\u00020\tH\u0016J\u0008\u0010\n\u001a\u00020\tH\u0016J\u0008\u0010\u000b\u001a\u00020\tH\u0017J\u0008\u0010\u000c\u001a\u00020\tH\u0002J\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\u0006H\u0002J\u0010\u0010\u000f\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u0006H\u0002J\u0010\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;",
    "<init>",
    "()V",
    "vid",
    "",
    "smsCode",
    "initData",
    "",
    "initView",
    "initListener",
    "captcha",
    "showImgDialog",
    "base64Img",
    "sendSMS",
    "imgCode",
    "smsCheck",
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

.field private smsCode:Ljava/lang/String;

.field private vid:Ljava/lang/String;

.method public static synthetic $r8$lambda$95rp73qpB9U4ZoDG6rEpMmQ7pCM(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$PIjc4rdIiAGnRmoaHSKUHmqyBtQ(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Vq8NQZmesivf5PvkecCjwoiZbzY(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 35
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 37
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->vid:Ljava/lang/String;
  .line 38
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->smsCode:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
  .registers 1
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    return-object p0
.end method

.method public final static synthetic access$sendSMS(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->sendSMS(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$setSmsCode$p(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->smsCode:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setVid$p(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->vid:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$showImgDialog(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->showImgDialog(Ljava/lang/String;)V
    return-void
.end method

.method private final captcha()V
  .registers 5
  .line 85
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->etAccount:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 86
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 87
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 90
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 91
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string v3, "mobile"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 92
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->captcha(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 93
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 94
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 95
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$captcha$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$captcha$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
  .registers 2
  .line 64
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
  .registers 2
  .line 66
    iget-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->vid:Ljava/lang/String;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->smsCheck(Ljava/lang/String;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Landroid/view/View;)V
  .registers 2
  .line 69
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->captcha()V
    return-void
.end method

.method private final sendSMS(Ljava/lang/String;)V
  .registers 7
  .line 163
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->etAccount:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 164
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 165
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->account_null_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 168
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 169
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string/jumbo v3, "type"
    const-string v4, "3"
    invoke-interface { v2, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 170
    const-string v3, "mobile"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 171
    const-string v0, "imageCode"
    invoke-interface { v2, v0, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 172
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCode()Ljava/lang/String;
    move-result-object p1
    const-string v0, "country"
    invoke-interface { v2, v0, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 173
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v1 }, Lcom/ltwoo/estep/api/ApiService;->sendSMS(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 174
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 175
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 176
    new-instance v0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final showImgDialog(Ljava/lang/String;)V
  .registers 5
  .line 127
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 128
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 129
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_image_verification_input:I
    new-instance v2, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;
    invoke-direct { v2, p1, p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;-><init>(Ljava/lang/String;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 159
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final smsCheck(Ljava/lang/String;)V
  .registers 5
  .line 210
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
    new-array v1, v1, [Lkotlin/Pair;
    const-string/jumbo v2, "vid"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    const-string p1, "code"
    iget-object v2, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->smsCode:Ljava/lang/String;
    invoke-static { p1, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 1
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->smsCheck(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 211
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 212
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 213
    new-instance v0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$smsCheck$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 64
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnConfirm:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnSendCode:Landroid/widget/TextView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$initListener$4;-><init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    check-cast v1, Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    invoke-virtual { v0, v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setOnInputListener(Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;)V
    return-void
.end method

.method public initView()V
  .registers 4
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->reset_password:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 45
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
    if-eqz v0, :L4
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/16 v2, 3246
    if-eq v1, v2, :L2
    const/16 v2, 3886
    if-eq v1, v2, :L0
    goto :L4
  :L0
    const-string/jumbo v1, "zh"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    goto :L4
  :L1
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->CHINESE_SIMPLIFIED:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .line 48
    sget v0, Lcom/ltwoo/estep/R$string;->country_or_region:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->setDialogTitle(Ljava/lang/String;)V
    return-void
  :L2
  .line 45
    const-string v1, "es"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    goto :L4
  :L3
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->SPANISH:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .line 52
    sget v0, Lcom/ltwoo/estep/R$string;->country_or_region:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->setDialogTitle(Ljava/lang/String;)V
    return-void
  :L4
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .line 57
    sget v0, Lcom/ltwoo/estep/R$string;->country_or_region:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->setDialogTitle(Ljava/lang/String;)V
    return-void
.end method
