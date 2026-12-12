.class public final Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "RearDerailleur2601Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->onGetMessage(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/OnBindView<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "dialog",
    "v",
    "Landroid/view/View;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;

.method public static synthetic $r8$lambda$h93N8FjU7VTvNZXPPHF6YgMKowM(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1;->onBind$lambda$2$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$jCX\u002dPN_8_hkDTiCzOY\u002doblA0avw(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1;->onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
  .line 161
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
  .line 166
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$setWireDistanceAndGetGear(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)V
  .line 167
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 171
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getGEAR_NUM$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)I
    move-result p2
    invoke-static { p0, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$setBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;I)V
  .line 172
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p2
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)I
    move-result v1
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;-><init>(I)V
    invoke-virtual { p2, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 173
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2601RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2601RearBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)I
    move-result v0
    invoke-virtual { p2, v0 }, Lcom/ltwoo/estep/view/GearView;->setMaxNum(I)V
  .line 174
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)I
    move-result p2
    rem-int/lit8 p2, p2, 3
    if-eqz p2, :L0
  .line 176
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)I
    move-result p2
    div-int/lit8 p2, p2, 3
    add-int/lit8 p2, p2, 1
    goto :L1
  :L0
  .line 178
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)I
    move-result p2
    div-int/lit8 p2, p2, 3
  :L1
  .line 180
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "result"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 181
    invoke-static { p0, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getWireDistance(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;I)V
  .line 182
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 163
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
  .line 164
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 165
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 169
    sget v1, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 170
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 161
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$onGetMessage$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
