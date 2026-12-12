.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "SearchShifterActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "DeviceAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/clj/fastble/data/BleDevice;",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nSearchShifterActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SearchShifterActivity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,549:1\n1863#2,2:550\n*S KotlinDebug\n*F\n+ 1 SearchShifterActivity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter\n*L\n362#1:550,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u001dB\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u0002J\u0006\u0010\r\u001a\u00020\u000bJ\u0010\u0010\u0010\u001a\u00020\u000b2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u000fJ*\u0010\u0012\u001a\u00020\u000b2\u000e\u0010\u0013\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u0017\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0015H\u0014R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/clj/fastble/data/BleDevice;",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Ljava/util/List;)V",
    "bleDeviceList",
    "addDevice",
    "",
    "bleDevice",
    "clearScanDevice",
    "mListener",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;",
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
    1,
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

.field private mListener:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method public static synthetic $r8$lambda$jtkLk1ZsOjUFY9Ab11oD90wLHik(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Ljava/util/List;)V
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
  .line 345
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
  .line 346
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
  .line 347
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    return-void
.end method

.method private final static onBindViewHolder$lambda$1(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;Landroid/view/View;)V
  .registers 4
  .line 443
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->mListener:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;
    if-eqz p0, :L0
  .line 444
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;->getBindingAdapterPosition()I
    move-result p2
    invoke-interface { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;->onConnect(Lcom/clj/fastble/data/BleDevice;I)V
  :L0
    return-void
.end method

.method public final addDevice(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 356
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 357
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public final clearScanDevice()V
  .registers 5
  .line 361
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 362
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    check-cast v1, Ljava/lang/Iterable;
  .line 550
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/clj/fastble/data/BleDevice;
  .line 363
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v3
    invoke-virtual { v3, v2 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v3
    if-eqz v3, :L0
  .line 364
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 367
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->clear()V
  .line 368
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->bleDeviceList:Ljava/util/List;
    check-cast v0, Ljava/util/Collection;
    invoke-interface { v1, v0 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 369
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 345
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
    check-cast p3, Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;ILcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;ILcom/clj/fastble/data/BleDevice;)V
  .registers 16
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 379
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
    move-result-object p2
  .line 380
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
  .line 385
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v1, v0
    check-cast v1, Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    const/4 v3, 0
    const/4 v4, 2
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    const-string v6, "L"
    const-string v7, "substring(...)"
    const/16 v8, 11
    const/16 v9, 10
    if-eqz v2, :L2
  .line 386
    invoke-virtual { v0, v9, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v7 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v6 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 388
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_2300_l:I
    const-string v2, "SW-ER11-01-L"
    goto :L1
  :L0
  .line 391
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_2300_r:I
    const-string v2, "SW-ER11-01-R"
  :L1
    move v3, v0
  .line 393
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v4, Lcom/ltwoo/estep/R$string;->tt_wireless_end_bar_controller_gen_1:I
    invoke-virtual { v0, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L11
  :L2
  .line 396
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v2
    sget-object v10, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2902:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v10 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v10
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v11, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L5
  .line 397
    invoke-virtual { v0, v9, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v7 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v6 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 399
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_2902_l:I
    const-string v2, "ST-ER1202-L"
    goto :L4
  :L3
  .line 402
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_2902_r:I
    const-string v2, "ST-ER1202-R"
  :L4
    move v3, v0
  .line 404
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v4, Lcom/ltwoo/estep/R$string;->erx_wireless_hydraulic_hand_shifter_gen_3:I
    invoke-virtual { v0, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L11
  :L5
  .line 407
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v2
    sget-object v10, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2101:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v10 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v10
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v11, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
  .line 409
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->wireless_finger_dial_gen_1:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 410
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2101_r:I
    const-string v2, "SW-ET1201"
    goto/16 :L11
  :L6
  .line 412
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v2
    sget-object v10, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2103:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v10 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v10
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v11, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L7
  .line 414
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v2, Lcom/ltwoo/estep/R$string;->wireless_finger_dial_gen_2:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 415
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2103_r:I
    const-string v2, "SW-ET1203"
    goto :L11
  :L7
  .line 417
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v2
    sget-object v10, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_3001:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v10 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v10
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v11, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L10
  .line 418
    invoke-virtual { v0, v9, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v7 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v6 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
  .line 420
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_3001_l:I
    const-string v2, "ST-ERT1101-L"
    goto :L9
  :L8
  .line 424
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_3001_r:I
    const-string v2, "ST-ERT1101-R"
  :L9
    move v3, v0
  .line 426
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v4, Lcom/ltwoo/estep/R$string;->tt_wireless_dual_control_brake_lever_gen_1:I
    invoke-virtual { v0, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto :L11
  :L10
  .line 417
    const-string v2, ""
    move-object v0, v2
  :L11
  .line 431
    iget-object v4, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName:Landroid/widget/TextView;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 432
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName2:Landroid/widget/TextView;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 433
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceSn:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 434
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->llRemark:Landroid/widget/LinearLayout;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 436
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 437
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
    const/4 v1, 1
  .line 438
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 439
    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 440
    iget-object v1, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 442
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast p2, Landroid/view/View;
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0, p3, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;)V
    const-wide/16 v1, 1000
    invoke-static { p2, v1, v2, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 345
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 450
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method

.method public final setOnDeviceClickListener(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;)V
  .registers 2
  .line 375
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->mListener:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;
    return-void
.end method
