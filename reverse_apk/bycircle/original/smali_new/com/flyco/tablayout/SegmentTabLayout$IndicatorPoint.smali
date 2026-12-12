.class Lcom/flyco/tablayout/SegmentTabLayout$IndicatorPoint;
.super Ljava/lang/Object;
.source "SegmentTabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/flyco/tablayout/SegmentTabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "IndicatorPoint"
.end annotation

.field public left:F

.field public right:F

.field final synthetic this$0:Lcom/flyco/tablayout/SegmentTabLayout;

.method constructor <init>(Lcom/flyco/tablayout/SegmentTabLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 725
    iput-object p1, p0, Lcom/flyco/tablayout/SegmentTabLayout$IndicatorPoint;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
