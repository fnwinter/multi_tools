.class public final Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$initListener$7$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "RearDerailleur2601Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$initListener$7$2",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$initListener$7$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
  .line 865
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method public onDismiss(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 3
  .line 867
    check-cast p1, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 868
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$initListener$7$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$setFirstAllFineTuning$p(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;Z)V
  .line 869
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$initListener$7$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->access$getAllFineTuningData(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)V
    return-void
.end method

.method public bridge synthetic onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 865
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$initListener$7$2;->onDismiss(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
