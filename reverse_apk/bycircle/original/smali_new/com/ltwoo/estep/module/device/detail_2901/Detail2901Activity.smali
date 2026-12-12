.class public final Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "Detail2901Activity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;,
    Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDetail2901Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Detail2901Activity.kt\ncom/ltwoo/estep/module/device/detail_2901/Detail2901Activity\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,346:1\n1198#2,2:347\n1915#3,2:349\n*S KotlinDebug\n*F\n+ 1 Detail2901Activity.kt\ncom/ltwoo/estep/module/device/detail_2901/Detail2901Activity\n*L\n195#1:347,2\n225#1:349,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0017B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0007J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0006H\u0007J\u001e\u0010\r\u001a\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\u0012\u001a\u00020\u0011H\u0002J\u0008\u0010\u0013\u001a\u00020\nH\u0017J\u0008\u0010\u0014\u001a\u00020\nH\u0016J\u0008\u0010\u0015\u001a\u00020\nH\u0016J\u0008\u0010\u0016\u001a\u00020\nH\u0014R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u00060\u0008R\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;",
    "<init>",
    "()V",
    "shifter",
    "Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;",
    "adapter",
    "Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;",
    "onEvent",
    "",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "buildList",
    "Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;",
    "list",
    "",
    "",
    "name",
    "initData",
    "initView",
    "initListener",
    "onDestroy",
    "FunctionAdapter",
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

.field private adapter:Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;

.field private shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;

