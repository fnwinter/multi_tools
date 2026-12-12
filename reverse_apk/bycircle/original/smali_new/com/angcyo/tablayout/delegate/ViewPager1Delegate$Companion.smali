.class public final Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
.super Ljava/lang/Object;
.source "ViewPager1Delegate.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J)\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000b\u00a8\u0006\u000c"
  }
  d2 = {
    "Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;",
    "",
    "()V",
    "install",
    "Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;",
    "viewPager",
    "Landroidx/viewpager/widget/ViewPager;",
    "dslTabLayout",
    "Lcom/angcyo/tablayout/DslTabLayout;",
    "forceSmoothScroll",
    "",
    "(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;",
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

.method private constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;-><init>()V
    return-void
.end method

.method public static synthetic install$default(Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
  .registers 6
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L0
    const/4 p3, 0
  :L0
  .line 25
    invoke-virtual { p0, p1, p2, p3 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;->install(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
    move-result-object p0
    return-object p0
.end method

.method public final install(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
  .registers 5
    const-string/jumbo v0, "viewPager"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 30
    new-instance v0, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
    invoke-direct { v0, p1, p2, p3 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;-><init>(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)V
    return-object v0
.end method
