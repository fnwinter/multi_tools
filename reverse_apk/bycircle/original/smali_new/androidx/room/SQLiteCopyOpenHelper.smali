.class Landroidx/room/SQLiteCopyOpenHelper;
.super Ljava/lang/Object;
.implements Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.implements Landroidx/room/DelegatingOpenHelper;
.source "SQLiteCopyOpenHelper.java"

.field private final mContext:Landroid/content/Context;

.field private final mCopyFromAssetPath:Ljava/lang/String;

.field private final mCopyFromFile:Ljava/io/File;

.field private final mCopyFromInputStream:Ljava/util/concurrent/Callable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
.end field

.field private mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;

.field private final mDatabaseVersion:I

.field private final mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;

.field private mVerified:Z

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;ILandroidx/sqlite/db/SupportSQLiteOpenHelper;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;I",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 71
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    iput-object p1, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
  .line 73
    iput-object p2, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromAssetPath:Ljava/lang/String;
  .line 74
    iput-object p3, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromFile:Ljava/io/File;
  .line 75
    iput-object p4, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromInputStream:Ljava/util/concurrent/Callable;
  .line 76
    iput p5, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseVersion:I
  .line 77
    iput-object p6, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-void
.end method

.method private copyDatabaseFile(Ljava/io/File;Z)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L8
  .registers 7
  .line 190
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromAssetPath:Ljava/lang/String;
    if-eqz v0, :L0
  .line 191
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromAssetPath:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
    invoke-static { v0 }, Ljava/nio/channels/Channels;->newChannel(Ljava/io/InputStream;)Ljava/nio/channels/ReadableByteChannel;
    move-result-object v0
    goto :L4
  :L0
  .line 192
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromFile:Ljava/io/File;
    if-eqz v0, :L1
  .line 193
    new-instance v0, Ljava/io/FileInputStream;
    iget-object v1, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromFile:Ljava/io/File;
    invoke-direct { v0, v1 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual { v0 }, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v0
    goto :L4
  :L1
  .line 194
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mCopyFromInputStream:Ljava/util/concurrent/Callable;
    if-eqz v0, :L9
  :L2
  .line 197
    invoke-interface { v0 }, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/io/InputStream;
  :L3
  .line 201
    invoke-static { v0 }, Ljava/nio/channels/Channels;->newChannel(Ljava/io/InputStream;)Ljava/nio/channels/ReadableByteChannel;
    move-result-object v0
  :L4
  .line 209
    iget-object v1, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
  .line 210
    invoke-virtual { v1 }, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v1
  .line 209
    const-string v2, "room-copy-helper"
    const-string v3, ".tmp"
    invoke-static { v2, v3, v1 }, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    move-result-object v1
  .line 211
    invoke-virtual { v1 }, Ljava/io/File;->deleteOnExit()V
  .line 212
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct { v2, v1 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-virtual { v2 }, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v2
  .line 213
    invoke-static { v0, v2 }, Landroidx/room/util/FileUtil;->copy(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/channels/FileChannel;)V
  .line 215
    invoke-virtual { p1 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L6
  .line 216
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v2
    if-nez v2, :L6
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
    move-result v0
    if-eqz v0, :L5
    goto :L6
  :L5
  .line 217
    new-instance p2, Ljava/io/IOException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Failed to create directories for "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 218
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p2
  :L6
  .line 224
    invoke-direct { p0, v1, p2 }, Landroidx/room/SQLiteCopyOpenHelper;->dispatchOnOpenPrepackagedDatabase(Ljava/io/File;Z)V
  .line 226
    invoke-virtual { v1, p1 }, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result p2
    if-eqz p2, :L7
    return-void
  :L7
  .line 227
    new-instance p2, Ljava/io/IOException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "Failed to move intermediate file ("
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 228
    invoke-virtual { v1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ") to destination ("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 229
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ")."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p2
  :L8
    move-exception p1
  .line 199
    new-instance p2, Ljava/io/IOException;
    const-string v0, "inputStreamCallable exception on call"
    invoke-direct { p2, v0, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L9
  .line 203
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string p2, "copyFromAssetPath, copyFromFile and copyFromInputStream are all null!"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private createFrameworkOpenHelper(Ljava/io/File;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 253
    invoke-static { p1 }, Landroidx/room/util/DBUtil;->readVersion(Ljava/io/File;)I
    move-result v0
  :L1
  .line 257
    new-instance v1, Landroidx/sqlite/db/framework/FrameworkSQLiteOpenHelperFactory;
    invoke-direct { v1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteOpenHelperFactory;-><init>()V
  .line 258
    iget-object v2, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
    invoke-static { v2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;->builder(Landroid/content/Context;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;
    move-result-object v2
  .line 259
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v2, p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->name(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;
    move-result-object p1
    new-instance v2, Landroidx/room/SQLiteCopyOpenHelper$1;
    const/4 v3, 1
  .line 260
    invoke-static { v0, v3 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-direct { v2, p0, v0 }, Landroidx/room/SQLiteCopyOpenHelper$1;-><init>(Landroidx/room/SQLiteCopyOpenHelper;I)V
    invoke-virtual { p1, v2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->callback(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;
    move-result-object p1
  .line 282
    invoke-virtual { p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->build()Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;
    move-result-object p1
  .line 283
    invoke-virtual { v1, p1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteOpenHelperFactory;->create(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object p1
    return-object p1
  :L2
    move-exception p1
  .line 255
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Malformed database file, unable to read version."
    invoke-direct { v0, v1, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method private dispatchOnOpenPrepackagedDatabase(Ljava/io/File;Z)V
  .catchall { :L1 .. :L4 } :L5
  .registers 4
  .line 234
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;
    if-eqz v0, :L6
    iget-object v0, v0, Landroidx/room/DatabaseConfiguration;->prepackagedDatabaseCallback:Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;
    if-nez v0, :L0
    goto :L6
  :L0
  .line 239
    invoke-direct { p0, p1 }, Landroidx/room/SQLiteCopyOpenHelper;->createFrameworkOpenHelper(Ljava/io/File;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object p1
    if-eqz p2, :L2
  :L1
  .line 241
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object p2
    goto :L3
  :L2
  .line 242
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getReadableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object p2
  :L3
  .line 243
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;
    iget-object v0, v0, Landroidx/room/DatabaseConfiguration;->prepackagedDatabaseCallback:Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;
    invoke-virtual { v0, p2 }, Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;->onOpenPrepackagedDatabase(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  :L4
  .line 246
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->close()V
    return-void
  :L5
    move-exception p2
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->close()V
  .line 247
    throw p2
  :L6
    return-void
.end method

.method private verifyDatabaseFile(Z)V
  .catchall { :L3 .. :L4 } :L27
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catchall { :L5 .. :L6 } :L27
  .catchall { :L8 .. :L10 } :L27
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L24
  .catchall { :L11 .. :L12 } :L27
  .catchall { :L12 .. :L13 } :L27
  .catchall { :L14 .. :L15 } :L27
  .catchall { :L16 .. :L17 } :L27
  .catch Ljava/io/IOException; { :L18 .. :L19 } :L20
  .catchall { :L18 .. :L19 } :L27
  .catchall { :L21 .. :L23 } :L27
  .catchall { :L25 .. :L26 } :L27
  .registers 11
  .line 128
    const-string v0, "ROOM"
  .line 0
    const-string v1, "Failed to delete database file ("
  .line 128
    invoke-virtual { p0 }, Landroidx/room/SQLiteCopyOpenHelper;->getDatabaseName()Ljava/lang/String;
    move-result-object v2
  .line 129
    iget-object v3, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
    invoke-virtual { v3, v2 }, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;
    move-result-object v3
  .line 130
    iget-object v4, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;
    if-eqz v4, :L1
    iget-boolean v4, v4, Landroidx/room/DatabaseConfiguration;->multiInstanceInvalidation:Z
    if-eqz v4, :L0
    goto :L1
  :L0
    const/4 v4, 0
    goto :L2
  :L1
    const/4 v4, 1
  :L2
  .line 132
    new-instance v5, Landroidx/room/util/CopyLock;
    iget-object v6, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
    invoke-virtual { v6 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v6
    invoke-direct { v5, v2, v6, v4 }, Landroidx/room/util/CopyLock;-><init>(Ljava/lang/String;Ljava/io/File;Z)V
  :L3
  .line 136
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->lock()V
  .line 138
    invoke-virtual { v3 }, Ljava/io/File;->exists()Z
    move-result v4
  :L4
    const-string v6, "Unable to copy database file."
    if-nez v4, :L9
  :L5
  .line 141
    invoke-direct { p0, v3, p1 }, Landroidx/room/SQLiteCopyOpenHelper;->copyDatabaseFile(Ljava/io/File;Z)V
  :L6
  .line 184
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
    return-void
  :L7
    move-exception p1
  :L8
  .line 144
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, v6, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
  :L9
  .line 148
    iget-object v4, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;
  :L10
    if-nez v4, :L11
  .line 184
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
    return-void
  :L11
  .line 155
    invoke-static { v3 }, Landroidx/room/util/DBUtil;->readVersion(Ljava/io/File;)I
    move-result v4
  :L12
  .line 161
    iget v7, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseVersion:I
  :L13
    if-ne v4, v7, :L14
  .line 184
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
    return-void
  :L14
  .line 165
    iget-object v8, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;
    invoke-virtual { v8, v4, v7 }, Landroidx/room/DatabaseConfiguration;->isMigrationRequired(II)Z
    move-result v4
  :L15
    if-eqz v4, :L16
  .line 184
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
    return-void
  :L16
  .line 171
    iget-object v4, p0, Landroidx/room/SQLiteCopyOpenHelper;->mContext:Landroid/content/Context;
    invoke-virtual { v4, v2 }, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z
    move-result v4
  :L17
    if-eqz v4, :L22
  :L18
  .line 173
    invoke-direct { p0, v3, p1 }, Landroidx/room/SQLiteCopyOpenHelper;->copyDatabaseFile(Ljava/io/File;Z)V
  :L19
    goto :L23
  :L20
    move-exception p1
  :L21
  .line 177
    invoke-static { v0, v6, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L23
  :L22
  .line 180
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ") for a copy destructive migration."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L23
  .line 184
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
    return-void
  :L24
    move-exception p1
  :L25
  .line 157
    const-string v1, "Unable to read database version."
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L26
  .line 184
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
    return-void
  :L27
    move-exception p1
    invoke-virtual { v5 }, Landroidx/room/util/CopyLock;->unlock()V
  .line 185
    throw p1
.end method

.method public declared-synchronized close()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 111
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->close()V
    const/4 v0, 0
  .line 112
    iput-boolean v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mVerified:Z
  :L1
  .line 113
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public getDatabaseName()Ljava/lang/String;
  .registers 2
  .line 82
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getDelegate()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .registers 2
  .line 118
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-object v0
.end method

.method public declared-synchronized getReadableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 2
    monitor-enter p0
  :L0
  .line 102
    iget-boolean v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mVerified:Z
    if-nez v0, :L1
    const/4 v0, 0
  .line 103
    invoke-direct { p0, v0 }, Landroidx/room/SQLiteCopyOpenHelper;->verifyDatabaseFile(Z)V
    const/4 v0, 1
  .line 104
    iput-boolean v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mVerified:Z
  :L1
  .line 106
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getReadableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
  :L2
    monitor-exit p0
    return-object v0
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method public declared-synchronized getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 2
    monitor-enter p0
  :L0
  .line 93
    iget-boolean v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mVerified:Z
    if-nez v0, :L1
    const/4 v0, 1
  .line 94
    invoke-direct { p0, v0 }, Landroidx/room/SQLiteCopyOpenHelper;->verifyDatabaseFile(Z)V
  .line 95
    iput-boolean v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mVerified:Z
  :L1
  .line 97
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
  :L2
    monitor-exit p0
    return-object v0
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method setDatabaseConfiguration(Landroidx/room/DatabaseConfiguration;)V
  .registers 2
  .line 124
    iput-object p1, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDatabaseConfiguration:Landroidx/room/DatabaseConfiguration;
    return-void
.end method

.method public setWriteAheadLoggingEnabled(Z)V
  .registers 3
  .line 88
    iget-object v0, p0, Landroidx/room/SQLiteCopyOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0, p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V
    return-void
.end method
