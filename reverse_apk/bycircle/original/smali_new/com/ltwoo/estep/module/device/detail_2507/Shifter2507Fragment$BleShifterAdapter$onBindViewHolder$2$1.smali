.class public final Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "Shifter2507Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;)V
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
    "com/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1",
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

.field final synthetic $item:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;

.method public static synthetic $r8$lambda$8LQEXJp7lr7CI33u8z8Jkhp5nKA(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->onBind$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$N3cPO5NZaO8vl6xkNZ215DDHSM8(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->onBind$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;I)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->$item:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
  .line 158
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    if-eqz p0, :L0
  .line 162
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L0
    return-void
.end method

.method private final static onBind$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;Landroid/view/View;)V
  .registers 12
    if-eqz p0, :L0
  .line 167
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L0
    const/4 p0, 2
  .line 169
    new-array p0, p0, [Lkotlin/Pair;
    iget p3, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->ITEM:I
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    const-string v0, "ITEM"
    invoke-static { v0, p3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p3
    const/4 v0, 0
    aput-object p3, p0, v0
    const-string p3, "UUID"
    const-string v0, "null"
    invoke-static { p3, v0 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p3
    const/4 v0, 1
    aput-object p3, p0, v0
    invoke-static { p0 }, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/GsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 170
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    sget-object p3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { p0, p3 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p3
    const-string v0, "getBytes(...)"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    array-length p3, p3
    invoke-static { p3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p3
    const-string/jumbo v1, "toHexString(...)"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p3, v1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p3
    const-string/jumbo v1, "toUpperCase(...)"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 171
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 172
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v3 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0 }, Lcom/clj/fastble/utils/HexUtil;->encodeHexStr([B)Ljava/lang/String;
    move-result-object p0
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "2A"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
  .line 171
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 174
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;->remove(Ljava/lang/Object;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
    if-nez p2, :L0
    return-void
  :L0
  .line 161
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 164
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 165
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$string;->delete_hint:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
  .line 164
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 166
    sget v0, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->$item:Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1;
    invoke-direct { v2, p1, v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;)V
    invoke-virtual { p2, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 158
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$onBindViewHolder$2$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
