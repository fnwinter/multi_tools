.class public final Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "MineActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/MineActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "ProfileAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;,
    Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/MenuBean;",
    "Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/MenuBean;",
    "Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;",
    "Lcom/ltwoo/estep/module/mine/MineActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/mine/MineActivity;Ljava/util/List;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/MineActivity;

.method public static synthetic $r8$lambda$q0oO40cwlDTJlGh4ijMPi6e3L6E(Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/MineActivity;Ljava/util/List;)V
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
  .line 54
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->this$0:Lcom/ltwoo/estep/module/mine/MineActivity;
  .line 55
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/MineActivity;Landroid/view/View;)V
  .registers 5
  .line 79
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p2
    sget-object v0, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p2 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result p2
    aget p2, v0, p2
    const/4 v0, 1
    if-eq p2, v0, :L2
    const/4 v1, 2
    if-eq p2, v1, :L2
    const/4 p0, 3
    if-eq p2, p0, :L1
    const/4 p0, 4
    if-ne p2, p0, :L0
    goto :L1
  :L0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p0 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p0
  :L1
  .line 98
    check-cast p1, Landroid/content/Context;
    const/4 p0, 0
    invoke-static { p1, p0, v0, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog$default(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;ILjava/lang/Object;)V
    goto :L9
  :L2
  .line 82
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getType()I
    move-result p0
    packed-switch p0, :L10
    goto :L9
  :L3
  .line 93
    const-class p0, Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->isLoginAndStartActivity(Ljava/lang/Class;)V
    goto :L9
  :L4
  .line 92
    const-class p0, Lcom/ltwoo/estep/module/about/AboutActivity;
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->isLoginAndStartActivity(Ljava/lang/Class;)V
    goto :L9
  :L5
  .line 90
    new-instance p0, Landroid/content/Intent;
    move-object p2, p1
    check-cast p2, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/mine/help/HelpActivity;
    invoke-direct { p0, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 86
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->startActivity(Landroid/content/Intent;)V
    goto :L9
  :L6
  .line 85
    const-class p0, Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->isLoginAndStartActivity(Ljava/lang/Class;)V
    goto :L9
  :L7
  .line 84
    const-class p0, Lcom/ltwoo/estep/module/mine/setting/SettingActivity;
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->isLoginAndStartActivity(Ljava/lang/Class;)V
    goto :L9
  :L8
  .line 83
    const-class p0, Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/mine/MineActivity;->isLoginAndStartActivity(Ljava/lang/Class;)V
  :L9
    return-void
  :L10
  .packed-switch 1
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
  .end packed-switch
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 54
    check-cast p1, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/MenuBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;ILcom/ltwoo/estep/module/mine/MenuBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;ILcom/ltwoo/estep/module/mine/MenuBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 62
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    move-result-object p2
  .line 63
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getTitle()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 64
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 65
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getTitleIcon()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 66
    iget-object v1, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 68
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getRightIcon()I
    move-result v0
    if-eqz v0, :L0
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 70
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->getRightIcon()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 71
    iget-object v1, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->ivRightIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L0
  .line 73
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/mine/MenuBean;->isShowLine()Z
    move-result v0
    if-eqz v0, :L1
  .line 74
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->vMenuLine:Landroid/view/View;
    const/4 v0, 0
    invoke-virtual { p2, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L2
  :L1
  .line 76
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->vMenuLine:Landroid/view/View;
    const/16 v0, 8
    invoke-virtual { p2, v0 }, Landroid/view/View;->setVisibility(I)V
  :L2
  .line 78
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->this$0:Lcom/ltwoo/estep/module/mine/MineActivity;
    new-instance v0, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p3, p2 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/MenuBean;Lcom/ltwoo/estep/module/mine/MineActivity;)V
    const-wide/16 p2, 500
    invoke-static { p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 54
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 105
    new-instance p1, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
