.class final Lcom/kongzue/dialogx/interfaces/BaseDialog$1;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl$onActivityResumeCallBack;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/interfaces/BaseDialog;->init(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getActivity(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
  .line 86
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->access$000(Landroid/app/Activity;)V
    return-void
.end method
