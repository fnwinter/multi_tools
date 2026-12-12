.class Lcom/flyco/tablayout/CommonTabLayout$IndicatorPoint;
.super Ljava/lang/Object;
.source "CommonTabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/flyco/tablayout/CommonTabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "IndicatorPoint"
.end annotation

.field public left:F

.field public right:F

.field final synthetic this$0:Lcom/flyco/tablayout/CommonTabLayout;

.method constructor <init>(Lcom/flyco/tablayout/CommonTabLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 927
    iput-object p1, p0, Lcom/flyco/tablayout/CommonTabLayout$IndicatorPoint;->this$0:Lcom/flyco/tablayout/CommonTabLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
