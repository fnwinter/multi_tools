.class public abstract Lcom/ltwoo/estep/db/AppDatabase;
.super Landroidx/room/RoomDatabase;
.source "AppDatabase.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008'\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\n\u0010\u0004\u001a\u0004\u0018\u00010\u0005H&\u00a8\u0006\u0006"
  }
  d2 = {
    "Lcom/ltwoo/estep/db/AppDatabase;",
    "Landroidx/room/RoomDatabase;",
    "<init>",
    "()V",
    "gearDataDao",
    "Lcom/ltwoo/estep/db/GearDataDao;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 8
    invoke-direct { p0 }, Landroidx/room/RoomDatabase;-><init>()V
    return-void
.end method

.method public abstract gearDataDao()Lcom/ltwoo/estep/db/GearDataDao;
.end method
