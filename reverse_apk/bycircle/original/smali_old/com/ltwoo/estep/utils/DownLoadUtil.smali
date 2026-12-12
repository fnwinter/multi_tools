.class public final Lcom/ltwoo/estep/utils/DownLoadUtil;
.super Ljava/lang/Object;
.source "DownLoadUtil.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0018\u0010\n\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u001e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u000c2\u0006\u0010\u0013\u001a\u00020\u000c\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/DownLoadUtil;",
    "",
    "<init>",
    "()V",
    "showUpdateDialog",
    "",
    "context",
    "Landroid/content/Context;",
    "info",
    "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;",
    "showDownloadDialog",
    "downUrl",
    "",
    "type",
    "",
    "createDownloadTask",
    "Lcom/liulishuo/okdownload/DownloadTask;",
    "url",
    "filePath",
    "fileName",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/utils/DownLoadUtil;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/DownLoadUtil;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static synthetic access$showDownloadDialog(Lcom/ltwoo/estep/utils/DownLoadUtil;Ljava/lang/String;I)V
  .registers 3
  .line 25
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->showDownloadDialog(Ljava/lang/String;I)V
    return-void
.end method

.method private final showDownloadDialog(Ljava/lang/String;I)V
  .registers 6
  .line 63
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
    const/4 v1, 0
  .line 64
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 65
    sget-object v1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 67
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_downloading:I
  .line 66
    new-instance v2, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;
    invoke-direct { v2, p1, p2, v1 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;-><init>(Ljava/lang/String;II)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 146
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final createDownloadTask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
  .registers 6
    const-string v0, "url"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "filePath"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "fileName"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 150
    new-instance v0, Lcom/liulishuo/okdownload/DownloadTask$Builder;
    new-instance v1, Ljava/io/File;
    invoke-direct { v1, p2 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-direct { v0, p1, v1 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;-><init>(Ljava/lang/String;Ljava/io/File;)V
  .line 151
    invoke-virtual { v0, p3 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setFilename(Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/4 p2, 0
  .line 152
    invoke-static { p2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p3
    invoke-virtual { p1, p3 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setFilenameFromResponse(Ljava/lang/Boolean;)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
  .line 153
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setPassIfAlreadyCompleted(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/4 p3, 1
  .line 154
    invoke-virtual { p1, p3 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setConnectionCount(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
  .line 155
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setPreAllocateLength(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/16 v0, 500
  .line 156
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setMinIntervalMillisCallbackProcess(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
  .line 157
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setWifiRequired(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
  .line 158
    invoke-virtual { p1, p3 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setAutoCallbackToUIThread(Z)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
  .line 159
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setPriority(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/16 p2, 4096
  .line 160
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setReadBufferSize(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/16 p2, 16384
  .line 161
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setFlushBufferSize(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/high16 p2, 1
  .line 162
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setSyncBufferSize(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
    const/16 p2, 2000
  .line 163
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->setSyncBufferIntervalMillis(I)Lcom/liulishuo/okdownload/DownloadTask$Builder;
    move-result-object p1
  .line 164
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->build()Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p1
    const-string p2, "build(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public final showUpdateDialog(Landroid/content/Context;Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;)V
  .registers 11
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "info"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 27
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->GOOGLE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    if-ne v0, v1, :L0
    return-void
  :L0
  .line 30
    iget v3, p2, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->updateType:I
  .line 31
    iget-object v6, p2, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->downUrl:Ljava/lang/String;
  .line 33
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
    const/4 v1, 0
  .line 34
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 35
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p1, v1 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 37
    sget v7, Lcom/ltwoo/estep/R$layout;->dialog_app_update:I
  .line 36
    new-instance v1, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;
    move-object v2, v1
    move-object v4, p1
    move-object v5, p2
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1;-><init>(ILandroid/content/Context;Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;Ljava/lang/String;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 58
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method
