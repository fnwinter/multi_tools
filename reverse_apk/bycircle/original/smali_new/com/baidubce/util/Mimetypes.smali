.class public Lcom/baidubce/util/Mimetypes;
.super Ljava/lang/Object;
.source "Mimetypes.java"

.field public final static MIMETYPE_OCTET_STREAM:Ljava/lang/String; = "application/octet-stream"

.field private static mimetypes:Lcom/baidubce/util/Mimetypes;

.field private extensionToMimetypeMap:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 55
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/util/Mimetypes;->extensionToMimetypeMap:Ljava/util/HashMap;
    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/baidubce/util/Mimetypes;
  .catchall { :L0 .. :L1 } :L26
  .catchall { :L2 .. :L3 } :L26
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L11
  .catchall { :L3 .. :L4 } :L10
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catchall { :L4 .. :L5 } :L26
  .catchall { :L7 .. :L9 } :L26
  .catchall { :L12 .. :L13 } :L10
  .catch Ljava/io/IOException; { :L13 .. :L14 } :L15
  .catchall { :L13 .. :L14 } :L26
  .catchall { :L16 .. :L17 } :L26
  .catch Ljava/io/IOException; { :L18 .. :L19 } :L20
  .catchall { :L18 .. :L19 } :L26
  .catchall { :L21 .. :L25 } :L26
  .catchall { :L27 .. :L28 } :L26
  .registers 4
    const-class v0, Lcom/baidubce/util/Mimetypes;
    monitor-enter v0
  :L0
  .line 62
    sget-object v1, Lcom/baidubce/util/Mimetypes;->mimetypes:Lcom/baidubce/util/Mimetypes;
  :L1
    if-eqz v1, :L2
  .line 63
    monitor-exit v0
    return-object v1
  :L2
  .line 66
    new-instance v1, Lcom/baidubce/util/Mimetypes;
    invoke-direct { v1 }, Lcom/baidubce/util/Mimetypes;-><init>()V
    sput-object v1, Lcom/baidubce/util/Mimetypes;->mimetypes:Lcom/baidubce/util/Mimetypes;
  .line 67
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const-string v2, "/mime.types"
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v1
    if-eqz v1, :L23
  .line 69
    const-string v2, "Loading mime types from file in the classpath: mime.types"
    invoke-static { v2 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;)V
  :L3
  .line 71
    sget-object v2, Lcom/baidubce/util/Mimetypes;->mimetypes:Lcom/baidubce/util/Mimetypes;
    invoke-virtual { v2, v1 }, Lcom/baidubce/util/Mimetypes;->loadAndReplaceMimetypes(Ljava/io/InputStream;)V
  :L4
  .line 76
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L5
    goto :L24
  :L6
    move-exception v1
  :L7
  .line 78
    const-string v2, ""
  :L8
    invoke-static { v2, v1 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L9
    goto :L24
  :L10
    move-exception v2
    goto :L18
  :L11
    move-exception v2
  :L12
  .line 73
    const-string v3, "Failed to load mime types from file in the classpath: mime.types"
    invoke-static { v3, v2 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L13
  .line 76
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L14
    goto :L24
  :L15
    move-exception v1
  :L16
  .line 78
    const-string v2, ""
  :L17
    goto :L8
  :L18
  .line 76
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L19
    goto :L22
  :L20
    move-exception v1
  :L21
  .line 78
    const-string v3, ""
    invoke-static { v3, v1 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L22
  .line 79
    throw v2
  :L23
  .line 82
    const-string v1, "Unable to find 'mime.types' file in classpath"
    invoke-static { v1 }, Lcom/baidubce/util/BLog;->warn(Ljava/lang/String;)V
  :L24
  .line 84
    sget-object v1, Lcom/baidubce/util/Mimetypes;->mimetypes:Lcom/baidubce/util/Mimetypes;
  :L25
    monitor-exit v0
    return-object v1
  :L26
    move-exception v1
  :L27
    monitor-exit v0
  :L28
    throw v1
.end method

.method public getMimetype(Ljava/io/File;)Ljava/lang/String;
  .registers 2
  .line 166
    invoke-virtual { p1 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidubce/util/Mimetypes;->getMimetype(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getMimetype(Ljava/lang/String;)Ljava/lang/String;
  .registers 5
  .line 134
    const-string v0, "."
    invoke-virtual { p1, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    if-lez v0, :L1
    add-int/lit8 v0, v0, 1
  .line 135
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    if-ge v0, v1, :L1
  .line 136
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p1
  .line 137
    iget-object v0, p0, Lcom/baidubce/util/Mimetypes;->extensionToMimetypeMap:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 138
    iget-object v0, p0, Lcom/baidubce/util/Mimetypes;->extensionToMimetypeMap:Ljava/util/HashMap;
    invoke-virtual { v0, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 139
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Recognised extension '"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "', mimetype is: '"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "'"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;)V
    return-object v0
  :L0
  .line 142
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Extension '"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "' is unrecognized in mime type listing, using default mime type: 'application/octet-stream'"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;)V
    goto :L2
  :L1
  .line 146
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "File name has no extension, mime type cannot be recognised for: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;)V
  :L2
  .line 148
    const-string p1, "application/octet-stream"
    return-object p1
.end method

.method public loadAndReplaceMimetypes(Ljava/io/InputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 96
    new-instance v0, Ljava/io/BufferedReader;
    new-instance v1, Ljava/io/InputStreamReader;
    invoke-direct { v1, p1 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { v0, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L0
  .line 99
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L3
  .line 100
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
  .line 102
    const-string v1, "#"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L0
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :L0
  .line 103
    new-instance v1, Ljava/util/StringTokenizer;
    const-string v2, " \t"
    invoke-direct { v1, p1, v2 }, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 104
    invoke-virtual { v1 }, Ljava/util/StringTokenizer;->countTokens()I
    move-result v2
    const/4 v3, 1
    const-string v4, "'"
    if-le v2, v3, :L2
  .line 105
    invoke-virtual { v1 }, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    move-result-object p1
  :L1
  .line 106
    invoke-virtual { v1 }, Ljava/util/StringTokenizer;->hasMoreTokens()Z
    move-result v2
    if-eqz v2, :L0
  .line 107
    invoke-virtual { v1 }, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    move-result-object v2
  .line 108
    iget-object v3, p0, Lcom/baidubce/util/Mimetypes;->extensionToMimetypeMap:Ljava/util/HashMap;
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v5, p1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 109
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v5, "Setting mime type for extension '"
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "' to '"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;)V
    goto :L1
  :L2
  .line 113
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Ignoring mimetype with no associated file extensions: '"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;)V
    goto :L0
  :L3
    return-void
.end method
