.class public final Landroidx/sqlite/db/SupportSQLiteCompat$Api29Impl;
.super Ljava/lang/Object;
.source "SupportSQLiteCompat.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/sqlite/db/SupportSQLiteCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Api29Impl"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 318
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getNotificationUris(Landroid/database/Cursor;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/database/Cursor;",
      ")",
      "Ljava/util/List<",
      "Landroid/net/Uri;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 315
    invoke-interface { p0 }, Landroid/database/Cursor;->getNotificationUris()Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static setNotificationUris(Landroid/database/Cursor;Landroid/content/ContentResolver;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/database/Cursor;",
      "Landroid/content/ContentResolver;",
      "Ljava/util/List<",
      "Landroid/net/Uri;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 298
    invoke-interface { p0, p1, p2 }, Landroid/database/Cursor;->setNotificationUris(Landroid/content/ContentResolver;Ljava/util/List;)V
    return-void
.end method
