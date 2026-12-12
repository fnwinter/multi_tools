.class public final Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "FeedbackListActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "FeedbackListAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V",
    "onBindViewHolder",
    "",
    "holder",
    "position",
    "",
    "item",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 112
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
  .line 113
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 112
    check-cast p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;ILcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;ILcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 11
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 121
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
    move-result-object p1
  .line 122
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvTime1:Landroid/widget/TextView;
  .line 123
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v0, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->createTime:I
    int-to-long v0, v0
    const/16 v2, 1000
    int-to-long v2, v2
    mul-long/2addr v0, v2
    const-string/jumbo v4, "yyyy/MM/dd HH:mm"
    invoke-static { v0, v1, v4 }, Lcom/blankj/utilcode/util/TimeUtils;->millis2String(JLjava/lang/String;)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
  .line 122
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 124
    iget p2, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->feedbackTime:I
    const/4 v0, 0
    if-eqz p2, :L0
  .line 125
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvTime2:Landroid/widget/TextView;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 126
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvTime2:Landroid/widget/TextView;
    iget v1, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->feedbackTime:I
    int-to-long v5, v1
    mul-long/2addr v5, v2
    invoke-static { v5, v6, v4 }, Lcom/blankj/utilcode/util/TimeUtils;->millis2String(JLjava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L1
  :L0
  .line 128
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvTime2:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 131
    iget-object p2, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->content:Ljava/lang/String;
    invoke-static { p2 }, Lcom/blankj/utilcode/util/EncodeUtils;->base64Decode(Ljava/lang/String;)[B
    move-result-object p2
    invoke-static { p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->byteToString([B)Ljava/lang/String;
    move-result-object p2
  :L2
    goto :L4
  :L3
  .line 133
    iget-object p2, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->content:Ljava/lang/String;
  :L4
  .line 135
    iget-object v1, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvContent:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "\uff1a"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { v1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 136
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->replyContent:Landroid/widget/TextView;
    iget-object v1, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->feedbackContent:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 138
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
    check-cast v1, Landroid/content/Context;
    invoke-direct { p2, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
  .line 139
    invoke-virtual { p2, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V
  .line 140
    iget-object v0, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 141
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
    check-cast p2, Ljava/util/List;
  .line 142
    iget-object v0, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->img:Ljava/lang/String;
    if-eqz v0, :L5
    iget-object v0, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->img:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
  .line 143
    iget-object p2, p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;->img:Ljava/lang/String;
    const-string p3, "img"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->stringToList(Ljava/lang/String;)Ljava/util/List;
    move-result-object p2
    const-string p3, "null cannot be cast to non-null type kotlin.collections.MutableList<kotlin.String>"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2 }, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p2
  :L5
  .line 145
    new-instance p3, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
    invoke-direct { p3, v0, p2 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V
  .line 146
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
    check-cast p3, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, p3 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 112
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 150
    new-instance p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
