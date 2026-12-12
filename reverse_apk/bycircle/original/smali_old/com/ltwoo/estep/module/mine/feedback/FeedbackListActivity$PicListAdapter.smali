.class public final Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "FeedbackListActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "PicListAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Ljava/lang/String;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;",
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

.method public static synthetic $r8$lambda$yEc4UURo\u002dQ5qXMj9IDyL0ad6D5A(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/lang/String;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/lang/String;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 154
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
  .line 155
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/lang/String;Landroid/view/View;)V
  .registers 4
  .line 168
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object p2
    new-instance v0, Lcom/ltwoo/estep/utils/PreviewImageLoader;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/PreviewImageLoader;-><init>()V
    check-cast v0, Lcom/previewlibrary/loader/IZoomMediaLoader;
    invoke-virtual { p2, v0 }, Lcom/previewlibrary/ZoomMediaLoader;->init(Lcom/previewlibrary/loader/IZoomMediaLoader;)V
  .line 169
    check-cast p0, Landroid/app/Activity;
    invoke-static { p0 }, Lcom/previewlibrary/GPreviewBuilder;->from(Landroid/app/Activity;)Lcom/previewlibrary/GPreviewBuilder;
    move-result-object p0
  .line 170
    new-instance p2, Lcom/ltwoo/estep/module/mine/feedback/PicBean;
    invoke-static { p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/ltwoo/estep/module/mine/feedback/PicBean;-><init>(Ljava/lang/String;)V
    check-cast p2, Lcom/previewlibrary/enitity/IThumbViewInfo;
    invoke-virtual { p0, p2 }, Lcom/previewlibrary/GPreviewBuilder;->setSingleData(Lcom/previewlibrary/enitity/IThumbViewInfo;)Lcom/previewlibrary/GPreviewBuilder;
    move-result-object p0
    const/4 p1, 0
  .line 171
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/GPreviewBuilder;->setCurrentIndex(I)Lcom/previewlibrary/GPreviewBuilder;
    move-result-object p0
    const/4 p2, 1
  .line 172
    invoke-virtual { p0, p2 }, Lcom/previewlibrary/GPreviewBuilder;->setSingleFling(Z)Lcom/previewlibrary/GPreviewBuilder;
    move-result-object p0
  .line 173
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/GPreviewBuilder;->setDrag(Z)Lcom/previewlibrary/GPreviewBuilder;
    move-result-object p0
  .line 174
    sget-object p1, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->Dot:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/GPreviewBuilder;->setType(Lcom/previewlibrary/GPreviewBuilder$IndicatorType;)Lcom/previewlibrary/GPreviewBuilder;
    move-result-object p0
  .line 175
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewBuilder;->start()V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 154
    check-cast p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;
    check-cast p3, Ljava/lang/String;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;ILjava/lang/String;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;ILjava/lang/String;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 162
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemPicBinding;
    move-result-object p2
  .line 163
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 164
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { p3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 165
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemPicBinding;->ivImage:Lcom/ltwoo/estep/view/SquareImageView;
    check-cast p2, Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 166
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;->itemView:Landroid/view/View;
    iget-object p2, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;->this$0:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
    new-instance v0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p2, p3 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 154
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 181
    new-instance p1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p1
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemPicBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p1
.end method
