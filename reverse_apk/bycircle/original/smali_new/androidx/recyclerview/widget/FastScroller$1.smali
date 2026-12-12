.class Landroidx/recyclerview/widget/FastScroller$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "FastScroller.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/FastScroller;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/recyclerview/widget/FastScroller;

.method constructor <init>(Landroidx/recyclerview/widget/FastScroller;)V
  .registers 2
  .line 123
    iput-object p1, p0, Landroidx/recyclerview/widget/FastScroller$1;->this$0:Landroidx/recyclerview/widget/FastScroller;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 126
    iget-object v0, p0, Landroidx/recyclerview/widget/FastScroller$1;->this$0:Landroidx/recyclerview/widget/FastScroller;
    const/16 v1, 500
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/FastScroller;->hide(I)V
    return-void
.end method
