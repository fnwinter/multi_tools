.class Lcom/luck/picture/lib/engine/MediaPlayerEngine$1;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.source "MediaPlayerEngine.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/engine/MediaPlayerEngine;->onPlayerAttachedToWindow(Lcom/luck/picture/lib/widget/MediaPlayerView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/engine/MediaPlayerEngine;

.method constructor <init>(Lcom/luck/picture/lib/engine/MediaPlayerEngine;)V
  .registers 2
  .line 84
    iput-object p1, p0, Lcom/luck/picture/lib/engine/MediaPlayerEngine$1;->this$0:Lcom/luck/picture/lib/engine/MediaPlayerEngine;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
  .registers 3
  .line 87
    invoke-virtual { p1 }, Landroid/media/MediaPlayer;->start()V
    const/4 p1, 0
  :L0
  .line 88
    iget-object v0, p0, Lcom/luck/picture/lib/engine/MediaPlayerEngine$1;->this$0:Lcom/luck/picture/lib/engine/MediaPlayerEngine;
    invoke-static { v0 }, Lcom/luck/picture/lib/engine/MediaPlayerEngine;->access$000(Lcom/luck/picture/lib/engine/MediaPlayerEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I
    move-result v0
    if-ge p1, v0, :L1
  .line 89
    iget-object v0, p0, Lcom/luck/picture/lib/engine/MediaPlayerEngine$1;->this$0:Lcom/luck/picture/lib/engine/MediaPlayerEngine;
    invoke-static { v0 }, Lcom/luck/picture/lib/engine/MediaPlayerEngine;->access$000(Lcom/luck/picture/lib/engine/MediaPlayerEngine;)Ljava/util/concurrent/CopyOnWriteArrayList;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/interfaces/OnPlayerListener;
  .line 90
    invoke-interface { v0 }, Lcom/luck/picture/lib/interfaces/OnPlayerListener;->onPlayerReady()V
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
    return-void
.end method
