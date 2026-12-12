.class Lcom/previewlibrary/GPVideoPlayerActivity$1;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.source "GPVideoPlayerActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/GPVideoPlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/GPVideoPlayerActivity;

.method constructor <init>(Lcom/previewlibrary/GPVideoPlayerActivity;)V
  .registers 2
  .line 20
    iput-object p1, p0, Lcom/previewlibrary/GPVideoPlayerActivity$1;->this$0:Lcom/previewlibrary/GPVideoPlayerActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
  .registers 4
  .line 23
    iget-object p1, p0, Lcom/previewlibrary/GPVideoPlayerActivity$1;->this$0:Lcom/previewlibrary/GPVideoPlayerActivity;
    sget p2, Lcom/previewlibrary/R$string;->Playback_failed:I
    const/4 p3, 0
    invoke-static { p1, p2, p3 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/widget/Toast;->show()V
    return p3
.end method
