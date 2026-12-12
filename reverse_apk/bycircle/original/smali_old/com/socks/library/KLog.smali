.class public final Lcom/socks/library/KLog;
.super Ljava/lang/Object;
.source "KLog.java"

.field public final static A:I = 6

.field public final static D:I = 2

.field private final static DEFAULT_MESSAGE:Ljava/lang/String; = "execute"

.field public final static E:I = 5

.field public final static I:I = 3

.field private static IS_SHOW_LOG:Z = false

.field private final static JSON:I = 7

.field public final static JSON_INDENT:I = 4

.field public final static LINE_SEPARATOR:Ljava/lang/String;

.field private final static NULL:Ljava/lang/String; = "null"

.field public final static NULL_TIPS:Ljava/lang/String; = "Log with null object"

.field private final static PARAM:Ljava/lang/String; = "Param"

.field private final static STACK_TRACE_INDEX_4:I = 4

.field private final static STACK_TRACE_INDEX_5:I = 5

.field private final static SUFFIX:Ljava/lang/String; = ".java"

.field private final static TAG_DEFAULT:Ljava/lang/String; = "KLog"

.field public final static V:I = 1

.field public final static W:I = 4

.field private final static XML:I = 8

.field private static mGlobalTag:Ljava/lang/String;

.field private static mIsGlobalTagEmpty:Z

