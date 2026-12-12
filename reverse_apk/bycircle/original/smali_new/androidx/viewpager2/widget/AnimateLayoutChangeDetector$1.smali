.class Landroidx/viewpager2/widget/AnimateLayoutChangeDetector$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "AnimateLayoutChangeDetector.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->arePagesLaidOutContiguously()Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "[I>;"
  }
.end annotation

.field final synthetic this$0:Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;

.method constructor <init>(Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;)V
  .registers 2
  .line 94
    iput-object p1, p0, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector$1;->this$0:Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 94
    check-cast p1, [I
    check-cast p2, [I
    invoke-virtual { p0, p1, p2 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector$1;->compare([I[I)I
    move-result p1
    return p1
.end method

.method public compare([I[I)I
  .registers 4
    const/4 v0, 0
  .line 97
    aget p1, p1, v0
    aget p2, p2, v0
    sub-int/2addr p1, p2
    return p1
.end method
