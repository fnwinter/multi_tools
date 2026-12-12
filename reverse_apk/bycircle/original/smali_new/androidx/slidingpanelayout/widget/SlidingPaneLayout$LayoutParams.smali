.class public Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation

.field private final static ATTRS:[I

.field dimPaint:Landroid/graphics/Paint;

.field dimWhenOffset:Z

.field slideable:Z

.field public weight:F

.method static constructor <clinit>()V
  .registers 1
    const v0, 16843137
  .line 1639
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->ATTRS:[I
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, -1
  .line 1663
    invoke-direct { p0, v0, v0 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
    const/4 v0, 0
  .line 1647
    iput v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    return-void
.end method

.method public constructor <init>(II)V
  .registers 3
  .line 1667
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
    const/4 p1, 0
  .line 1647
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .line 1684
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 1647
    iput v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
  .line 1686
    sget-object v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->ATTRS:[I
    invoke-virtual { p1, p2, v1 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const/4 p2, 0
  .line 1687
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
    iput p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
  .line 1688
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 2
  .line 1671
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 p1, 0
  .line 1647
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .registers 2
  .line 1675
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    const/4 p1, 0
  .line 1647
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    return-void
.end method

.method public constructor <init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;)V
  .registers 3
  .line 1679
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    const/4 v0, 0
  .line 1647
    iput v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
  .line 1680
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    return-void
.end method
