.class public Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;
.super Ljava/lang/Object;
.source "AppVersionInfoBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public content:Ljava/lang/String;

.field public downUrl:Ljava/lang/String;

.field public updateType:I

.field public version:Ljava/lang/String;

.field public versionNum:I

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "downUrl",
      "versionNum",
      "version",
      "content",
      "updateType"
    }
  .end annotation
  .registers 6
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    iput-object p1, p0, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->downUrl:Ljava/lang/String;
  .line 18
    iput p2, p0, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->versionNum:I
  .line 19
    iput-object p3, p0, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->version:Ljava/lang/String;
  .line 20
    iput-object p4, p0, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->content:Ljava/lang/String;
  .line 21
    iput p5, p0, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->updateType:I
    return-void
.end method
