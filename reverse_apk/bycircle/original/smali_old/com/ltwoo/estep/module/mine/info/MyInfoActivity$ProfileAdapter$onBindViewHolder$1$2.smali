.class public final Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;
.super Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.source "MyInfoActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;ILcom/ltwoo/estep/module/mine/MenuBean;)V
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
  value = "SMAP\nMyInfoActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MyInfoActivity.kt\ncom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,349:1\n1872#2,3:350\n*S KotlinDebug\n*F\n+ 1 MyInfoActivity.kt\ncom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2\n*L\n160#1:350,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;

.method public static synthetic $r8$lambda$ebsYedL0keobR2DPyX6Fh5MlMaw(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;->onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
  .line 155
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;-><init>()V
    return-void
.end method

.method private final static onShow$lambda$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
  .registers 9
  .line 159
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getCustomView()Landroid/view/View;
    move-result-object p0
    sget v0, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    check-cast p0, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 160
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    const-string v1, "getData(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Iterable;
  .line 351
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
    move v2, v1
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    add-int/lit8 v4, v2, 1
    if-gez v2, :L1
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L1
  .line 161
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->access$getMAdapter$p(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
    move-result-object v5
    if-nez v5, :L2
    const-string v5, "mAdapter"
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v5, 0
  :L2
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->getItems()Ljava/util/List;
    move-result-object v5
    invoke-interface { v5, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/ltwoo/estep/module/mine/MenuBean;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getValue()Ljava/lang/String;
    move-result-object v5
    const-string v6, "null cannot be cast to non-null type kotlin.String"
    invoke-static { v3, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v3, Ljava/lang/String;
    invoke-static { v5, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
  .line 162
    invoke-virtual { p0, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  :L3
    move v2, v4
    goto :L0
  :L4
    return-void
.end method

.method public onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 6
  .line 157
    move-object v0, p1
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-super { p0, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 158
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    const-wide/16 v2, 200
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method public bridge synthetic onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .registers 2
  .line 155
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;->onShow(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method
