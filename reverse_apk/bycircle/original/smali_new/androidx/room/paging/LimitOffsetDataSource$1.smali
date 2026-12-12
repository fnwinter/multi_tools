.class Landroidx/room/paging/LimitOffsetDataSource$1;
.super Landroidx/room/InvalidationTracker$Observer;
.source "LimitOffsetDataSource.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/room/paging/LimitOffsetDataSource;-><init>(Landroidx/room/RoomDatabase;Landroidx/room/RoomSQLiteQuery;ZZ[Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/paging/LimitOffsetDataSource;

.method constructor <init>(Landroidx/room/paging/LimitOffsetDataSource;[Ljava/lang/String;)V
  .registers 3
  .line 100
    iput-object p1, p0, Landroidx/room/paging/LimitOffsetDataSource$1;->this$0:Landroidx/room/paging/LimitOffsetDataSource;
    invoke-direct { p0, p2 }, Landroidx/room/InvalidationTracker$Observer;-><init>([Ljava/lang/String;)V
    return-void
.end method

.method public onInvalidated(Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 103
    iget-object p1, p0, Landroidx/room/paging/LimitOffsetDataSource$1;->this$0:Landroidx/room/paging/LimitOffsetDataSource;
    invoke-virtual { p1 }, Landroidx/room/paging/LimitOffsetDataSource;->invalidate()V
    return-void
.end method
