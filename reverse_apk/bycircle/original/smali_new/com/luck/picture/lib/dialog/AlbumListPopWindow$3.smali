.class Lcom/luck/picture/lib/dialog/AlbumListPopWindow$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "AlbumListPopWindow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->dismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;

.method constructor <init>(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
  .registers 2
  .line 168
    iput-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$3;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 171
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$3;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-static { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->access$001(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
  .line 172
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$3;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->access$102(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;Z)Z
    return-void
.end method
