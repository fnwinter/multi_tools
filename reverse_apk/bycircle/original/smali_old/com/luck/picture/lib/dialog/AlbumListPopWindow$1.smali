.class Lcom/luck/picture/lib/dialog/AlbumListPopWindow$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "AlbumListPopWindow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->initViews()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;

.method constructor <init>(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
  .registers 2
  .line 63
    iput-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$1;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 66
    iget-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$1;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->dismiss()V
    return-void
.end method
