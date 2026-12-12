.class public interface abstract Lcom/angcyo/tablayout/ViewPagerDelegate;
.super Ljava/lang/Object;
.source "ViewPagerDelegate.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008f\u0018\u0000 \u000b2\u00020\u0001:\u0001\u000bJ\u0008\u0010\u0002\u001a\u00020\u0003H&J(\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH&\u00a8\u0006\u000c"
  }
  d2 = {
    "Lcom/angcyo/tablayout/ViewPagerDelegate;",
    "",
    "onGetCurrentItem",
    "",
    "onSetCurrentItem",
    "",
    "fromIndex",
    "toIndex",
    "reselect",
    "",
    "fromUser",
    "Companion",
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

.field public final static Companion:Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;

.field public final static SCROLL_STATE_DRAGGING:I = 1

.field public final static SCROLL_STATE_IDLE:I = 0

.field public final static SCROLL_STATE_SETTLING:I = 2

.method static constructor <clinit>()V
  .registers 1
    sget-object v0, Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;->$$INSTANCE:Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;
    sput-object v0, Lcom/angcyo/tablayout/ViewPagerDelegate;->Companion:Lcom/angcyo/tablayout/ViewPagerDelegate$Companion;
    return-void
.end method

.method public abstract onGetCurrentItem()I
.end method

.method public abstract onSetCurrentItem(IIZZ)V
.end method
