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
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0019B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0010\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\nJ*\u0010\u000e\u001a\u00020\u000c2\u000e\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u0013\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0011H\u0014R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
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
    "mListener",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;",
    "setOnDeviceClickListener",
    "",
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

.field private mListener:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method public static synthetic $r8$lambda$p_haCIYzrFPUO8t5AU_YJDft5kU(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;Landroid/view/View;)V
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
  .line 354
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;Landroid/view/View;)V
  .registers 4
  .line 450
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->mListener:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;
    if-eqz p0, :L0
  .line 451
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;->getBindingAdapterPosition()I
    move-result p2
    invoke-interface { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;->onConnect(Lcom/clj/fastble/data/BleDevice;I)V
  :L0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 354
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
    check-cast p3, Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;ILcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;ILcom/clj/fastble/data/BleDevice;)V
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    const-string v2, "holder"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 370
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
    move-result-object v2
  .line 371
    invoke-static/range { p3 .. p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual/range { p3 .. p3 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v3
  .line 376
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v4, v3
    check-cast v4, Ljava/lang/CharSequence;
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v6, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v6 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    const/4 v6, 0
    const/4 v7, 2
    const/4 v8, 0
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    const-string v9, "L"
    const-string v10, "substring(...)"
    const/16 v11, 11
    const/16 v12, 10
    const-string v13, "getString(...)"
    if-eqz v5, :L2
  .line 377
    invoke-virtual { v3, v12, v11 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v3, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
  .line 379
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2300_l:I
    const-string v5, "SW-ER1101-L"
    goto :L1
  :L0
  .line 382
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2300_r:I
    const-string v5, "SW-ER1101-R"
  :L1
    move v6, v3
  .line 384
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v7, Lcom/ltwoo/estep/R$string;->tt_wireless_end_bar_controller_gen_1:I
    invoke-virtual { v3, v7 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto/16 :L15
  :L2
  .line 387
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v14, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2902:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v14 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v14
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L5
  .line 388
    invoke-virtual { v3, v12, v11 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v3, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
  .line 390
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2902_l:I
    const-string v5, "ST-ER1202-L"
    goto :L4
  :L3
  .line 393
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2902_r:I
    const-string v5, "ST-ER1202-R"
  :L4
    move v6, v3
  .line 395
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v7, Lcom/ltwoo/estep/R$string;->erx_wireless_hydraulic_hand_shifter_gen_3:I
    invoke-virtual { v3, v7 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto/16 :L15
  :L5
  .line 398
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v14, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2901:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v14 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v14
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L8
  .line 399
    invoke-virtual { v3, v12, v11 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v3, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
  .line 401
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2902_l:I
    const-string v5, "ST-ER1201-L"
    goto :L7
  :L6
  .line 404
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_2902_r:I
    const-string v5, "ST-ER1201-R"
  :L7
    move v6, v3
  .line 406
    const-string/jumbo v3, "\u516c\u8def\u624b\u53d8"
    goto/16 :L15
  :L8
  .line 409
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v14, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2101:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v14 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v14
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L9
  .line 411
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v5, Lcom/ltwoo/estep/R$string;->wireless_finger_dial_gen_1:I
    invoke-virtual { v3, v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 412
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_2101_r:I
    const-string v5, "SW-ET1201"
    goto/16 :L15
  :L9
  .line 414
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v14, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2103:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v14 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v14
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L10
  .line 416
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v5, Lcom/ltwoo/estep/R$string;->wireless_finger_dial_gen_2:I
    invoke-virtual { v3, v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 417
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_2103_r:I
    const-string v5, "SW-ET1203"
    goto/16 :L15
  :L10
  .line 419
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v14, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2105:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v14 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v14
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    const-string v14, ""
    if-eqz v5, :L11
  .line 422
    sget v6, Lcom/ltwoo/estep/R$drawable;->ic_2103_r:I
    const-string/jumbo v3, "\u6307\u73af"
    move-object v5, v14
    goto :L15
  :L11
  .line 424
    iget-object v5, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getShifterHead()Ljava/lang/String;
    move-result-object v5
    sget-object v15, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_3001:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v15 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v15
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v11, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v4, v5, v6, v7, v8 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L14
    const/16 v5, 11
  .line 425
    invoke-virtual { v3, v12, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v3, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L12
  .line 427
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_3001_l:I
    const-string v5, "ST-ERT1101-L"
    goto :L13
  :L12
  .line 431
    sget v3, Lcom/ltwoo/estep/R$drawable;->ic_3001_r:I
    const-string v5, "ST-ERT1101-R"
  :L13
    move v6, v3
  .line 433
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v7, Lcom/ltwoo/estep/R$string;->tt_wireless_dual_control_brake_lever_gen_1:I
    invoke-virtual { v3, v7 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v13 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    goto :L15
  :L14
    move-object v3, v14
    move-object v5, v3
  :L15
  .line 438
    iget-object v7, v2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName:Landroid/widget/TextView;
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v7, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 439
    iget-object v3, v2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName2:Landroid/widget/TextView;
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v3, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 440
    iget-object v3, v2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceSn:Landroid/widget/TextView;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 441
    iget-object v3, v2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->llRemark:Landroid/widget/LinearLayout;
    const/4 v4, 4
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 443
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    check-cast v3, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v3 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v3
  .line 444
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v3, v4 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v3
    const/4 v4, 1
  .line 445
    invoke-virtual { v3, v4 }, Lcom/bumptech/glide/RequestBuilder;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v3
    check-cast v3, Lcom/bumptech/glide/RequestBuilder;
  .line 446
    sget-object v4, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    invoke-virtual { v3, v4 }, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v3
    check-cast v3, Lcom/bumptech/glide/RequestBuilder;
  .line 447
    iget-object v4, v2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceImg:Landroid/widget/ImageView;
    invoke-virtual { v3, v4 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 449
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast v2, Landroid/view/View;
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$$ExternalSyntheticLambda0;
    move-object/from16 v4, p3
    invoke-direct { v3, v0, v4, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Lcom/clj/fastble/data/BleDevice;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;)V
    const-wide/16 v4, 1000
    invoke-static { v2, v4, v5, v3 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 354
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
  .line 457
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v0
.end method

.method public final setOnDeviceClickListener(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;)V
  .registers 2
  .line 366
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->mListener:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;
    return-void
.end method
