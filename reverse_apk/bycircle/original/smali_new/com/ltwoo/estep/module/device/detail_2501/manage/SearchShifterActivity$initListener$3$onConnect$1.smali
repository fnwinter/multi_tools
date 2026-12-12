.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "SearchShifterActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3;->onConnect(Lcom/clj/fastble/data/BleDevice;I)V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $bleDevice:Lcom/clj/fastble/data/BleDevice;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method public static synthetic $r8$lambda$5kME0b5v0yQQ_wRg_1ZTdvGQbqM(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->onBind$lambda$0$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ZiUKz\u002di_ADV\u002dJrzokoLSg4SQ2Vs(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->onBind$lambda$0$0(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$gIOyiwsk_Jc4EUlJ4F29ea\u002dzju8(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->onBind$lambda$0$1(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$jTyBVhra7ZThYBzFjoKdBEXNOB4(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->onBind$lambda$0$3(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;I)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->$bleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 198
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
  .registers 4
  .line 213
    sget p3, Lcom/ltwoo/estep/R$drawable;->ic_tt_l_2:I
    invoke-virtual { p0, p3 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 214
    sget p0, Lcom/ltwoo/estep/R$drawable;->ic_tt_r_1:I
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setImageResource(I)V
    const/4 p0, 0
  .line 215
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    iput-object p0, p2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    return-void
.end method

.method private final static onBind$lambda$0$1(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
  .registers 4
  .line 218
    sget p3, Lcom/ltwoo/estep/R$drawable;->ic_tt_l_1:I
    invoke-virtual { p0, p3 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 219
    sget p0, Lcom/ltwoo/estep/R$drawable;->ic_tt_r_2:I
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setImageResource(I)V
    const/4 p0, 1
  .line 220
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    iput-object p0, p2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    return-void
.end method

.method private final static onBind$lambda$0$2(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 225
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$0$3(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;Landroid/view/View;)V
  .registers 5
  .line 230
    iget-object p4, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    if-eqz p4, :L0
  .line 231
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 232
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Ljava/lang/Boolean;
    invoke-virtual { p0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p0
    invoke-static { p2, p3, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$connect(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;Z)V
    return-void
  :L0
  .line 234
    move-object p0, p2
    check-cast p0, Landroid/content/Context;
    sget p1, Lcom/ltwoo/estep/R$string;->choice_type_hint:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p2, "getString(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 11
  .line 200
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->$bleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 201
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { v2 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
  .line 202
    sget v3, Lcom/ltwoo/estep/R$id;->dialog_img_1:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
  .line 203
    sget v4, Lcom/ltwoo/estep/R$id;->dialog_img_2:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/ImageView;
  .line 204
    sget v5, Lcom/ltwoo/estep/R$id;->tv_left:I
    invoke-virtual { p2, v5 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v5
    check-cast v5, Landroid/widget/TextView;
  .line 205
    sget v6, Lcom/ltwoo/estep/R$id;->tv_right:I
    invoke-virtual { p2, v6 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v6
    check-cast v6, Landroid/widget/TextView;
  .line 206
    const-string v7, "L"
    check-cast v7, Ljava/lang/CharSequence;
    invoke-virtual { v5, v7 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 207
    const-string v5, "R"
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v6, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 209
    sget v5, Lcom/ltwoo/estep/R$drawable;->ic_tt_l_1:I
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 210
    sget v5, Lcom/ltwoo/estep/R$drawable;->ic_tt_r_1:I
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 212
    new-instance v5, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda0;
    invoke-direct { v5, v3, v4, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda0;-><init>(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 217
    new-instance v5, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda1;
    invoke-direct { v5, v3, v4, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda1;-><init>(Landroid/widget/ImageView;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 223
    sget v3, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
  .line 224
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda2;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda2;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 227
    sget v3, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 228
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda3;
    invoke-direct { v3, v2, p1, v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Lcom/clj/fastble/data/BleDevice;)V
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 198
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
