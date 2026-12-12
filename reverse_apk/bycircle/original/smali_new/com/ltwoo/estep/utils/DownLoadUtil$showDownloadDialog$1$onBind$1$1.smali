.class public final Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;
.super Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;
.source "DownLoadUtil.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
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
    "com/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1",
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

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field final synthetic $progressBar:Lcom/dinuscxj/progressbar/CircleProgressBar;

.field final synthetic $type:I

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;ILcom/dinuscxj/progressbar/CircleProgressBar;)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iput p2, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$type:I
    iput-object p3, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$progressBar:Lcom/dinuscxj/progressbar/CircleProgressBar;
  .line 72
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
  .line 119
    iget-object p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$progressBar:Lcom/dinuscxj/progressbar/CircleProgressBar;
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide p2
    long-to-int p2, p2
    invoke-virtual { p1, p2 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->setMax(I)V
    return-void
.end method

.method public progress(Lcom/liulishuo/okdownload/DownloadTask;JLcom/liulishuo/okdownload/SpeedCalculator;)V
  .registers 6
    const-string v0, "task"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "taskSpeed"
    invoke-static { p4, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 135
    iget-object p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$progressBar:Lcom/dinuscxj/progressbar/CircleProgressBar;
    long-to-int p2, p2
    invoke-virtual { p1, p2 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->setProgress(I)V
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
  .registers 5
    const-string p3, "task"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p3, "cause"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p3, "taskSpeed"
    invoke-static { p4, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 97
    sget-object p3, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-ne p2, p3, :L2
  .line 98
    iget-object p2, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    if-eqz p2, :L0
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L0
  .line 99
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object p1
    if-eqz p1, :L1
  .line 100
    invoke-virtual { p1 }, Ljava/io/File;->exists()Z
    move-result p2
    if-eqz p2, :L1
  .line 101
    invoke-static { p1 }, Lcom/blankj/utilcode/util/AppUtils;->installApp(Ljava/io/File;)V
  :L1
    return-void
  :L2
  .line 106
    iget p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$type:I
    const/4 p2, 2
    if-eq p1, p2, :L3
  .line 107
    iget-object p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    if-eqz p1, :L3
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L3
  .line 109
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/ltwoo/estep/R$string;->download_error:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    const-string p3, "getString(...)"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToastLong(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method public taskStart(Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 3
    const-string v0, "task"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
