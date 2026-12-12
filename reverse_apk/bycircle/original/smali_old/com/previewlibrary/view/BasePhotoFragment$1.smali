.class Lcom/previewlibrary/view/BasePhotoFragment$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BasePhotoFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/view/BasePhotoFragment;->initView(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/view/BasePhotoFragment;

.method constructor <init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
  .registers 2
  .line 128
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$1;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .line 131
    iget-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment$1;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-static { p1 }, Lcom/previewlibrary/view/BasePhotoFragment;->access$000(Lcom/previewlibrary/view/BasePhotoFragment;)Lcom/previewlibrary/enitity/IThumbViewInfo;
    move-result-object p1
    invoke-interface { p1 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getVideoUrl()Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L1
  .line 132
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 133
    sget-object v0, Lcom/previewlibrary/view/BasePhotoFragment;->listener:Lcom/previewlibrary/loader/VideoClickListener;
    if-eqz v0, :L0
  .line 134
    sget-object v0, Lcom/previewlibrary/view/BasePhotoFragment;->listener:Lcom/previewlibrary/loader/VideoClickListener;
    invoke-interface { v0, p1 }, Lcom/previewlibrary/loader/VideoClickListener;->onPlayerVideo(Ljava/lang/String;)V
    goto :L1
  :L0
  .line 136
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment$1;->this$0:Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-virtual { v0 }, Lcom/previewlibrary/view/BasePhotoFragment;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/previewlibrary/GPVideoPlayerActivity;->startActivity(Landroid/content/Context;Ljava/lang/String;)V
  :L1
    return-void
.end method
