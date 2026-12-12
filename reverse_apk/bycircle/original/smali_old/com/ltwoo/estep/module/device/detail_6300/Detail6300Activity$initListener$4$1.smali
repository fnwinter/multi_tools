.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method public static synthetic $r8$lambda$7Lj3KNyAOvgW0AcT_dGHePjCq\u002ds(Landroidx/appcompat/widget/AppCompatSeekBar;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->onBind$lambda$4$lambda$2(Landroidx/appcompat/widget/AppCompatSeekBar;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Zgm7xxdbL\u002d1w3tijkEyT4kXdXcA(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->onBind$lambda$4$lambda$1(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$kWCj1FDfaCLcPBrKbY_48T8xPtI(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->onBind$lambda$4$lambda$3(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ptB4l\u002dWEj3g6cfXw\u002dqzRc6k92xw(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->onBind$lambda$4$lambda$0(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 346
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$0(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/view/View;)V
  .registers 4
  .line 360
    invoke-virtual { p0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->getProgress()I
    move-result p2
    add-int/lit8 p2, p2, -1
    invoke-virtual { p0, p2 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V
  .line 361
    invoke-virtual { p0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->getProgress()I
    move-result p0
    new-instance p2, Ljava/lang/StringBuilder;
    const-string/jumbo v0, "\u529f\u7387\u8f93\u51fa: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p2, "%"
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$1(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/view/View;)V
  .registers 4
  .line 364
    invoke-virtual { p0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->getProgress()I
    move-result p2
    add-int/lit8 p2, p2, 1
    invoke-virtual { p0, p2 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V
  .line 365
    invoke-virtual { p0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->getProgress()I
    move-result p0
    new-instance p2, Ljava/lang/StringBuilder;
    const-string/jumbo v0, "\u529f\u7387\u8f93\u51fa: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p2, "%"
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$2(Landroidx/appcompat/widget/AppCompatSeekBar;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 369
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->getProgress()I
    move-result p0
    add-int/lit8 p0, p0, -100
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "cp:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const/4 v0, 0
    const/4 v1, 2
    invoke-static { p2, p0, v0, v1, v0 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .line 370
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$4$lambda$3(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 374
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 14
  .line 348
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 350
    sget v1, Lcom/ltwoo/estep/R$id;->iv_reduce:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/view/LongClickImageView;
  .line 351
    sget v2, Lcom/ltwoo/estep/R$id;->iv_add:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/view/LongClickImageView;
  .line 352
    sget v3, Lcom/ltwoo/estep/R$id;->sb_power:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroidx/appcompat/widget/AppCompatSeekBar;
  .line 353
    sget v4, Lcom/ltwoo/estep/R$id;->tv_power_output:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
    const/4 v5, 0
  .line 354
    invoke-virtual { v3, v5 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setEnabled(Z)V
  .line 356
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvGain:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v5
    const/4 v9, 4
    const/4 v10, 0
    const-string v6, "%"
    const-string v7, ""
    const/4 v8, 0
    invoke-static/range { v5 .. v10 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v3, v0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V
  .line 357
    invoke-virtual { v3 }, Landroidx/appcompat/widget/AppCompatSeekBar;->getProgress()I
    move-result v0
    new-instance v5, Ljava/lang/StringBuilder;
    const-string/jumbo v6, "\u529f\u7387\u8f93\u51fa: "
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, "%"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 359
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda0;
    invoke-direct { v0, v3, v4 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda0;-><init>(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;)V
    invoke-virtual { v1, v0 }, Lcom/ltwoo/estep/view/LongClickImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 363
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, v3, v4 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;)V
    invoke-virtual { v2, v0 }, Lcom/ltwoo/estep/view/LongClickImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 367
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 368
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda2;
    invoke-direct { v1, v3, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda2;-><init>(Landroidx/appcompat/widget/AppCompatSeekBar;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 372
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 373
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda3;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1$$ExternalSyntheticLambda3;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 346
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
