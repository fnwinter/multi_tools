.class public final Lcom/bumptech/glide/load/engine/GlideException;
.super Ljava/lang/Exception;
.source "GlideException.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;
  }
.end annotation

.field private final static EMPTY_ELEMENTS:[Ljava/lang/StackTraceElement;

.field private final static serialVersionUID:J = 1L

.field private final causes:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;"
    }
  .end annotation
.end field

.field private dataClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field private dataSource:Lcom/bumptech/glide/load/DataSource;

.field private detailMessage:Ljava/lang/String;

.field private exception:Ljava/lang/Exception;

.field private key:Lcom/bumptech/glide/load/Key;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 21
    new-array v0, v0, [Ljava/lang/StackTraceElement;
    sput-object v0, Lcom/bumptech/glide/load/engine/GlideException;->EMPTY_ELEMENTS:[Ljava/lang/StackTraceElement;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
  .line 31
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/load/engine/GlideException;-><init>(Ljava/lang/String;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 35
    invoke-static { p2 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/load/engine/GlideException;-><init>(Ljava/lang/String;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 38
    invoke-direct { p0 }, Ljava/lang/Exception;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/GlideException;->detailMessage:Ljava/lang/String;
  .line 40
    sget-object p1, Lcom/bumptech/glide/load/engine/GlideException;->EMPTY_ELEMENTS:[Ljava/lang/StackTraceElement;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->setStackTrace([Ljava/lang/StackTraceElement;)V
  .line 41
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/GlideException;->causes:Ljava/util/List;
    return-void
.end method

.method private addRootCauses(Ljava/lang/Throwable;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Throwable;",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 124
    instance-of v0, p1, Lcom/bumptech/glide/load/engine/GlideException;
    if-eqz v0, :L2
  .line 125
    check-cast p1, Lcom/bumptech/glide/load/engine/GlideException;
  .line 126
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/engine/GlideException;->getCauses()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Throwable;
  .line 127
    invoke-direct { p0, v0, p2 }, Lcom/bumptech/glide/load/engine/GlideException;->addRootCauses(Ljava/lang/Throwable;Ljava/util/List;)V
    goto :L0
  :L1
    return-void
  :L2
  .line 130
    invoke-interface { p2, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private static appendCauses(Ljava/util/List;Ljava/lang/Appendable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;",
      "Ljava/lang/Appendable;",
      ")V"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 201
    invoke-static { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->appendCausesWrapped(Ljava/util/List;Ljava/lang/Appendable;)V
  :L1
    return-void
  :L2
    move-exception p0
  .line 203
    new-instance p1, Ljava/lang/RuntimeException;
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p1
.end method

.method private static appendCausesWrapped(Ljava/util/List;Ljava/lang/Appendable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;",
      "Ljava/lang/Appendable;",
      ")V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 210
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L3
  .line 212
    const-string v2, "Cause ("
  .line 213
    invoke-interface { p1, v2 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object v2
    add-int/lit8 v3, v1, 1
  .line 214
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v2, v4 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object v2
    const-string v4, " of "
  .line 215
    invoke-interface { v2, v4 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object v2
  .line 216
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v2, v4 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object v2
    const-string v4, "): "
  .line 217
    invoke-interface { v2, v4 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
  .line 219
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Throwable;
  .line 220
    instance-of v2, v1, Lcom/bumptech/glide/load/engine/GlideException;
    if-eqz v2, :L1
  .line 221
    check-cast v1, Lcom/bumptech/glide/load/engine/GlideException;
  .line 222
    invoke-direct { v1, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->printStackTrace(Ljava/lang/Appendable;)V
    goto :L2
  :L1
  .line 224
    invoke-static { v1, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->appendExceptionMessage(Ljava/lang/Throwable;Ljava/lang/Appendable;)V
  :L2
    move v1, v3
    goto :L0
  :L3
    return-void
.end method

.method private static appendExceptionMessage(Ljava/lang/Throwable;Ljava/lang/Appendable;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 190
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p1, v0 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object p1
    const-string v0, ": "
    invoke-interface { p1, v0 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object p1
    invoke-virtual { p0 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p1, v0 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    move-result-object p1
    const/16 v0, 10
    invoke-interface { p1, v0 }, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
  :L1
    return-void
  :L2
  .line 192
    new-instance p1, Ljava/lang/RuntimeException;
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p1
.end method

.method private printStackTrace(Ljava/lang/Appendable;)V
  .registers 4
  .line 150
    invoke-static { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->appendExceptionMessage(Ljava/lang/Throwable;Ljava/lang/Appendable;)V
  .line 151
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/GlideException;->getCauses()Ljava/util/List;
    move-result-object v0
    new-instance v1, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;
    invoke-direct { v1, p1 }, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;-><init>(Ljava/lang/Appendable;)V
    invoke-static { v0, v1 }, Lcom/bumptech/glide/load/engine/GlideException;->appendCauses(Ljava/util/List;Ljava/lang/Appendable;)V
    return-void
.end method

.method public fillInStackTrace()Ljava/lang/Throwable;
  .registers 1
    return-object p0
.end method

.method public getCauses()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 92
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/GlideException;->causes:Ljava/util/List;
    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
  .registers 6
  .line 158
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 71
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/GlideException;->detailMessage:Ljava/lang/String;
  .line 160
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 161
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/GlideException;->dataClass:Ljava/lang/Class;
    const-string v2, ", "
    const-string v3, ""
    if-eqz v1, :L0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/bumptech/glide/load/engine/GlideException;->dataClass:Ljava/lang/Class;
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L1
  :L0
    move-object v1, v3
  :L1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 162
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/GlideException;->dataSource:Lcom/bumptech/glide/load/DataSource;
    if-eqz v1, :L2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/bumptech/glide/load/engine/GlideException;->dataSource:Lcom/bumptech/glide/load/DataSource;
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L3
  :L2
    move-object v1, v3
  :L3
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 163
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/GlideException;->key:Lcom/bumptech/glide/load/Key;
    if-eqz v1, :L4
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/GlideException;->key:Lcom/bumptech/glide/load/Key;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  :L4
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 165
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/GlideException;->getRootCauses()Ljava/util/List;
    move-result-object v1
  .line 166
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L5
  .line 167
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L5
  .line 168
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 1
    if-ne v2, v3, :L6
  .line 169
    const-string v2, "\nThere was 1 root cause:"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L6
  .line 171
    const-string v2, "\nThere were "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " root causes:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L7
  .line 173
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L8
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L9
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Throwable;
    const/16 v3, 10
  .line 175
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 176
    invoke-virtual { v2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const/16 v4, 40
  .line 177
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 178
    invoke-virtual { v2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/16 v3, 41
  .line 179
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L8
  :L9
  .line 181
    const-string v1, "\n call GlideException#logRootCauses(String) for more detail"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 182
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getOrigin()Ljava/lang/Exception;
  .registers 2
  .line 71
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/GlideException;->exception:Ljava/lang/Exception;
    return-object v0
.end method

.method public getRootCauses()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 104
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 105
    invoke-direct { p0, p0, v0 }, Lcom/bumptech/glide/load/engine/GlideException;->addRootCauses(Ljava/lang/Throwable;Ljava/util/List;)V
    return-object v0
.end method

.method public logRootCauses(Ljava/lang/String;)V
  .registers 8
  .line 117
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/GlideException;->getRootCauses()Ljava/util/List;
    move-result-object v0
  .line 118
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
  .line 119
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Root cause ("
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    add-int/lit8 v4, v2, 1
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v5, " of "
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v5, ")"
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Throwable;
    invoke-static { p1, v3, v2 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    move v2, v4
    goto :L0
  :L1
    return-void
.end method

.method public printStackTrace()V
  .registers 2
  .line 136
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/load/engine/GlideException;->printStackTrace(Ljava/io/PrintStream;)V
    return-void
.end method

.method public printStackTrace(Ljava/io/PrintStream;)V
  .registers 2
  .line 141
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->printStackTrace(Ljava/lang/Appendable;)V
    return-void
.end method

.method public printStackTrace(Ljava/io/PrintWriter;)V
  .registers 2
  .line 146
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException;->printStackTrace(Ljava/lang/Appendable;)V
    return-void
.end method

.method setLoggingDetails(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/DataSource;)V
  .registers 4
    const/4 v0, 0
  .line 45
    invoke-virtual { p0, p1, p2, v0 }, Lcom/bumptech/glide/load/engine/GlideException;->setLoggingDetails(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/DataSource;Ljava/lang/Class;)V
    return-void
.end method

.method setLoggingDetails(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/DataSource;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/DataSource;",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .registers 4
  .line 49
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/GlideException;->key:Lcom/bumptech/glide/load/Key;
  .line 50
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/GlideException;->dataSource:Lcom/bumptech/glide/load/DataSource;
  .line 51
    iput-object p3, p0, Lcom/bumptech/glide/load/engine/GlideException;->dataClass:Ljava/lang/Class;
    return-void
.end method

.method public setOrigin(Ljava/lang/Exception;)V
  .registers 2
  .line 60
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/GlideException;->exception:Ljava/lang/Exception;
    return-void
.end method
