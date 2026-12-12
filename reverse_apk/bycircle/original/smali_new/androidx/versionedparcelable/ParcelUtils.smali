.class public Landroidx/versionedparcelable/ParcelUtils;
.super Ljava/lang/Object;
.source "ParcelUtils.java"

.field private final static INNER_BUNDLE_KEY:Ljava/lang/String; = "a"

.method private constructor <init>()V
  .registers 1
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static fromInputStream(Ljava/io/InputStream;)Landroidx/versionedparcelable/VersionedParcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(",
      "Ljava/io/InputStream;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 82
    new-instance v0, Landroidx/versionedparcelable/VersionedParcelStream;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Landroidx/versionedparcelable/VersionedParcelStream;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .line 83
    invoke-virtual { v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readVersionedParcelable()Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object p0
    return-object p0
.end method

.method public static fromParcelable(Landroid/os/Parcelable;)Landroidx/versionedparcelable/VersionedParcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(",
      "Landroid/os/Parcelable;",
      ")TT;"
    }
  .end annotation
  .registers 2
  .line 58
    instance-of v0, p0, Landroidx/versionedparcelable/ParcelImpl;
    if-eqz v0, :L0
  .line 61
    check-cast p0, Landroidx/versionedparcelable/ParcelImpl;
    invoke-virtual { p0 }, Landroidx/versionedparcelable/ParcelImpl;->getVersionedParcel()Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object p0
    return-object p0
  :L0
  .line 59
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "Invalid parcel"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static getVersionedParcelable(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/versionedparcelable/VersionedParcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(",
      "Landroid/os/Bundle;",
      "Ljava/lang/String;",
      ")TT;"
    }
  .end annotation
  .catch Ljava/lang/RuntimeException; { :L0 .. :L2 } :L3
  .registers 3
    const/4 v0, 0
  :L0
  .line 109
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object p0
    check-cast p0, Landroid/os/Bundle;
    if-nez p0, :L1
    return-object v0
  :L1
  .line 113
    const-class p1, Landroidx/versionedparcelable/ParcelUtils;
    invoke-virtual { p1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V
  .line 114
    const-string p1, "a"
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object p0
    invoke-static { p0 }, Landroidx/versionedparcelable/ParcelUtils;->fromParcelable(Landroid/os/Parcelable;)Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object p0
  :L2
    return-object p0
  :L3
    return-object v0
.end method

.method public static getVersionedParcelableList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">(",
      "Landroid/os/Bundle;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .catch Ljava/lang/RuntimeException; { :L0 .. :L2 } :L4
  .registers 3
  .line 144
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L0
  .line 146
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object p0
    check-cast p0, Landroid/os/Bundle;
  .line 147
    const-class p1, Landroidx/versionedparcelable/ParcelUtils;
    invoke-virtual { p1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V
  .line 148
    const-string p1, "a"
  .line 149
    invoke-virtual { p0, p1 }, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object p0
  .line 150
    invoke-virtual { p0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/os/Parcelable;
  .line 151
    invoke-static { p1 }, Landroidx/versionedparcelable/ParcelUtils;->fromParcelable(Landroid/os/Parcelable;)Landroidx/versionedparcelable/VersionedParcelable;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
    return-object v0
  :L4
    const/4 p0, 0
    return-object p0
.end method

.method public static putVersionedParcelable(Landroid/os/Bundle;Ljava/lang/String;Landroidx/versionedparcelable/VersionedParcelable;)V
  .registers 5
    if-nez p2, :L0
    return-void
  :L0
  .line 94
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
  .line 95
    const-string v1, "a"
    invoke-static { p2 }, Landroidx/versionedparcelable/ParcelUtils;->toParcelable(Landroidx/versionedparcelable/VersionedParcelable;)Landroid/os/Parcelable;
    move-result-object p2
    invoke-virtual { v0, v1, p2 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
  .line 96
    invoke-virtual { p0, p1, v0 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    return-void
.end method

.method public static putVersionedParcelableList(Landroid/os/Bundle;Ljava/lang/String;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/Bundle;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "+",
      "Landroidx/versionedparcelable/VersionedParcelable;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 126
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
  .line 127
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 128
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/versionedparcelable/VersionedParcelable;
  .line 129
    invoke-static { v2 }, Landroidx/versionedparcelable/ParcelUtils;->toParcelable(Landroidx/versionedparcelable/VersionedParcelable;)Landroid/os/Parcelable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 131
    const-string p2, "a"
    invoke-virtual { v0, p2, v1 }, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V
  .line 132
    invoke-virtual { p0, p1, v0 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    return-void
.end method

.method public static toOutputStream(Landroidx/versionedparcelable/VersionedParcelable;Ljava/io/OutputStream;)V
  .registers 4
  .line 70
    new-instance v0, Landroidx/versionedparcelable/VersionedParcelStream;
    const/4 v1, 0
    invoke-direct { v0, v1, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .line 71
    invoke-virtual { v0, p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeVersionedParcelable(Landroidx/versionedparcelable/VersionedParcelable;)V
  .line 72
    invoke-virtual { v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->closeField()V
    return-void
.end method

.method public static toParcelable(Landroidx/versionedparcelable/VersionedParcelable;)Landroid/os/Parcelable;
  .registers 2
  .line 48
    new-instance v0, Landroidx/versionedparcelable/ParcelImpl;
    invoke-direct { v0, p0 }, Landroidx/versionedparcelable/ParcelImpl;-><init>(Landroidx/versionedparcelable/VersionedParcelable;)V
    return-object v0
.end method
