.class public Lcom/liulishuo/okdownload/OkDownloadProvider;
.super Landroid/content/ContentProvider;
.source "OkDownloadProvider.java"

.field public static context:Landroid/content/Context;

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Landroid/content/ContentProvider;-><init>()V
    return-void
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
  .registers 4
    const/4 p1, 0
    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
  .registers 3
    const/4 p1, 0
    return-object p1
.end method

.method public onCreate()Z
  .registers 2
  .line 37
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/OkDownloadProvider;->getContext()Landroid/content/Context;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/OkDownloadProvider;->context:Landroid/content/Context;
    const/4 v0, 1
    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
  .registers 6
    const/4 p1, 0
    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
  .registers 5
    const/4 p1, 0
    return p1
.end method
