.class Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;
.super Ljava/lang/Object;
.implements Landroid/text/style/LineHeightSpan;
.source "SpanUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/SpanUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "CustomLineHeightSpan"
.end annotation

.field final static ALIGN_CENTER:I = 2

.field final static ALIGN_TOP:I = 3

.field static sfm:Landroid/graphics/Paint$FontMetricsInt;

.field private final height:I

.field final mVerticalAlignment:I

.method constructor <init>(II)V
  .registers 3
  .line 1052
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1053
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->height:I
  .line 1054
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->mVerticalAlignment:I
    return-void
.end method

.method public chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V
  .registers 10
  .line 1061
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    if-nez p2, :L0
  .line 1062
    new-instance p2, Landroid/graphics/Paint$FontMetricsInt;
    invoke-direct { p2 }, Landroid/graphics/Paint$FontMetricsInt;-><init>()V
    sput-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
  .line 1063
    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
    iput v0, p2, Landroid/graphics/Paint$FontMetricsInt;->top:I
  .line 1064
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
    iput v0, p2, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
  .line 1065
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
    iput v0, p2, Landroid/graphics/Paint$FontMetricsInt;->descent:I
  .line 1066
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
    iput v0, p2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
  .line 1067
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->leading:I
    iput v0, p2, Landroid/graphics/Paint$FontMetricsInt;->leading:I
    goto :L1
  :L0
  .line 1069
    iget p2, p2, Landroid/graphics/Paint$FontMetricsInt;->top:I
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
  .line 1070
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget p2, p2, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
  .line 1071
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget p2, p2, Landroid/graphics/Paint$FontMetricsInt;->descent:I
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
  .line 1072
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget p2, p2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
  .line 1073
    sget-object p2, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
    iget p2, p2, Landroid/graphics/Paint$FontMetricsInt;->leading:I
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->leading:I
  :L1
  .line 1075
    iget p2, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->height:I
    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
    add-int/2addr v0, p5
    iget v1, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
    sub-int/2addr v0, v1
    sub-int/2addr v0, p4
    sub-int/2addr p2, v0
    const/4 v0, 3
    const/4 v1, 2
    if-lez p2, :L4
  .line 1077
    iget v2, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->mVerticalAlignment:I
    if-ne v2, v0, :L2
  .line 1078
    iget v2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
    add-int/2addr v2, p2
    iput v2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
    goto :L4
  :L2
    if-ne v2, v1, :L3
  .line 1080
    iget v2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
    div-int/2addr p2, v1
    add-int/2addr v2, p2
    iput v2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I
  .line 1081
    iget v2, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
    sub-int/2addr v2, p2
    iput v2, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
    goto :L4
  :L3
  .line 1083
    iget v2, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
    sub-int/2addr v2, p2
    iput v2, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I
  :L4
  .line 1086
    iget p2, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->height:I
    iget v2, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
    add-int/2addr p5, v2
    iget v2, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
    sub-int/2addr p5, v2
    sub-int/2addr p5, p4
    sub-int/2addr p2, p5
    if-lez p2, :L7
  .line 1088
    iget p4, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->mVerticalAlignment:I
    if-ne p4, v0, :L5
  .line 1089
    iget p4, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
    add-int/2addr p4, p2
    iput p4, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
    goto :L7
  :L5
    if-ne p4, v1, :L6
  .line 1091
    iget p4, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
    div-int/2addr p2, v1
    add-int/2addr p4, p2
    iput p4, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I
  .line 1092
    iget p4, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
    sub-int/2addr p4, p2
    iput p4, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
    goto :L7
  :L6
  .line 1094
    iget p4, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
    sub-int/2addr p4, p2
    iput p4, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I
  :L7
  .line 1097
    check-cast p1, Landroid/text/Spanned;
    invoke-interface { p1, p0 }, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I
    move-result p1
    if-ne p3, p1, :L8
    const/4 p1, 0
  .line 1098
    sput-object p1, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;->sfm:Landroid/graphics/Paint$FontMetricsInt;
  :L8
    return-void
.end method
