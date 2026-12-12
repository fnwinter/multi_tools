.class public abstract Landroidx/versionedparcelable/VersionedParcel;
.super Ljava/lang/Object;
.source "VersionedParcel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/versionedparcelable/VersionedParcel$ParcelException;
  }
.end annotation

.field private final static EX_BAD_PARCELABLE:I = -2

.field private final static EX_ILLEGAL_ARGUMENT:I = -3

.field private final static EX_ILLEGAL_STATE:I = -5

.field private final static EX_NETWORK_MAIN_THREAD:I = -6

.field private final static EX_NULL_POINTER:I = -4

.field private final static EX_PARCELABLE:I = -9

.field private final static EX_SECURITY:I = -1

.field private final static EX_UNSUPPORTED_OPERATION:I = -7

.field private final static TAG:Ljava/lang/String; = "VersionedParcel"

.field private final static TYPE_BINDER:I = 5

.field private final static TYPE_FLOAT:I = 8

.field private final static TYPE_INTEGER:I = 7

.field private final static TYPE_PARCELABLE:I = 2

.field private final static TYPE_SERIALIZABLE:I = 3

.field private final static TYPE_STRING:I = 4

.field private final static TYPE_VERSIONED_PARCELABLE:I = 1

.field protected final mParcelizerCache:Landroidx/collection/ArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Class;",
      ">;"
    }
  .end annotation
.end field

.field protected final mReadCache:Landroidx/collection/ArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Method;",
      ">;"
    }
  .end annotation
.end field

.field protected final mWriteCache:Landroidx/collection/ArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Method;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Method;",
      ">;",
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Method;",
      ">;",
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Class;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 86
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 87
    iput-object p1, p0, Landroidx/versionedparcelable/VersionedParcel;->mReadCache:Landroidx/collection/ArrayMap;
  .line 88
    iput-object p2, p0, Landroidx/versionedparcelable/VersionedParcel;->mWriteCache:Landroidx/collection/ArrayMap;
  .line 89
    iput-object p3, p0, Landroidx/versionedparcelable/VersionedParcel;->mParcelizerCache:Landroidx/collection/ArrayMap;
    return-void
.end method

