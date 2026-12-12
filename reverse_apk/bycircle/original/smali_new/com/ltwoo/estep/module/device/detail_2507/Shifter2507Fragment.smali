.class public final Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "Shifter2507Fragment.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001aB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0007J\u0008\u0010\u0011\u001a\u00020\u000eH\u0016J\u0008\u0010\u0012\u001a\u00020\u000eH\u0016J\u0008\u0010\u0013\u001a\u00020\u000eH\u0016J\u001a\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0014J\u0008\u0010\u0019\u001a\u00020\u000eH\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u001b"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;",
    "<init>",
    "()V",
    "adapter",
    "Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;",
    "nextNum",
    "",
    "getNextNum",
    "()I",
    "setNextNum",
    "(I)V",
    "onEvent",
    "",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "initView",
    "onDestroy",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "initListener",
    "BleShifterAdapter",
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

.field private adapter:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;

.field private nextNum:I

.method public static synthetic $r8$lambda$Q7c63xM\u002d57GMxwmIlHl8r4PfRGw(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public static synthetic $r8$lambda$UzxT6Yl85vdp1GqDayIenUFm9pI(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->onEvent$lambda$0(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 40
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    const/4 v0, 1
  .line 43
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    return-void
.end method

.method public final static synthetic access$getAdapter$p(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
  .registers 1
  .line 40
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    return-object p0
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 8
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 128
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    if-nez p1, :L0
    const-string p1, "adapter"
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 p1, 0
  :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;->submitList(Ljava/util/List;)V
    const/4 p1, 1
  .line 129
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
  .line 130
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "29010"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static onEvent$lambda$0(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)V
  .registers 7
  .line 63
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "29010"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public final getNextNum()I
  .registers 2
  .line 43
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    return v0
.end method

.method public initListener()V
  .registers 3
  .line 127
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnRefreshListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public initView()V
  .registers 4
  .line 102
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 103
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->rvShifter:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 104
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;-><init>(Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
  .line 105
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->rvShifter:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    if-nez v1, :L0
    const-string v1, "adapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setEnableLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public lazyLoad()V
  .registers 7
  .line 116
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "290101"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 40
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 123
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onDestroy()V
  .registers 2
  .line 110
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 111
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onDestroy()V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 13
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 47
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 48
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 49
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 51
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
  .line 53
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->hexToJson(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 54
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "BTN1"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L6
  .line 55
    const-string v0, "Shifter2507Fragment"
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 56
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;-><init>(Ljava/lang/String;)V
  .line 57
    iget-object p1, v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->UUID:Ljava/lang/String;
    const-string v1, "null"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  .line 58
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    if-nez p1, :L0
    const-string p1, "adapter"
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L1
  :L0
    move-object v4, p1
  :L1
    invoke-virtual { v4, v0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;->add(Ljava/lang/Object;)V
  :L2
  .line 60
    iget p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    add-int/lit8 p1, p1, 1
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    const/4 v0, 6
    if-gt p1, v0, :L3
  .line 62
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$$ExternalSyntheticLambda1;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)V
    const-wide/16 v0, 100
    invoke-static { p1, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L3
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/16 v0, 1000
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
  :L4
  .line 71
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v5, "2A"
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L5
    const/16 v0, 18
    const/16 v1, 20
  .line 72
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "01"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L6
  .line 73
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
  :L5
  .line 78
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v1, "31"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 79
    move-object v0, p0
    check-cast v0, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { v0 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object v0
    move-object v5, v0
    check-cast v5, Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;
    invoke-direct { v0, p0, p1, v4 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;-><init>(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    move-object v8, v0
    check-cast v8, Lkotlin/jvm/functions/Function2;
    const/4 v9, 3
    const/4 v10, 0
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v5 .. v10 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
  :L6
    return-void
.end method

.method public final setNextNum(I)V
  .registers 2
  .line 43
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->nextNum:I
    return-void
.end method
