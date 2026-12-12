.class public final Landroidx/sqlite/db/SupportSQLiteCompat$Api19Impl;
.super Ljava/lang/Object;
.source "SupportSQLiteCompat.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/sqlite/db/SupportSQLiteCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Api19Impl"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 223
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getNotificationUri(Landroid/database/Cursor;)Landroid/net/Uri;
  .registers 1
  .line 206
    invoke-interface { p0 }, Landroid/database/Cursor;->getNotificationUri()Landroid/net/Uri;
    move-result-object p0
    return-object p0
.end method

.method public static isLowRamDevice(Landroid/app/ActivityManager;)Z
  .registers 1
  .line 220
    invoke-virtual { p0 }, Landroid/app/ActivityManager;->isLowRamDevice()Z
    move-result p0
    return p0
.end method
