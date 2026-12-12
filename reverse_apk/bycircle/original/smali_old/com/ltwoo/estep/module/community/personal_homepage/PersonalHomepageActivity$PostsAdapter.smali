.class public final Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "PersonalHomepageActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "PostsAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Ljava/lang/String;",
    "Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0001\u0014B\u0015\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J \u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0014J\"\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u000e2\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0002H\u0014\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "",
    "Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;",
    "data",
    "",
    "<init>",
    "(Ljava/util/List;)V",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "",
    "onBindViewHolder",
    "",
    "helper",
    "position",
    "item",
    "VH",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 31
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 31
    check-cast p1, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;
    check-cast p3, Ljava/lang/String;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;ILjava/lang/String;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;ILjava/lang/String;)V
  .registers 10
    const-string p2, "helper"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 43
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
    move-result-object p2
  .line 44
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;->getBindingAdapterPosition()I
    move-result p1
    const-string v0, "1"
    const/4 v1, 0
    const/4 v2, 1
    if-eqz p1, :L2
    const-string v3, "2"
    const/4 v4, 2
    if-eq p1, v2, :L1
    if-eq p1, v4, :L0
    goto :L3
  :L0
  .line 47
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostImage:Lcom/ltwoo/estep/view/ImageThumbView;
    const/4 v5, 3
    new-array v5, v5, [Ljava/lang/String;
    aput-object v0, v5, v1
    aput-object v3, v5, v2
    const-string v0, "3"
    aput-object v0, v5, v4
    invoke-static { v5 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/view/ImageThumbView;->setList(Ljava/util/List;)V
    goto :L3
  :L1
  .line 46
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostImage:Lcom/ltwoo/estep/view/ImageThumbView;
    new-array v4, v4, [Ljava/lang/String;
    aput-object v0, v4, v1
    aput-object v3, v4, v2
    invoke-static { v4 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/view/ImageThumbView;->setList(Ljava/util/List;)V
    goto :L3
  :L2
  .line 45
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostImage:Lcom/ltwoo/estep/view/ImageThumbView;
    new-array v2, v2, [Ljava/lang/String;
    aput-object v0, v2, v1
    invoke-static { v2 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/view/ImageThumbView;->setList(Ljava/util/List;)V
  :L3
  .line 49
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostContent:Landroid/widget/TextView;
    check-cast p3, Ljava/lang/CharSequence;
    invoke-virtual { p1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 50
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostTime:Landroid/widget/TextView;
    invoke-virtual { p1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 51
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostLocation:Landroid/widget/TextView;
    invoke-virtual { p1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 52
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostStatus:Landroid/widget/TextView;
    invoke-virtual { p1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 53
    iget-object p1, p2, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostType:Landroid/widget/TextView;
    invoke-virtual { p1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 31
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;
  .registers 5
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    new-instance p1, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;
    const/4 p3, 0
    const/4 v0, 2
    invoke-direct { p1, p2, p3, v0, p3 }, Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;-><init>(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
