.class Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "GPreviewActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/previewlibrary/GPreviewActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PhotoPagerAdapter"
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/GPreviewActivity;

.method constructor <init>(Lcom/previewlibrary/GPreviewActivity;Landroidx/fragment/app/FragmentManager;)V
  .registers 3
  .line 273
    iput-object p1, p0, Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;->this$0:Lcom/previewlibrary/GPreviewActivity;
  .line 274
    invoke-direct { p0, p2 }, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V
    return-void
.end method

.method public getCount()I
  .registers 2
  .line 284
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$300(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$300(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
  :L1
    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
  .registers 3
  .line 279
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$300(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/fragment/app/Fragment;
    return-object p1
.end method
