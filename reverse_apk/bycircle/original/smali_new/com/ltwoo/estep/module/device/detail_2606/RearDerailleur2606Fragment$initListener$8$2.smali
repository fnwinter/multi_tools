.class public final Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "RearDerailleur2606Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2",
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onDismiss",
    "",
    "dialog",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;
  .line 891
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method public onDismiss(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 3
  .line 893
    check-cast p1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 894
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->access$setFirstAllFineTuning$p(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;Z)V
  .line 895
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->access$getAllFineTuningData(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;)V
    return-void
.end method

.method public bridge synthetic onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 891
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2;->onDismiss(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
