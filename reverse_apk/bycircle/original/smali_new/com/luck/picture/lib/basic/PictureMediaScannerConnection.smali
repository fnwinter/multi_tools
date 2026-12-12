.class public Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;
.super Ljava/lang/Object;
.implements Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;
.source "PictureMediaScannerConnection.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/basic/PictureMediaScannerConnection$ScanListener;
  }
.end annotation

.field private mListener:Lcom/luck/picture/lib/basic/PictureMediaScannerConnection$ScanListener;

.field private final mMs:Landroid/media/MediaScannerConnection;

.field private final mPath:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
  .registers 3
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    iput-object p2, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mPath:Ljava/lang/String;
  .line 31
    new-instance p2, Landroid/media/MediaScannerConnection;
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p2, p1, p0 }, Landroid/media/MediaScannerConnection;-><init>(Landroid/content/Context;Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;)V
    iput-object p2, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mMs:Landroid/media/MediaScannerConnection;
  .line 32
    invoke-virtual { p2 }, Landroid/media/MediaScannerConnection;->connect()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/luck/picture/lib/basic/PictureMediaScannerConnection$ScanListener;)V
  .registers 4
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput-object p3, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mListener:Lcom/luck/picture/lib/basic/PictureMediaScannerConnection$ScanListener;
  .line 24
    iput-object p2, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mPath:Ljava/lang/String;
  .line 25
    new-instance p2, Landroid/media/MediaScannerConnection;
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p2, p1, p0 }, Landroid/media/MediaScannerConnection;-><init>(Landroid/content/Context;Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;)V
    iput-object p2, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mMs:Landroid/media/MediaScannerConnection;
  .line 26
    invoke-virtual { p2 }, Landroid/media/MediaScannerConnection;->connect()V
    return-void
.end method

.method public onMediaScannerConnected()V
  .registers 4
  .line 37
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mPath:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 38
    iget-object v0, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mMs:Landroid/media/MediaScannerConnection;
    iget-object v1, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mPath:Ljava/lang/String;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/media/MediaScannerConnection;->scanFile(Ljava/lang/String;Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
  .registers 3
  .line 44
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mMs:Landroid/media/MediaScannerConnection;
    invoke-virtual { p1 }, Landroid/media/MediaScannerConnection;->disconnect()V
  .line 45
    iget-object p1, p0, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection;->mListener:Lcom/luck/picture/lib/basic/PictureMediaScannerConnection$ScanListener;
    if-eqz p1, :L0
  .line 46
    invoke-interface { p1 }, Lcom/luck/picture/lib/basic/PictureMediaScannerConnection$ScanListener;->onScanFinish()V
  :L0
    return-void
.end method
