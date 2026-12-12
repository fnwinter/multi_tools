.class public final Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;
.super Ljava/lang/Object;
.source "ViewPagerDelegate.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/angcyo/tablayout/ViewPagerDelegate;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0007"
  }
  d2 = {
    "Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;",
    "",
    "()V",
    "SCROLL_STATE_DRAGGING",
    "",
    "SCROLL_STATE_IDLE",
    "SCROLL_STATE_SETTLING",
    "TabLayout_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final static synthetic $$INSTANCE:Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;

.field public final static SCROLL_STATE_DRAGGING:I = 1

.field public final static SCROLL_STATE_IDLE:I = 0

.field public final static SCROLL_STATE_SETTLING:I = 2

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;-><init>()V
    sput-object v0, Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;->$$INSTANCE:Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
