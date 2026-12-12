.class public Landroidx/room/util/CursorUtil;
.super Ljava/lang/Object;
.source "CursorUtil.java"

.method private constructor <init>()V
  .registers 1
  .line 165
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static copyAndClose(Landroid/database/Cursor;)Landroid/database/Cursor;
  .catchall { :L0 .. :L10 } :L12
  .registers 6
  :L0
  .line 51
    new-instance v0, Landroid/database/MatrixCursor;
    invoke-interface { p0 }, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;
    move-result-object v1
    invoke-interface { p0 }, Landroid/database/Cursor;->getCount()I
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V
  :L1
  .line 52
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v1
    if-eqz v1, :L11
  .line 53
    invoke-interface { p0 }, Landroid/database/Cursor;->getColumnCount()I
    move-result v1
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v2, 0
  :L2
  .line 54
    invoke-interface { p0 }, Landroid/database/Cursor;->getColumnCount()I
    move-result v3
    if-ge v2, v3, :L9
  .line 55
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getType(I)I
    move-result v3
    if-eqz v3, :L7
    const/4 v4, 1
    if-eq v3, v4, :L6
    const/4 v4, 2
    if-eq v3, v4, :L5
    const/4 v4, 3
    if-eq v3, v4, :L4
    const/4 v4, 4
    if-ne v3, v4, :L3
  .line 69
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getBlob(I)[B
    move-result-object v3
    aput-object v3, v1, v2
    goto :L8
  :L3
  .line 72
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
  :L4
  .line 66
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    aput-object v3, v1, v2
    goto :L8
  :L5
  .line 63
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getDouble(I)D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v3
    aput-object v3, v1, v2
    goto :L8
  :L6
  .line 60
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    aput-object v3, v1, v2
    goto :L8
  :L7
    const/4 v3, 0
  .line 57
    aput-object v3, v1, v2
  :L8
    add-int/lit8 v2, v2, 1
    goto :L2
  :L9
  .line 75
    invoke-virtual { v0, v1 }, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
  :L10
    goto :L1
  :L11
  .line 78
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object v0
  :L12
    move-exception v0
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 79
    throw v0
.end method

.method private static findColumnIndexBySuffix(Landroid/database/Cursor;Ljava/lang/String;)I
  .registers 2
    const/4 p0, -1
    return p0
.end method

.method static findColumnIndexBySuffix([Ljava/lang/String;Ljava/lang/String;)I
  .registers 9
  .line 148
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "."
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 149
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "`"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    move v3, v2
  :L0
  .line 150
    array-length v4, p0
    if-ge v3, v4, :L4
  .line 151
    aget-object v4, p0, v3
  .line 153
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v5
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v6
    add-int/lit8 v6, v6, 2
    if-lt v5, v6, :L3
  .line 154
    invoke-virtual { v4, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L1
    goto :L2
  :L1
  .line 156
    invoke-virtual { v4, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    const/16 v6, 96
    if-ne v5, v6, :L3
  .line 157
    invoke-virtual { v4, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L3
  :L2
    return v3
  :L3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L4
    const/4 p0, -1
    return p0
.end method

.method public static getColumnIndex(Landroid/database/Cursor;Ljava/lang/String;)I
  .registers 4
  .line 92
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
    if-ltz v0, :L0
    return v0
  :L0
  .line 96
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "`"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
    if-ltz v0, :L1
    return v0
  :L1
  .line 100
    invoke-static { p0, p1 }, Landroidx/room/util/CursorUtil;->findColumnIndexBySuffix(Landroid/database/Cursor;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  .line 113
    invoke-static { p0, p1 }, Landroidx/room/util/CursorUtil;->getColumnIndex(Landroid/database/Cursor;Ljava/lang/String;)I
    move-result v0
    if-ltz v0, :L0
    return v0
  :L0
  .line 119
    invoke-interface { p0 }, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 121
    const-string v0, "RoomCursorUtil"
    const-string v1, "Cannot collect column names for debug purposes"
    invoke-static { v0, v1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const-string p0, ""
  :L3
  .line 123
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "column '"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "' does not exist. Available columns: "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
