.class public final Lcom/ltwoo/estep/view/ImageThumbView;
.super Landroid/widget/LinearLayout;
.source "ImageThumbView.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\u0011\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005B\u001b\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0008J\u0014\u0010\t\u001a\u00020\n2\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/view/ImageThumbView;",
    "Landroid/widget/LinearLayout;",
    "context",
    "Landroid/content/Context;",
    "<init>",
    "(Landroid/content/Context;)V",
    "attrs",
    "Landroid/util/AttributeSet;",
    "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
    "setList",
    "",
    "list",
    "",
    "",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 13
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 15
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public final setList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 12
    const-string v0, "list"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->removeAllViews()V
  .line 20
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, -1
    const/4 v2, 1
    const/4 v3, 0
    if-eq v0, v2, :L9
    const/4 v4, 2
    const/high16 v5, 16256
    if-eq v0, v4, :L4
    const/4 v6, 3
    if-eq v0, v6, :L0
    goto/16 :L8
  :L0
  .line 51
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/view/ImageThumbView;->setOrientation(I)V
  .line 52
    new-instance v0, Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-direct { v0, v7 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 53
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v7, v3, v1, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    check-cast v7, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, v7 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 54
    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v7 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 55
    invoke-virtual { v0, v3, v3, v3, v3 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-static { v7 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v7
  .line 57
    invoke-interface { p1, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-virtual { v7, v8 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v7
  .line 58
    sget v8, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v7, v8 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v7
    check-cast v7, Lcom/bumptech/glide/RequestBuilder;
  .line 59
    invoke-virtual { v7, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 60
    check-cast v0, Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/ImageThumbView;->addView(Landroid/view/View;)V
  .line 61
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-direct { v0, v7 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 62
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v7, v3, v1, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 63
    invoke-static { v5 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->pt2Px(F)I
    move-result v8
    invoke-virtual { v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V
  .line 64
    check-cast v7, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 65
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 66
    move-object v7, v0
    check-cast v7, Landroid/view/View;
    invoke-virtual { p0, v7 }, Lcom/ltwoo/estep/view/ImageThumbView;->addView(Landroid/view/View;)V
  :L1
    if-ge v2, v6, :L8
  .line 68
    new-instance v7, Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v8
    invoke-direct { v7, v8 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 69
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v8, v1, v3, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    check-cast v8, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v7, v8 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 70
    sget-object v8, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v7, v8 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    if-ne v2, v4, :L2
  .line 71
    invoke-static { v5 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->pt2Px(F)I
    move-result v8
    goto :L3
  :L2
    move v8, v3
  :L3
    invoke-virtual { v7, v3, v8, v3, v3 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 72
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v8
    invoke-static { v8 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v8
  .line 73
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/lang/String;
    invoke-virtual { v8, v9 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v8
  .line 74
    sget v9, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v8, v9 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v8
    check-cast v8, Lcom/bumptech/glide/RequestBuilder;
  .line 75
    invoke-virtual { v8, v7 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 76
    check-cast v7, Landroid/view/View;
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 35
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/view/ImageThumbView;->setOrientation(I)V
    move v0, v3
  :L5
    if-ge v0, v4, :L8
  .line 37
    new-instance v6, Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-direct { v6, v7 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 38
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v7, v3, v1, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    if-ne v0, v2, :L6
  .line 39
    invoke-static { v5 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->pt2Px(F)I
    move-result v8
    goto :L7
  :L6
    move v8, v3
  :L7
    invoke-virtual { v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V
  .line 40
    check-cast v7, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v6, v7 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 41
    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v6, v7 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-static { v7 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v7
  .line 43
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-virtual { v7, v8 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v7
  .line 44
    sget v8, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v7, v8 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v7
    check-cast v7, Lcom/bumptech/glide/RequestBuilder;
  .line 45
    invoke-virtual { v7, v6 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 46
    check-cast v6, Landroid/view/View;
    invoke-virtual { p0, v6 }, Lcom/ltwoo/estep/view/ImageThumbView;->addView(Landroid/view/View;)V
    add-int/lit8 v0, v0, 1
    goto :L5
  :L8
    return-void
  :L9
  .line 23
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/view/ImageThumbView;->setOrientation(I)V
  .line 24
    new-instance v0, Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v0, v2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 25
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 26
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 27
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/ImageThumbView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 28
    invoke-interface { p1, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    invoke-virtual { v1, p1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 29
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
  .line 30
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 31
    check-cast v0, Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/ImageThumbView;->addView(Landroid/view/View;)V
    return-void
.end method
