.class public Landroidx/room/RoomOpenHelper$ValidationResult;
.super Ljava/lang/Object;
.source "RoomOpenHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/RoomOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ValidationResult"
.end annotation

.field public final expectedFoundMsg:Ljava/lang/String;

.field public final isValid:Z

.method public constructor <init>(ZLjava/lang/String;)V
  .registers 3
  .line 272
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 273
    iput-boolean p1, p0, Landroidx/room/RoomOpenHelper$ValidationResult;->isValid:Z
  .line 274
    iput-object p2, p0, Landroidx/room/RoomOpenHelper$ValidationResult;->expectedFoundMsg:Ljava/lang/String;
    return-void
.end method
