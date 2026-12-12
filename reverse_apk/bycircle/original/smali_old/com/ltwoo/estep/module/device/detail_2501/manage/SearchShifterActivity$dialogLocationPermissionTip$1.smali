.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "SearchShifterActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->dialogLocationPermissionTip()V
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
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nSearchShifterActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SearchShifterActivity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1\n+ 2 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,549:1\n37#2:550\n36#2,3:551\n*S KotlinDebug\n*F\n+ 1 SearchShifterActivity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1\n*L\n159#1:550\n159#1:551,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method public static synthetic $r8$lambda$UFtGmMc29_E5JD1GOZHbj6126XI(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1;->onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$jtJxnSAQnqINOFj893L1GmMYN7U(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
  .line 150
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Landroid/view/View;)V
  .registers 5
  .line 158
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 159
    move-object p0, p1
    check-cast p0, Landroid/app/Activity;
    sget p2, Lcom/ltwoo/estep/R$string;->opening_location_permission:I
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getPERMISSION()Ljava/util/List;
    move-result-object p1
    check-cast p1, Ljava/util/Collection;
    const/4 v0, 0
  .line 553
    new-array v1, v0, [Ljava/lang/String;
    invoke-interface { p1, v1 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
  .line 159
    check-cast p1, [Ljava/lang/String;
    array-length v1, p1
    invoke-static { p1, v1 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/String;
    invoke-static { p0, p2, v0, p1 }, Lpub/devrel/easypermissions/EasyPermissions;->requestPermissions(Landroid/app/Activity;Ljava/lang/String;I[Ljava/lang/String;)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Landroid/view/View;)V
  .registers 3
  .line 163
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 164
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->finish()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 6
  .line 152
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
  .line 153
    sget v1, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 154
    sget v2, Lcom/ltwoo/estep/R$string;->enable_location_permissions_tips:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v2, 17
  .line 155
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 156
    sget v1, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
  .line 157
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)V
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 161
    sget v1, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 162
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)V
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 150
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
