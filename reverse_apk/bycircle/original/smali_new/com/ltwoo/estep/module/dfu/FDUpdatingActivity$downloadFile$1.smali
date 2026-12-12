.class public final Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;
.super Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;
.source "FDUpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->downloadFile()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010!\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J2\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000b0\u000c0\nH\u0016J:\u0010\r\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u00082\u0018\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000b0\u000c0\nH\u0016J*\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0016J(\u0010\u0017\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dH\u0016J(\u0010\u001e\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u0016H\u0016J \u0010\"\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010#\u001a\u00020 2\u0006\u0010\u0015\u001a\u00020\u0016H\u0016J*\u0010$\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0008\u0010\u0018\u001a\u0004\u0018\u00010%2\u0006\u0010!\u001a\u00020\u0016H\u0016\u00a8\u0006&"
  }
  d2 = {
    "com/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1",
    "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;",
    "taskStart",
    "",
    "task",
    "Lcom/liulishuo/okdownload/DownloadTask;",
    "connectStart",
    "blockIndex",
    "",
    "requestHeaderFields",
    "",
    "",
    "",
    "connectEnd",
    "responseCode",
    "responseHeaderFields",
    "taskEnd",
    "cause",
    "Lcom/liulishuo/okdownload/core/cause/EndCause;",
    "realCause",
    "Ljava/lang/Exception;",
    "taskSpeed",
    "Lcom/liulishuo/okdownload/SpeedCalculator;",
    "infoReady",
    "info",
    "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
    "fromBreakpoint",
    "",
    "model",
    "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;",
    "progressBlock",
    "currentBlockOffset",
    "",
    "blockSpeed",
    "progress",
    "currentOffset",
    "blockEnd",
    "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
  .line 295
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;-><init>()V
    return-void
.end method

.method public blockEnd(Lcom/liulishuo/okdownload/DownloadTask;ILcom/liulishuo/okdownload/core/breakpoint/BlockInfo;Lcom/liulishuo/okdownload/SpeedCalculator;)V
  .registers 5
    const-string p2, "task"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "blockSpeed"
    invoke-static { p4, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public connectEnd(Lcom/liulishuo/okdownload/DownloadTask;IILjava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "II",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 5
    const-string p2, "task"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "responseHeaderFields"
    invoke-static { p4, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public connectStart(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "I",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 4
    const-string p2, "task"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "requestHeaderFields"
    invoke-static { p3, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public infoReady(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;ZLcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;)V
  .registers 5
    const-string p3, "task"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "info"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "model"
    invoke-static { p4, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public progress(Lcom/liulishuo/okdownload/DownloadTask;JLcom/liulishuo/okdownload/SpeedCalculator;)V
  .registers 5
    const-string p2, "task"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "taskSpeed"
    invoke-static { p4, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public progressBlock(Lcom/liulishuo/okdownload/DownloadTask;IJLcom/liulishuo/okdownload/SpeedCalculator;)V
  .registers 6
    const-string p2, "task"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "blockSpeed"
    invoke-static { p5, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;Lcom/liulishuo/okdownload/SpeedCalculator;)V
  .registers 11
    const-string p3, "task"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "cause"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "taskSpeed"
    invoke-static { p4, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 320
    sget-object p1, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-ne p2, p1, :L1
  .line 322
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating1:Landroid/widget/ImageView;
    sget p2, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 323
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating1:Landroid/widget/TextView;
    iget-object p2, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    check-cast p2, Landroid/content/Context;
    sget p3, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { p2, p3 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 324
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner1:Landroid/widget/ImageView;
    sget p2, Lcom/ltwoo/estep/R$drawable;->dfu_update_1:I
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 325
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object p1
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFDFileName()Ljava/lang/String;
    move-result-object p2
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, "/"
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->isFileExists(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L0
  .line 326
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    new-instance p2, Ljava/io/File;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object p4
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFDFileName()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p2, p3 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$setOTAFile$p(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;Ljava/io/File;)V
  .line 328
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050000000000()Ljava/lang/String;
    move-result-object p2
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  :L0
    return-void
  :L1
  .line 331
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    iget-object p2, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    sget p3, Lcom/ltwoo/estep/R$string;->download_error:I
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p2
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 332
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    move-object p2, p1
    check-cast p2, Landroid/content/Context;
    sget p3, Lcom/ltwoo/estep/R$string;->download_error:I
    invoke-virtual { p1, p3 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p3, "getString(...)"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 333
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 p2, 1
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 334
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 336
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget p2, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 337
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    iget-object p2, p0, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity$downloadFile$1;->this$0:Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    sget p3, Lcom/ltwoo/estep/R$string;->retry:I
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p2
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public taskStart(Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 3
    const-string v0, "task"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
