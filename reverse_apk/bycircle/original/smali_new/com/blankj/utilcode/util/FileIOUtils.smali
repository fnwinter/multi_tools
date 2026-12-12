.class public final Lcom/blankj/utilcode/util/FileIOUtils;
.super Ljava/lang/Object;
.source "FileIOUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;
  }
.end annotation

.field private static sBufferSize:I = 524288

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static readFile2BytesByChannel(Ljava/io/File;)[B
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L17
  .catchall { :L0 .. :L1 } :L16
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L15
  .catchall { :L2 .. :L3 } :L24
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L8 .. :L10 } :L15
  .catchall { :L8 .. :L10 } :L24
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catchall { :L18 .. :L19 } :L24
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .catch Ljava/io/IOException; { :L26 .. :L27 } :L28
  .registers 5
  .line 867
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isFileExists(Ljava/io/File;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 870
    new-instance v0, Ljava/io/RandomAccessFile;
    const-string v2, "r"
    invoke-direct { v0, p0, v2 }, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object p0
  :L1
    if-nez p0, :L8
  :L2
  .line 872
    const-string v0, "FileIOUtils"
    const-string v2, "fc is null."
    invoke-static { v0, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0
  .line 873
    new-array v0, v0, [B
  :L3
    if-eqz p0, :L7
  :L4
  .line 886
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->close()V
  :L5
    return-object v0
  :L6
    move-exception p0
  .line 889
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L7
    return-object v0
  :L8
  .line 875
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v2
    long-to-int v0, v2
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
  :L9
  .line 877
    invoke-virtual { p0, v0 }, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I
    move-result v2
    if-gtz v2, :L9
  .line 879
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object v0
  :L10
    if-eqz p0, :L14
  :L11
  .line 886
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->close()V
  :L12
    return-object v0
  :L13
    move-exception p0
  .line 889
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L14
    return-object v0
  :L15
    move-exception v0
    goto :L18
  :L16
    move-exception v0
    goto :L25
  :L17
    move-exception v0
    move-object p0, v1
  :L18
  .line 881
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L19
    if-eqz p0, :L23
  :L20
  .line 886
    invoke-virtual { p0 }, Ljava/nio/channels/FileChannel;->close()V
  :L21
    goto :L23
  :L22
    move-exception p0
  .line 889
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L23
    return-object v1
  :L24
    move-exception v0
    move-object v1, p0
  :L25
    if-eqz v1, :L29
  :L26
  .line 886
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  :L27
    goto :L29
  :L28
    move-exception p0
  .line 889
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L29
  .line 891
    throw v0
.end method

.method public static readFile2BytesByChannel(Ljava/lang/String;)[B
  .registers 1
  .line 857
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2BytesByChannel(Ljava/io/File;)[B
    move-result-object p0
    return-object p0
.end method

.method public static readFile2BytesByMap(Ljava/io/File;)[B
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L16
  .catchall { :L0 .. :L1 } :L15
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L14
  .catchall { :L2 .. :L3 } :L23
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L14
  .catchall { :L8 .. :L9 } :L23
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L12
  .catchall { :L17 .. :L18 } :L23
  .catch Ljava/io/IOException; { :L19 .. :L20 } :L21
  .catch Ljava/io/IOException; { :L25 .. :L26 } :L27
  .registers 10
  .line 911
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isFileExists(Ljava/io/File;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 914
    new-instance v0, Ljava/io/RandomAccessFile;
    const-string v2, "r"
    invoke-direct { v0, p0, v2 }, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v3
  :L1
    const/4 p0, 0
    if-nez v3, :L8
  :L2
  .line 916
    const-string v0, "FileIOUtils"
    const-string v2, "fc is null."
    invoke-static { v0, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 917
    new-array p0, p0, [B
  :L3
    if-eqz v3, :L7
  :L4
  .line 930
    invoke-virtual { v3 }, Ljava/nio/channels/FileChannel;->close()V
  :L5
    return-object p0
  :L6
    move-exception v0
  .line 933
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L7
    return-object p0
  :L8
  .line 919
    invoke-virtual { v3 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v4
    long-to-int v0, v4
  .line 920
    sget-object v4, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;
    const-wide/16 v5, 0
    int-to-long v7, v0
    invoke-virtual/range { v3 .. v8 }, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/nio/MappedByteBuffer;->load()Ljava/nio/MappedByteBuffer;
    move-result-object v2
  .line 921
    new-array v4, v0, [B
  .line 922
    invoke-virtual { v2, v4, p0, v0 }, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
  :L9
    if-eqz v3, :L13
  :L10
  .line 930
    invoke-virtual { v3 }, Ljava/nio/channels/FileChannel;->close()V
  :L11
    return-object v4
  :L12
    move-exception v0
    move-object p0, v0
  .line 933
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    return-object v4
  :L14
    move-exception v0
    move-object p0, v0
    goto :L17
  :L15
    move-exception v0
    move-object p0, v0
    goto :L24
  :L16
    move-exception v0
    move-object p0, v0
    move-object v3, v1
  :L17
  .line 925
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L18
    if-eqz v3, :L22
  :L19
  .line 930
    invoke-virtual { v3 }, Ljava/nio/channels/FileChannel;->close()V
  :L20
    goto :L22
  :L21
    move-exception v0
    move-object p0, v0
  .line 933
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L22
    return-object v1
  :L23
    move-exception v0
    move-object p0, v0
    move-object v1, v3
  :L24
    if-eqz v1, :L28
  :L25
  .line 930
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  :L26
    goto :L28
  :L27
    move-exception v0
  .line 933
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L28
  .line 935
    throw p0
.end method

.method public static readFile2BytesByMap(Ljava/lang/String;)[B
  .registers 1
  .line 901
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2BytesByMap(Ljava/io/File;)[B
    move-result-object p0
    return-object p0
.end method

.method public static readFile2BytesByStream(Ljava/io/File;)[B
  .registers 2
    const/4 v0, 0
  .line 776
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2BytesByStream(Ljava/io/File;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)[B
    move-result-object p0
    return-object p0
.end method

.method public static readFile2BytesByStream(Ljava/io/File;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)[B
  .catch Ljava/io/FileNotFoundException; { :L0 .. :L1 } :L41
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L18
  .catchall { :L1 .. :L2 } :L17
  .catch Ljava/io/IOException; { :L2 .. :L7 } :L16
  .catchall { :L2 .. :L7 } :L30
  .catch Ljava/io/IOException; { :L7 .. :L8 } :L9
  .catch Ljava/io/FileNotFoundException; { :L7 .. :L8 } :L41
  .catch Ljava/io/FileNotFoundException; { :L10 .. :L11 } :L41
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catch Ljava/io/FileNotFoundException; { :L11 .. :L12 } :L41
  .catch Ljava/io/FileNotFoundException; { :L14 .. :L15 } :L41
  .catchall { :L19 .. :L20 } :L30
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .catch Ljava/io/FileNotFoundException; { :L20 .. :L21 } :L41
  .catch Ljava/io/FileNotFoundException; { :L23 .. :L24 } :L41
  .catch Ljava/io/IOException; { :L25 .. :L26 } :L27
  .catch Ljava/io/FileNotFoundException; { :L25 .. :L26 } :L41
  .catch Ljava/io/FileNotFoundException; { :L28 .. :L29 } :L41
  .catch Ljava/io/IOException; { :L31 .. :L32 } :L33
  .catch Ljava/io/FileNotFoundException; { :L31 .. :L32 } :L41
  .catch Ljava/io/FileNotFoundException; { :L34 .. :L35 } :L41
  .catch Ljava/io/IOException; { :L36 .. :L37 } :L38
  .catch Ljava/io/FileNotFoundException; { :L36 .. :L37 } :L41
  .catch Ljava/io/FileNotFoundException; { :L39 .. :L41 } :L41
  .registers 12
  .line 804
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isFileExists(Ljava/io/File;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 807
    new-instance v0, Ljava/io/BufferedInputStream;
    new-instance v2, Ljava/io/FileInputStream;
    invoke-direct { v2, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    sget p0, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    invoke-direct { v0, v2, p0 }, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
  :L1
  .line 809
    new-instance p0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { p0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  :L2
  .line 810
    sget v2, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    new-array v2, v2, [B
    const/4 v3, -1
    const/4 v4, 0
    if-nez p1, :L4
  :L3
  .line 813
    sget p1, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    invoke-virtual { v0, v2, v4, p1 }, Ljava/io/InputStream;->read([BII)I
    move-result p1
    if-eq p1, v3, :L6
  .line 814
    invoke-virtual { p0, v2, v4, p1 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L3
  :L4
  .line 817
    invoke-virtual { v0 }, Ljava/io/InputStream;->available()I
    move-result v5
    int-to-double v5, v5
    const-wide/16 v7, 0
  .line 819
    invoke-interface { p1, v7, v8 }, Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;->onProgressUpdate(D)V
    move v7, v4
  :L5
  .line 820
    sget v8, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    invoke-virtual { v0, v2, v4, v8 }, Ljava/io/InputStream;->read([BII)I
    move-result v8
    if-eq v8, v3, :L6
  .line 821
    invoke-virtual { p0, v2, v4, v8 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    add-int/2addr v7, v8
    int-to-double v8, v7
    div-double/2addr v8, v5
  .line 823
    invoke-interface { p1, v8, v9 }, Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;->onProgressUpdate(D)V
    goto :L5
  :L6
  .line 826
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
  :L7
  .line 832
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L8
    goto :L11
  :L9
    move-exception v0
  :L10
  .line 834
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L11
  .line 838
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->close()V
  :L12
    goto :L15
  :L13
    move-exception p0
  :L14
  .line 841
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L15
    return-object p1
  :L16
    move-exception p1
    goto :L19
  :L17
    move-exception p1
    move-object p0, v1
    goto :L31
  :L18
    move-exception p1
    move-object p0, v1
  :L19
  .line 828
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L20
  .line 832
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L21
    goto :L24
  :L22
    move-exception p1
  :L23
  .line 834
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L24
    if-eqz p0, :L29
  :L25
  .line 838
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->close()V
  :L26
    goto :L29
  :L27
    move-exception p0
  :L28
  .line 841
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L29
    return-object v1
  :L30
    move-exception p1
  :L31
  .line 832
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L32
    goto :L35
  :L33
    move-exception v0
  :L34
  .line 834
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L35
    if-eqz p0, :L40
  :L36
  .line 838
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->close()V
  :L37
    goto :L40
  :L38
    move-exception p0
  :L39
  .line 841
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L40
  .line 843
    throw p1
  :L41
    move-exception p0
  .line 845
    invoke-virtual { p0 }, Ljava/io/FileNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method public static readFile2BytesByStream(Ljava/lang/String;)[B
  .registers 2
  .line 766
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2BytesByStream(Ljava/io/File;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)[B
    move-result-object p0
    return-object p0
.end method

.method public static readFile2BytesByStream(Ljava/lang/String;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)[B
  .registers 2
  .line 792
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2BytesByStream(Ljava/io/File;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)[B
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/io/File;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
    const v0, 2147483647
    const/4 v1, 0
    const/4 v2, 0
  .line 601
    invoke-static { p0, v2, v0, v1 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/io/File;II)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "II)",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 652
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "II",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L1 .. :L3 } :L14
  .catchall { :L1 .. :L3 } :L13
  .catch Ljava/io/IOException; { :L4 .. :L6 } :L12
  .catchall { :L4 .. :L6 } :L21
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L10
  .catchall { :L15 .. :L16 } :L21
  .catch Ljava/io/IOException; { :L17 .. :L18 } :L19
  .catch Ljava/io/IOException; { :L23 .. :L24 } :L25
  .registers 10
  .line 668
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isFileExists(Ljava/io/File;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
    if-le p1, p2, :L1
    return-object v1
  :L1
  .line 674
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 675
    invoke-static { p3 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L2
  .line 676
    new-instance p3, Ljava/io/BufferedReader;
    new-instance v2, Ljava/io/InputStreamReader;
    new-instance v4, Ljava/io/FileInputStream;
    invoke-direct { v4, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v2, v4 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { p3, v2 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    goto :L4
  :L2
  .line 678
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v4, Ljava/io/InputStreamReader;
    new-instance v5, Ljava/io/FileInputStream;
    invoke-direct { v5, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v4, v5, p3 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    invoke-direct { v2, v4 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L3
    move-object p3, v2
  :L4
  .line 682
    invoke-virtual { p3 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L7
    if-le v3, p2, :L5
    goto :L7
  :L5
    if-gt p1, v3, :L6
    if-gt v3, p2, :L6
  .line 684
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L6
    add-int/lit8 v3, v3, 1
    goto :L4
  :L7
    if-eqz p3, :L11
  :L8
  .line 694
    invoke-virtual { p3 }, Ljava/io/BufferedReader;->close()V
  :L9
    return-object v0
  :L10
    move-exception p0
  .line 697
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L11
    return-object v0
  :L12
    move-exception p0
    goto :L15
  :L13
    move-exception p0
    goto :L22
  :L14
    move-exception p0
    move-object p3, v1
  :L15
  .line 689
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L16
    if-eqz p3, :L20
  :L17
  .line 694
    invoke-virtual { p3 }, Ljava/io/BufferedReader;->close()V
  :L18
    goto :L20
  :L19
    move-exception p0
  .line 697
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L20
    return-object v1
  :L21
    move-exception p0
    move-object v1, p3
  :L22
    if-eqz v1, :L26
  :L23
  .line 694
    invoke-virtual { v1 }, Ljava/io/BufferedReader;->close()V
  :L24
    goto :L26
  :L25
    move-exception p1
  .line 697
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L26
  .line 699
    throw p0
.end method

.method public static readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
    const v1, 2147483647
  .line 612
    invoke-static { p0, v0, v1, p1 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 580
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/lang/String;II)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "II)",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 624
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/lang/String;IILjava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "II",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 640
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2List(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 591
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2String(Ljava/io/File;)Ljava/lang/String;
  .registers 2
    const/4 v0, 0
  .line 730
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L1 .. :L2 } :L3
  .registers 3
  .line 741
    invoke-static { p0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2BytesByStream(Ljava/io/File;)[B
    move-result-object p0
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 743
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  .line 744
    new-instance p1, Ljava/lang/String;
    invoke-direct { p1, p0 }, Ljava/lang/String;-><init>([B)V
    return-object p1
  :L1
  .line 747
    new-instance v0, Ljava/lang/String;
    invoke-direct { v0, p0, p1 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L2
    return-object v0
  :L3
    move-exception p0
  .line 749
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
  .line 750
    const-string p0, ""
    return-object p0
.end method

.method public static readFile2String(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 709
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static readFile2String(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 720
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/FileIOUtils;->readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static setBufferSize(I)V
  .registers 1
  .line 945
    sput p0, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    return-void
.end method

.method public static writeFileFromBytesByChannel(Ljava/io/File;[BZ)Z
  .registers 4
    const/4 v0, 0
  .line 363
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByChannel(Ljava/io/File;[BZZ)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByChannel(Ljava/io/File;[BZZ)Z
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L15
  .catchall { :L2 .. :L3 } :L14
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L15
  .catchall { :L8 .. :L9 } :L14
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L12
  .catchall { :L16 .. :L17 } :L14
  .catch Ljava/io/IOException; { :L18 .. :L19 } :L20
  .catch Ljava/io/IOException; { :L23 .. :L24 } :L25
  .registers 9
  .line 379
    const-string v0, "FileIOUtils"
    const/4 v1, 0
    if-nez p1, :L0
  .line 380
    const-string p0, "bytes is null."
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v1
  :L0
  .line 383
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->createOrExistsFile(Ljava/io/File;)Z
    move-result v2
    if-nez v2, :L1
  .line 384
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "create file <"
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "> failed."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v1
  :L1
    const/4 v2, 0
  :L2
  .line 389
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct { v3, p0, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    invoke-virtual { v3 }, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v2
    if-nez v2, :L8
  .line 391
    const-string p0, "fc is null."
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    if-eqz v2, :L7
  :L4
  .line 404
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L5
    return v1
  :L6
    move-exception p0
  .line 407
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L7
    return v1
  :L8
  .line 394
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;
  .line 395
    invoke-static { p1 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I
    const/4 p0, 1
    if-eqz p3, :L9
  .line 396
    invoke-virtual { v2, p0 }, Ljava/nio/channels/FileChannel;->force(Z)V
  :L9
    if-eqz v2, :L13
  :L10
  .line 404
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L11
    return p0
  :L12
    move-exception p1
  .line 407
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    return p0
  :L14
    move-exception p0
    goto :L22
  :L15
    move-exception p0
  :L16
  .line 399
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    if-eqz v2, :L21
  :L18
  .line 404
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L19
    goto :L21
  :L20
    move-exception p0
  .line 407
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L21
    return v1
  :L22
    if-eqz v2, :L26
  :L23
  .line 404
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L24
    goto :L26
  :L25
    move-exception p1
  .line 407
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L26
  .line 409
    throw p0
.end method

.method public static writeFileFromBytesByChannel(Ljava/lang/String;[BZ)Z
  .registers 4
  .line 333
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByChannel(Ljava/io/File;[BZZ)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByChannel(Ljava/lang/String;[BZZ)Z
  .registers 4
  .line 349
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByChannel(Ljava/io/File;[BZZ)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByMap(Ljava/io/File;[BZ)Z
  .registers 4
    const/4 v0, 0
  .line 453
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByMap(Ljava/io/File;[BZZ)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByMap(Ljava/io/File;[BZZ)Z
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L18
  .catchall { :L1 .. :L2 } :L17
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L16
  .catchall { :L3 .. :L4 } :L15
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L16
  .catchall { :L9 .. :L10 } :L15
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catchall { :L19 .. :L20 } :L17
  .catch Ljava/io/IOException; { :L21 .. :L22 } :L23
  .catch Ljava/io/IOException; { :L26 .. :L27 } :L28
  .registers 14
  .line 469
    const-string v0, "FileIOUtils"
    const/4 v1, 0
    if-eqz p1, :L30
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->createOrExistsFile(Ljava/io/File;)Z
    move-result v2
    if-nez v2, :L0
    goto/16 :L30
  :L0
    const/4 v2, 0
  :L1
  .line 475
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct { v3, p0, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    invoke-virtual { v3 }, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v4
  :L2
    if-nez v4, :L9
  :L3
  .line 477
    const-string p0, "fc is null."
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    if-eqz v4, :L8
  :L5
  .line 490
    invoke-virtual { v4 }, Ljava/nio/channels/FileChannel;->close()V
  :L6
    return v1
  :L7
    move-exception v0
    move-object p0, v0
  .line 493
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L8
    return v1
  :L9
  .line 480
    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;
    invoke-virtual { v4 }, Ljava/nio/channels/FileChannel;->size()J
    move-result-wide v6
    array-length p0, p1
    int-to-long v8, p0
    invoke-virtual/range { v4 .. v9 }, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    move-result-object p0
  .line 481
    invoke-virtual { p0, p1 }, Ljava/nio/MappedByteBuffer;->put([B)Ljava/nio/ByteBuffer;
    if-eqz p3, :L10
  .line 482
    invoke-virtual { p0 }, Ljava/nio/MappedByteBuffer;->force()Ljava/nio/MappedByteBuffer;
  :L10
    const/4 p0, 1
    if-eqz v4, :L14
  :L11
  .line 490
    invoke-virtual { v4 }, Ljava/nio/channels/FileChannel;->close()V
  :L12
    return p0
  :L13
    move-exception v0
    move-object p1, v0
  .line 493
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L14
    return p0
  :L15
    move-exception v0
    move-object p0, v0
    move-object v2, v4
    goto :L25
  :L16
    move-exception v0
    move-object p0, v0
    move-object v2, v4
    goto :L19
  :L17
    move-exception v0
    move-object p0, v0
    goto :L25
  :L18
    move-exception v0
    move-object p0, v0
  :L19
  .line 485
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L20
    if-eqz v2, :L24
  :L21
  .line 490
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L22
    goto :L24
  :L23
    move-exception v0
    move-object p0, v0
  .line 493
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L24
    return v1
  :L25
    if-eqz v2, :L29
  :L26
  .line 490
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L27
    goto :L29
  :L28
    move-exception v0
    move-object p1, v0
  .line 493
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L29
  .line 495
    throw p0
  :L30
  .line 470
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "create file <"
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "> failed."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v1
.end method

.method public static writeFileFromBytesByMap(Ljava/lang/String;[BZ)Z
  .registers 4
    const/4 v0, 0
  .line 423
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByMap(Ljava/lang/String;[BZZ)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByMap(Ljava/lang/String;[BZZ)Z
  .registers 4
  .line 439
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByMap(Ljava/io/File;[BZZ)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/io/File;[B)Z
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 240
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/io/File;[BLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 4
    const/4 v0, 0
  .line 302
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/io/File;[BZ)Z
  .registers 4
    const/4 v0, 0
  .line 254
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 5
    if-nez p1, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 319
    new-instance v0, Ljava/io/ByteArrayInputStream;
    invoke-direct { v0, p1 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    invoke-static { p0, v0, p2, p3 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/lang/String;[B)Z
  .registers 4
  .line 215
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    const/4 v1, 0
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/lang/String;[BLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 4
  .line 272
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/lang/String;[BZ)Z
  .registers 4
  .line 229
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromBytesByStream(Ljava/lang/String;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 4
  .line 288
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromBytesByStream(Ljava/io/File;[BZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;)Z
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 81
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 4
    const/4 v0, 0
  .line 143
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Z)Z
  .registers 4
    const/4 v0, 0
  .line 95
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L18
  .catchall { :L1 .. :L2 } :L17
  .catch Ljava/io/IOException; { :L3 .. :L7 } :L16
  .catchall { :L3 .. :L7 } :L15
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L10
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catchall { :L19 .. :L20 } :L17
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .catch Ljava/io/IOException; { :L24 .. :L25 } :L26
  .catch Ljava/io/IOException; { :L28 .. :L29 } :L30
  .catch Ljava/io/IOException; { :L32 .. :L33 } :L34
  .registers 11
    const/4 v0, 0
    if-eqz p1, :L36
  .line 159
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->createOrExistsFile(Ljava/io/File;)Z
    move-result v1
    if-nez v1, :L0
    goto/16 :L36
  :L0
    const/4 v1, 0
  :L1
  .line 165
    new-instance v2, Ljava/io/BufferedOutputStream;
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct { v3, p0, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    sget p0, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    invoke-direct { v2, v3, p0 }, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
  :L2
    const/4 p0, -1
    if-nez p3, :L5
  :L3
  .line 167
    sget p2, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    new-array p2, p2, [B
  :L4
  .line 168
    invoke-virtual { p1, p2 }, Ljava/io/InputStream;->read([B)I
    move-result p3
    if-eq p3, p0, :L8
  .line 169
    invoke-virtual { v2, p2, v0, p3 }, Ljava/io/OutputStream;->write([BII)V
    goto :L4
  :L5
  .line 172
    invoke-virtual { p1 }, Ljava/io/InputStream;->available()I
    move-result p2
    int-to-double v3, p2
    const-wide/16 v5, 0
  .line 174
    invoke-interface { p3, v5, v6 }, Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;->onProgressUpdate(D)V
  .line 175
    sget p2, Lcom/blankj/utilcode/util/FileIOUtils;->sBufferSize:I
    new-array p2, p2, [B
    move v1, v0
  :L6
  .line 176
    invoke-virtual { p1, p2 }, Ljava/io/InputStream;->read([B)I
    move-result v5
    if-eq v5, p0, :L8
  .line 177
    invoke-virtual { v2, p2, v0, v5 }, Ljava/io/OutputStream;->write([BII)V
    add-int/2addr v1, v5
    int-to-double v5, v1
    div-double/2addr v5, v3
  .line 179
    invoke-interface { p3, v5, v6 }, Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;->onProgressUpdate(D)V
  :L7
    goto :L6
  :L8
  .line 188
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L9
    goto :L11
  :L10
    move-exception p0
  .line 190
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L11
  .line 194
    invoke-virtual { v2 }, Ljava/io/OutputStream;->close()V
  :L12
    goto :L14
  :L13
    move-exception p0
  .line 197
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L14
    const/4 p0, 1
    return p0
  :L15
    move-exception p0
    move-object v1, v2
    goto :L28
  :L16
    move-exception p0
    move-object v1, v2
    goto :L19
  :L17
    move-exception p0
    goto :L28
  :L18
    move-exception p0
  :L19
  .line 184
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L20
  .line 188
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L21
    goto :L23
  :L22
    move-exception p0
  .line 190
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L23
    if-eqz v1, :L27
  :L24
  .line 194
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L25
    goto :L27
  :L26
    move-exception p0
  .line 197
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L27
    return v0
  :L28
  .line 188
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L29
    goto :L31
  :L30
    move-exception p1
  .line 190
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L31
    if-eqz v1, :L35
  :L32
  .line 194
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L33
    goto :L35
  :L34
    move-exception p1
  .line 197
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L35
  .line 199
    throw p0
  :L36
  .line 160
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "create file <"
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "> failed."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string p1, "FileIOUtils"
    invoke-static { p1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v0
.end method

.method public static writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;)Z
  .registers 4
  .line 56
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    const/4 v1, 0
    invoke-static { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;Lcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 4
  .line 113
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;Z)Z
  .registers 4
  .line 70
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
  .registers 4
  .line 129
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;ZLcom/blankj/utilcode/util/FileIOUtils$OnProgressUpdateListener;)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromString(Ljava/io/File;Ljava/lang/String;)Z
  .registers 3
    const/4 v0, 0
  .line 531
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L11
  .catchall { :L2 .. :L3 } :L10
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L9
  .catchall { :L3 .. :L4 } :L8
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catchall { :L12 .. :L13 } :L10
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .catch Ljava/io/IOException; { :L19 .. :L20 } :L21
  .registers 7
    const/4 v0, 0
    if-eqz p0, :L23
    if-nez p1, :L0
    goto :L23
  :L0
  .line 546
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->createOrExistsFile(Ljava/io/File;)Z
    move-result v1
    if-nez v1, :L1
  .line 547
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "create file <"
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "> failed."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string p1, "FileIOUtils"
    invoke-static { p1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v0
  :L1
    const/4 v1, 0
  :L2
  .line 552
    new-instance v2, Ljava/io/BufferedWriter;
    new-instance v3, Ljava/io/FileWriter;
    invoke-direct { v3, p0, p2 }, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    invoke-direct { v2, v3 }, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
  :L3
  .line 553
    invoke-virtual { v2, p1 }, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
  :L4
    const/4 p0, 1
  :L5
  .line 561
    invoke-virtual { v2 }, Ljava/io/BufferedWriter;->close()V
  :L6
    return p0
  :L7
    move-exception p1
  .line 564
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
    return p0
  :L8
    move-exception p0
    move-object v1, v2
    goto :L18
  :L9
    move-exception p0
    move-object v1, v2
    goto :L12
  :L10
    move-exception p0
    goto :L18
  :L11
    move-exception p0
  :L12
  .line 556
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    if-eqz v1, :L17
  :L14
  .line 561
    invoke-virtual { v1 }, Ljava/io/BufferedWriter;->close()V
  :L15
    goto :L17
  :L16
    move-exception p0
  .line 564
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    return v0
  :L18
    if-eqz v1, :L22
  :L19
  .line 561
    invoke-virtual { v1 }, Ljava/io/BufferedWriter;->close()V
  :L20
    goto :L22
  :L21
    move-exception p1
  .line 564
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L22
  .line 566
    throw p0
  :L23
    return v0
.end method

.method public static writeFileFromString(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 3
  .line 506
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static writeFileFromString(Ljava/lang/String;Ljava/lang/String;Z)Z
  .registers 3
  .line 520
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/FileIOUtils;->writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method
