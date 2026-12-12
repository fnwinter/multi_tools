.class Lcom/previewlibrary/GPreviewActivity$1;
.super Ljava/lang/Object;
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
.source "GPreviewActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/GPreviewActivity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/GPreviewActivity;

.method constructor <init>(Lcom/previewlibrary/GPreviewActivity;)V
  .registers 2
  .line 156
    iput-object p1, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPageScrollStateChanged(I)V
  .registers 2
    return-void
.end method

.method public onPageScrolled(IFI)V
  .registers 4
    return-void
.end method

.method public onPageSelected(I)V
  .registers 7
  .line 165
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$000(Lcom/previewlibrary/GPreviewActivity;)Landroid/widget/TextView;
    move-result-object v0
    if-eqz v0, :L0
  .line 166
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v0 }, Lcom/previewlibrary/GPreviewActivity;->access$000(Lcom/previewlibrary/GPreviewActivity;)Landroid/widget/TextView;
    move-result-object v0
    iget-object v1, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    sget v2, Lcom/previewlibrary/R$string;->string_count:I
    add-int/lit8 v3, p1, 1
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget-object v4, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { v4 }, Lcom/previewlibrary/GPreviewActivity;->access$100(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
    move-result-object v4
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v3, v4 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lcom/previewlibrary/GPreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 168
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    iput p1, v0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
  .line 169
    iget-object p1, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    invoke-static { p1 }, Lcom/previewlibrary/GPreviewActivity;->access$200(Lcom/previewlibrary/GPreviewActivity;)Lcom/previewlibrary/wight/PhotoViewPager;
    move-result-object p1
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity$1;->this$0:Lcom/previewlibrary/GPreviewActivity;
    iget v0, v0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
    const/4 v1, 1
    invoke-virtual { p1, v0, v1 }, Lcom/previewlibrary/wight/PhotoViewPager;->setCurrentItem(IZ)V
    return-void
.end method
