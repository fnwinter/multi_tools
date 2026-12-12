.class public final Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "FDUpdatingActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0018\u001a\u00020\u0019H\u0016J\u0010\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001cH\u0007J\u0010\u0010\u001d\u001a\u00020\u00192\u0006\u0010\u001e\u001a\u00020\u0006H\u0002J\u0008\u0010\u001f\u001a\u00020\u0019H\u0016J\u0018\u0010 \u001a\u00020\u00192\u0010\u0010!\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010#0\"J\u0008\u0010$\u001a\u00020\u0019H\u0016J\u0008\u0010%\u001a\u00020\u0019H\u0002J\u0008\u0010&\u001a\u00020\u0019H\u0016J\u0008\u0010'\u001a\u00020\u0019H\u0002J\u0008\u0010(\u001a\u00020\u0019H\u0002J\u0006\u0010)\u001a\u00020\u0019J\u0006\u0010*\u001a\u00020\u0019J\u0008\u0010+\u001a\u00020\u0019H\u0014J\u0018\u0010,\u001a\u00020\u00192\u0006\u0010-\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u000cH\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082D\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\t0\u0008j\u0008\u0012\u0004\u0012\u00020\t`\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017\u00a8\u0006."
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;",
    "<init>",
    "()V",
    "TAG",
    "",
    "otaArray",
    "Ljava/util/ArrayList;",
    "",
    "Lkotlin/collections/ArrayList;",
    "address",
    "",
    "sendNum",
    "OTAFile",
    "Ljava/io/File;",
    "timer",
    "Ljava/util/Timer;",
    "filesResendNum",
    "downUrl",
    "getDownUrl",
    "()Ljava/lang/String;",
    "setDownUrl",
    "(Ljava/lang/String;)V",
    "initView",
    "",
    "onEvent",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "showErrorDialog",
    "msgType",
    "initData",
    "finishSpeciallyActivity",
    "clz",
    "Ljava/lang/Class;",
    "Landroid/app/Activity;",
    "onBackPressed",
    "showBackDialog",
    "initListener",
    "downloadFile",
    "fdUpdateError",
    "timerCancel",
    "timerStart",
    "onDestroy",
    "sendByteInstruct",
    "instruct",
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

.field private OTAFile:Ljava/io/File;

.field private final TAG:Ljava/lang/String;

.field private address:I

.field private downUrl:Ljava/lang/String;

.field private filesResendNum:I

.field private otaArray:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "[B>;"
    }
  .end annotation
.end field

.field private sendNum:I

.field private timer:Ljava/util/Timer;

.method public static synthetic $r8$lambda$33fzL3tScx1cyJHQb\u002dZGFD\u002dNO7U(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->onEvent$lambda$0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$RjlVRfGjZsJeHYwfbE6axP5OBrA(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$n8rLj87LPPeYr3L0JSVsnaRHYnE(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 52
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 53
    const-string v0, "FDUpdatingActivity"
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
  .line 54
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    const/16 v0, 4096
  .line 55
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->address:I
  .line 60
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timer:Ljava/util/Timer;
  .line 65
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getAddress$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->address:I
    return p0
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
  .registers 1
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    return-object p0
.end method

.method public final static synthetic access$getFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->filesResendNum:I
    return p0
.end method

.method public final static synthetic access$getOtaArray$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Ljava/util/ArrayList;
  .registers 1
  .line 52
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    return-object p0
.end method

.method public final static synthetic access$getSendNum$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)I
  .registers 1
  .line 52
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendNum:I
    return p0
.end method

.method public final static synthetic access$sendByteInstruct(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;[BI)V
  .registers 3
  .line 52
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendByteInstruct([BI)V
    return-void
.end method

.method public final static synthetic access$setFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;I)V
  .registers 2
  .line 52
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->filesResendNum:I
    return-void
.end method

.method public final static synthetic access$setOTAFile$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Ljava/io/File;)V
  .registers 2
  .line 52
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->OTAFile:Ljava/io/File;
    return-void
.end method

.method public final static synthetic access$showErrorDialog(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Ljava/lang/String;)V
  .registers 2
  .line 52
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    return-void
.end method

.method private final downloadFile()V
  .registers 5
  .line 295
    sget-object v0, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downUrl:Ljava/lang/String;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v2
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFDFileName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->createDownloadTask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
    check-cast v1, Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
    return-void
.end method

.method private final fdUpdateError()V
  .registers 4
  .line 372
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$color;->dfuDark:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 373
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->dfu_update_error:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 374
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 375
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 377
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 378
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->retry:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 380
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 381
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 382
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$fdUpdateError$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$fdUpdateError$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 397
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Landroid/view/View;)V
  .registers 2
  .line 283
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L0
  .line 284
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->finish()V
    goto :L1
  :L0
  .line 286
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showBackDialog()V
  :L1
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Landroid/view/View;)V
  .registers 2
  .line 290
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->finish()V
    return-void
