.class Lcom/luck/picture/lib/dialog/AlbumListPopWindow$2;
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
  .line 69
    iput-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$2;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 72
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isMinM()Z
    move-result p1
    if-eqz p1, :L0
  .line 73
    iget-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$2;->this$0:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->dismiss()V
  :L0
    return-void
.end method
