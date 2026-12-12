.class public Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
.super Ljava/lang/Object;
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
.implements Lcom/angcyo/tablayout/ViewPagerDelegate;
.source "ViewPager1Delegate.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\t\u0008\u0016\u0018\u0000 !2\u00020\u00012\u00020\u0002:\u0001!B#\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\tJ\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0010\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0012H\u0016J \u0010\u0016\u001a\u00020\u00142\u0006\u0010\u0017\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0012H\u0016J\u0010\u0010\u001b\u001a\u00020\u00142\u0006\u0010\u0017\u001a\u00020\u0012H\u0016J(\u0010\u001c\u001a\u00020\u00142\u0006\u0010\u001d\u001a\u00020\u00122\u0006\u0010\u001e\u001a\u00020\u00122\u0006\u0010\u001f\u001a\u00020\u00082\u0006\u0010 \u001a\u00020\u0008H\u0016R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\""
  }
  d2 = {
    "Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;",
    "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;",
    "Lcom/angcyo/tablayout/ViewPagerDelegate;",
    "viewPager",
    "Landroidx/viewpager/widget/ViewPager;",
    "dslTabLayout",
    "Lcom/angcyo/tablayout/DslTabLayout;",
    "forceSmoothScroll",
    "",
    "(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)V",
    "getDslTabLayout",
    "()Lcom/angcyo/tablayout/DslTabLayout;",
    "getForceSmoothScroll",
    "()Ljava/lang/Boolean;",
    "Ljava/lang/Boolean;",
    "getViewPager",
    "()Landroidx/viewpager/widget/ViewPager;",
    "onGetCurrentItem",
    "",
    "onPageScrollStateChanged",
    "",
    "state",
    "onPageScrolled",
    "position",
    "positionOffset",
    "",
    "positionOffsetPixels",
    "onPageSelected",
    "onSetCurrentItem",
    "fromIndex",
    "toIndex",
    "reselect",
    "fromUser",
    "Companion",
    "ViewPager1Delegate_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;

.field private final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field private final forceSmoothScroll:Ljava/lang/Boolean;

.field private final viewPager:Landroidx/viewpager/widget/ViewPager;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->Companion:Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    return-void
.end method

.method public constructor <init>(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)V
  .registers 5
    const-string/jumbo v0, "viewPager"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 15
    iput-object p1, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->viewPager:Landroidx/viewpager/widget/ViewPager;
  .line 16
    iput-object p2, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 17
    iput-object p3, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->forceSmoothScroll:Ljava/lang/Boolean;
  .line 35
    move-object p3, p0
    check-cast p3, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-virtual { p1, p3 }, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    if-eqz p2, :L0
  .line 36
    move-object p1, p0
    check-cast p1, Lcom/angcyo/tablayout/ViewPagerDelegate;
    invoke-virtual { p2, p1 }, Lcom/angcyo/tablayout/DslTabLayout;->setupViewPager(Lcom/angcyo/tablayout/ViewPagerDelegate;)V
  :L0
    return-void
.end method

.method public synthetic constructor <init>(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L0
    const/4 p3, 0
  :L0
  .line 14
    invoke-direct { p0, p1, p2, p3 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;-><init>(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)V
    return-void
.end method

.method public final getDslTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
  .registers 2
  .line 16
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    return-object v0
.end method

.method public final getForceSmoothScroll()Ljava/lang/Boolean;
  .registers 2
  .line 17
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->forceSmoothScroll:Ljava/lang/Boolean;
    return-object v0
.end method

.method public final getViewPager()Landroidx/viewpager/widget/ViewPager;
  .registers 2
  .line 15
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->viewPager:Landroidx/viewpager/widget/ViewPager;
    return-object v0
.end method

.method public onGetCurrentItem()I
  .registers 2
  .line 40
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->viewPager:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { v0 }, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result v0
    return v0
.end method

.method public onPageScrollStateChanged(I)V
  .registers 3
  .line 56
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/angcyo/tablayout/DslTabLayout;->onPageScrollStateChanged(I)V
  :L0
    return-void
.end method

.method public onPageScrolled(IFI)V
  .registers 5
  .line 60
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v0, :L0
    invoke-virtual { v0, p1, p2, p3 }, Lcom/angcyo/tablayout/DslTabLayout;->onPageScrolled(IFI)V
  :L0
    return-void
.end method

.method public onPageSelected(I)V
  .registers 3
  .line 64
    iget-object v0, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/angcyo/tablayout/DslTabLayout;->onPageSelected(I)V
  :L0
    return-void
.end method

.method public onSetCurrentItem(IIZZ)V
  .registers 5
    if-eqz p4, :L3
  .line 50
    iget-object p3, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->forceSmoothScroll:Ljava/lang/Boolean;
    if-eqz p3, :L0
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    goto :L2
  :L0
    sub-int p1, p2, p1
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    const/4 p3, 1
    if-gt p1, p3, :L1
    move p1, p3
    goto :L2
  :L1
    const/4 p1, 0
  :L2
  .line 51
    iget-object p3, p0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->viewPager:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p3, p2, p1 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V
  :L3
    return-void
.end method
