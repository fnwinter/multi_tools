.class public interface abstract Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.super Ljava/lang/Object;
.implements Ljava/io/Closeable;
.source "SupportSQLiteOpenHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;,
    Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;,
    Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;
  }
.end annotation

.method public abstract close()V
.end method

.method public abstract getDatabaseName()Ljava/lang/String;
.end method

.method public abstract getReadableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
.end method

.method public abstract getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
.end method

.method public abstract setWriteAheadLoggingEnabled(Z)V
.end method
