.class public final Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "SettingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->initListener()V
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
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nSettingActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingActivity.kt\ncom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,266:1\n1872#2,3:267\n*S KotlinDebug\n*F\n+ 1 SettingActivity.kt\ncom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2\n*L\n200#1:267,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2",
    "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onShow",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/SettingActivity;

.method public static synthetic $r8$lambda$Tre9xU52QL4w34xqRp1y9W3PJz8(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;->onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SettingActivity;
  .line 195
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method private final static onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
  .registers 8
  .line 199
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getCustomView()Landroid/view/View;
    move-result-object p0
    sget v0, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    check-cast p0, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 200
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    const-string v1, "getData(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Iterable;
  .line 268
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    add-int/lit8 v3, v1, 1
    if-gez v1, :L1
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L1
  .line 201
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)Lcom/ltwoo/estep/databinding/ActSettingBinding;
    move-result-object v4
    iget-object v4, v4, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    invoke-virtual { v4 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4
    const-string v5, "null cannot be cast to non-null type kotlin.String"
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Ljava/lang/String;
    invoke-static { v4, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  .line 202
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  :L2
    move v1, v3
    goto :L0
  :L3
    return-void
.end method

.method public onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 6
  .line 197
    move-object v0, p1
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 198
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;->this$0:Lcom/ltwoo/estep/module/mine/setting/SettingActivity;
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    const-wide/16 v2, 200
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method public bridge synthetic onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 195
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2;->onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
