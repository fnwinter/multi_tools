.class public final Lcom/ltwoo/estep/module/mine/setting/SettingActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "SettingActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActSettingBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u000bB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0002J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0016J\u0008\u0010\n\u001a\u00020\u0006H\u0002\u00a8\u0006\u000c"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/setting/SettingActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActSettingBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "cancelAccount",
    "initView",
    "initListener",
    "userLogout",
    "MenuAdapter",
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

.method public static synthetic $r8$lambda$0X8haqAflbDyK8xQqhojBrpL2C4(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$YAA7HnxIkTHUgP5OPllkDnEe16w(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$lbR89RdepC7ku0R3_fwGhziDotM(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$cancelAccount(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
  .registers 1
  .line 42
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->cancelAccount()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)Lcom/ltwoo/estep/databinding/ActSettingBinding;
  .registers 1
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    return-object p0
.end method

.method public final static synthetic access$userLogout(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
  .registers 1
  .line 42
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->userLogout()V
    return-void
.end method

.method private final cancelAccount()V
  .registers 3
  .line 112
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->userCancellation(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 113
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 114
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 115
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$cancelAccount$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$cancelAccount$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 2
  .line 172
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 4
  .line 175
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 176
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 177
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 204
    new-instance v0, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 217
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    check-cast p0, Landroid/view/View;
    const/16 v0, 80
    invoke-virtual { p1, p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
    const/high16 p1, 16640
  .line 218
    invoke-static { p1 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->pt2Px(F)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setBaseViewMarginTop(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 219
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 4
  .line 224
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 225
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 226
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$3$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$3$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 243
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final userLogout()V
  .registers 3
  .line 247
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->userLogout(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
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
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$userLogout$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$userLogout$1;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 8
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->menu_setting:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->rvSetting:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->rvSetting:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter;
    const/4 v2, 2
  .line 52
    new-array v3, v2, [Lcom/ltwoo/estep/module/mine/MenuBean;
    new-instance v4, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v5, Lcom/ltwoo/estep/R$string;->cancel_account:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 0
    invoke-direct { v4, v2, v6, v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    aput-object v4, v3, v6
  .line 54
    new-instance v2, Lcom/ltwoo/estep/module/mine/MenuBean;
    sget v4, Lcom/ltwoo/estep/R$string;->reset_password:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    const/4 v5, 4
    invoke-direct { v2, v5, v6, v4 }, Lcom/ltwoo/estep/module/mine/MenuBean;-><init>(IILjava/lang/String;)V
    const/4 v4, 1
    aput-object v2, v3, v4
  .line 51
    invoke-static { v3 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v2
    check-cast v2, Ljava/util/List;
  .line 50
    invoke-direct { v1, p0, v2 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Ljava/util/List;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 172
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 173
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->llLang:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 222
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->llLogout:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 141
    const-string v0, "language"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v2
    const-string v3, "SP_LANGUAGE"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L14
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v2
    const/16 v3, 3241
    const-string v4, "English"
    if-eq v2, v3, :L12
    const/16 v3, 3246
    if-eq v2, v3, :L10
    const/16 v3, 3383
    if-eq v2, v3, :L8
    const/16 v3, 3428
    if-eq v2, v3, :L6
    const/16 v3, 3651
    if-eq v2, v3, :L4
    const/16 v3, 3886
    if-eq v2, v3, :L0
    goto/16 :L14
  :L0
    const-string/jumbo v2, "zh"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    goto/16 :L14
  :L1
  .line 146
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v1
    const-string v2, "SP_COUNTRY"
    invoke-virtual { v0, v2, v1 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L3
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/16 v2, 2155
    if-eq v1, v2, :L2
    goto :L3
  :L2
    const-string v1, "CN"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 148
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    const-string/jumbo v1, "\u7b80\u4f53\u4e2d\u6587"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L3
  .line 151
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L4
  .line 141
    const-string v0, "ru"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    goto/16 :L14
  :L5
  .line 166
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    const-string/jumbo v1, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L6
  .line 141
    const-string v0, "ko"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L7
    goto :L14
  :L7
  .line 160
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    const-string/jumbo v1, "\ud55c\uad6d\uc5b4"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L8
  .line 141
    const-string v0, "ja"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L9
    goto :L14
  :L9
  .line 163
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    const-string/jumbo v1, "\u65e5\u672c\u8a9e"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L10
  .line 141
    const-string v0, "es"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L11
    goto :L14
  :L11
  .line 156
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    const-string v1, "Espa\u00f1ol"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L12
  .line 141
    const-string v0, "en"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L13
    goto :L14
  :L13
  .line 143
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L14
    return-void
.end method
