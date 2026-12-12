.class public Lcom/luck/picture/lib/utils/SpUtils;
.super Ljava/lang/Object;
.source "SpUtils.java"

.field private static pictureSpUtils:Landroid/content/SharedPreferences;

.method public constructor <init>()V
  .registers 1
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static contains(Landroid/content/Context;Ljava/lang/String;)Z
  .registers 2
  .line 36
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/SpUtils;->getSp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface { p0, p1 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
  .registers 3
  .line 32
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/SpUtils;->getSp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface { p0, p1, p2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method private static getSp(Landroid/content/Context;)Landroid/content/SharedPreferences;
  .registers 3
  .line 17
    sget-object v0, Lcom/luck/picture/lib/utils/SpUtils;->pictureSpUtils:Landroid/content/SharedPreferences;
    if-nez v0, :L0
  .line 18
    const-string v0, "PictureSpUtils"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    sput-object p0, Lcom/luck/picture/lib/utils/SpUtils;->pictureSpUtils:Landroid/content/SharedPreferences;
  :L0
  .line 20
    sget-object p0, Lcom/luck/picture/lib/utils/SpUtils;->pictureSpUtils:Landroid/content/SharedPreferences;
    return-object p0
.end method

.method public static putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
  .registers 3
  .line 28
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/SpUtils;->getSp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 24
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/SpUtils;->getSp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method
