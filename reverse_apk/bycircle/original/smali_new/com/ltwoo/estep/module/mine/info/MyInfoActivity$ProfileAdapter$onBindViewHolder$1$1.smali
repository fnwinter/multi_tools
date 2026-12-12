.class public final Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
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
    "com/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1",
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

.field final synthetic $item:Lcom/ltwoo/estep/module/mine/MenuBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;

.field final synthetic this$1:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;

.method public static synthetic $r8$lambda$faKcwjCFoWBD6is9DYRVSvMXxvg(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$vPz0HaHXw0h1_h\u002dXXLWiHTY87Hg(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->onBind$lambda$0$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;I)V
  .registers 5
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->$item:Lcom/ltwoo/estep/module/mine/MenuBean;
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->this$1:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
  .line 135
    invoke-direct { p0, p4 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 144
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/View;)V
  .registers 5
  .line 148
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 149
    invoke-virtual { p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p2
    invoke-interface { p0, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
    const/4 p0, 0
  .line 150
    invoke-virtual { p3, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->notifyItemChanged(I)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 10
  .line 137
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->$item:Lcom/ltwoo/estep/module/mine/MenuBean;
    iget-object v2, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->this$1:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
  .line 138
    sget v3, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Lcom/aigestudio/wheelpicker/WheelPicker;
    const/4 v4, 3
  .line 139
    new-array v4, v4, [Ljava/lang/String;
    sget v5, Lcom/ltwoo/estep/R$string;->man:I
    invoke-virtual { v0, v5 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 0
    aput-object v5, v4, v6
    sget v5, Lcom/ltwoo/estep/R$string;->woman:I
    invoke-virtual { v0, v5 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 1
    aput-object v5, v4, v6
    sget v5, Lcom/ltwoo/estep/R$string;->secrecy:I
    invoke-virtual { v0, v5 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v5
    const/4 v6, 2
    aput-object v5, v4, v6
    invoke-static { v4 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v4
    check-cast v4, Ljava/util/List;
    invoke-virtual { v3, v4 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 140
    sget v4, Lcom/ltwoo/estep/R$id;->menu_title:I
    invoke-virtual { p2, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
  .line 141
    sget v5, Lcom/ltwoo/estep/R$string;->choice_sex:I
    invoke-virtual { v0, v5 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 143
    new-instance v4, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 146
    sget v0, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 147
    new-instance v0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1, v1, v3, v2 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;)V
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 135
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
