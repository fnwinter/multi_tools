.class public Lcn/jzvd/JZUtils;
.super Ljava/lang/Object;
.source "JZUtils.java"

.field public static SYSTEM_UI:I = 0

.field public final static TAG:Ljava/lang/String; = "JZVD"

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static clearSavedProgress(Landroid/content/Context;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "url"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 125
    const-string v1, "JZVD_PROGRESS"
    if-nez p1, :L0
  .line 126
    invoke-virtual { p0, v1, v0 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
  .line 128
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :L1
  :L0
  .line 130
    invoke-virtual { p0, v1, v0 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
  .line 132
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "newVersion:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-wide/16 v0, 0
    invoke-interface { p0, p1, v0, v1 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public static dip2px(Landroid/content/Context;F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "dpValue"
    }
  .end annotation
  .registers 2
  .line 95
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, p0
    const/high16 p0, 16128
    add-float/2addr p1, p0
    float-to-int p0, p1
    return p0
.end method

.method public static getNavigationBarHeight(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 6
  .line 182
    invoke-static { p0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z
    move-result v0
  .line 184
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "dimen"
    const-string v3, "android"
    const-string v4, "navigation_bar_height"
    invoke-virtual { v1, v4, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-lez v1, :L0
    if-nez v0, :L0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static getSavedProgress(Landroid/content/Context;Ljava/lang/Object;)J
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "url"
    }
  .end annotation
  .registers 6
  .line 112
    sget-boolean v0, Lcn/jzvd/Jzvd;->SAVE_PROGRESS:Z
    const-wide/16 v1, 0
    if-nez v0, :L0
    return-wide v1
  :L0
  .line 113
    const-string v0, "JZVD_PROGRESS"
    const/4 v3, 0
    invoke-virtual { p0, v0, v3 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
  .line 115
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v3, "newVersion:"
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p0, p1, v1, v2 }, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide p0
    return-wide p0
.end method

.method public static getScreenHeight(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 1
  .line 195
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
  .line 196
    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I
    return p0
.end method

.method public static getScreenWidth(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 1
  .line 189
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
  .line 190
    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I
    return p0
.end method

.method public static getStatusBarHeight(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
  .line 174
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
  .line 175
    const-string v0, "dimen"
    const-string v1, "android"
    const-string v2, "status_bar_height"
    invoke-virtual { p0, v2, v0, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 176
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p0
    return p0
.end method

.method public static getWindow(Landroid/content/Context;)Landroid/view/Window;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 87
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L0
  .line 88
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    return-object p0
  :L0
  .line 90
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    return-object p0
.end method

.method public static hideStatusBar(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 146
    sget-boolean v0, Lcn/jzvd/Jzvd;->TOOL_BAR_EXIST:Z
    if-eqz v0, :L0
  .line 147
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object p0
    const/16 v0, 1024
    invoke-virtual { p0, v0, v0 }, Landroid/view/Window;->setFlags(II)V
  :L0
    return-void
.end method

.method public static hideSystemUI(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 161
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v0
    sput v0, Lcn/jzvd/JZUtils;->SYSTEM_UI:I
  .line 162
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    const/16 v0, 5638
    invoke-virtual { p0, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    return-void
.end method

.method public static isWifiConnected(Landroid/content/Context;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 53
    const-string v0, "connectivity"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/net/ConnectivityManager;
  .line 54
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p0
    if-eqz p0, :L0
  .line 55
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->getType()I
    move-result p0
    const/4 v0, 1
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static saveProgress(Landroid/content/Context;Ljava/lang/Object;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "url",
      "progress"
    }
  .end annotation
  .registers 6
  .line 100
    sget-boolean v0, Lcn/jzvd/Jzvd;->SAVE_PROGRESS:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 101
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "saveProgress: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2, p3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "JZVD"
    invoke-static { v1, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const-wide/16 v0, 5000
    cmp-long v0, p2, v0
    if-gez v0, :L1
    const-wide/16 p2, 0
  :L1
  .line 105
    const-string v0, "JZVD_PROGRESS"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
  .line 107
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
  .line 108
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "newVersion:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p0, p1, p2, p3 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 67
    instance-of v1, p0, Landroid/app/Activity;
    if-eqz v1, :L1
  .line 68
    check-cast p0, Landroid/app/Activity;
    return-object p0
  :L1
  .line 69
    instance-of v1, p0, Landroid/content/ContextWrapper;
    if-eqz v1, :L2
  .line 70
    check-cast p0, Landroid/content/ContextWrapper;
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p0
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    return-object p0
  :L2
    return-object v0
.end method

.method public static setRequestedOrientation(Landroid/content/Context;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "orientation"
    }
  .end annotation
  .registers 3
  .line 77
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L0
  .line 78
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/app/Activity;->setRequestedOrientation(I)V
    goto :L1
  :L0
  .line 81
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->scanForActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/app/Activity;->setRequestedOrientation(I)V
  :L1
    return-void
.end method

.method public static showStatusBar(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 138
    sget-boolean v0, Lcn/jzvd/Jzvd;->TOOL_BAR_EXIST:Z
    if-eqz v0, :L0
  .line 139
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object p0
    const/16 v0, 1024
    invoke-virtual { p0, v0 }, Landroid/view/Window;->clearFlags(I)V
  :L0
    return-void
.end method

.method public static showSystemUI(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 169
    invoke-static { p0 }, Lcn/jzvd/JZUtils;->getWindow(Landroid/content/Context;)Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    sget v0, Lcn/jzvd/JZUtils;->SYSTEM_UI:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    return-void
.end method

.method public static stringForTime(J)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "timeMs"
    }
  .end annotation
  .registers 7
    const-wide/16 v0, 0
    cmp-long v0, p0, v0
    if-lez v0, :L2
    const-wide/32 v0, 86400000
    cmp-long v0, p0, v0
    if-ltz v0, :L0
    goto :L2
  :L0
    const-wide/16 v0, 1000
  .line 33
    div-long/2addr p0, v0
    const-wide/16 v0, 60
  .line 34
    rem-long v2, p0, v0
    long-to-int v2, v2
  .line 35
    div-long v3, p0, v0
    rem-long/2addr v3, v0
    long-to-int v0, v3
    const-wide/16 v3, 3600
  .line 36
    div-long/2addr p0, v3
    long-to-int p0, p0
  .line 37
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 38
    new-instance v1, Ljava/util/Formatter;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    invoke-direct { v1, p1, v3 }, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V
    if-lez p0, :L1
  .line 40
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    filled-new-array { p0, p1, v0 }, [Ljava/lang/Object;
    move-result-object p0
    const-string p1, "%d:%02d:%02d"
    invoke-virtual { v1, p1, p0 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 42
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { p0, p1 }, [Ljava/lang/Object;
    move-result-object p0
    const-string p1, "%02d:%02d"
    invoke-virtual { v1, p1, p0 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 31
    const-string p0, "00:00"
    return-object p0
.end method
