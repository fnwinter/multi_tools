.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->setSpeed(Ljava/lang/String;ILcom/kongzue/dialogx/dialogs/CustomDialog;)V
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
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0017\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "childDialog",
    "v",
    "Landroid/view/View;",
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

.field final synthetic $choiceGear:I

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field final synthetic $value:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method public static synthetic $r8$lambda$cuj5\u002dmqpI0GNIK96PPHZlwyMxRw(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$k03ZBY0zmxTQXNdXk9YKS9CnRTs(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;ILjava/lang/String;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
    invoke-static/range { p0 .. p5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->onBind$lambda$0$1(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;ILjava/lang/String;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;ILcom/kongzue/dialogx/dialogs/CustomDialog;Ljava/lang/String;I)V
  .registers 6
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iput p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->$choiceGear:I
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->$value:Ljava/lang/String;
  .line 810
    invoke-direct { p0, p5 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
  .line 821
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 822
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;ILjava/lang/String;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 13
  .line 827
    move-object p5, p0
    check-cast p5, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { p5 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object p5
    move-object v0, p5
    check-cast v0, Lkotlinx/coroutines/CoroutineScope;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;
    const/4 v6, 0
    move-object v4, p0
    move v2, p2
    move-object v3, p3
    move-object v5, p4
    invoke-direct/range { v1 .. v6 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;-><init>(ILjava/lang/String;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/coroutines/Continuation;)V
    move-object v3, v1
    check-cast v3, Lkotlin/jvm/functions/Function2;
    const/4 v4, 3
    const/4 v5, 0
    const/4 v1, 0
    const/4 v2, 0
    invoke-static/range { v0 .. v5 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
  .line 880
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 11
  .line 813
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iget v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->$choiceGear:I
    iget-object v5, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->$value:Ljava/lang/String;
  .line 814
    sget v0, Lcom/ltwoo/estep/R$id;->tv_content:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 815
    sget v2, Lcom/ltwoo/estep/R$string;->new_speed_hint_2501_1:I
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
  .line 817
    sget v6, Lcom/ltwoo/estep/R$string;->new_speed_hint_2501_2:I
    invoke-virtual { v1, v6 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getString(I)Ljava/lang/String;
    move-result-object v6
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v7, " "
    invoke-virtual { v2, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
  .line 815
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 819
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 820
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, p1, v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 824
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 825
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$$ExternalSyntheticLambda1;
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;ILjava/lang/String;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 810
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
