.class Landroidx/room/AutoCloser$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "AutoCloser.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/AutoCloser;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/AutoCloser;

.method constructor <init>(Landroidx/room/AutoCloser;)V
  .registers 2
  .line 92
    iput-object p1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L3 } :L11
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catchall { :L4 .. :L5 } :L11
  .catchall { :L7 .. :L12 } :L11
  .registers 6
  .line 95
    iget-object v0, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-object v0, v0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 96
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    iget-object v3, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-wide v3, v3, Landroidx/room/AutoCloser;->mLastDecrementRefCountTimeStamp:J
    sub-long/2addr v1, v3
    iget-object v3, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-wide v3, v3, Landroidx/room/AutoCloser;->mAutoCloseTimeoutInMs:J
    cmp-long v1, v1, v3
    if-gez v1, :L1
  .line 101
    monitor-exit v0
    return-void
  :L1
  .line 104
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget v1, v1, Landroidx/room/AutoCloser;->mRefCount:I
    if-eqz v1, :L2
  .line 108
    monitor-exit v0
    return-void
  :L2
  .line 111
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-object v1, v1, Landroidx/room/AutoCloser;->mOnAutoCloseCallback:Ljava/lang/Runnable;
    if-eqz v1, :L10
  .line 112
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-object v1, v1, Landroidx/room/AutoCloser;->mOnAutoCloseCallback:Ljava/lang/Runnable;
    invoke-interface { v1 }, Ljava/lang/Runnable;->run()V
  .line 120
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-object v1, v1, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    if-eqz v1, :L9
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-object v1, v1, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isOpen()Z
    move-result v1
  :L3
    if-eqz v1, :L9
  :L4
  .line 122
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    iget-object v1, v1, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->close()V
  :L5
    goto :L8
  :L6
    move-exception v1
  :L7
  .line 124
    invoke-static { v1 }, Landroidx/room/util/SneakyThrow;->reThrow(Ljava/lang/Exception;)V
  :L8
  .line 126
    iget-object v1, p0, Landroidx/room/AutoCloser$2;->this$0:Landroidx/room/AutoCloser;
    const/4 v2, 0
    iput-object v2, v1, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
  :L9
  .line 128
    monitor-exit v0
    return-void
  :L10
  .line 114
    new-instance v1, Ljava/lang/IllegalStateException;
    const-string v2, "mOnAutoCloseCallback is null but it should have been set before use. Please file a bug against Room at: https://issuetracker.google.com/issues/new?component=413107&template=1096568"
    invoke-direct { v1, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L11
    move-exception v1
  .line 128
    monitor-exit v0
  :L12
    throw v1
.end method
