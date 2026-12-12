.class public final Lcom/ltwoo/estep/view/DeviceBottomBarPopup;
.super Lcom/lxj/xpopup/core/BottomPopupView;
.source "DeviceBottomBarPopup.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0001!B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0008\u0010\u0019\u001a\u00020\u001aH\u0014J\u0008\u0010\u001b\u001a\u00020\u001cH\u0014J\u000e\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u001e\u001a\u00020\u001aJ\u0008\u0010\u001f\u001a\u00020\u001aH\u0014J\u0008\u0010 \u001a\u00020\u001aH\u0014R\u001a\u0010\u0008\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0010\"\u0004\u0008\u0015\u0010\u0012R\u001c\u0010\u0016\u001a\u0004\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0010\"\u0004\u0008\u0018\u0010\u0012\u00a8\u0006\""
  }
  d2 = {
    "Lcom/ltwoo/estep/view/DeviceBottomBarPopup;",
    "Lcom/lxj/xpopup/core/BottomPopupView;",
    "context",
    "Landroid/content/Context;",
    "listener",
    "Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;",
    "<init>",
    "(Landroid/content/Context;Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;)V",
    "onDeleteListener",
    "getOnDeleteListener",
    "()Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;",
    "setOnDeleteListener",
    "(Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;)V",
    "llDel",
    "Landroid/widget/LinearLayout;",
    "getLlDel",
    "()Landroid/widget/LinearLayout;",
    "setLlDel",
    "(Landroid/widget/LinearLayout;)V",
    "llReName",
    "getLlReName",
    "setLlReName",
    "llMove",
    "getLlMove",
    "setLlMove",
    "getImplLayoutId",
    "",
    "onCreate",
    "",
    "setSelectedNum",
    "num",
    "getPopupWidth",
    "getPopupHeight",
    "OnDeleteListener",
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

.field private llDel:Landroid/widget/LinearLayout;

.field private llMove:Landroid/widget/LinearLayout;

.field private llReName:Landroid/widget/LinearLayout;

.field private onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;

.method public static synthetic $r8$lambda$\u002df2QgnTLjFrRQwefbvxqLZkw0kQ(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onCreate$lambda$2(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$A\u002dvlT31YhNUuBnBbTtjCSW5ywc4(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onCreate$lambda$1(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$XGchF\u002dRs2Eva7QCeugPOBg_FFGs(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onCreate$lambda$0(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "listener"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 17
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/BottomPopupView;-><init>(Landroid/content/Context;)V
  .line 19
    iput-object p2, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
    return-void
.end method

.method private final static onCreate$lambda$0(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
  .registers 2
  .line 36
    iget-object p0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
    invoke-interface { p0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;->onDelete()V
    return-void
.end method

.method private final static onCreate$lambda$1(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
  .registers 2
  .line 39
    iget-object p0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
    invoke-interface { p0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;->onReName()V
    return-void
.end method

.method private final static onCreate$lambda$2(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;Landroid/view/View;)V
  .registers 2
  .line 42
    iget-object p0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
    invoke-interface { p0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;->onMove()V
    return-void
.end method

.method protected getImplLayoutId()I
  .registers 2
  .line 26
    sget v0, Lcom/ltwoo/estep/R$layout;->device_bar_2:I
    return v0
.end method

.method public final getLlDel()Landroid/widget/LinearLayout;
  .registers 2
  .line 21
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llDel:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method public final getLlMove()Landroid/widget/LinearLayout;
  .registers 2
  .line 23
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llMove:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method public final getLlReName()Landroid/widget/LinearLayout;
  .registers 2
  .line 22
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llReName:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method public final getOnDeleteListener()Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
  .registers 2
  .line 19
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
    return-object v0
.end method

.method protected getPopupHeight()I
  .registers 2
    const/high16 v0, 17096
  .line 65
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ConvertUtils;->dp2px(F)I
    move-result v0
    return v0
.end method

.method protected getPopupWidth()I
  .registers 2
  .line 61
    invoke-static { }, Lcom/blankj/utilcode/util/ScreenUtils;->getScreenWidth()I
    move-result v0
    return v0
.end method

.method protected onCreate()V
  .registers 3
  .line 30
    invoke-super { p0 }, Lcom/lxj/xpopup/core/BottomPopupView;->onCreate()V
  .line 31
    sget v0, Lcom/ltwoo/estep/R$id;->ll_del:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llDel:Landroid/widget/LinearLayout;
  .line 32
    sget v0, Lcom/ltwoo/estep/R$id;->ll_reName:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llReName:Landroid/widget/LinearLayout;
  .line 33
    sget v0, Lcom/ltwoo/estep/R$id;->ll_move:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llMove:Landroid/widget/LinearLayout;
  .line 35
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llDel:Landroid/widget/LinearLayout;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v1, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 38
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llReName:Landroid/widget/LinearLayout;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v1, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 41
    iget-object v0, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llMove:Landroid/widget/LinearLayout;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v1, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/view/DeviceBottomBarPopup;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public final setLlDel(Landroid/widget/LinearLayout;)V
  .registers 2
  .line 21
    iput-object p1, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llDel:Landroid/widget/LinearLayout;
    return-void
.end method

.method public final setLlMove(Landroid/widget/LinearLayout;)V
  .registers 2
  .line 23
    iput-object p1, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llMove:Landroid/widget/LinearLayout;
    return-void
.end method

.method public final setLlReName(Landroid/widget/LinearLayout;)V
  .registers 2
  .line 22
    iput-object p1, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llReName:Landroid/widget/LinearLayout;
    return-void
.end method

.method public final setOnDeleteListener(Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    iput-object p1, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->onDeleteListener:Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;
    return-void
.end method

.method public final setSelectedNum(I)V
  .registers 3
    const/4 v0, 1
    if-gt p1, v0, :L0
  .line 48
    iget-object p1, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llReName:Landroid/widget/LinearLayout;
    if-eqz p1, :L1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
  :L0
  .line 50
    iget-object p1, p0, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->llReName:Landroid/widget/LinearLayout;
    if-eqz p1, :L1
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  :L1
    return-void
.end method
