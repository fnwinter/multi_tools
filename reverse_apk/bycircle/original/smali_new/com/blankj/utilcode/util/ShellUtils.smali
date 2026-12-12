.class public final Lcom/blankj/utilcode/util/ShellUtils;
.super Ljava/lang/Object;
.source "ShellUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  }
.end annotation

.field private final static LINE_SEP:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 21
    const-string v0, "line.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/ShellUtils;->LINE_SEP:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static execCmd(Ljava/lang/String;Ljava/util/List;Z)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;Z)",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;"
    }
  .end annotation
  .registers 6
    const/4 v0, 1
  .line 145
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    aput-object p0, v1, v2
    if-nez p1, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 146
    new-array p0, v2, [Ljava/lang/String;
    invoke-interface { p1, p0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
  .line 145
    invoke-static { v1, p0, p2, v0 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/lang/String;Ljava/util/List;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;ZZ)",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;"
    }
  .end annotation
  .registers 6
    const/4 v0, 1
  .line 217
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p0, v0, v1
    if-nez p1, :L0
    const/4 p0, 0
    goto :L1
  :L0
    new-array p0, v1, [Ljava/lang/String;
    invoke-interface { p1, p0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
    invoke-static { v0, p0, p2, p3 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/lang/String;Z)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .registers 5
    const/4 v0, 1
  .line 133
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    aput-object p0, v1, v2
    invoke-static { v1, p1, v0 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .registers 5
    const/4 v0, 1
  .line 201
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .registers 6
    const/4 v0, 1
  .line 235
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/util/List;Ljava/util/List;Z)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;Z)",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;"
    }
  .end annotation
  .registers 6
    const/4 v0, 0
    const/4 v1, 0
    if-nez p0, :L0
    move-object p0, v0
    goto :L1
  :L0
  .line 173
    new-array v2, v1, [Ljava/lang/String;
    invoke-interface { p0, v2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
    if-nez p1, :L2
    goto :L3
  :L2
  .line 174
    new-array v0, v1, [Ljava/lang/String;
    invoke-interface { p1, v0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    move-object v0, p1
    check-cast v0, [Ljava/lang/String;
  :L3
    const/4 p1, 1
  .line 173
    invoke-static { p0, v0, p2, p1 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/util/List;Z)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;Z)",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;"
    }
  .end annotation
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    const/4 v0, 0
  .line 159
    new-array v0, v0, [Ljava/lang/String;
    invoke-interface { p0, v0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
    const/4 v0, 1
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd(Ljava/util/List;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;ZZ)",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;"
    }
  .end annotation
  .registers 4
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    const/4 v0, 0
  .line 249
    new-array v0, v0, [Ljava/lang/String;
    invoke-interface { p0, v0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd([Ljava/lang/String;Z)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .registers 3
    const/4 v0, 1
  .line 187
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd([Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .registers 4
    const/4 v0, 0
  .line 265
    invoke-static { p0, v0, p1, p2 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmd([Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    move-result-object p0
    return-object p0
.end method

.method public static execCmd([Ljava/lang/String;[Ljava/lang/String;ZZ)Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
  .catch Ljava/lang/Exception; { :L1 .. :L4 } :L46
  .catchall { :L1 .. :L4 } :L44
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L43
  .catchall { :L4 .. :L5 } :L42
  .catch Ljava/lang/Exception; { :L5 .. :L10 } :L41
  .catchall { :L5 .. :L10 } :L39
  .catch Ljava/lang/Exception; { :L10 .. :L11 } :L25
  .catchall { :L10 .. :L11 } :L39
  .catch Ljava/lang/Exception; { :L11 .. :L12 } :L23
  .catchall { :L11 .. :L12 } :L39
  .catch Ljava/lang/Exception; { :L12 .. :L13 } :L22
  .catchall { :L12 .. :L13 } :L21
  .catch Ljava/lang/Exception; { :L13 .. :L17 } :L20
  .catchall { :L13 .. :L17 } :L19
  .catch Ljava/io/IOException; { :L27 .. :L28 } :L29
  .catch Ljava/io/IOException; { :L31 .. :L32 } :L33
  .catch Ljava/io/IOException; { :L35 .. :L36 } :L37
  .catchall { :L48 .. :L49 } :L68
  .catch Ljava/io/IOException; { :L50 .. :L51 } :L52
  .catch Ljava/io/IOException; { :L54 .. :L55 } :L56
  .catch Ljava/io/IOException; { :L58 .. :L59 } :L60
  .catch Ljava/io/IOException; { :L70 .. :L71 } :L72
  .catch Ljava/io/IOException; { :L74 .. :L75 } :L76
  .catch Ljava/io/IOException; { :L78 .. :L79 } :L80
  .registers 12
  .line 285
    const-string v0, "UTF-8"
  .line 286
    const-string v1, ""
    const/4 v2, -1
    if-eqz p0, :L83
    array-length v3, p0
    if-nez v3, :L0
    goto/16 :L83
  :L0
    const/4 v3, 0
  :L1
  .line 296
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v4
    if-eqz p2, :L2
    const-string p2, "su"
    goto :L3
  :L2
    const-string p2, "sh"
  :L3
    invoke-virtual { v4, p2, p1, v3 }, Ljava/lang/Runtime;->exec(Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    move-result-object p1
  :L4
  .line 297
    new-instance p2, Ljava/io/DataOutputStream;
    invoke-virtual { p1 }, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;
    move-result-object v4
    invoke-direct { p2, v4 }, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L5
  .line 298
    array-length v4, p0
    const/4 v5, 0
  :L6
    if-ge v5, v4, :L9
    aget-object v6, p0, v5
    if-nez v6, :L7
    goto :L8
  :L7
  .line 300
    invoke-virtual { v6 }, Ljava/lang/String;->getBytes()[B
    move-result-object v6
    invoke-virtual { p2, v6 }, Ljava/io/DataOutputStream;->write([B)V
  .line 301
    sget-object v6, Lcom/blankj/utilcode/util/ShellUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p2, v6 }, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
  .line 302
    invoke-virtual { p2 }, Ljava/io/DataOutputStream;->flush()V
  :L8
    add-int/lit8 v5, v5, 1
    goto :L6
  :L9
  .line 304
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "exit"
    invoke-virtual { p0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sget-object v4, Lcom/blankj/utilcode/util/ShellUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
  .line 305
    invoke-virtual { p2 }, Ljava/io/DataOutputStream;->flush()V
  .line 306
    invoke-virtual { p1 }, Ljava/lang/Process;->waitFor()I
    move-result v2
    if-eqz p3, :L26
  .line 308
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
  :L10
  .line 309
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
  :L11
  .line 310
    new-instance v4, Ljava/io/BufferedReader;
    new-instance v5, Ljava/io/InputStreamReader;
  .line 311
    invoke-virtual { p1 }, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v6
    invoke-direct { v5, v6, v0 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    invoke-direct { v4, v5 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L12
  .line 313
    new-instance v5, Ljava/io/BufferedReader;
    new-instance v6, Ljava/io/InputStreamReader;
  .line 314
    invoke-virtual { p1 }, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;
    move-result-object v7
    invoke-direct { v6, v7, v0 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    invoke-direct { v5, v6 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L13
  .line 317
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L15
  .line 318
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L14
  .line 319
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L15
  .line 320
    sget-object v3, Lcom/blankj/utilcode/util/ShellUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L15
  .line 323
    invoke-virtual { v5 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L18
  .line 324
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L16
  .line 325
    invoke-virtual { v5 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L18
  .line 326
    sget-object v3, Lcom/blankj/utilcode/util/ShellUtils;->LINE_SEP:Ljava/lang/String;
    invoke-virtual { p3, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L17
    goto :L16
  :L18
    move-object v3, v4
    goto :L27
  :L19
    move-exception p0
    goto :L40
  :L20
    move-exception v0
    goto :L24
  :L21
    move-exception p0
    move-object v5, v3
    goto :L40
  :L22
    move-exception v0
    move-object v5, v3
    goto :L24
  :L23
    move-exception v0
    move-object v4, v3
    move-object v5, v4
  :L24
    move-object v3, p2
    move-object p2, p0
    move-object p0, v0
    goto/16 :L48
  :L25
    move-exception p3
    move-object v4, v3
    move-object v5, v4
    move-object v3, p2
    move-object p2, p0
    move-object p0, p3
    move-object p3, v5
    goto/16 :L48
  :L26
    move-object p0, v3
    move-object p3, p0
    move-object v5, p3
  :L27
  .line 335
    invoke-virtual { p2 }, Ljava/io/DataOutputStream;->close()V
  :L28
    goto :L30
  :L29
    move-exception p2
  .line 338
    invoke-virtual { p2 }, Ljava/io/IOException;->printStackTrace()V
  :L30
    if-eqz v3, :L34
  :L31
  .line 342
    invoke-virtual { v3 }, Ljava/io/BufferedReader;->close()V
  :L32
    goto :L34
  :L33
    move-exception p2
  .line 345
    invoke-virtual { p2 }, Ljava/io/IOException;->printStackTrace()V
  :L34
    if-eqz v5, :L38
  :L35
  .line 349
    invoke-virtual { v5 }, Ljava/io/BufferedReader;->close()V
  :L36
    goto :L38
  :L37
    move-exception p2
  .line 352
    invoke-virtual { p2 }, Ljava/io/IOException;->printStackTrace()V
  :L38
    if-eqz p1, :L63
  .line 355
    invoke-virtual { p1 }, Ljava/lang/Process;->destroy()V
    goto/16 :L63
  :L39
    move-exception p0
    move-object v4, v3
    move-object v5, v4
  :L40
    move-object v3, p2
    goto/16 :L69
  :L41
    move-exception p0
    move-object p3, v3
    move-object v4, p3
    move-object v5, v4
    move-object v3, p2
    move-object p2, v5
    goto :L48
  :L42
    move-exception p0
    move-object v4, v3
    goto :L45
  :L43
    move-exception p0
    move-object p2, v3
    goto :L47
  :L44
    move-exception p0
    move-object p1, v3
    move-object v4, p1
  :L45
    move-object v5, v4
    goto :L69
  :L46
    move-exception p0
    move-object p1, v3
    move-object p2, p1
  :L47
    move-object p3, p2
    move-object v4, p3
    move-object v5, v4
  :L48
  .line 331
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L49
    if-eqz v3, :L53
  :L50
  .line 335
    invoke-virtual { v3 }, Ljava/io/DataOutputStream;->close()V
  :L51
    goto :L53
  :L52
    move-exception p0
  .line 338
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L53
    if-eqz v4, :L57
  :L54
  .line 342
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->close()V
  :L55
    goto :L57
  :L56
    move-exception p0
  .line 345
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L57
    if-eqz v5, :L61
  :L58
  .line 349
    invoke-virtual { v5 }, Ljava/io/BufferedReader;->close()V
  :L59
    goto :L61
  :L60
    move-exception p0
  .line 352
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L61
    if-eqz p1, :L62
  .line 355
    invoke-virtual { p1 }, Ljava/lang/Process;->destroy()V
  :L62
    move-object p0, p2
  :L63
  .line 358
    new-instance p1, Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    if-nez p0, :L64
    move-object p0, v1
    goto :L65
  :L64
  .line 360
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L65
    if-nez p3, :L66
    goto :L67
  :L66
  .line 361
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L67
    invoke-direct { p1, v2, p0, v1 }, Lcom/blankj/utilcode/util/ShellUtils$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    return-object p1
  :L68
    move-exception p0
  :L69
    if-eqz v3, :L73
  :L70
  .line 335
    invoke-virtual { v3 }, Ljava/io/DataOutputStream;->close()V
  :L71
    goto :L73
  :L72
    move-exception p2
  .line 338
    invoke-virtual { p2 }, Ljava/io/IOException;->printStackTrace()V
  :L73
    if-eqz v4, :L77
  :L74
  .line 342
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->close()V
  :L75
    goto :L77
  :L76
    move-exception p2
  .line 345
    invoke-virtual { p2 }, Ljava/io/IOException;->printStackTrace()V
  :L77
    if-eqz v5, :L81
  :L78
  .line 349
    invoke-virtual { v5 }, Ljava/io/BufferedReader;->close()V
  :L79
    goto :L81
  :L80
    move-exception p2
  .line 352
    invoke-virtual { p2 }, Ljava/io/IOException;->printStackTrace()V
  :L81
    if-eqz p1, :L82
  .line 355
    invoke-virtual { p1 }, Ljava/lang/Process;->destroy()V
  :L82
  .line 357
    throw p0
  :L83
  .line 287
    new-instance p0, Lcom/blankj/utilcode/util/ShellUtils$CommandResult;
    invoke-direct { p0, v2, v1, v1 }, Lcom/blankj/utilcode/util/ShellUtils$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    return-object p0
.end method

.method public static execCmdAsync(Ljava/lang/String;ZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Z",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;)",
      "Lcom/blankj/utilcode/util/Utils$Task<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;"
    }
  .end annotation
  .registers 6
    const/4 v0, 1
  .line 38
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    aput-object p0, v1, v2
    invoke-static { v1, p1, v0, p2 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmdAsync([Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
    move-result-object p0
    return-object p0
.end method

.method public static execCmdAsync(Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "ZZ",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;)",
      "Lcom/blankj/utilcode/util/Utils$Task<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;"
    }
  .end annotation
  .registers 6
    const/4 v0, 1
  .line 82
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmdAsync([Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
    move-result-object p0
    return-object p0
.end method

.method public static execCmdAsync(Ljava/util/List;ZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;Z",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;)",
      "Lcom/blankj/utilcode/util/Utils$Task<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;"
    }
  .end annotation
  .registers 4
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    const/4 v0, 0
  .line 52
    new-array v0, v0, [Ljava/lang/String;
    invoke-interface { p0, v0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
    const/4 v0, 1
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmdAsync([Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
    move-result-object p0
    return-object p0
.end method

.method public static execCmdAsync(Ljava/util/List;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;ZZ",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;)",
      "Lcom/blankj/utilcode/util/Utils$Task<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;"
    }
  .end annotation
  .registers 5
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    const/4 v0, 0
  .line 98
    new-array v0, v0, [Ljava/lang/String;
    invoke-interface { p0, v0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
  :L1
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmdAsync([Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
    move-result-object p0
    return-object p0
.end method

.method public static execCmdAsync([Ljava/lang/String;ZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/String;",
      "Z",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;)",
      "Lcom/blankj/utilcode/util/Utils$Task<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 66
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/ShellUtils;->execCmdAsync([Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
    move-result-object p0
    return-object p0
.end method

.method public static execCmdAsync([Ljava/lang/String;ZZLcom/blankj/utilcode/util/Utils$Consumer;)Lcom/blankj/utilcode/util/Utils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/String;",
      "ZZ",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;)",
      "Lcom/blankj/utilcode/util/Utils$Task<",
      "Lcom/blankj/utilcode/util/ShellUtils$CommandResult;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 117
    new-instance v0, Lcom/blankj/utilcode/util/ShellUtils$1;
    invoke-direct { v0, p3, p0, p1, p2 }, Lcom/blankj/utilcode/util/ShellUtils$1;-><init>(Lcom/blankj/utilcode/util/Utils$Consumer;[Ljava/lang/String;ZZ)V
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->doAsync(Lcom/blankj/utilcode/util/Utils$Task;)Lcom/blankj/utilcode/util/Utils$Task;
    move-result-object p0
    return-object p0
.end method
