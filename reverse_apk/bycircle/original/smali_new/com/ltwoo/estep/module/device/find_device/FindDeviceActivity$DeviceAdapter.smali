.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "DeviceAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;,
    Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/clj/fastble/data/BleDevice;",
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nFindDeviceActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FindDeviceActivity.kt\ncom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,915:1\n1915#2,2:916\n1915#2,2:918\n*S KotlinDebug\n*F\n+ 1 FindDeviceActivity.kt\ncom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter\n*L\n453#1:916,2\n594#1:918,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u001dB\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u0002J\u0006\u0010\r\u001a\u00020\u000bJ\u0010\u0010\u0010\u001a\u00020\u000b2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u000fJ*\u0010\u0012\u001a\u00020\u000b2\u000e\u0010\u0013\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u0017\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0015H\u0014R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/clj/fastble/data/BleDevice;",
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;",
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Ljava/util/List;)V",
    "bleDeviceList",
    "addDevice",
    "",
    "bleDevice",
    "clearScanDevice",
    "mListener",
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;",
    "setOnDeviceClickListener",
    "listener",
    "onBindViewHolder",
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

.field private final bleDeviceList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;"
    }
  .end annotation
.end field

.field private mListener:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;

.method public static synthetic $r8$lambda$eKRQFNHv0JjYJWBaCBsb\u002dnTCepk(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 436
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
  .line 438
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    return-void
.end method

.method private final static onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;Landroid/view/View;)V
  .registers 4
  .line 608
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->mListener:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;
    if-eqz p0, :L0
  .line 609
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;->getBindingAdapterPosition()I
    move-result p2
    invoke-interface { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;->onConnect(Lcom/clj/fastble/data/BleDevice;I)V
  :L0
    return-void
.end method

.method public final addDevice(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 447
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 448
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public final clearScanDevice()V
  .registers 5
  .line 452
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 453
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    check-cast v1, Ljava/lang/Iterable;
  .line 916
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/clj/fastble/data/BleDevice;
  .line 454
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v3
    invoke-virtual { v3, v2 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v3
    if-eqz v3, :L0
  .line 455
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 458
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->clear()V
  .line 459
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    check-cast v0, Ljava/util/Collection;
    invoke-interface { v1, v0 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 460
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 436
    check-cast p1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;
    check-cast p3, Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;ILcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;ILcom/clj/fastble/data/BleDevice;)V
  .registers 11
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 470
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
    move-result-object p2
  .line 471
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
  .line 476
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const/4 v2, 0
    const/4 v3, 2
    invoke-static { v1, v0, v2, v3, v2 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v1
    sget-object v4, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    aget v1, v4, v1
    const-string v4, "getName(...)"
    const-string v5, "getString(...)"
    const/4 v6, 0
    packed-switch v1, :L26
    const-string v2, ""
    move v1, v6
    goto/16 :L23
  :L0
  .line 582
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_5500:I
    const-string/jumbo v2, "\u5347\u964d\u5ea7\u7ba1"
    goto/16 :L23
  :L1
  .line 576
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->er9_road_rear_derailleur_gen_s:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 577
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto/16 :L23
  :L2
  .line 571
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->er9_road_rear_derailleur_gen_s:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 572
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto/16 :L23
  :L3
  .line 565
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2402:I
  .line 567
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v3, Lcom/ltwoo/estep/R$string;->erx_fully_wireless_road_front_derailleur:I
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto/16 :L23
  :L4
  .line 560
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_6300:I
  .line 562
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v3, Lcom/ltwoo/estep/R$string;->power_meter:I
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto/16 :L23
  :L5
  .line 556
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_7402:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 557
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_7402:I
    goto/16 :L23
  :L6
  .line 551
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_7402:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 552
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_7402:I
    goto/16 :L23
  :L7
  .line 546
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2202:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 547
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2202:I
    goto/16 :L23
  :L8
  .line 540
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2201:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 541
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2201:I
    goto/16 :L23
  :L9
  .line 535
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2201_B:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 536
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2201:I
    goto/16 :L23
  :L10
  .line 530
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2201:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 531
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2201:I
    goto/16 :L23
  :L11
  .line 524
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->erx_road_rear_derailleur_gen_s:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 525
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto/16 :L23
  :L12
  .line 519
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->erx_road_rear_derailleur_gen_s:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 520
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto/16 :L23
  :L13
  .line 508
    invoke-virtual { p3 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/lang/CharSequence;
    const-string v4, "250330"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { v1, v4, v6, v3, v2 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L14
  .line 510
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->er9_road_rear_derailleur_gen_2a:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto :L15
  :L14
  .line 513
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->erx_road_rear_derailleur_gen_2a:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L15
    move-object v2, v1
  .line 515
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto :L23
  :L16
  .line 498
    invoke-virtual { p3 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/lang/CharSequence;
    const-string v4, "250321"
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { v1, v4, v6, v3, v2 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L17
  .line 500
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->er9_road_rear_derailleur_gen2:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto :L18
  :L17
  .line 503
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->erx_road_rear_derailleur_gen2:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L18
    move-object v2, v1
  .line 505
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto :L23
  :L19
  .line 494
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->erx_full_wireless_road_rear_derailleur_gen_1:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 495
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto :L23
  :L20
  .line 489
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2501:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 490
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2501:I
    goto :L23
  :L21
  .line 484
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2601:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 485
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2601:I
    goto :L23
  :L22
  .line 479
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->device_name_2601:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 480
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_2601:I
  :L23
  .line 587
    iget-object v3, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName:Landroid/widget/TextView;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 589
    iget-object v2, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName2:Landroid/widget/TextView;
    const/16 v3, 8
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 590
    iget-object v2, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceSn:Landroid/widget/TextView;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 593
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v0, v2, :L25
  .line 594
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getBindDeviceList$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Ljava/util/ArrayList;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
  .line 918
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L24
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L25
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
  .line 595
    iget-object v3, v2, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p3 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v4
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L24
  .line 596
    iget-object v3, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->ivIsBind:Landroid/widget/ImageView;
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 597
    iget-object v3, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->tvNote:Landroid/widget/TextView;
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->remarkName:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L24
  :L25
  .line 601
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 602
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
    const/4 v1, 1
  .line 603
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 604
    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 605
    iget-object v1, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 607
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast p2, Landroid/view/View;
    new-instance v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0, p3, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;)V
    const-wide/16 v1, 1000
    invoke-static { p2, v1, v2, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
  :L26
  .packed-switch 1
    :L22
    :L21
    :L20
    :L19
    :L16
    :L13
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 436
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 615
    new-instance v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v0
.end method

.method public final setOnDeviceClickListener(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;)V
  .registers 2
  .line 466
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->mListener:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;
    return-void
.end method
