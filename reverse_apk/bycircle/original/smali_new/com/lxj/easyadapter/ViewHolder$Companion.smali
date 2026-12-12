.class public final Lcom/lxj/easyadapter/ViewHolder$Companion;
.super Ljava/lang/Object;
.source "ViewHolder.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/easyadapter/ViewHolder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u000c\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/lxj/easyadapter/ViewHolder$Companion;",
    "",
    "()V",
    "createViewHolder",
    "Lcom/lxj/easyadapter/ViewHolder;",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "layoutId",
    "",
    "itemView",
    "Landroid/view/View;",
    "easy-adapter_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 45
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/lxj/easyadapter/ViewHolder$Companion;-><init>()V
    return-void
.end method

.method public final createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/lxj/easyadapter/ViewHolder;
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "parent"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 52
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, p3, p2, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
  .line 54
    new-instance p2, Lcom/lxj/easyadapter/ViewHolder;
    const-string p3, "itemView"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p2, p1 }, Lcom/lxj/easyadapter/ViewHolder;-><init>(Landroid/view/View;)V
    return-object p2
.end method

.method public final createViewHolder(Landroid/view/View;)Lcom/lxj/easyadapter/ViewHolder;
  .registers 3
    const-string v0, "itemView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 47
    new-instance v0, Lcom/lxj/easyadapter/ViewHolder;
    invoke-direct { v0, p1 }, Lcom/lxj/easyadapter/ViewHolder;-><init>(Landroid/view/View;)V
    return-object v0
.end method
