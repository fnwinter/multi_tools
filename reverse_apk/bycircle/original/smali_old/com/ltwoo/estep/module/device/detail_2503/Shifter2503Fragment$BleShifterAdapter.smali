.class public final Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "Shifter2503Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "BleShifterAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;",
    "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0001\u0014B\u0015\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\"\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u0002H\u0014J \u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000cH\u0014\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;",
    "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;",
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
    1,
    0
  }
  xi = 48
.end annotation

.method public static synthetic $r8$lambda$_LioY268DUalhbNlOui16e0B3qE(Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 90
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;Landroid/view/View;)V
  .registers 8
  .line 104
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 105
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->getId()I
    move-result v1
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->serialNumber:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, "2A070"
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
  .line 104
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 89
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;)V
  .registers 5
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 97
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemShifterBinding;
    move-result-object p1
  .line 98
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemShifterBinding;->tvTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->getName()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 99
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemShifterBinding;->tvDirection:Landroid/widget/TextView;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->getDirection()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 100
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p2
  .line 101
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->getImg()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p2
  .line 102
    iget-object v0, p1, Lcom/ltwoo/estep/databinding/ItemShifterBinding;->ivImg:Landroid/widget/ImageView;
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 103
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ItemShifterBinding;->ivDel:Landroid/widget/ImageView;
    new-instance p2, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$$ExternalSyntheticLambda0;
    invoke-direct { p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;)V
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 89
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;
  .registers 5
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 112
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;
    const/4 p3, 0
    const/4 v0, 2
    invoke-direct { p1, p2, p3, v0, p3 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;-><init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemShifterBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
