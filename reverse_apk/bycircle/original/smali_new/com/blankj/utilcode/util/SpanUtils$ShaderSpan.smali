.class Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;
.super Landroid/text/style/CharacterStyle;
.implements Landroid/text/style/UpdateAppearance;
.source "SpanUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/SpanUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ShaderSpan"
.end annotation

.field private mShader:Landroid/graphics/Shader;

.method private constructor <init>(Landroid/graphics/Shader;)V
  .registers 2
  .line 1429
    invoke-direct { p0 }, Landroid/text/style/CharacterStyle;-><init>()V
  .line 1430
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;->mShader:Landroid/graphics/Shader;
    return-void
.end method

.method synthetic constructor <init>(Landroid/graphics/Shader;Lcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 3
  .line 1426
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;-><init>(Landroid/graphics/Shader;)V
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
  .registers 3
  .line 1435
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;->mShader:Landroid/graphics/Shader;
    invoke-virtual { p1, v0 }, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    return-void
.end method