.method private createException(ILjava/lang/String;)Ljava/lang/Exception;
  .registers 6
    packed-switch p1, :L9
  :L0
  .line 1237
    new-instance v0, Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unknown exception code: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " msg "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    return-object v0
  :L1
  .line 1223
    new-instance p1, Ljava/lang/SecurityException;
    invoke-direct { p1, p2 }, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L2
  .line 1225
    new-instance p1, Landroid/os/BadParcelableException;
    invoke-direct { p1, p2 }, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L3
  .line 1227
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L4
  .line 1229
    new-instance p1, Ljava/lang/NullPointerException;
    invoke-direct { p1, p2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L5
  .line 1231
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L6
  .line 1233
    new-instance p1, Landroid/os/NetworkOnMainThreadException;
    invoke-direct { p1 }, Landroid/os/NetworkOnMainThreadException;-><init>()V
    return-object p1
  :L7
  .line 1235
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L8
  .line 1221
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readParcelable()Landroid/os/Parcelable;
    move-result-object p1
    check-cast p1, Ljava/lang/Exception;
    return-object p1
  :L9
  .packed-switch -9
    :L8
    :L0
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
  .end packed-switch
.end method

.method private findParcelClass(Ljava/lang/Class;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">;)",
      "Ljava/lang/Class;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/ClassNotFoundException;
    }
  .end annotation
  .registers 5
  .line 1628
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcel;->mParcelizerCache:Landroidx/collection/ArrayMap;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Class;
    if-nez v0, :L0
  .line 1630
    invoke-virtual { p1 }, Ljava/lang/Class;->getPackage()Ljava/lang/Package;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Package;->getName()Ljava/lang/String;
    move-result-object v0
  .line 1631
    invoke-virtual { p1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    filled-new-array { v0, v1 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "%s.%sParcelizer"
    invoke-static { v1, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
  .line 1632
    invoke-virtual { p1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0
  .line 1633
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcel;->mParcelizerCache:Landroidx/collection/ArrayMap;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1, v0 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-object v0
.end method

.method private getReadMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalAccessException;,
      Ljava/lang/NoSuchMethodException;,
      Ljava/lang/ClassNotFoundException;
    }
  .end annotation
  .registers 6
  .line 1604
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcel;->mReadCache:Landroidx/collection/ArrayMap;
    invoke-virtual { v0, p1 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/reflect/Method;
    if-nez v0, :L0
  .line 1606
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
  .line 1607
    const-class v0, Landroidx/versionedparcelable/VersionedParcel;
    invoke-virtual { v0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    const/4 v2, 1
    invoke-static { p1, v2, v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v1
  .line 1608
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    aput-object v0, v2, v3
    const-string v0, "read"
    invoke-virtual { v1, v0, v2 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 1609
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcel;->mReadCache:Landroidx/collection/ArrayMap;
    invoke-virtual { v1, p1, v0 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-object v0
.end method

.method protected static getRootCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .registers 2
  :L0
  .line 1208
    invoke-virtual { p0 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object p0
    goto :L0
  :L1
    return-object p0
.end method

.method private getType(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;)I"
    }
  .end annotation
  .registers 4
  .line 995
    instance-of v0, p1, Ljava/lang/String;
    if-eqz v0, :L0
    const/4 p1, 4
    return p1
  :L0
  .line 997
    instance-of v0, p1, Landroid/os/Parcelable;
    if-eqz v0, :L1
    const/4 p1, 2
    return p1
  :L1
  .line 999
    instance-of v0, p1, Landroidx/versionedparcelable/VersionedParcelable;
    if-eqz v0, :L2
    const/4 p1, 1
    return p1
  :L2
  .line 1001
    instance-of v0, p1, Ljava/io/Serializable;
    if-eqz v0, :L3
    const/4 p1, 3
    return p1
  :L3
  .line 1003
    instance-of v0, p1, Landroid/os/IBinder;
    if-eqz v0, :L4
    const/4 p1, 5
    return p1
  :L4
  .line 1005
    instance-of v0, p1, Ljava/lang/Integer;
    if-eqz v0, :L5
    const/4 p1, 7
    return p1
  :L5
  .line 1007
    instance-of v0, p1, Ljava/lang/Float;
    if-eqz v0, :L6
    const/16 p1, 8
    return p1
  :L6
  .line 1010
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " cannot be VersionedParcelled"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private getWriteMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalAccessException;,
      Ljava/lang/NoSuchMethodException;,
      Ljava/lang/ClassNotFoundException;
    }
  .end annotation
  .registers 6
  .line 1616
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcel;->mWriteCache:Landroidx/collection/ArrayMap;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/reflect/Method;
    if-nez v0, :L0
  .line 1618
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->findParcelClass(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object v0
  .line 1619
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    const/4 v1, 2
  .line 1620
    new-array v1, v1, [Ljava/lang/Class;
    const/4 v2, 0
    aput-object p1, v1, v2
    const/4 v2, 1
    const-class v3, Landroidx/versionedparcelable/VersionedParcel;
    aput-object v3, v1, v2
    const-string/jumbo v2, "write"
    invoke-virtual { v0, v2, v1 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 1621
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcel;->mWriteCache:Landroidx/collection/ArrayMap;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1, v0 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-object v0
.end method

.method private readCollection(Ljava/util/Collection;)Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "S::",
      "Ljava/util/Collection<",
      "TT;>;>(TS;)TS;"
    }
  .end annotation
  .registers 5
  .line 1344
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    const/4 v1, 0
    if-gez v0, :L0
    return-object v1
  :L0
    if-eqz v0, :L7
  .line 1349
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v2
    if-gez v0, :L1
    return-object v1
  :L1
    const/4 v1, 1
    if-eq v2, v1, :L6
    const/4 v1, 2
    if-eq v2, v1, :L5
    const/4 v1, 3
    if-eq v2, v1, :L4
    const/4 v1, 4
    if-eq v2, v1, :L3
    const/4 v1, 5
    if-eq v2, v1, :L2
    goto :L7
  :L2
    if-lez v0, :L7
  .line 1380
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readStrongBinder()Landroid/os/IBinder;
    move-result-object v1
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L2
  :L3
    if-lez v0, :L7
  .line 1356
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L3
  :L4
    if-lez v0, :L7
  .line 1374
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readSerializable()Ljava/io/Serializable;
    move-result-object v1
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L4
  :L5
    if-lez v0, :L7
  .line 1362
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readParcelable()Landroid/os/Parcelable;
    move-result-object v1
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L5
  :L6
    if-lez v0, :L7
  .line 1368
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readVersionedParcelable()Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object v1
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L6
  :L7
    return-object p1
.end method

.method private readException(ILjava/lang/String;)Ljava/lang/Exception;
  .registers 3
  .line 1198
    invoke-direct { p0, p1, p2 }, Landroidx/versionedparcelable/VersionedParcel;->createException(ILjava/lang/String;)Ljava/lang/Exception;
    move-result-object p1
    return-object p1
.end method

.method private readExceptionCode()I
  .registers 2
  .line 1193
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    return v0
.end method

.method private writeCollection(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
    const/4 p1, -1
  .line 881
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
  :L0
  .line 885
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result v0
  .line 886
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    if-lez v0, :L16
  .line 888
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->getType(Ljava/lang/Object;)I
    move-result v0
  .line 889
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    packed-switch v0, :L17
  :L1
    goto/16 :L16
  :L2
  .line 922
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 923
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeFloat(F)V
    goto :L3
  :L4
  .line 917
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L5
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 918
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    goto :L5
  :L6
  .line 912
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L7
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 913
    check-cast v0, Landroid/os/IBinder;
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeStrongBinder(Landroid/os/IBinder;)V
    goto :L7
  :L8
  .line 892
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L9
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 893
    check-cast v0, Ljava/lang/String;
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    goto :L9
  :L10
  .line 907
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L11
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 908
    check-cast v0, Ljava/io/Serializable;
    invoke-direct { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeSerializable(Ljava/io/Serializable;)V
    goto :L11
  :L12
  .line 897
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L13
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 898
    check-cast v0, Landroid/os/Parcelable;
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeParcelable(Landroid/os/Parcelable;)V
    goto :L13
  :L14
  .line 902
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L15
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 903
    check-cast v0, Landroidx/versionedparcelable/VersionedParcelable;
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;)V
    goto :L15
  :L16
    return-void
  :L17
  .packed-switch 1
    :L14
    :L12
    :L10
    :L8
    :L6
    :L1
    :L4
    :L2
  .end packed-switch
.end method

.method private writeCollection(Ljava/util/Collection;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
  .line 875
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 876
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeCollection(Ljava/util/Collection;)V
    return-void
.end method

.method private writeSerializable(Ljava/io/Serializable;)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L3
  .registers 6
    if-nez p1, :L0
    const/4 p1, 0
  .line 1063
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    return-void
  :L0
  .line 1066
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
  .line 1067
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
  .line 1069
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  :L1
  .line 1071
    new-instance v2, Ljava/io/ObjectOutputStream;
    invoke-direct { v2, v1 }, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
  .line 1072
    invoke-virtual { v2, p1 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  .line 1073
    invoke-virtual { v2 }, Ljava/io/ObjectOutputStream;->close()V
  .line 1075
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeByteArray([B)V
  :L2
    return-void
  :L3
    move-exception p1
  .line 1077
    new-instance v1, Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "VersionedParcelable encountered IOException writing serializable object (name = "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ")"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
.end method

.method private writeVersionedParcelableCreator(Landroidx/versionedparcelable/VersionedParcelable;)V
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 1042
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->findParcelClass(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object p1
  :L1
  .line 1047
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    return-void
  :L2
    move-exception v0
  .line 1044
    new-instance v1, Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, " does not have a Parcelizer"
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
.end method

.method protected abstract closeField()V
.end method

.method protected abstract createSubParcel()Landroidx/versionedparcelable/VersionedParcel;
.end method

.method public isStream()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method protected readArray([Ljava/lang/Object;)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([TT;)[TT;"
    }
  .end annotation
  .registers 6
  .line 1444
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    const/4 v1, 0
    if-gez v0, :L0
    return-object v1
  :L0
  .line 1448
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2, v0 }, Ljava/util/ArrayList;-><init>(I)V
    if-eqz v0, :L7
  .line 1450
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v3
    if-gez v0, :L1
    return-object v1
  :L1
    const/4 v1, 1
    if-eq v3, v1, :L6
    const/4 v1, 2
    if-eq v3, v1, :L5
    const/4 v1, 3
    if-eq v3, v1, :L4
    const/4 v1, 4
    if-eq v3, v1, :L3
    const/4 v1, 5
    if-eq v3, v1, :L2
    goto :L7
  :L2
    if-lez v0, :L7
  .line 1481
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readStrongBinder()Landroid/os/IBinder;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L2
  :L3
    if-lez v0, :L7
  .line 1457
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L3
  :L4
    if-lez v0, :L7
  .line 1475
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readSerializable()Ljava/io/Serializable;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L4
  :L5
    if-lez v0, :L7
  .line 1463
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readParcelable()Landroid/os/Parcelable;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L5
  :L6
    if-lez v0, :L7
  .line 1469
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readVersionedParcelable()Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, -1
    goto :L6
  :L7
  .line 1487
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public readArray([Ljava/lang/Object;I)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([TT;I)[TT;"
    }
  .end annotation
  .registers 3
  .line 1435
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1438
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->readArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method protected abstract readBoolean()Z
.end method

.method public readBoolean(ZI)Z
  .registers 3
  .line 399
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return p1
  :L0
  .line 402
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readBoolean()Z
    move-result p1
    return p1
.end method

.method protected readBooleanArray()[Z
  .registers 6
  .line 587
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    if-gez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 591
    new-array v1, v0, [Z
    const/4 v2, 0
    move v3, v2
  :L1
    if-ge v3, v0, :L4
  .line 593
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v4
    if-eqz v4, :L2
    const/4 v4, 1
    goto :L3
  :L2
    move v4, v2
  :L3
    aput-boolean v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L1
  :L4
    return-object v1
.end method

.method public readBooleanArray([ZI)[Z
  .registers 3
  .line 578
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 581
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readBooleanArray()[Z
    move-result-object p1
    return-object p1
.end method

.method protected abstract readBundle()Landroid/os/Bundle;
.end method

.method public readBundle(Landroid/os/Bundle;I)Landroid/os/Bundle;
  .registers 3
  .line 493
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 496
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readBundle()Landroid/os/Bundle;
    move-result-object p1
    return-object p1
.end method

.method public readByte(BI)B
  .registers 3
  .line 1245
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return p1
  :L0
  .line 1248
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p1
    and-int/lit16 p1, p1, 255
    int-to-byte p1, p1
    return p1
.end method

.method protected abstract readByteArray()[B
.end method

.method public readByteArray([BI)[B
  .registers 3
  .line 472
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 475
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readByteArray()[B
    move-result-object p1
    return-object p1
.end method

.method public readCharArray([CI)[C
  .registers 5
  .line 625
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 628
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p1
    if-gez p1, :L1
    const/4 p1, 0
    return-object p1
  :L1
  .line 632
    new-array p2, p1, [C
    const/4 v0, 0
  :L2
    if-ge v0, p1, :L3
  .line 634
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v1
    int-to-char v1, v1
    aput-char v1, p2, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    return-object p2
.end method

.method protected abstract readCharSequence()Ljava/lang/CharSequence;
.end method

.method public readCharSequence(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;
  .registers 3
  .line 616
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 619
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readCharSequence()Ljava/lang/CharSequence;
    move-result-object p1
    return-object p1
.end method

.method protected abstract readDouble()D
.end method

.method public readDouble(DI)D
  .registers 4
  .line 441
    invoke-virtual { p0, p3 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p3
    if-nez p3, :L0
    return-wide p1
  :L0
  .line 444
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readDouble()D
    move-result-wide p1
    return-wide p1
.end method

.method protected readDoubleArray()[D
  .registers 6
  .line 804
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    if-gez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 808
    new-array v1, v0, [D
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
  .line 810
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readDouble()D
    move-result-wide v3
    aput-wide v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
.end method

.method public readDoubleArray([DI)[D
  .registers 3
  .line 795
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 798
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readDoubleArray()[D
    move-result-object p1
    return-object p1
.end method

.method public readException(Ljava/lang/Exception;I)Ljava/lang/Exception;
  .registers 3
  .line 1170
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    goto :L1
  :L0
  .line 1173
    invoke-direct { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readExceptionCode()I
    move-result p2
    if-eqz p2, :L1
  .line 1175
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readString()Ljava/lang/String;
    move-result-object p1
  .line 1176
    invoke-direct { p0, p2, p1 }, Landroidx/versionedparcelable/VersionedParcel;->readException(ILjava/lang/String;)Ljava/lang/Exception;
    move-result-object p1
  :L1
    return-object p1
.end method

.method protected abstract readField(I)Z
.end method

.method protected abstract readFloat()F
.end method

.method public readFloat(FI)F
  .registers 3
  .line 430
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return p1
  :L0
  .line 433
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readFloat()F
    move-result p1
    return p1
.end method

.method protected readFloatArray()[F
  .registers 5
  .line 760
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    if-gez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 764
    new-array v1, v0, [F
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
  .line 766
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readFloat()F
    move-result v3
    aput v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
.end method

.method public readFloatArray([FI)[F
  .registers 3
  .line 751
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 754
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readFloatArray()[F
    move-result-object p1
    return-object p1
.end method

.method protected readFromParcel(Ljava/lang/String;Landroidx/versionedparcelable/VersionedParcel;)Landroidx/versionedparcelable/VersionedParcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(",
      "Ljava/lang/String;",
      "Landroidx/versionedparcelable/VersionedParcel;",
      ")TT;"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L6
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L4
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 1565
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->getReadMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    move-result-object p1
  .line 1566
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    const/4 v0, 0
    invoke-virtual { p1, v0, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/versionedparcelable/VersionedParcelable;
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 1577
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered ClassNotFoundException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L3
    move-exception p1
  .line 1575
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered NoSuchMethodException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L4
    move-exception p1
  .line 1570
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p2
    instance-of p2, p2, Ljava/lang/RuntimeException;
    if-eqz p2, :L5
  .line 1571
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p1
    check-cast p1, Ljava/lang/RuntimeException;
    throw p1
  :L5
  .line 1573
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered InvocationTargetException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L6
    move-exception p1
  .line 1568
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered IllegalAccessException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method protected abstract readInt()I
.end method

.method public readInt(II)I
  .registers 3
  .line 409
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return p1
  :L0
  .line 412
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p1
    return p1
.end method

.method protected readIntArray()[I
  .registers 5
  .line 672
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    if-gez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 676
    new-array v1, v0, [I
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
  .line 678
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v3
    aput v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
.end method

.method public readIntArray([II)[I
  .registers 3
  .line 663
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 666
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readIntArray()[I
    move-result-object p1
    return-object p1
.end method

.method public readList(Ljava/util/List;I)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/List<",
      "TT;>;I)",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 1337
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1340
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->readCollection(Ljava/util/Collection;)Ljava/util/Collection;
    move-result-object p1
    check-cast p1, Ljava/util/List;
    return-object p1
.end method

.method protected abstract readLong()J
.end method

.method public readLong(JI)J
  .registers 4
  .line 419
    invoke-virtual { p0, p3 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p3
    if-nez p3, :L0
    return-wide p1
  :L0
  .line 422
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readLong()J
    move-result-wide p1
    return-wide p1
.end method

.method protected readLongArray()[J
  .registers 6
  .line 716
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v0
    if-gez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 720
    new-array v1, v0, [J
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
  .line 722
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readLong()J
    move-result-wide v3
    aput-wide v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
.end method

.method public readLongArray([JI)[J
  .registers 3
  .line 707
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 710
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readLongArray()[J
    move-result-object p1
    return-object p1
.end method

.method public readMap(Ljava/util/Map;I)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Map<",
      "TK;TV;>;I)",
      "Ljava/util/Map<",
      "TK;TV;>;"
    }
  .end annotation
  .registers 8
  .line 1401
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1404
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p1
    if-gez p1, :L1
    const/4 p1, 0
    return-object p1
  :L1
  .line 1408
    new-instance p2, Landroidx/collection/ArrayMap;
    invoke-direct { p2 }, Landroidx/collection/ArrayMap;-><init>()V
    if-nez p1, :L2
    goto :L4
  :L2
  .line 1412
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 1413
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 1414
    invoke-direct { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->readCollection(Ljava/util/Collection;)Ljava/util/Collection;
  .line 1415
    invoke-direct { p0, v1 }, Landroidx/versionedparcelable/VersionedParcel;->readCollection(Ljava/util/Collection;)Ljava/util/Collection;
    const/4 v2, 0
  :L3
    if-ge v2, p1, :L4
  .line 1417
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-interface { p2, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
    return-object p2
.end method

.method protected abstract readParcelable()Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroid/os/Parcelable;",
      ">()TT;"
    }
  .end annotation
.end method

.method public readParcelable(Landroid/os/Parcelable;I)Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroid/os/Parcelable;",
      ">(TT;I)TT;"
    }
  .end annotation
  .registers 3
  .line 481
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 484
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readParcelable()Landroid/os/Parcelable;
    move-result-object p1
    return-object p1
.end method

.method protected readSerializable()Ljava/io/Serializable;
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L4
  .catch Ljava/lang/ClassNotFoundException; { :L1 .. :L2 } :L3
  .registers 7
  .line 1523
    const-string v0, ")"
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readString()Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 1532
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readByteArray()[B
    move-result-object v2
  .line 1533
    new-instance v3, Ljava/io/ByteArrayInputStream;
    invoke-direct { v3, v2 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
  :L1
  .line 1535
    new-instance v2, Landroidx/versionedparcelable/VersionedParcel$1;
    invoke-direct { v2, p0, v3 }, Landroidx/versionedparcelable/VersionedParcel$1;-><init>(Landroidx/versionedparcelable/VersionedParcel;Ljava/io/InputStream;)V
  .line 1547
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/io/Serializable;
  :L2
    return-object v2
  :L3
    move-exception v2
  .line 1553
    new-instance v3, Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "VersionedParcelable encountered ClassNotFoundException reading a Serializable object (name = "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v3, v0, v2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v3
  :L4
    move-exception v2
  .line 1549
    new-instance v3, Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "VersionedParcelable encountered IOException reading a Serializable object (name = "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v3, v0, v2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v3
.end method

.method public readSet(Ljava/util/Set;I)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Set<",
      "TT;>;I)",
      "Ljava/util/Set<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 1318
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1321
    new-instance p1, Landroidx/collection/ArraySet;
    invoke-direct { p1 }, Landroidx/collection/ArraySet;-><init>()V
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->readCollection(Ljava/util/Collection;)Ljava/util/Collection;
    move-result-object p1
    check-cast p1, Ljava/util/Set;
    return-object p1
.end method

.method public readSize(Landroid/util/Size;I)Landroid/util/Size;
  .registers 4
  .line 1256
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1259
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readBoolean()Z
    move-result p1
    if-eqz p1, :L1
  .line 1260
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p1
  .line 1261
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p2
  .line 1262
    new-instance v0, Landroid/util/Size;
    invoke-direct { v0, p1, p2 }, Landroid/util/Size;-><init>(II)V
    return-object v0
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public readSizeF(Landroid/util/SizeF;I)Landroid/util/SizeF;
  .registers 4
  .line 1272
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1275
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readBoolean()Z
    move-result p1
    if-eqz p1, :L1
  .line 1276
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readFloat()F
    move-result p1
  .line 1277
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readFloat()F
    move-result p2
  .line 1278
    new-instance v0, Landroid/util/SizeF;
    invoke-direct { v0, p1, p2 }, Landroid/util/SizeF;-><init>(FF)V
    return-object v0
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public readSparseBooleanArray(Landroid/util/SparseBooleanArray;I)Landroid/util/SparseBooleanArray;
  .registers 6
  .line 1289
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1292
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result p1
    if-gez p1, :L1
    const/4 p1, 0
    return-object p1
  :L1
  .line 1296
    new-instance p2, Landroid/util/SparseBooleanArray;
    invoke-direct { p2, p1 }, Landroid/util/SparseBooleanArray;-><init>(I)V
    const/4 v0, 0
  :L2
    if-ge v0, p1, :L3
  .line 1299
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readInt()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readBoolean()Z
    move-result v2
    invoke-virtual { p2, v1, v2 }, Landroid/util/SparseBooleanArray;->put(IZ)V
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    return-object p2
.end method

.method protected abstract readString()Ljava/lang/String;
.end method

.method public readString(Ljava/lang/String;I)Ljava/lang/String;
  .registers 3
  .line 451
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 454
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method protected abstract readStrongBinder()Landroid/os/IBinder;
.end method

.method public readStrongBinder(Landroid/os/IBinder;I)Landroid/os/IBinder;
  .registers 3
  .line 461
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 464
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readStrongBinder()Landroid/os/IBinder;
    move-result-object p1
    return-object p1
.end method

.method protected readVersionedParcelable()Landroidx/versionedparcelable/VersionedParcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">()TT;"
    }
  .end annotation
  .registers 3
  .line 1509
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readString()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 1513
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->createSubParcel()Landroidx/versionedparcelable/VersionedParcel;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Landroidx/versionedparcelable/VersionedParcel;->readFromParcel(Ljava/lang/String;Landroidx/versionedparcelable/VersionedParcel;)Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object v0
    return-object v0
.end method

.method public readVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;I)Landroidx/versionedparcelable/VersionedParcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(TT;I)TT;"
    }
  .end annotation
  .registers 3
  .line 1493
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->readField(I)Z
    move-result p2
    if-nez p2, :L0
    return-object p1
  :L0
  .line 1496
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->readVersionedParcelable()Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object p1
    return-object p1
.end method

.method protected abstract setOutputField(I)V
.end method

.method public setSerializationFlags(ZZ)V
  .registers 3
    return-void
.end method

.method protected writeArray([Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([TT;)V"
    }
  .end annotation
  .registers 6
    if-nez p1, :L0
    const/4 p1, -1
  .line 949
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
  :L0
  .line 953
    array-length v0, p1
  .line 955
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    if-lez v0, :L6
    const/4 v1, 0
  .line 957
    aget-object v2, p1, v1
    invoke-direct { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->getType(Ljava/lang/Object;)I
    move-result v2
  .line 958
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v3, 1
    if-eq v2, v3, :L5
    const/4 v3, 2
    if-eq v2, v3, :L4
    const/4 v3, 3
    if-eq v2, v3, :L3
    const/4 v3, 4
    if-eq v2, v3, :L2
    const/4 v3, 5
    if-eq v2, v3, :L1
    goto :L6
  :L1
    if-ge v1, v0, :L6
  .line 986
    aget-object v2, p1, v1
    check-cast v2, Landroid/os/IBinder;
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeStrongBinder(Landroid/os/IBinder;)V
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    if-ge v1, v0, :L6
  .line 962
    aget-object v2, p1, v1
    check-cast v2, Ljava/lang/String;
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
    if-ge v1, v0, :L6
  .line 980
    aget-object v2, p1, v1
    check-cast v2, Ljava/io/Serializable;
    invoke-direct { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeSerializable(Ljava/io/Serializable;)V
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
    if-ge v1, v0, :L6
  .line 968
    aget-object v2, p1, v1
    check-cast v2, Landroid/os/Parcelable;
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeParcelable(Landroid/os/Parcelable;)V
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
    if-ge v1, v0, :L6
  .line 974
    aget-object v2, p1, v1
    check-cast v2, Landroidx/versionedparcelable/VersionedParcelable;
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;)V
    add-int/lit8 v1, v1, 1
    goto :L5
  :L6
    return-void
.end method

.method public writeArray([Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([TT;I)V"
    }
  .end annotation
  .registers 3
  .line 941
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 942
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeArray([Ljava/lang/Object;)V
    return-void
.end method

.method protected abstract writeBoolean(Z)V
.end method

.method public writeBoolean(ZI)V
  .registers 3
  .line 294
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 295
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeBoolean(Z)V
    return-void
.end method

.method protected writeBooleanArray([Z)V
  .registers 5
    if-eqz p1, :L2
  .line 565
    array-length v0, p1
  .line 566
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 568
    aget-boolean v2, p1, v1
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
  :L2
    const/4 p1, -1
  .line 571
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method public writeBooleanArray([ZI)V
  .registers 3
  .line 557
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 558
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeBooleanArray([Z)V
    return-void
.end method

.method protected abstract writeBundle(Landroid/os/Bundle;)V
.end method

.method public writeBundle(Landroid/os/Bundle;I)V
  .registers 3
  .line 285
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 286
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeBundle(Landroid/os/Bundle;)V
    return-void
.end method

.method public writeByte(BI)V
  .registers 3
  .line 504
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 505
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method protected abstract writeByteArray([B)V
.end method

.method public writeByteArray([BI)V
  .registers 3
  .line 304
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 305
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeByteArray([B)V
    return-void
.end method

.method protected abstract writeByteArray([BII)V
.end method

.method public writeByteArray([BIII)V
  .registers 5
  .line 316
    invoke-virtual { p0, p4 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 317
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/versionedparcelable/VersionedParcel;->writeByteArray([BII)V
    return-void
.end method

.method public writeCharArray([CI)V
  .registers 5
  .line 601
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
    if-eqz p1, :L2
  .line 603
    array-length p2, p1
  .line 604
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v0, 0
  :L0
    if-ge v0, p2, :L1
  .line 606
    aget-char v1, p1, v0
    invoke-virtual { p0, v1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
  :L2
    const/4 p1, -1
  .line 609
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method protected abstract writeCharSequence(Ljava/lang/CharSequence;)V
.end method

.method public writeCharSequence(Ljava/lang/CharSequence;I)V
  .registers 3
  .line 325
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 326
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeCharSequence(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected abstract writeDouble(D)V
.end method

.method public writeDouble(DI)V
  .registers 4
  .line 361
    invoke-virtual { p0, p3 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 362
    invoke-virtual { p0, p1, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeDouble(D)V
    return-void
.end method

.method protected writeDoubleArray([D)V
  .registers 6
    if-eqz p1, :L2
  .line 782
    array-length v0, p1
  .line 783
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 785
    aget-wide v2, p1, v1
    invoke-virtual { p0, v2, v3 }, Landroidx/versionedparcelable/VersionedParcel;->writeDouble(D)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
  :L2
    const/4 p1, -1
  .line 788
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method public writeDoubleArray([DI)V
  .registers 3
  .line 774
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 775
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeDoubleArray([D)V
    return-void
.end method

.method public writeException(Ljava/lang/Exception;I)V
  .registers 5
  .line 1107
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
    if-nez p1, :L0
  .line 1109
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->writeNoException()V
    return-void
  :L0
  .line 1113
    instance-of p2, p1, Landroid/os/Parcelable;
    const/16 v0, -9
    if-eqz p2, :L1
  .line 1114
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object p2
    const-class v1, Landroid/os/Parcelable;
    invoke-virtual { v1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    if-ne p2, v1, :L1
    move p2, v0
    goto :L9
  :L1
  .line 1118
    instance-of p2, p1, Ljava/lang/SecurityException;
    if-eqz p2, :L2
    const/4 p2, -1
    goto :L9
  :L2
  .line 1120
    instance-of p2, p1, Landroid/os/BadParcelableException;
    if-eqz p2, :L3
    const/4 p2, -2
    goto :L9
  :L3
  .line 1122
    instance-of p2, p1, Ljava/lang/IllegalArgumentException;
    if-eqz p2, :L4
    const/4 p2, -3
    goto :L9
  :L4
  .line 1124
    instance-of p2, p1, Ljava/lang/NullPointerException;
    if-eqz p2, :L5
    const/4 p2, -4
    goto :L9
  :L5
  .line 1126
    instance-of p2, p1, Ljava/lang/IllegalStateException;
    if-eqz p2, :L6
    const/4 p2, -5
    goto :L9
  :L6
  .line 1128
    instance-of p2, p1, Landroid/os/NetworkOnMainThreadException;
    if-eqz p2, :L7
    const/4 p2, -6
    goto :L9
  :L7
  .line 1130
    instance-of p2, p1, Ljava/lang/UnsupportedOperationException;
    if-eqz p2, :L8
    const/4 p2, -7
    goto :L9
  :L8
    const/4 p2, 0
  :L9
  .line 1133
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    if-nez p2, :L11
  .line 1135
    instance-of p2, p1, Ljava/lang/RuntimeException;
    if-eqz p2, :L10
  .line 1136
    check-cast p1, Ljava/lang/RuntimeException;
    throw p1
  :L10
  .line 1138
    new-instance p2, Ljava/lang/RuntimeException;
    invoke-direct { p2, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p2
  :L11
  .line 1140
    invoke-virtual { p1 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v1 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    if-eq p2, v0, :L12
    return-void
  :L12
  .line 1144
    check-cast p1, Landroid/os/Parcelable;
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeParcelable(Landroid/os/Parcelable;)V
    return-void
.end method

.method protected abstract writeFloat(F)V
.end method

.method public writeFloat(FI)V
  .registers 3
  .line 352
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 353
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeFloat(F)V
    return-void
.end method

.method protected writeFloatArray([F)V
  .registers 5
    if-eqz p1, :L2
  .line 738
    array-length v0, p1
  .line 739
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 741
    aget v2, p1, v1
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeFloat(F)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
  :L2
    const/4 p1, -1
  .line 744
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method public writeFloatArray([FI)V
  .registers 3
  .line 730
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 731
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeFloatArray([F)V
    return-void
.end method

.method protected abstract writeInt(I)V
.end method

.method public writeInt(II)V
  .registers 3
  .line 334
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 335
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method protected writeIntArray([I)V
  .registers 5
    if-eqz p1, :L2
  .line 650
    array-length v0, p1
  .line 651
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 653
    aget v2, p1, v1
    invoke-virtual { p0, v2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
  :L2
    const/4 p1, -1
  .line 656
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method public writeIntArray([II)V
  .registers 3
  .line 642
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 643
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeIntArray([I)V
    return-void
.end method

.method public writeList(Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/List<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
  .line 840
    invoke-direct { p0, p1, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeCollection(Ljava/util/Collection;I)V
    return-void
.end method

.method protected abstract writeLong(J)V
.end method

.method public writeLong(JI)V
  .registers 4
  .line 343
    invoke-virtual { p0, p3 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 344
    invoke-virtual { p0, p1, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeLong(J)V
    return-void
.end method

.method protected writeLongArray([J)V
  .registers 6
    if-eqz p1, :L2
  .line 694
    array-length v0, p1
  .line 695
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 697
    aget-wide v2, p1, v1
    invoke-virtual { p0, v2, v3 }, Landroidx/versionedparcelable/VersionedParcel;->writeLong(J)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
  :L2
    const/4 p1, -1
  .line 700
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method public writeLongArray([JI)V
  .registers 3
  .line 686
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 687
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeLongArray([J)V
    return-void
.end method

.method public writeMap(Ljava/util/Map;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Map<",
      "TK;TV;>;I)V"
    }
  .end annotation
  .registers 6
  .line 854
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
    if-nez p1, :L0
    const/4 p1, -1
  .line 856
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
  :L0
  .line 859
    invoke-interface { p1 }, Ljava/util/Map;->size()I
    move-result p2
  .line 860
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    if-nez p2, :L1
    return-void
  :L1
  .line 864
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
  .line 865
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 866
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 867
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    invoke-interface { p2, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 868
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 870
    invoke-direct { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeCollection(Ljava/util/Collection;)V
  .line 871
    invoke-direct { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeCollection(Ljava/util/Collection;)V
    return-void
.end method

.method protected writeNoException()V
  .registers 2
    const/4 v0, 0
  .line 1157
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
.end method

.method protected abstract writeParcelable(Landroid/os/Parcelable;)V
.end method

.method public writeParcelable(Landroid/os/Parcelable;I)V
  .registers 3
  .line 391
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 392
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeParcelable(Landroid/os/Parcelable;)V
    return-void
.end method

.method public writeSerializable(Ljava/io/Serializable;I)V
  .registers 3
  .line 1057
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 1058
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeSerializable(Ljava/io/Serializable;)V
    return-void
.end method

.method public writeSet(Ljava/util/Set;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Set<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
  .line 826
    invoke-direct { p0, p1, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeCollection(Ljava/util/Collection;I)V
    return-void
.end method

.method public writeSize(Landroid/util/Size;I)V
  .registers 3
  .line 514
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
    if-eqz p1, :L0
    const/4 p2, 1
    goto :L1
  :L0
    const/4 p2, 0
  :L1
  .line 515
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeBoolean(Z)V
    if-eqz p1, :L2
  .line 517
    invoke-virtual { p1 }, Landroid/util/Size;->getWidth()I
    move-result p2
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
  .line 518
    invoke-virtual { p1 }, Landroid/util/Size;->getHeight()I
    move-result p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
  :L2
    return-void
.end method

.method public writeSizeF(Landroid/util/SizeF;I)V
  .registers 3
  .line 528
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
    if-eqz p1, :L0
    const/4 p2, 1
    goto :L1
  :L0
    const/4 p2, 0
  :L1
  .line 529
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeBoolean(Z)V
    if-eqz p1, :L2
  .line 531
    invoke-virtual { p1 }, Landroid/util/SizeF;->getWidth()F
    move-result p2
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeFloat(F)V
  .line 532
    invoke-virtual { p1 }, Landroid/util/SizeF;->getHeight()F
    move-result p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeFloat(F)V
  :L2
    return-void
.end method

.method public writeSparseBooleanArray(Landroid/util/SparseBooleanArray;I)V
  .registers 5
  .line 539
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
    if-nez p1, :L0
    const/4 p1, -1
  .line 541
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    return-void
  :L0
  .line 544
    invoke-virtual { p1 }, Landroid/util/SparseBooleanArray;->size()I
    move-result p2
  .line 545
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
    const/4 v0, 0
  :L1
    if-ge v0, p2, :L2
  .line 548
    invoke-virtual { p1, v0 }, Landroid/util/SparseBooleanArray;->keyAt(I)I
    move-result v1
    invoke-virtual { p0, v1 }, Landroidx/versionedparcelable/VersionedParcel;->writeInt(I)V
  .line 549
    invoke-virtual { p1, v0 }, Landroid/util/SparseBooleanArray;->valueAt(I)Z
    move-result v1
    invoke-virtual { p0, v1 }, Landroidx/versionedparcelable/VersionedParcel;->writeBoolean(Z)V
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return-void
.end method

.method protected abstract writeString(Ljava/lang/String;)V
.end method

.method public writeString(Ljava/lang/String;I)V
  .registers 3
  .line 370
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 371
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    return-void
.end method

.method protected abstract writeStrongBinder(Landroid/os/IBinder;)V
.end method

.method public writeStrongBinder(Landroid/os/IBinder;I)V
  .registers 3
  .line 379
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 380
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeStrongBinder(Landroid/os/IBinder;)V
    return-void
.end method

.method protected abstract writeStrongInterface(Landroid/os/IInterface;)V
.end method

.method public writeStrongInterface(Landroid/os/IInterface;I)V
  .registers 3
  .line 276
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 277
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeStrongInterface(Landroid/os/IInterface;)V
    return-void
.end method

.method protected writeToParcel(Landroidx/versionedparcelable/VersionedParcelable;Landroidx/versionedparcelable/VersionedParcel;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(TT;",
      "Landroidx/versionedparcelable/VersionedParcel;",
      ")V"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L6
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L4
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 1586
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroidx/versionedparcelable/VersionedParcel;->getWriteMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 1587
    filled-new-array { p1, p2 }, [Ljava/lang/Object;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { v0, p2, p1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    move-exception p1
  .line 1598
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered ClassNotFoundException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L3
    move-exception p1
  .line 1596
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered NoSuchMethodException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L4
    move-exception p1
  .line 1591
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p2
    instance-of p2, p2, Ljava/lang/RuntimeException;
    if-eqz p2, :L5
  .line 1592
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p1
    check-cast p1, Ljava/lang/RuntimeException;
    throw p1
  :L5
  .line 1594
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered InvocationTargetException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L6
    move-exception p1
  .line 1589
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "VersionedParcel encountered IllegalAccessException"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method protected writeVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;)V
  .registers 3
    if-nez p1, :L0
    const/4 p1, 0
  .line 1029
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeString(Ljava/lang/String;)V
    return-void
  :L0
  .line 1032
    invoke-direct { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeVersionedParcelableCreator(Landroidx/versionedparcelable/VersionedParcelable;)V
  .line 1034
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcel;->createSubParcel()Landroidx/versionedparcelable/VersionedParcel;
    move-result-object v0
  .line 1035
    invoke-virtual { p0, p1, v0 }, Landroidx/versionedparcelable/VersionedParcel;->writeToParcel(Landroidx/versionedparcelable/VersionedParcelable;Landroidx/versionedparcelable/VersionedParcel;)V
  .line 1036
    invoke-virtual { v0 }, Landroidx/versionedparcelable/VersionedParcel;->closeField()V
    return-void
.end method

.method public writeVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;I)V
  .registers 3
  .line 1021
    invoke-virtual { p0, p2 }, Landroidx/versionedparcelable/VersionedParcel;->setOutputField(I)V
  .line 1022
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcel;->writeVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;)V
    return-void
.end method
