.class public Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;
.super Ljava/lang/Object;
.implements Ljava/io/Serializable;
.source "SerializableCookie.java"

.field private static NON_VALID_EXPIRES_AT:J = -1L

.field private final static TAG:Ljava/lang/String; = "SerializableCookie"

.field private final static serialVersionUID:J = -8594045714036645534L

.field private transient cookie:Lokhttp3/Cookie;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static byteArrayToHexString([B)Ljava/lang/String;
  .registers 6
  .line 72
    new-instance v0, Ljava/lang/StringBuilder;
    array-length v1, p0
    mul-int/lit8 v1, v1, 2
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 73
    array-length v1, p0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 255
    const/16 v4, 16
    if-ge v3, v4, :L1
    const/16 v4, 48
  .line 76
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 78
    invoke-static { v3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 80
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static hexStringToByteArray(Ljava/lang/String;)[B
  .registers 8
  .line 117
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 118
    div-int/lit8 v1, v0, 2
    new-array v1, v1, [B
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L1
  .line 120
    div-int/lit8 v3, v2, 2
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 16
    invoke-static { v4, v5 }, Ljava/lang/Character;->digit(CI)I
    move-result v4
    shl-int/lit8 v4, v4, 4
    add-int/lit8 v6, v2, 1
  .line 121
    invoke-virtual { p0, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    invoke-static { v6, v5 }, Ljava/lang/Character;->digit(CI)I
    move-result v5
    add-int/2addr v4, v5
    int-to-byte v4, v4
    aput-byte v4, v1, v3
    add-int/lit8 v2, v2, 2
    goto :L0
  :L1
    return-object v1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/ClassNotFoundException;
    }
  .end annotation
  .registers 7
  .line 140
    new-instance v0, Lokhttp3/Cookie$Builder;
    invoke-direct { v0 }, Lokhttp3/Cookie$Builder;-><init>()V
  .line 142
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lokhttp3/Cookie$Builder;->name(Ljava/lang/String;)Lokhttp3/Cookie$Builder;
  .line 144
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lokhttp3/Cookie$Builder;->value(Ljava/lang/String;)Lokhttp3/Cookie$Builder;
  .line 146
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readLong()J
    move-result-wide v1
  .line 147
    sget-wide v3, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->NON_VALID_EXPIRES_AT:J
    cmp-long v3, v1, v3
    if-eqz v3, :L0
  .line 148
    invoke-virtual { v0, v1, v2 }, Lokhttp3/Cookie$Builder;->expiresAt(J)Lokhttp3/Cookie$Builder;
  :L0
  .line 151
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 152
    invoke-virtual { v0, v1 }, Lokhttp3/Cookie$Builder;->domain(Ljava/lang/String;)Lokhttp3/Cookie$Builder;
  .line 154
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v0, v2 }, Lokhttp3/Cookie$Builder;->path(Ljava/lang/String;)Lokhttp3/Cookie$Builder;
  .line 156
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readBoolean()Z
    move-result v2
    if-eqz v2, :L1
  .line 157
    invoke-virtual { v0 }, Lokhttp3/Cookie$Builder;->secure()Lokhttp3/Cookie$Builder;
  :L1
  .line 159
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readBoolean()Z
    move-result v2
    if-eqz v2, :L2
  .line 160
    invoke-virtual { v0 }, Lokhttp3/Cookie$Builder;->httpOnly()Lokhttp3/Cookie$Builder;
  :L2
  .line 162
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readBoolean()Z
    move-result p1
    if-eqz p1, :L3
  .line 163
    invoke-virtual { v0, v1 }, Lokhttp3/Cookie$Builder;->hostOnlyDomain(Ljava/lang/String;)Lokhttp3/Cookie$Builder;
  :L3
  .line 165
    invoke-virtual { v0 }, Lokhttp3/Cookie$Builder;->build()Lokhttp3/Cookie;
    move-result-object p1
    iput-object p1, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 129
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->name()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  .line 130
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->value()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  .line 131
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->persistent()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->expiresAt()J
    move-result-wide v0
    goto :L1
  :L0
    sget-wide v0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->NON_VALID_EXPIRES_AT:J
  :L1
    invoke-virtual { p1, v0, v1 }, Ljava/io/ObjectOutputStream;->writeLong(J)V
  .line 132
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->domain()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  .line 133
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->path()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  .line 134
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->secure()Z
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeBoolean(Z)V
  .line 135
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->httpOnly()Z
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeBoolean(Z)V
  .line 136
    iget-object v0, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
    invoke-virtual { v0 }, Lokhttp3/Cookie;->hostOnly()Z
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/io/ObjectOutputStream;->writeBoolean(Z)V
    return-void
.end method

.method public decode(Ljava/lang/String;)Lokhttp3/Cookie;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L13
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L8
  .catchall { :L0 .. :L1 } :L7
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L6
  .catch Ljava/lang/ClassNotFoundException; { :L1 .. :L2 } :L5
  .catchall { :L1 .. :L2 } :L18
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catchall { :L9 .. :L10 } :L18
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L4
  .catchall { :L14 .. :L15 } :L18
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L4
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .registers 7
  .line 85
    const-string v0, "Stream not closed in decodeCookie"
    invoke-static { p1 }, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->hexStringToByteArray(Ljava/lang/String;)[B
    move-result-object p1
  .line 86
    new-instance v1, Ljava/io/ByteArrayInputStream;
    invoke-direct { v1, p1 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    const/4 p1, 0
  :L0
  .line 92
    new-instance v2, Ljava/io/ObjectInputStream;
    invoke-direct { v2, v1 }, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
  .line 93
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;
    iget-object p1, v1, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
  :L2
  .line 101
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->close()V
  :L3
    goto :L17
  :L4
    move-exception v1
  .line 103
    sget-object v2, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    invoke-static { v2, v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L17
  :L5
    move-exception v1
    goto :L9
  :L6
    move-exception v1
    goto :L14
  :L7
    move-exception v1
    move-object v2, p1
    move-object p1, v1
    goto :L19
  :L8
    move-exception v1
    move-object v2, p1
  :L9
  .line 97
    sget-object v3, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    const-string v4, "ClassNotFoundException in decodeCookie"
    invoke-static { v3, v4, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L10
    if-eqz v2, :L17
  :L11
  .line 101
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->close()V
  :L12
    goto :L17
  :L13
    move-exception v1
    move-object v2, p1
  :L14
  .line 95
    sget-object v3, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    const-string v4, "IOException in decodeCookie"
    invoke-static { v3, v4, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L15
    if-eqz v2, :L17
  :L16
  .line 101
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->close()V
  :L17
    return-object p1
  :L18
    move-exception p1
  :L19
    if-eqz v2, :L23
  :L20
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->close()V
  :L21
    goto :L23
  :L22
    move-exception v1
  .line 103
    sget-object v2, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    invoke-static { v2, v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L23
  .line 106
    throw p1
.end method

.method public encode(Lokhttp3/Cookie;)Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L8
  .catchall { :L0 .. :L1 } :L7
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L6
  .catchall { :L1 .. :L2 } :L15
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catchall { :L9 .. :L10 } :L15
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catch Ljava/io/IOException; { :L17 .. :L18 } :L19
  .registers 7
  .line 38
    const-string v0, "Stream not closed in encodeCookie"
    iput-object p1, p0, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->cookie:Lokhttp3/Cookie;
  .line 40
    new-instance p1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { p1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/4 v1, 0
  :L0
  .line 44
    new-instance v2, Ljava/io/ObjectOutputStream;
    invoke-direct { v2, p1 }, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L1
  .line 45
    invoke-virtual { v2, p0 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  :L2
  .line 53
    invoke-virtual { v2 }, Ljava/io/ObjectOutputStream;->close()V
  :L3
    goto :L5
  :L4
    move-exception v1
  .line 55
    sget-object v2, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    invoke-static { v2, v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L5
  .line 60
    invoke-virtual { p1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    invoke-static { p1 }, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->byteArrayToHexString([B)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L6
    move-exception p1
    goto :L9
  :L7
    move-exception p1
    goto :L16
  :L8
    move-exception p1
    move-object v2, v1
  :L9
  .line 47
    sget-object v3, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    const-string v4, "IOException in encodeCookie"
    invoke-static { v3, v4, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L10
    if-eqz v2, :L14
  :L11
  .line 53
    invoke-virtual { v2 }, Ljava/io/ObjectOutputStream;->close()V
  :L12
    goto :L14
  :L13
    move-exception p1
  .line 55
    sget-object v2, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    invoke-static { v2, v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L14
    return-object v1
  :L15
    move-exception p1
    move-object v1, v2
  :L16
    if-eqz v1, :L20
  :L17
  .line 53
    invoke-virtual { v1 }, Ljava/io/ObjectOutputStream;->close()V
  :L18
    goto :L20
  :L19
    move-exception v1
  .line 55
    sget-object v2, Lcom/franmontiel/persistentcookiejar/persistence/SerializableCookie;->TAG:Ljava/lang/String;
    invoke-static { v2, v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L20
  .line 58
    throw p1
.end method