.method public static synthetic $r8$lambda$FREOqxdCIT1mIP4E9BGojgwlGRk(Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 48
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getShifter$p(Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;)Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
  .registers 1
  .line 48
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    return-object p0
.end method

.method private final buildList(Ljava/util/List;Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/String;",
      ")",
      "Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;"
    }
  .end annotation
  .registers 9
  .line 225
    move-object v0, p1
    check-cast v0, Ljava/lang/Iterable;
  .line 349
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 226
    check-cast v1, Ljava/lang/CharSequence;
    const-string v2, "RKU"
    check-cast v2, Ljava/lang/CharSequence;
    const/4 v3, 0
    const/4 v4, 2
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 227
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    sget v1, Lcom/ltwoo/estep/R$string;->function_rear_downshift:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    return-object v0
  :L1
  .line 229
    const-string v2, "RKD"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  .line 230
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    sget v1, Lcom/ltwoo/estep/R$string;->function_rear_upshift:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    return-object v0
  :L2
  .line 232
    const-string v2, "FKU"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
  .line 233
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    sget v1, Lcom/ltwoo/estep/R$string;->function_front_upshift:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    return-object v0
  :L3
  .line 235
    const-string v2, "FKD"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 236
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    sget v1, Lcom/ltwoo/estep/R$string;->function_front_downshift:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    return-object v0
  :L4
  .line 239
    new-instance p2, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    sget v0, Lcom/ltwoo/estep/R$string;->function_unknown:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    invoke-direct { p2, v0, v1, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    return-object p2
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;Landroid/view/View;)V
  .registers 2
  .line 336
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 3
  .line 244
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 245
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->device_detail_title:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 336
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 342
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 343
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 13
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 55
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
  .line 56
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 57
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 59
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const/16 v0, 14
    const/16 v1, 16
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string v3, "substring(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v4, "29"
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    const/4 v4, 0
    if-eqz v2, :L4
  .line 61
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->hexToJson(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 62
    const-string v0, "Detail2901Activity"
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 63
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;-><init>(Ljava/lang/String;)V
  .line 64
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { p1, p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;-><init>(Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;Ljava/util/List;)V
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->adapter:Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->rvFun:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->adapter:Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;
    const-string v2, "adapter"
    if-nez v1, :L0
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v4
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 67
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->adapter:Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;
    if-nez p1, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v4
  :L1
    iget-object v1, v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->BTN1:Ljava/util/List;
    const-string v3, "BTN1"
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p0, v1, v3 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->buildList(Ljava/util/List;Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;->add(Ljava/lang/Object;)V
  .line 68
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->adapter:Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;
    if-nez p1, :L2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L3
  :L2
    move-object v4, p1
  :L3
    iget-object p1, v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->BTN2:Ljava/util/List;
    const-string v0, "BTN2"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->buildList(Ljava/util/List;Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    move-result-object p1
    invoke-virtual { v4, p1 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter;->add(Ljava/lang/Object;)V
    return-void
  :L4
  .line 71
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v5, "2A"
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    const/16 v5, 18
    const/16 v6, 20
    if-eqz v2, :L5
  .line 72
    invoke-virtual { p1, v5, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "01"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L8
  .line 74
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->setting_success:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L5
  .line 77
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v1, "31"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
  .line 78
    invoke-virtual { p1, v5, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v1, v1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->ITEM:I
    if-ne v0, v1, :L8
    const/16 v0, 22
  .line 79
    invoke-virtual { p1, v6, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    add-int/lit8 p1, p1, -1
  .line 81
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->rvFun:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    instance-of v0, p1, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter$VH;
    if-eqz v0, :L6
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter$VH;
    goto :L7
  :L6
    move-object p1, v4
  :L7
    if-eqz p1, :L8
  .line 82
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$FunctionAdapter$VH;->itemView:Landroid/view/View;
    if-eqz p1, :L8
  .line 83
    move-object v0, p0
    check-cast v0, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { v0 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object v0
    move-object v5, v0
    check-cast v5, Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$onEvent$1$1;
    invoke-direct { v0, p1, p0, v4 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$onEvent$1$1;-><init>(Landroid/view/View;Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;Lkotlin/coroutines/Continuation;)V
    move-object v8, v0
    check-cast v8, Lkotlin/jvm/functions/Function2;
    const/4 v9, 3
    const/4 v10, 0
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v5 .. v10 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
  :L8
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    sticky = true
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 10
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 99
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
  .line 100
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
    const-string v1, "L"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
  .line 106
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->TYPE:Ljava/lang/String;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->HW_VER:Ljava/lang/String;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->UUID:Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "LTOST"
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 107
    sget-object v2, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v2, v0, v4, v3, v4 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v2
    aget v2, v3, v2
    const/4 v3, 1
    packed-switch v2, :L25
    goto/16 :L15
  :L0
  .line 178
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
    invoke-static { v2, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 179
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ER1200-L"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L15
  :L1
  .line 181
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ER1200-R"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L15
  :L2
  .line 171
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
    invoke-static { v2, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 172
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ERT1101-L"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L15
  :L3
  .line 174
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ERT1101-R"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L15
  :L4
  .line 168
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "SW-ET1205"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L15
  :L5
  .line 160
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "SW-ET1203"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 161
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 162
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2103_detail_r:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 163
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 164
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 165
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
  .line 159
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    goto/16 :L15
  :L6
  .line 143
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
    invoke-static { v2, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
  .line 144
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ER1201-L"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 145
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 146
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2901_detail_l:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 147
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 148
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 149
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
    goto :L8
  :L7
  .line 151
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ER1201-R"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 152
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 153
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2901_detail_r:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 154
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 155
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 156
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
  :L8
  .line 142
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    goto/16 :L15
  :L9
  .line 126
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
    invoke-static { v2, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L10
  .line 127
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ER1202-L"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 128
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 129
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2902_detail_l:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 130
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 131
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 132
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
    goto :L11
  :L10
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "ST-ER1202-R"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 135
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 136
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2902_detail_r:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 137
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 138
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 139
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
  :L11
  .line 125
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    goto/16 :L15
  :L12
  .line 109
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
    invoke-static { v2, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L13
  .line 110
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "SW-ER1101-L"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 111
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 112
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2300_detail_l:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 113
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 114
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 115
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
    goto :L14
  :L13
  .line 117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    const-string v2, "SW-ER1101-R"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 118
    move-object v1, p0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 119
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_2300_detail_r:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 120
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 121
    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/RequestBuilder;
  .line 122
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object v1
  :L14
  .line 108
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  :L15
  .line 191
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->tvSn:Landroid/widget/TextView;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 192
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->BAT_VOL:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "%"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 194
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->SW_VER:Ljava/lang/String;
    const-string v1, "SW_VER"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/16 v1, 16
    invoke-static { v0, v1 }, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;I)Ljava/lang/Integer;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L16
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    goto :L17
  :L16
    move v0, v1
  :L17
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    const/4 v2, 3
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v0
  .line 195
    check-cast v0, Ljava/lang/CharSequence;
  .line 347
    const-string v2, ""
  :L18
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v4
    if-ge v1, v4, :L19
    invoke-interface { v0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
  .line 196
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v5, "."
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    add-int/lit8 v1, v1, 1
    goto :L18
  :L19
  .line 198
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "substring(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v2, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "v"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 200
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->shifter:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->BAT_VOL:Ljava/lang/String;
    const-string v1, "BAT_VOL"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    const/16 v1, 81
    if-gt v1, v0, :L20
    const/16 v2, 101
    if-ge v0, v2, :L20
  .line 202
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L24
  :L20
    const/16 v2, 61
    if-gt v2, v0, :L21
    if-ge v0, v1, :L21
  .line 205
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L24
  :L21
    const/16 v1, 31
    if-gt v1, v0, :L22
    if-ge v0, v2, :L22
  .line 208
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L24
  :L22
    const/4 v2, 5
  .line 210
    const-string v3, "loadAnimation(...)"
    if-gt v2, v0, :L23
    if-ge v0, v1, :L23
  .line 211
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 212
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 213
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L24
  :L23
    if-ltz v0, :L24
    const/4 v1, 6
    if-ge v0, v1, :L24
  .line 216
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 217
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 218
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L24
  .line 221
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    iget p1, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->ITEM:I
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "29011"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L25
  .packed-switch 1
    :L12
    :L9
    :L6
    :L5
    :L4
    :L2
    :L0
  .end packed-switch
.end method
