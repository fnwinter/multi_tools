.class public final Landroidx/sqlite/db/SupportSQLiteCompat$Api21Impl;
.super Ljava/lang/Object;
.source "SupportSQLiteCompat.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/sqlite/db/SupportSQLiteCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Api21Impl"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 249
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getNoBackupFilesDir(Landroid/content/Context;)Ljava/io/File;
  .registers 1
  .line 246
    invoke-virtual { p0 }, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;
    move-result-object p0
    return-object p0
.end method
