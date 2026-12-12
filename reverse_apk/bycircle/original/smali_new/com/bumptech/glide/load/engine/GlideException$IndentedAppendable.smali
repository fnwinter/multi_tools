.class final Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;
.super Ljava/lang/Object;
.implements Ljava/lang/Appendable;
.source "GlideException.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/GlideException;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "IndentedAppendable"
.end annotation

.field private final static EMPTY_SEQUENCE:Ljava/lang/String; = ""

.field private final static INDENT:Ljava/lang/String; = "  "

.field private final appendable:Ljava/lang/Appendable;

.field private printedNewLine:Z

.method constructor <init>(Ljava/lang/Appendable;)V
  .registers 3
  .line 235
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
  .line 233
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
  .line 236
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->appendable:Ljava/lang/Appendable;
    return-void
.end method

.method private safeSequence(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
    if-nez p1, :L0
  .line 272
    const-string p1, ""
  :L0
    return-object p1
.end method

.method public append(C)Ljava/lang/Appendable;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 241
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
    const/4 v1, 0
    if-eqz v0, :L0
  .line 242
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
  .line 243
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->appendable:Ljava/lang/Appendable;
    const-string v2, "  "
    invoke-interface { v0, v2 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
  :L0
    const/16 v0, 10
    if-ne p1, v0, :L1
    const/4 v1, 1
  :L1
  .line 245
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
  .line 246
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->appendable:Ljava/lang/Appendable;
    invoke-interface { v0, p1 }, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 252
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->safeSequence(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    const/4 v0, 0
  .line 253
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    move-result-object p1
    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 259
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->safeSequence(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  .line 260
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
    const/4 v1, 0
    if-eqz v0, :L0
  .line 261
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
  .line 262
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->appendable:Ljava/lang/Appendable;
    const-string v2, "  "
    invoke-interface { v0, v2 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
  :L0
  .line 264
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-lez v0, :L1
    add-int/lit8 v0, p3, -1
    invoke-interface { p1, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
    const/16 v2, 10
    if-ne v0, v2, :L1
    const/4 v1, 1
  :L1
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->printedNewLine:Z
  .line 265
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/GlideException$IndentedAppendable;->appendable:Ljava/lang/Appendable;
    invoke-interface { v0, p1, p2, p3 }, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    return-object p0
.end method
