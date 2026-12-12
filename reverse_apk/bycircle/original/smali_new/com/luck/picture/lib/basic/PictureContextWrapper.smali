.class public Lcom/luck/picture/lib/basic/PictureContextWrapper;
.super Landroid/content/ContextWrapper;
.source "PictureContextWrapper.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 17
    invoke-direct { p0, p1 }, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public static wrap(Landroid/content/Context;II)Landroid/content/ContextWrapper;
  .registers 4
    const/4 v0, -2
    if-eq p1, v0, :L0
  .line 22
    invoke-static { p0, p1, p2 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->setAppLanguage(Landroid/content/Context;II)V
  :L0
  .line 24
    new-instance p1, Lcom/luck/picture/lib/basic/PictureContextWrapper;
    invoke-direct { p1, p0 }, Lcom/luck/picture/lib/basic/PictureContextWrapper;-><init>(Landroid/content/Context;)V
    return-object p1
.end method

.method public getSystemService(Ljava/lang/String;)Ljava/lang/Object;
  .registers 3
  .line 29
    const-string v0, "audio"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 30
    invoke-virtual { p0 }, Lcom/luck/picture/lib/basic/PictureContextWrapper;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L0
  .line 32
    invoke-super { p0, p1 }, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