.method static constructor <clinit>()V
  .registers 1
  .line 36
    const-string v0, "line.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/socks/library/KLog;->LINE_SEPARATOR:Ljava/lang/String;
    const/4 v0, 1
  .line 61
    sput-boolean v0, Lcom/socks/library/KLog;->mIsGlobalTagEmpty:Z
  .line 62
    sput-boolean v0, Lcom/socks/library/KLog;->IS_SHOW_LOG:Z
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a()V
  .registers 3
  .line 135
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 6
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static a(Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 139
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 6
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs a(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 6
  .line 143
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static d()V
  .registers 3
  .line 87
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 2
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static d(Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 91
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 2
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs d(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 2
  .line 95
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static debug()V
  .registers 2
  .line 175
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 0
    invoke-static { v1, v0 }, Lcom/socks/library/KLog;->printDebug(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static debug(Ljava/lang/Object;)V
  .registers 2
    const/4 v0, 0
  .line 179
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { v0, p0 }, Lcom/socks/library/KLog;->printDebug(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs debug(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 2
  .line 183
    invoke-static { p0, p1 }, Lcom/socks/library/KLog;->printDebug(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static e()V
  .registers 3
  .line 123
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 5
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static e(Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 127
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 5
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs e(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 5
  .line 131
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static file(Ljava/io/File;Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 163
    invoke-static { v0, p0, v0, p1 }, Lcom/socks/library/KLog;->printFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method public static file(Ljava/lang/String;Ljava/io/File;Ljava/lang/Object;)V
  .registers 4
    const/4 v0, 0
  .line 167
    invoke-static { p0, p1, v0, p2 }, Lcom/socks/library/KLog;->printFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method public static file(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
  .line 171
    invoke-static { p0, p1, p2, p3 }, Lcom/socks/library/KLog;->printFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method private static varargs getObjectsString([Ljava/lang/Object;)Ljava/lang/String;
  .registers 7
  .line 310
    array-length v0, p0
    const/4 v1, 1
    const/4 v2, 0
    if-le v0, v1, :L4
  .line 311
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "\n"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  :L0
  .line 313
    array-length v3, p0
    if-ge v2, v3, :L3
  .line 314
    aget-object v3, p0, v2
  .line 315
    const-string v4, "Param["
    if-nez v3, :L1
  .line 316
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "] = null\n"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L2
  :L1
  .line 318
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "] = "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 321
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L4
  .line 323
    aget-object p0, p0, v2
    if-nez p0, :L5
  .line 324
    const-string p0, "null"
    goto :L6
  :L5
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
  :L6
    return-object p0
.end method

.method public static i()V
  .registers 3
  .line 99
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 3
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static i(Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 103
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 3
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs i(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 3
  .line 107
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static init(Z)V
  .registers 1
  .line 65
    sput-boolean p0, Lcom/socks/library/KLog;->IS_SHOW_LOG:Z
    return-void
.end method

.method public static init(ZLjava/lang/String;)V
  .registers 2
  .line 69
    sput-boolean p0, Lcom/socks/library/KLog;->IS_SHOW_LOG:Z
  .line 70
    sput-object p1, Lcom/socks/library/KLog;->mGlobalTag:Ljava/lang/String;
  .line 71
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    sput-boolean p0, Lcom/socks/library/KLog;->mIsGlobalTagEmpty:Z
    return-void
.end method

.method public static json(Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 147
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 7
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static json(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
    const/4 v0, 7
  .line 151
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method private static varargs printDebug(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
    const/4 v0, 5
  .line 250
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->wrapperContent(ILjava/lang/String;[Ljava/lang/Object;)[Ljava/lang/String;
    move-result-object p0
    const/4 p1, 0
  .line 251
    aget-object p1, p0, p1
    const/4 v0, 1
  .line 252
    aget-object v0, p0, v0
    const/4 v1, 2
  .line 253
    aget-object p0, p0, v1
  .line 254
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p1, p0 }, Lcom/socks/library/klog/BaseLog;->printDefault(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static printFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
  .registers 6
  .line 260
    sget-boolean v0, Lcom/socks/library/KLog;->IS_SHOW_LOG:Z
    if-nez v0, :L0
    return-void
  :L0
    const/4 v0, 5
  .line 264
    filled-new-array { p3 }, [Ljava/lang/Object;
    move-result-object p3
    invoke-static { v0, p0, p3 }, Lcom/socks/library/KLog;->wrapperContent(ILjava/lang/String;[Ljava/lang/Object;)[Ljava/lang/String;
    move-result-object p0
    const/4 p3, 0
  .line 265
    aget-object p3, p0, p3
    const/4 v0, 1
  .line 266
    aget-object v0, p0, v0
    const/4 v1, 2
  .line 267
    aget-object p0, p0, v1
  .line 269
    invoke-static { p3, p1, p2, p0, v0 }, Lcom/socks/library/klog/FileLog;->printFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static varargs printLog(ILjava/lang/String;[Ljava/lang/Object;)V
  .registers 5
  .line 221
    sget-boolean v0, Lcom/socks/library/KLog;->IS_SHOW_LOG:Z
    if-nez v0, :L0
    return-void
  :L0
    const/4 v0, 5
  .line 225
    invoke-static { v0, p1, p2 }, Lcom/socks/library/KLog;->wrapperContent(ILjava/lang/String;[Ljava/lang/Object;)[Ljava/lang/String;
    move-result-object p1
    const/4 p2, 0
  .line 226
    aget-object p2, p1, p2
    const/4 v0, 1
  .line 227
    aget-object v0, p1, v0
    const/4 v1, 2
  .line 228
    aget-object p1, p1, v1
    packed-switch p0, :L5
    goto :L4
  :L1
  .line 243
    invoke-static { p2, v0, p1 }, Lcom/socks/library/klog/XmlLog;->printXml(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    goto :L4
  :L2
  .line 240
    invoke-static { p2, v0, p1 }, Lcom/socks/library/klog/JsonLog;->printJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    goto :L4
  :L3
  .line 237
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p2, p1 }, Lcom/socks/library/klog/BaseLog;->printDefault(ILjava/lang/String;Ljava/lang/String;)V
  :L4
    return-void
  :L5
  .packed-switch 1
    :L3
    :L3
    :L3
    :L3
    :L3
    :L3
    :L2
    :L1
  .end packed-switch
.end method

.method private static printStackTrace()V
  .registers 8
  .line 192
    sget-boolean v0, Lcom/socks/library/KLog;->IS_SHOW_LOG:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 196
    new-instance v0, Ljava/lang/Throwable;
    invoke-direct { v0 }, Ljava/lang/Throwable;-><init>()V
  .line 197
    new-instance v1, Ljava/io/StringWriter;
    invoke-direct { v1 }, Ljava/io/StringWriter;-><init>()V
  .line 198
    new-instance v2, Ljava/io/PrintWriter;
    invoke-direct { v2, v1 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
  .line 199
    invoke-virtual { v0, v2 }, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
  .line 200
    invoke-virtual { v2 }, Ljava/io/PrintWriter;->flush()V
  .line 201
    invoke-virtual { v1 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v0
  .line 203
    const-string v1, "\\n\\t"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  .line 204
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "\n"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 206
    array-length v3, v0
    const/4 v4, 0
    move v5, v4
  :L1
    if-ge v5, v3, :L4
    aget-object v6, v0, v5
  .line 207
    const-string v7, "at com.socks.library.KLog"
    invoke-virtual { v6, v7 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v7
    if-eqz v7, :L2
    goto :L3
  :L2
  .line 210
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
    add-int/lit8 v5, v5, 1
    goto :L1
  :L4
  .line 212
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 4
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->wrapperContent(ILjava/lang/String;[Ljava/lang/Object;)[Ljava/lang/String;
    move-result-object v0
  .line 213
    aget-object v1, v0, v4
    const/4 v2, 1
  .line 214
    aget-object v2, v0, v2
    const/4 v3, 2
  .line 215
    aget-object v0, v0, v3
  .line 216
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v3, v1, v0 }, Lcom/socks/library/klog/BaseLog;->printDefault(ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public static trace()V
  .registers 0
  .line 187
    invoke-static { }, Lcom/socks/library/KLog;->printStackTrace()V
    return-void
.end method

.method public static v()V
  .registers 3
  .line 75
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 1
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static v(Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 79
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 1
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs v(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 1
  .line 83
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static w()V
  .registers 3
  .line 111
    const-string v0, "execute"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const/4 v1, 4
    const/4 v2, 0
    invoke-static { v1, v2, v0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static w(Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 0
  .line 115
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 4
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs w(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 3
    const/4 v0, 4
  .line 119
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method private static varargs wrapperContent(ILjava/lang/String;[Ljava/lang/Object;)[Ljava/lang/String;
  .registers 9
  .line 274
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v0
  .line 276
    aget-object p0, v0, p0
  .line 277
    invoke-virtual { p0 }, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object v0
  .line 278
    const-string v1, "\\."
    invoke-virtual { v0, v1 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
  .line 279
    array-length v2, v1
    const-string v3, ".java"
    const/4 v4, 1
    if-lez v2, :L0
  .line 280
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    array-length v2, v1
    sub-int/2addr v2, v4
    aget-object v1, v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 283
    const-string v1, "$"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L1
  .line 284
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "\\$"
    invoke-virtual { v0, v5 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    aget-object v0, v0, v2
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 287
    invoke-virtual { p0 }, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;
    move-result-object v1
  .line 288
    invoke-virtual { p0 }, Ljava/lang/StackTraceElement;->getLineNumber()I
    move-result p0
    if-gez p0, :L2
    move p0, v2
  :L2
    if-nez p1, :L3
    move-object p1, v0
  :L3
  .line 296
    sget-boolean v3, Lcom/socks/library/KLog;->mIsGlobalTagEmpty:Z
    if-eqz v3, :L4
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L4
  .line 297
    const-string p1, "KLog"
    goto :L5
  :L4
  .line 298
    sget-boolean v3, Lcom/socks/library/KLog;->mIsGlobalTagEmpty:Z
    if-nez v3, :L5
  .line 299
    sget-object p1, Lcom/socks/library/KLog;->mGlobalTag:Ljava/lang/String;
  :L5
    if-nez p2, :L6
  .line 302
    const-string p2, "Log with null object"
    goto :L7
  :L6
    invoke-static { p2 }, Lcom/socks/library/KLog;->getObjectsString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p2
  :L7
  .line 303
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v5, "[ ("
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ":"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, ")#"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " ] "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const/4 v0, 3
  .line 305
    new-array v0, v0, [Ljava/lang/String;
    aput-object p1, v0, v2
    aput-object p2, v0, v4
    const/4 p1, 2
    aput-object p0, v0, p1
    return-object v0
.end method

.method public static xml(Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 155
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/16 v1, 8
    invoke-static { v1, v0, p0 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static xml(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
    const/16 v0, 8
  .line 159
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p0, p1 }, Lcom/socks/library/KLog;->printLog(ILjava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method
