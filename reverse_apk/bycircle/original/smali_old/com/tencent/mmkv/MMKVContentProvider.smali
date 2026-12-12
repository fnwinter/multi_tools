.class public Lcom/tencent/mmkv/MMKVContentProvider;
.super Landroid/content/ContentProvider;
.source "MMKVContentProvider.java"

.field protected final static FUNCTION_NAME:Ljava/lang/String; = "mmkvFromAshmemID"

.field protected final static KEY:Ljava/lang/String; = "KEY"

.field protected final static KEY_CRYPT:Ljava/lang/String; = "KEY_CRYPT"

.field protected final static KEY_MODE:Ljava/lang/String; = "KEY_MODE"

.field protected final static KEY_SIZE:Ljava/lang/String; = "KEY_SIZE"

.field private static gUri:Landroid/net/Uri;

.method public constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Landroid/content/ContentProvider;-><init>()V
    return-void
.end method

.method protected static contentUri(Landroid/content/Context;)Landroid/net/Uri;
  .registers 3
  .line 52
    sget-object v0, Lcom/tencent/mmkv/MMKVContentProvider;->gUri:Landroid/net/Uri;
    if-eqz v0, :L0
    return-object v0
  :L0
    const/4 v0, 0
    if-nez p0, :L1
    return-object v0
  :L1
  .line 58
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKVContentProvider;->queryAuthority(Landroid/content/Context;)Ljava/lang/String;
    move-result-object p0
    if-nez p0, :L2
    return-object v0
  :L2
  .line 62
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "content://"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p0
    sput-object p0, Lcom/tencent/mmkv/MMKVContentProvider;->gUri:Landroid/net/Uri;
    return-object p0
.end method

.method protected static getProcessNameByPID(Landroid/content/Context;I)Ljava/lang/String;
  .registers 4
  .line 104
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v0
    if-ne p1, v0, :L0
  .line 105
    invoke-static { p0 }, Lcom/tencent/mmkv/MMKVProcessUtil;->getCurrentProcessName(Landroid/content/Context;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 107
    const-string v0, "activity"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/app/ActivityManager;
    if-eqz p0, :L2
  .line 111
    invoke-virtual { p0 }, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager$RunningAppProcessInfo;
  .line 112
    iget v1, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I
    if-ne v1, p1, :L1
  .line 113
    iget-object p0, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;
    return-object p0
  :L2
  .line 118
    const-string p0, ""
    return-object p0
.end method

.method private mmkvFromAshmemID(Ljava/lang/String;IILjava/lang/String;)Landroid/os/Bundle;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 6
  .line 68
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKVContentProvider;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1, p2, p3, p4 }, Lcom/tencent/mmkv/MMKV;->mmkvWithAshmemID(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object p2
  .line 69
    new-instance p3, Lcom/tencent/mmkv/ParcelableMMKV;
    invoke-direct { p3, p2 }, Lcom/tencent/mmkv/ParcelableMMKV;-><init>(Lcom/tencent/mmkv/MMKV;)V
  .line 70
    new-instance p4, Ljava/lang/StringBuilder;
    invoke-direct { p4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " fd = "
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p2 }, Lcom/tencent/mmkv/MMKV;->ashmemFD()I
    move-result p4
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, ", meta fd = "
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p2 }, Lcom/tencent/mmkv/MMKV;->ashmemMetaFD()I
    move-result p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "MMKV"
    invoke-static { p2, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  .line 71
    new-instance p1, Landroid/os/Bundle;
    invoke-direct { p1 }, Landroid/os/Bundle;-><init>()V
  .line 72
    const-string p2, "KEY"
    invoke-virtual { p1, p2, p3 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    return-object p1
.end method

.method private static queryAuthority(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 79
    new-instance v0, Landroid/content/ComponentName;
    const-class v1, Lcom/tencent/mmkv/MMKVContentProvider;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V
  .line 80
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    if-eqz p0, :L3
    const/4 v1, 0
  .line 82
    invoke-virtual { p0, v0, v1 }, Landroid/content/pm/PackageManager;->getProviderInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;
    move-result-object p0
    if-eqz p0, :L3
  .line 84
    iget-object p0, p0, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 88
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  .line 124
    const-string v0, "mmkvFromAshmemID"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    const/4 v0, 0
    if-eqz p1, :L3
    if-eqz p3, :L3
  .line 126
    const-string p1, "KEY_SIZE"
    invoke-virtual { p3, p1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result p1
  .line 127
    const-string v1, "KEY_MODE"
    invoke-virtual { p3, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
  .line 128
    const-string v2, "KEY_CRYPT"
    invoke-virtual { p3, v2 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p3
  :L0
  .line 130
    invoke-direct { p0, p2, p1, v1, p3 }, Lcom/tencent/mmkv/MMKVContentProvider;->mmkvFromAshmemID(Ljava/lang/String;IILjava/lang/String;)Landroid/os/Bundle;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 132
    const-string p2, "MMKV"
    invoke-virtual { p1 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return-object v0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
  .registers 4
  .line 166
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Not implement in MMKV"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
  .registers 3
  .line 172
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Not implement in MMKV"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onCreate()Z
  .registers 2
  .line 95
    invoke-virtual { p0 }, Lcom/tencent/mmkv/MMKVContentProvider;->getContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    const/4 v0, 1
    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
  .registers 6
  .line 153
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Not implement in MMKV"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
  .registers 5
  .line 161
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Not implement in MMKV"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
