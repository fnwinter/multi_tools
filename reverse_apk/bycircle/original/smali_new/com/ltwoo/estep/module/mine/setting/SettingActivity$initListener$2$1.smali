.class public final Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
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
    "com/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/SettingActivity;

.method public static synthetic $r8$lambda$i1jwNPSaBKgED28epNM2bhWCgq8(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;->onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$lwXlKqTIxe_Jvffx2P\u002dCL6Dqngg(Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;->onBind$lambda$0$1(Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/SettingActivity;
  .line 177
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 186
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Landroid/view/View;)V
  .registers 3
  .line 192
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p0
    invoke-interface { p2, p0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
  .line 193
    const-string/jumbo p2, "\u7b80\u4f53\u4e2d\u6587"
    invoke-static { p0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
    check-cast p1, Landroid/content/Context;
    const-string/jumbo p0, "zh"
    const-string p2, "CN"
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->changeLanguage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
  .line 194
    const-string p2, "English"
    invoke-static { p0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L1
    check-cast p1, Landroid/content/Context;
    const-string p0, "en"
    const-string p2, "US"
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->changeLanguage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L1
  .line 195
    const-string p2, "Espa\u00f1ol"
    invoke-static { p0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L2
    check-cast p1, Landroid/content/Context;
    const-string p0, "es"
    const-string p2, "ES"
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->changeLanguage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L2
  .line 196
    const-string/jumbo p2, "\ud55c\uad6d\uc5b4"
    invoke-static { p0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L3
    check-cast p1, Landroid/content/Context;
    const-string p0, "ko"
    const-string p2, "KR"
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->changeLanguage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L3
  .line 197
    const-string/jumbo p2, "\u65e5\u672c\u8a9e"
    invoke-static { p0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L4
    check-cast p1, Landroid/content/Context;
    const-string p0, "ja"
    const-string p2, "JP"
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->changeLanguage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L4
  .line 198
    const-string/jumbo p2, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"
    invoke-static { p0, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L5
    check-cast p1, Landroid/content/Context;
    const-string p0, "ru"
    const-string p2, "RU"
    invoke-static { p1, p0, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->changeLanguage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
  :L5
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 179
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/SettingActivity;
  .line 180
    sget v1, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/aigestudio/wheelpicker/WheelPicker;
    const/4 v2, 4
  .line 182
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    const-string/jumbo v4, "\u7b80\u4f53\u4e2d\u6587"
    aput-object v4, v2, v3
    const/4 v3, 1
    const-string v4, "English"
    aput-object v4, v2, v3
    const/4 v3, 2
    const-string v4, "Espa\u00f1ol"
    aput-object v4, v2, v3
    const/4 v3, 3
    const-string/jumbo v4, "\ud55c\uad6d\uc5b4"
    aput-object v4, v2, v3
    invoke-static { v2 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    invoke-virtual { v1, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 184
    sget v2, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
  .line 185
    new-instance v3, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1$$ExternalSyntheticLambda0;
    invoke-direct { v3, p1 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 188
    sget p1, Lcom/ltwoo/estep/R$id;->menu_title:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
  .line 189
    sget v2, Lcom/ltwoo/estep/R$string;->menu_language:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 190
    sget p1, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/ImageView;
  .line 191
    new-instance p2, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1$$ExternalSyntheticLambda1;
    invoke-direct { p2, v1, v0 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1$$ExternalSyntheticLambda1;-><init>(Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/setting/SettingActivity;)V
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 177
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
