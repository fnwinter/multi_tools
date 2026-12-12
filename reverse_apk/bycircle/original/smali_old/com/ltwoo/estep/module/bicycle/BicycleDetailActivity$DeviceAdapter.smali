.class public final Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "BicycleDetailActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "DeviceAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;",
    "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;",
    "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;",
    "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/util/List;)V",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;

.method public static synthetic $r8$lambda$KrTCCQ5JXA1aKB\u002dG_q\u002dcFAWtM0w(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Xj\u002do\u002d4MN56FUNt2iaRoGgOpSFBY(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 192
    iput-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 193
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Landroid/view/View;)V
  .registers 7
  .line 218
    sget-object p2, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v0
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getDisConnectBleTime()J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/16 v2, 2500
    cmp-long p2, v0, v2
    if-ltz p2, :L3
  .line 219
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$setDeviceBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .line 221
    iget p2, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->updateType:I
    if-eqz p2, :L2
    const/4 v0, 1
    if-eq p2, v0, :L1
    const/4 v1, 2
    if-eq p2, v1, :L0
    goto :L3
  :L0
  .line 229
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p2
    iput-object p2, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
  .line 230
    invoke-static { p0, p1, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$showDeviceUpdateDialog(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
    goto :L3
  :L1
    const/4 p2, 0
  .line 226
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$showDeviceUpdateDialog(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
    goto :L3
  :L2
  .line 223
    invoke-static { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$hasBlePermission(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
  :L3
    return-void
.end method

.method private final static onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;Landroid/view/View;)V
  .registers 6
  .line 237
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p3
  .line 238
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p3, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p3
  .line 239
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;
    invoke-direct { v1, p0, p1, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p3, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 257
    new-instance p1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2;
    invoke-direct { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2;-><init>(Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;)V
    check-cast p1, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 263
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 192
    check-cast p1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;ILcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;ILcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 8
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 202
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
    move-result-object p1
  .line 203
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemName:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->name:Ljava/lang/String;
    if-eqz v0, :L0
    goto :L1
  :L0
    const-string v0, ""
  :L1
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 204
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->tvVersion:Landroid/widget/TextView;
    iget-object v0, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->version:Ljava/lang/String;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 205
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p2
  .line 206
    iget-object v0, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->img:Ljava/lang/String;
    const-string v1, "img"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p2
  .line 207
    iget-object v0, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemImg:Landroid/widget/ImageView;
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 208
    iget p2, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->updateType:I
    if-nez p2, :L2
  .line 210
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->ivNew:Landroid/widget/ImageView;
    const/16 v0, 8
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L3
  :L2
  .line 213
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->ivNew:Landroid/widget/ImageView;
    const/4 v0, 0
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L3
  .line 216
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast p2, Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0, p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
    const-wide/16 v2, 500
    invoke-static { p2, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 235
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->deleteLayout:Landroid/widget/FrameLayout;
    check-cast p2, Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v1, v0, p3, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;)V
    invoke-static { p2, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 192
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 269
    new-instance p1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
