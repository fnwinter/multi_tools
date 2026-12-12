.class Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$11;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.source "PreviewAudioHolder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;

.method constructor <init>(Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;)V
  .registers 2
  .line 318
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$11;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
  .registers 4
  .line 321
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$11;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
    invoke-static { p1 }, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;->access$1000(Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;)V
  .line 322
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder$11;->this$0:Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;
    const/4 p2, 1
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;->access$1100(Lcom/luck/picture/lib/adapter/holder/PreviewAudioHolder;Z)V
    const/4 p1, 0
    return p1
.end method
