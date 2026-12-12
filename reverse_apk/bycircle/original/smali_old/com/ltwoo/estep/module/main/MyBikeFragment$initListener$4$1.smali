.class public final Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "MyBikeFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/main/MyBikeFragment;->initListener()V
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
    "com/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/main/MyBikeFragment;

.method public static synthetic $r8$lambda$exre4Cd6eQIbMVqd0fq5Wkb3XYM(Landroid/widget/EditText;Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;->onBind$lambda$2$lambda$1(Landroid/widget/EditText;Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$yqnMLjTFRSeRpYX6YZyZhPa5Z4w(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;->this$0:Lcom/ltwoo/estep/module/main/MyBikeFragment;
  .line 129
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 136
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Landroid/widget/EditText;Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 140
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p3
    const-string v0, ""
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p3
    if-eqz p3, :L0
  .line 141
    check-cast p1, Landroidx/fragment/app/Fragment;
    const-string/jumbo p0, "\u8bf7\u8f93\u5165\u5355\u8f66\u540d\u79f0"
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
  :L0
  .line 144
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getCurrentBike()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    move-result-object p3
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    iput-object p0, p3, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
  .line 145
    invoke-static { p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->access$updateBike(Lcom/ltwoo/estep/module/main/MyBikeFragment;)V
  .line 146
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 131
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;->this$0:Lcom/ltwoo/estep/module/main/MyBikeFragment;
  .line 132
    sget v1, Lcom/ltwoo/estep/R$id;->et_content:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/EditText;
  .line 133
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getCurrentBike()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    move-result-object v2
    if-eqz v2, :L0
    iget-object v2, v2, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 134
    sget v2, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 135
    new-instance v3, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1$$ExternalSyntheticLambda0;
    invoke-direct { v3, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 138
    sget v2, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 139
    new-instance v2, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1$$ExternalSyntheticLambda1;
    invoke-direct { v2, v1, v0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1$$ExternalSyntheticLambda1;-><init>(Landroid/widget/EditText;Lcom/ltwoo/estep/module/main/MyBikeFragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 129
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
