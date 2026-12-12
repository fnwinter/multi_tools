.class public final Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DownLoadUtil.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/DownLoadUtil;->showDownloadDialog(Ljava/lang/String;I)V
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
    "com/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1",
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

.field final synthetic $downUrl:Ljava/lang/String;

.field final synthetic $type:I

.method constructor <init>(Ljava/lang/String;II)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;->$downUrl:Ljava/lang/String;
    iput p2, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;->$type:I
  .line 67
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 69
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;->$downUrl:Ljava/lang/String;
    iget v1, p0, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;->$type:I
  .line 70
    sget v2, Lcom/ltwoo/estep/R$id;->progressBar:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/dinuscxj/progressbar/CircleProgressBar;
  .line 71
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v2
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateApkName()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, "/"
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/blankj/utilcode/util/FileUtils;->delete(Ljava/lang/String;)Z
  .line 72
    sget-object v2, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v3
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateApkName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v0, v3, v4 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->createDownloadTask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;
    invoke-direct { v2, p1, v1, p2 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;ILcom/dinuscxj/progressbar/CircleProgressBar;)V
    check-cast v2, Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { v0, v2 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 66
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
