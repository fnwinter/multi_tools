.class final Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;
.super Ljava/lang/Object;
.implements Landroid/database/Cursor;
.source "AutoClosingRoomOpenHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/AutoClosingRoomOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "KeepAliveCursor"
.end annotation

.field private final mAutoCloser:Landroidx/room/AutoCloser;

.field private final mDelegate:Landroid/database/Cursor;

.method constructor <init>(Landroid/database/Cursor;Landroidx/room/AutoCloser;)V
  .registers 3
  .line 503
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 504
    iput-object p1, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
  .line 505
    iput-object p2, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mAutoCloser:Landroidx/room/AutoCloser;
    return-void
.end method

.method public close()V
  .registers 2
  .line 511
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
  .line 512
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mAutoCloser:Landroidx/room/AutoCloser;
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->decrementCountAndScheduleClose()V
    return-void
.end method

.method public copyStringToBuffer(ILandroid/database/CharArrayBuffer;)V
  .registers 4
  .line 618
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1, p2 }, Landroid/database/Cursor;->copyStringToBuffer(ILandroid/database/CharArrayBuffer;)V
    return-void
.end method

.method public deactivate()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 662
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->deactivate()V
    return-void
.end method

.method public getBlob(I)[B
  .registers 3
  .line 608
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getBlob(I)[B
    move-result-object p1
    return-object p1
.end method

.method public getColumnCount()I
  .registers 2
  .line 603
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->getColumnCount()I
    move-result v0
    return v0
.end method

.method public getColumnIndex(Ljava/lang/String;)I
  .registers 3
  .line 583
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result p1
    return p1
.end method

.method public getColumnIndexOrThrow(Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalArgumentException;
    }
  .end annotation
  .registers 3
  .line 588
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result p1
    return p1
.end method

.method public getColumnName(I)Ljava/lang/String;
  .registers 3
  .line 593
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getColumnName(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getColumnNames()[Ljava/lang/String;
  .registers 2
  .line 598
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getCount()I
  .registers 2
  .line 523
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->getCount()I
    move-result v0
    return v0
.end method

.method public getDouble(I)D
  .registers 4
  .line 643
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getDouble(I)D
    move-result-wide v0
    return-wide v0
.end method

.method public getExtras()Landroid/os/Bundle;
  .registers 2
  .line 732
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->getExtras()Landroid/os/Bundle;
    move-result-object v0
    return-object v0
.end method

.method public getFloat(I)F
  .registers 3
  .line 638
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getFloat(I)F
    move-result p1
    return p1
.end method

.method public getInt(I)I
  .registers 3
  .line 628
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getInt(I)I
    move-result p1
    return p1
.end method

.method public getLong(I)J
  .registers 4
  .line 633
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v0
    return-wide v0
.end method

.method public getNotificationUri()Landroid/net/Uri;
  .registers 2
  .line 709
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-static { v0 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api19Impl;->getNotificationUri(Landroid/database/Cursor;)Landroid/net/Uri;
    move-result-object v0
    return-object v0
.end method

.method public getNotificationUris()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroid/net/Uri;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 716
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-static { v0 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api29Impl;->getNotificationUris(Landroid/database/Cursor;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getPosition()I
  .registers 2
  .line 528
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->getPosition()I
    move-result v0
    return v0
.end method

.method public getShort(I)S
  .registers 3
  .line 623
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getShort(I)S
    move-result p1
    return p1
.end method

.method public getString(I)Ljava/lang/String;
  .registers 3
  .line 613
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getType(I)I
  .registers 3
  .line 648
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->getType(I)I
    move-result p1
    return p1
.end method

.method public getWantsAllOnMoveCalls()Z
  .registers 2
  .line 721
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->getWantsAllOnMoveCalls()Z
    move-result v0
    return v0
.end method

.method public isAfterLast()Z
  .registers 2
  .line 578
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->isAfterLast()Z
    move-result v0
    return v0
.end method

.method public isBeforeFirst()Z
  .registers 2
  .line 573
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->isBeforeFirst()Z
    move-result v0
    return v0
.end method

.method public isClosed()Z
  .registers 2
  .line 517
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->isClosed()Z
    move-result v0
    return v0
.end method

.method public isFirst()Z
  .registers 2
  .line 563
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->isFirst()Z
    move-result v0
    return v0
.end method

.method public isLast()Z
  .registers 2
  .line 568
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->isLast()Z
    move-result v0
    return v0
.end method

.method public isNull(I)Z
  .registers 3
  .line 653
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->isNull(I)Z
    move-result p1
    return p1
.end method

.method public move(I)Z
  .registers 3
  .line 533
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->move(I)Z
    move-result p1
    return p1
.end method

.method public moveToFirst()Z
  .registers 2
  .line 543
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v0
    return v0
.end method

.method public moveToLast()Z
  .registers 2
  .line 548
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToLast()Z
    move-result v0
    return v0
.end method

.method public moveToNext()Z
  .registers 2
  .line 553
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v0
    return v0
.end method

.method public moveToPosition(I)Z
  .registers 3
  .line 538
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->moveToPosition(I)Z
    move-result p1
    return p1
.end method

.method public moveToPrevious()Z
  .registers 2
  .line 558
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToPrevious()Z
    move-result v0
    return v0
.end method

.method public registerContentObserver(Landroid/database/ContentObserver;)V
  .registers 3
  .line 676
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->registerContentObserver(Landroid/database/ContentObserver;)V
    return-void
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
  .registers 3
  .line 686
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->registerDataSetObserver(Landroid/database/DataSetObserver;)V
    return-void
.end method

.method public requery()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 671
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0 }, Landroid/database/Cursor;->requery()Z
    move-result v0
    return v0
.end method

.method public respond(Landroid/os/Bundle;)Landroid/os/Bundle;
  .registers 3
  .line 737
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->respond(Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object p1
    return-object p1
.end method

.method public setExtras(Landroid/os/Bundle;)V
  .registers 3
  .line 727
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-static { v0, p1 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api23Impl;->setExtras(Landroid/database/Cursor;Landroid/os/Bundle;)V
    return-void
.end method

.method public setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V
  .registers 4
  .line 696
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1, p2 }, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    return-void
.end method

.method public setNotificationUris(Landroid/content/ContentResolver;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/ContentResolver;",
      "Ljava/util/List<",
      "Landroid/net/Uri;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 703
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-static { v0, p1, p2 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api29Impl;->setNotificationUris(Landroid/database/Cursor;Landroid/content/ContentResolver;Ljava/util/List;)V
    return-void
.end method

.method public unregisterContentObserver(Landroid/database/ContentObserver;)V
  .registers 3
  .line 681
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
  .registers 3
  .line 691
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$KeepAliveCursor;->mDelegate:Landroid/database/Cursor;
    invoke-interface { v0, p1 }, Landroid/database/Cursor;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    return-void
.end method
