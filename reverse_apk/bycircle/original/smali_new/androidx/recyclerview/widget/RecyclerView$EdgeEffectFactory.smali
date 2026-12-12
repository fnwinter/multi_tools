.class public Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
.super Ljava/lang/Object;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "EdgeEffectFactory"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory$EdgeDirection;
  }
.end annotation

.field public final static DIRECTION_BOTTOM:I = 3

.field public final static DIRECTION_LEFT:I = 0

.field public final static DIRECTION_RIGHT:I = 2

.field public final static DIRECTION_TOP:I = 1

.method public constructor <init>()V
  .registers 1
  .line 6084
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;
  .registers 3
  .line 6117
    new-instance p2, Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p2, p1 }, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V
    return-object p2
.end method
