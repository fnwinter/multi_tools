.class public final Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "LimitSettingActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\tB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "LimitMenuAdapter",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.method public static synthetic $r8$lambda$jweBUTqoaYnPUC910YAQYxoEaC0(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;Landroid/view/View;)V
  .registers 2
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;->include10:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 8
  .line 32
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;->include10:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->limit_setting:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;->rvLimit:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 36
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
    const/4 v2, 2
    const/4 v3, 1
    const/4 v4, 0
    if-ne v0, v1, :L0
  .line 38
    new-array v0, v2, [Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    sget v2, Lcom/ltwoo/estep/R$string;->high_limit:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    sget v5, Lcom/ltwoo/estep/R$drawable;->high_limit:I
    invoke-direct { v1, v2, v5 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;-><init>(Ljava/lang/String;I)V
    aput-object v1, v0, v4
  .line 39
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    sget v2, Lcom/ltwoo/estep/R$string;->low_limit:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    sget v4, Lcom/ltwoo/estep/R$drawable;->low_limit:I
    invoke-direct { v1, v2, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;-><init>(Ljava/lang/String;I)V
    aput-object v1, v0, v3
  .line 37
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 3
  .line 43
    new-array v0, v0, [Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    sget v5, Lcom/ltwoo/estep/R$string;->high_limit:I
    invoke-virtual { p0, v5 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    sget v6, Lcom/ltwoo/estep/R$drawable;->high_limit:I
    invoke-direct { v1, v5, v6 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;-><init>(Ljava/lang/String;I)V
    aput-object v1, v0, v4
  .line 44
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    sget v4, Lcom/ltwoo/estep/R$string;->low_limit:I
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    sget v5, Lcom/ltwoo/estep/R$drawable;->low_limit:I
    invoke-direct { v1, v4, v5 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;-><init>(Ljava/lang/String;I)V
    aput-object v1, v0, v3
  .line 45
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    sget v3, Lcom/ltwoo/estep/R$string;->chain_limit:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    sget v4, Lcom/ltwoo/estep/R$drawable;->chain_limit:I
    invoke-direct { v1, v3, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;-><init>(Ljava/lang/String;I)V
    aput-object v1, v0, v2
  .line 42
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
  :L1
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;->rvLimit:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;
    invoke-direct { v2, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;-><init>(Ljava/util/List;)V
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method
