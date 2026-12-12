.class public Lcom/luck/picture/lib/app/PictureAppMaster;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/app/IApp;
.source "PictureAppMaster.java"

.field private static mInstance:Lcom/luck/picture/lib/app/PictureAppMaster;

.field private app:Lcom/luck/picture/lib/app/IApp;

.method private constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getInstance()Lcom/luck/picture/lib/app/PictureAppMaster;
  .catchall { :L0 .. :L3 } :L2
  .registers 2
  .line 37
    sget-object v0, Lcom/luck/picture/lib/app/PictureAppMaster;->mInstance:Lcom/luck/picture/lib/app/PictureAppMaster;
    if-nez v0, :L4
  .line 38
    const-class v0, Lcom/luck/picture/lib/app/PictureAppMaster;
    monitor-enter v0
  :L0
  .line 39
    sget-object v1, Lcom/luck/picture/lib/app/PictureAppMaster;->mInstance:Lcom/luck/picture/lib/app/PictureAppMaster;
    if-nez v1, :L1
  .line 40
    new-instance v1, Lcom/luck/picture/lib/app/PictureAppMaster;
    invoke-direct { v1 }, Lcom/luck/picture/lib/app/PictureAppMaster;-><init>()V
    sput-object v1, Lcom/luck/picture/lib/app/PictureAppMaster;->mInstance:Lcom/luck/picture/lib/app/PictureAppMaster;
  :L1
  .line 42
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
  .line 44
    sget-object v0, Lcom/luck/picture/lib/app/PictureAppMaster;->mInstance:Lcom/luck/picture/lib/app/PictureAppMaster;
    return-object v0
.end method

.method public getApp()Lcom/luck/picture/lib/app/IApp;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/luck/picture/lib/app/PictureAppMaster;->app:Lcom/luck/picture/lib/app/IApp;
    return-object v0
.end method

.method public getAppContext()Landroid/content/Context;
  .registers 2
  .line 17
    iget-object v0, p0, Lcom/luck/picture/lib/app/PictureAppMaster;->app:Lcom/luck/picture/lib/app/IApp;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 20
    invoke-interface { v0 }, Lcom/luck/picture/lib/app/IApp;->getAppContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method public getPictureSelectorEngine()Lcom/luck/picture/lib/engine/PictureSelectorEngine;
  .registers 2
  .line 25
    iget-object v0, p0, Lcom/luck/picture/lib/app/PictureAppMaster;->app:Lcom/luck/picture/lib/app/IApp;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 28
    invoke-interface { v0 }, Lcom/luck/picture/lib/app/IApp;->getPictureSelectorEngine()Lcom/luck/picture/lib/engine/PictureSelectorEngine;
    move-result-object v0
    return-object v0
.end method

.method public setApp(Lcom/luck/picture/lib/app/IApp;)V
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/luck/picture/lib/app/PictureAppMaster;->app:Lcom/luck/picture/lib/app/IApp;
    return-void
.end method