.end method

.method private final static onEvent$lambda$0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
  .registers 14
  .line 85
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "22"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    const-string v5, "get(...)"
    const/16 v6, 18
    const/4 v7, 1
    const-string v8, "00"
    const-string v9, "substring(...)"
    const/16 v10, 20
    if-eqz v1, :L24
  .line 86
    invoke-virtual { p0, v6, v10 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v0
    const/16 v1, 16
    const/16 v3, 22
    packed-switch v0, :L28
    goto/16 :L27
  :L0
    const-string v0, "04"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
    goto/16 :L27
  :L1
  .line 158
    invoke-virtual { p0, v10, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L2
  .line 159
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u524d\u62e8\u56fa\u4ef6\u66f4\u65b0\u8df3\u8f6c\u81f3\u5e94\u7528\u7a0b\u5e8f\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 160
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner3:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->dfu_update_5:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 161
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating3:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 162
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$color;->white:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getColor(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 166
    const-class p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-virtual { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->finishSpeciallyActivity(Ljava/lang/Class;)V
  .line 167
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 168
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 169
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    invoke-virtual { p0, v7 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 170
    sget-object p0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p0
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 172
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFDFileName()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, "/"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileUtils;->delete(Ljava/lang/String;)Z
  .line 173
    move-object p0, p2
    check-cast p0, Landroid/content/Context;
    sget p1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p2, "getString(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    goto/16 :L27
  :L2
  .line 175
    invoke-direct { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->fdUpdateError()V
    goto/16 :L27
  :L3
  .line 86
    const-string v0, "03"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L4
    goto/16 :L27
  :L4
  .line 144
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->OTAFile:Ljava/io/File;
    if-eqz p1, :L5
    invoke-static { p1 }, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B
    move-result-object v4
  :L5
    if-eqz v4, :L27
  .line 146
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1, v4 }, Lcom/ltwoo/estep/ble/BleTool;->calculateCRC16\u002dBwKQO78([B)S
    move-result p1
    const/16 v0, 24
  .line 147
    invoke-virtual { p0, v10, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v1 }, Lkotlin/text/UStringsKt;->toUShort(Ljava/lang/String;I)S
    move-result p0
    if-ne p1, p0, :L6
  .line 149
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    const-string p1, "CRC\u6821\u9a8c\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 150
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050400000000()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L27
  :L6
  .line 152
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u6587\u4ef6\u6821\u9a8c\u5931\u8d25"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 153
    const-string p0, "0x2203"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L27
  :L7
  .line 86
    const-string v0, "02"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L8
    goto/16 :L27
  :L8
  .line 109
    invoke-virtual { p0, v10, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L16
  .line 110
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u524d\u62e8\u56fa\u4ef6\u64e6\u9664Flash\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 111
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p2, v0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 112
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner2:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->dfu_update_3:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 113
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating2:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 114
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    move-object p1, p2
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 115
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuArrow:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->dfu_next:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 117
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->OTAFile:Ljava/io/File;
    if-eqz p0, :L9
    invoke-static { p0 }, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B
    move-result-object v4
  :L9
  .line 121
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    check-cast p0, Ljava/util/List;
    move p1, v2
  :L10
  .line 123
    invoke-static { v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    array-length v0, v4
    if-ge p1, v0, :L13
    add-int/lit16 v0, p1, 230
  .line 125
    array-length v1, v4
    if-le v0, v1, :L11
  .line 126
    array-length v1, v4
    goto :L12
  :L11
    move v1, v0
  :L12
  .line 128
    invoke-static { v4, p1, v1 }, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B
    move-result-object p1
  .line 129
    invoke-interface { p0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move p1, v0
    goto :L10
  :L13
  .line 132
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L14
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L15
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [B
  .line 133
    iget-object v0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L14
  :L15
  .line 135
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 136
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " (0%)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 137
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, [B
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->address:I
    invoke-direct { p2, p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendByteInstruct([BI)V
    goto/16 :L27
  :L16
  .line 139
    const-string p0, "0x2202"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L27
  :L17
  .line 86
    const-string v0, "01"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L18
    goto/16 :L27
  :L18
  .line 97
    invoke-virtual { p0, v10, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L20
  .line 98
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u56fa\u4ef6\u66f4\u65b0\u63e1\u624b\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 100
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->OTAFile:Ljava/io/File;
    if-eqz p0, :L19
    invoke-virtual { p0 }, Ljava/io/File;->length()J
    move-result-wide p0
    long-to-int p0, p0
    invoke-static { v1 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result p1
    invoke-static { p0, p1 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object p0
    const-string p1, "toString(...)"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    if-eqz p0, :L19
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, p1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v4
    const-string p0, "toUpperCase(...)"
    invoke-static { v4, p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L19
    if-eqz v4, :L27
  .line 102
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_220502()Ljava/lang/String;
    move-result-object p1
    const/16 p2, 8
    invoke-static { v4, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const/4 v9, 6
    const/4 v10, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-static/range { v5 .. v10 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L27
  :L20
  .line 105
    const-string p0, "0x2201"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L27
  :L21
  .line 86
    invoke-virtual { p1, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L22
    goto/16 :L27
  :L22
  .line 88
    invoke-virtual { p0, v10, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L23
  .line 89
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u542f\u52a8\u524d\u62e8OTA\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 91
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050100000000()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L27
  :L23
  .line 93
    const-string p0, "0x2200"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L27
  :L24
  .line 181
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "23"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { v0, p1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L27
  .line 183
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timerCancel()V
  .line 184
    invoke-virtual { p0, v6, v10 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L26
  .line 185
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendNum:I
    add-int/2addr p0, v7
    iput p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendNum:I
    int-to-float p0, p0
  .line 186
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p0, p1
    const/16 p1, 100
    int-to-float p1, p1
    mul-float/2addr p0, p1
  .line 187
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p2, v0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    float-to-int p0, p0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " ("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, "%)"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 188
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendNum:I
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    sub-int/2addr p1, v7
    if-gt p0, p1, :L25
  .line 189
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->address:I
    add-int/lit16 p0, p0, 230
    iput p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->address:I
  .line 190
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendNum:I
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, [B
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->address:I
    invoke-direct { p2, p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->sendByteInstruct([BI)V
  .line 192
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timerStart()V
    goto :L27
  :L25
  .line 194
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050300000000()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto :L27
  :L26
  .line 198
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timerStart()V
  :L27
    return-void
  :L28
  .packed-switch 1536
    :L21
    :L17
    :L7
    :L3
    :L0
  .end packed-switch
.end method

.method private final sendByteInstruct([BI)V
  .registers 5
    const/4 v0, 4
  .line 442
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object p2
  .line 443
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$sendByteInstruct$1;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$sendByteInstruct$1;-><init>()V
    check-cast v1, Lcom/clj/fastble/callback/BleWriteCallback;
    invoke-virtual { v0, p1, p2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->sendByteInstruct([B[BLcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method private final showBackDialog()V
  .registers 4
  .line 259
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 260
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 261
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$showBackDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$showBackDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 279
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final showErrorDialog(Ljava/lang/String;)V
  .registers 5
  .line 209
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 210
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 211
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_img:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$showErrorDialog$1;
    invoke-direct { v2, p0, p1, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$showErrorDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Ljava/lang/String;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 231
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final finishSpeciallyActivity(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Landroid/app/Activity;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "clz"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 241
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->isActivityExistsInStack(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L0
  .line 242
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L0
    return-void
.end method

.method public final getDownUrl()Ljava/lang/String;
  .registers 2
  .line 65
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downUrl:Ljava/lang/String;
    return-object v0
.end method

.method public initData()V
  .registers 2
  .line 236
    const-class v0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->finishSpeciallyActivity(Ljava/lang/Class;)V
  .line 237
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->finishSpeciallyActivity(Ljava/lang/Class;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 282
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 289
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 5
  .line 68
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 69
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 70
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$string;->updating_txt_2:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 72
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, ""
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downUrl:Ljava/lang/String;
  .line 73
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downloadFile()V
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .line 248
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result v0
    if-nez v0, :L0
  .line 249
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->finish()V
  .line 250
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onBackPressed()V
    goto :L1
  :L0
  .line 252
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->showBackDialog()V
  :L1
    return-void
.end method

.method protected onDestroy()V
  .registers 3
  .line 435
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 436
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timerCancel()V
  .line 437
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 438
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 4
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 79
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 80
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 81
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 82
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v0
  .line 83
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->runOnUiThread(Ljava/lang/Runnable;)V
  :L0
    return-void
.end method

.method public final setDownUrl(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 65
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final timerCancel()V
  .registers 2
  .line 404
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timer:Ljava/util/Timer;
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
    return-void
.end method

.method public final timerStart()V
  .registers 5
  .line 411
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->timer:Ljava/util/Timer;
  .line 412
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$timerStart$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$timerStart$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
    check-cast v1, Ljava/util/TimerTask;
    const-wide/16 v2, 5000
    invoke-virtual { v0, v1, v2, v3 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-void
.end method
