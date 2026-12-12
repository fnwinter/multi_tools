.class public final Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "MyInfoActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "ProfileAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/MenuBean;",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/MenuBean;",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/util/List;)V",
    "onBindViewHolder",
    "",
    "holder",
    "position",
    "",
    "item",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "VH",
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

.method public static synthetic $r8$lambda$qwvv5KkuDaBSjCdvYjHKx\u002dUm5Hs(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/MenuBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 115
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
  .line 116
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/View;)V
  .registers 6
  .line 129
    move-object p3, p0
    check-cast p3, Landroid/app/Activity;
    invoke-static { p3 }, Lcom/blankj/utilcode/util/KeyboardUtils;->hideSoftInput(Landroid/app/Activity;)V
  .line 130
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getType()I
    move-result p3
    const/4 v0, 1
    if-ne p3, v0, :L0
  .line 133
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p3
  .line 134
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p3, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p3
  .line 135
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;
    invoke-direct { v1, p0, p1, p2, v0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p3, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 155
    new-instance p2, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;)V
    check-cast p2, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { p1, p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 168
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 115
    check-cast p1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/MenuBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;ILcom/ltwoo/estep/module/mine/MenuBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;ILcom/ltwoo/estep/module/mine/MenuBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 124
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    move-result-object p2
  .line 125
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuIcon:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 126
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getTitle()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 127
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuValue:Landroid/widget/TextView;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getValue()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 128
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->this$0:Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
    new-instance v0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p2, p3, p0 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 115
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 175
    new-instance p1, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
