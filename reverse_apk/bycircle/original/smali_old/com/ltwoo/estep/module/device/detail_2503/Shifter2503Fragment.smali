.class public final Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "Shifter2503Fragment.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nShifter2503Fragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Shifter2503Fragment.kt\ncom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,117:1\n1872#2,3:118\n*S KotlinDebug\n*F\n+ 1 Shifter2503Fragment.kt\ncom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment\n*L\n50#1:118,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0014B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0007J\u0008\u0010\u000b\u001a\u00020\u0008H\u0016J\u0008\u0010\u000c\u001a\u00020\u0008H\u0016J\u0008\u0010\r\u001a\u00020\u0008H\u0016J\u001a\u0010\u000e\u001a\u00020\u00022\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0014J\u0008\u0010\u0013\u001a\u00020\u0008H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;",
    "<init>",
    "()V",
    "adapter",
    "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;",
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
    1,
    0
  }
  xi = 48
.end annotation

.field private adapter:Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;

.method public static synthetic $r8$lambda$k9VpDZjlt6FL22eomtxepOBIMZ4(I)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->onEvent$lambda$0(I)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final static onEvent$lambda$0(I)V
  .registers 7
  .line 42
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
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

.method public initListener()V
  .registers 1
    return-void
.end method

.method public initView()V
  .registers 4
  .line 62
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->rvShifter:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 64
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;-><init>(Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->rvShifter:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
    if-nez v1, :L0
    const-string v1, "adapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public lazyLoad()V
  .registers 7
  .line 75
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
  .line 25
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 82
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onDestroy()V
  .registers 2
  .line 69
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 70
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onDestroy()V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 14
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 30
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
  .line 31
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 32
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 34
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const/16 v0, 14
    const/16 v1, 18
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string v3, "substring(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v4, "290D"
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    const/4 v4, 0
    const-string v5, "adapter"
    const/16 v6, 20
    if-eqz v2, :L3
    const/16 v0, 28
  .line 35
    invoke-virtual { p1, v6, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "00000000"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
  .line 36
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;
    invoke-virtual { p1, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;-><init>(Ljava/lang/String;)V
  .line 37
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
    if-nez v1, :L0
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L1
  :L0
    move-object v4, v1
  :L1
    invoke-virtual { v4, v0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->add(Ljava/lang/Object;)V
  :L2
    const/16 v0, 19
  .line 39
    invoke-virtual { p1, v0, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    add-int/lit8 p1, p1, 1
    const/4 v0, 6
    if-gt p1, v0, :L11
  .line 41
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$$ExternalSyntheticLambda0;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$$ExternalSyntheticLambda0;-><init>(I)V
    const-wide/16 v1, 100
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    goto/16 :L11
  :L3
  .line 47
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "2A02"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
    const/16 v0, 22
  .line 48
    invoke-virtual { p1, v6, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "01"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
  .line 50
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
    if-nez v0, :L4
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v4
  :L4
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
  .line 119
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v2, -1
    const/4 v7, 0
  :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :L8
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    add-int/lit8 v9, v7, 1
    if-gez v7, :L6
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L6
    check-cast v8, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;
  .line 51
    invoke-virtual { p1, v1, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v10
    invoke-static { v10, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v10 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v10
    const/16 v11, 16
    invoke-static { v11 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v11
    invoke-static { v10, v11 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v10
    const-string v11, "toString(...)"
    invoke-static { v10, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v10 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v10
    invoke-virtual { v8 }, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->getId()I
    move-result v8
    if-ne v10, v8, :L7
    move v2, v7
  :L7
    move v7, v9
    goto :L5
  :L8
  .line 55
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;->adapter:Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;
    if-nez p1, :L9
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L10
  :L9
    move-object v4, p1
  :L10
    invoke-virtual { v4, v2 }, Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;->removeAt(I)V
  :L11
    return-void
.end method
