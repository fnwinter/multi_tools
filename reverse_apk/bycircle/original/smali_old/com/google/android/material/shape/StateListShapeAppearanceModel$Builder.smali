.class public final Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;
.super Ljava/lang/Object;
.source "StateListShapeAppearanceModel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/shape/StateListShapeAppearanceModel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation

.field private bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;

.field private bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;

.field private defaultShape:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private stateCount:I

.field private stateSpecs:[[I

.field private topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;

.field private topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;

.method private constructor <init>(Landroid/content/Context;I)V
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L0 .. :L1 } :L14
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L14
  .catch Landroid/content/res/Resources$NotFoundException; { :L0 .. :L1 } :L14
  .catchall { :L1 .. :L4 } :L8
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L5 .. :L6 } :L14
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L14
  .catch Landroid/content/res/Resources$NotFoundException; { :L5 .. :L6 } :L14
  .catchall { :L7 .. :L8 } :L8
  .catchall { :L9 .. :L10 } :L11
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L12 .. :L14 } :L14
  .catch Ljava/io/IOException; { :L12 .. :L14 } :L14
  .catch Landroid/content/res/Resources$NotFoundException; { :L12 .. :L14 } :L14
  .registers 7
  .line 90
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 91
    invoke-direct { p0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->initialize()V
  :L0
  .line 92
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;
    move-result-object p2
  :L1
  .line 93
    invoke-static { p2 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object v0
  :L2
  .line 96
    invoke-interface { p2 }, Landroid/content/res/XmlResourceParser;->next()I
    move-result v1
    const/4 v2, 2
    if-eq v1, v2, :L3
    const/4 v3, 1
    if-eq v1, v3, :L3
    goto :L2
  :L3
    if-ne v1, v2, :L7
  .line 103
    invoke-interface { p2 }, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;
    move-result-object v1
  .line 104
    const-string v2, "selector"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 105
    invoke-virtual { p1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    invoke-static { p0, p1, p2, v0, v1 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->access$000(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
  :L4
    if-eqz p2, :L15
  :L5
  .line 107
    invoke-interface { p2 }, Landroid/content/res/XmlResourceParser;->close()V
  :L6
    goto :L15
  :L7
  .line 101
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;
    const-string v0, "No start tag found"
    invoke-direct { p1, v0 }, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V
    throw p1
  :L8
    move-exception p1
    if-eqz p2, :L13
  :L9
  .line 92
    invoke-interface { p2 }, Landroid/content/res/XmlResourceParser;->close()V
  :L10
    goto :L13
  :L11
    move-exception p2
  :L12
    invoke-virtual { p1, p2 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L13
    throw p1
  :L14
  .line 109
    invoke-direct { p0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->initialize()V
  :L15
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;ILcom/google/android/material/shape/StateListShapeAppearanceModel$1;)V
  .registers 4
  .line 60
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;-><init>(Landroid/content/Context;I)V
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 3
  .line 85
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 86
    invoke-direct { p0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->initialize()V
  .line 87
    sget-object v0, Landroid/util/StateSet;->WILD_CARD:[I
    invoke-virtual { p0, v0, p1 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->addStateShapeAppearanceModel([ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
  .registers 6
  .line 71
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    iget v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->stateCount:I
    iput v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
  .line 73
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->defaultShape:Lcom/google/android/material/shape/ShapeAppearanceModel;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->defaultShape:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 74
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->stateSpecs:[[I
    array-length v0, v0
    new-array v0, v0, [[I
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
  .line 75
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    array-length v0, v0
    new-array v0, v0, [Lcom/google/android/material/shape/ShapeAppearanceModel;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 76
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->stateSpecs:[[I
    iget-object v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
    iget v2, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    const/4 v3, 0
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 77
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    iget-object v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    iget v2, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 79
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  .line 80
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  .line 81
    iget-object v0, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  .line 82
    iget-object p1, p1, Lcom/google/android/material/shape/StateListShapeAppearanceModel;->bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    iput-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    return-void
.end method

.method static synthetic access$1000(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)Lcom/google/android/material/shape/StateListCornerSize;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    return-object p0
.end method

.method static synthetic access$300(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    return p0
.end method

.method static synthetic access$400(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->defaultShape:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object p0
.end method

.method static synthetic access$500(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)[[I
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
    return-object p0
.end method

.method static synthetic access$600(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)[Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object p0
.end method

.method static synthetic access$700(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)Lcom/google/android/material/shape/StateListCornerSize;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    return-object p0
.end method

.method static synthetic access$800(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)Lcom/google/android/material/shape/StateListCornerSize;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    return-object p0
.end method

.method static synthetic access$900(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;)Lcom/google/android/material/shape/StateListCornerSize;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    return-object p0
.end method

.method private containsFlag(II)Z
  .registers 3
    or-int/2addr p2, p1
    if-ne p2, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private growArray(II)V
  .registers 6
  .line 184
    new-array v0, p2, [[I
  .line 185
    iget-object v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
    const/4 v2, 0
    invoke-static { v1, v2, v0, v2, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 186
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
  .line 187
    new-array p2, p2, [Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 188
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-static { v0, v2, p2, v2, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 189
    iput-object p2, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-void
.end method

.method private initialize()V
  .registers 3
  .line 114
    new-instance v0, Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->defaultShape:Lcom/google/android/material/shape/ShapeAppearanceModel;
    const/16 v0, 10
  .line 115
    new-array v1, v0, [[I
    iput-object v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
  .line 116
    new-array v0, v0, [Lcom/google/android/material/shape/ShapeAppearanceModel;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-void
.end method

.method public addStateShapeAppearanceModel([ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;
  .registers 5
  .line 146
    iget v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    if-eqz v0, :L0
    array-length v1, p1
    if-nez v1, :L1
  :L0
  .line 147
    iput-object p2, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->defaultShape:Lcom/google/android/material/shape/ShapeAppearanceModel;
  :L1
  .line 149
    iget-object v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
    array-length v1, v1
    if-lt v0, v1, :L2
    add-int/lit8 v1, v0, 10
  .line 150
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->growArray(II)V
  :L2
  .line 152
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateSpecs:[[I
    iget v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    aput-object p1, v0, v1
  .line 153
    iget-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    aput-object p2, p1, v1
    add-int/lit8 v1, v1, 1
  .line 154
    iput v1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    return-object p0
.end method

.method public build()Lcom/google/android/material/shape/StateListShapeAppearanceModel;
  .registers 3
  .line 194
    iget v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    const/4 v1, 0
    if-nez v0, :L0
    goto :L1
  :L0
    new-instance v0, Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    invoke-direct { v0, p0, v1 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel;-><init>(Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;Lcom/google/android/material/shape/StateListShapeAppearanceModel$1;)V
    move-object v1, v0
  :L1
    return-object v1
.end method

.method public setCornerSizeOverride(Lcom/google/android/material/shape/StateListCornerSize;I)Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;
  .registers 4
    const/4 v0, 1
  .line 123
    invoke-direct { p0, p2, v0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->containsFlag(II)Z
    move-result v0
    if-eqz v0, :L0
  .line 124
    iput-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L0
    const/4 v0, 2
  .line 126
    invoke-direct { p0, p2, v0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->containsFlag(II)Z
    move-result v0
    if-eqz v0, :L1
  .line 127
    iput-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L1
    const/4 v0, 4
  .line 129
    invoke-direct { p0, p2, v0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->containsFlag(II)Z
    move-result v0
    if-eqz v0, :L2
  .line 130
    iput-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L2
    const/16 v0, 8
  .line 132
    invoke-direct { p0, p2, v0 }, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->containsFlag(II)Z
    move-result p2
    if-eqz p2, :L3
  .line 133
    iput-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L3
    return-object p0
.end method

.method public withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;
  .registers 5
  .line 161
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    array-length v0, v0
    new-array v0, v0, [Lcom/google/android/material/shape/ShapeAppearanceModel;
    const/4 v1, 0
  :L0
  .line 163
    iget v2, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->stateCount:I
    if-ge v1, v2, :L1
  .line 164
    iget-object v2, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
    aget-object v2, v2, v1
    invoke-virtual { v2, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v2
    aput-object v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 166
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->shapeAppearanceModels:[Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 167
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    if-eqz v0, :L2
  .line 168
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/StateListCornerSize;->withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L2
  .line 170
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    if-eqz v0, :L3
  .line 171
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/StateListCornerSize;->withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->topRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L3
  .line 173
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    if-eqz v0, :L4
  .line 174
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/StateListCornerSize;->withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomLeftCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L4
  .line 176
    iget-object v0, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
    if-eqz v0, :L5
  .line 178
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/StateListCornerSize;->withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;->bottomRightCornerSizeOverride:Lcom/google/android/material/shape/StateListCornerSize;
  :L5
    return-object p0
.end method
