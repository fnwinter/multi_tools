.class public final Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "LimitSettingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "LimitMenuAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;",
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0001\u0014B\u0015\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\"\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u0002H\u0014J \u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000cH\u0014\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;",
    "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;",
    "data",
    "",
    "<init>",
    "(Ljava/util/List;)V",
    "onBindViewHolder",
    "",
    "holder",
    "position",
    "",
    "item",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "VH",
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

.method public static synthetic $r8$lambda$DT2vlWJVkHasUIb\u002dD8LCvj1KlGE(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 55
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;Landroid/view/View;)V
  .registers 6
  .line 70
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p2
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2402:Lcom/ltwoo/estep/ble/DeviceType;
    const-string/jumbo v1, "type"
    if-ne p2, v0, :L0
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->getContext()Landroid/content/Context;
    move-result-object p2
  .line 72
    new-instance v0, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->getContext()Landroid/content/Context;
    move-result-object p0
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;
    invoke-direct { v0, p0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 73
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;->getBindingAdapterPosition()I
    move-result p0
    invoke-virtual { v0, v1, p0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p0
  .line 71
    invoke-virtual { p2, p0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
  :L0
  .line 75
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->getContext()Landroid/content/Context;
    move-result-object p2
  .line 76
    new-instance v0, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->getContext()Landroid/content/Context;
    move-result-object p0
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity;
    invoke-direct { v0, p0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 77
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;->getBindingAdapterPosition()I
    move-result p0
    invoke-virtual { v0, v1, p0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p0
  .line 75
    invoke-virtual { p2, p0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 55
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 64
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;
    move-result-object p2
  .line 65
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;->tvTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p3, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;->title:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 67
    iget p3, p3, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;->imageRes:I
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-virtual { v0, p3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p3
  .line 68
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;->limitImg:Landroid/widget/ImageView;
    invoke-virtual { p3, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 69
    iget-object p2, p1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;->itemView:Landroid/view/View;
    new-instance p3, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$$ExternalSyntheticLambda0;
    invoke-direct { p3, p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;)V
    invoke-virtual { p2, p3 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 55
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;
  .registers 5
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 83
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;
    const/4 p3, 0
    const/4 v0, 2
    invoke-direct { p1, p2, p3, v0, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;-><init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
