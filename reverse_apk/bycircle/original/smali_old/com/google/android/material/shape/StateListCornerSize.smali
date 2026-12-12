.class public Lcom/google/android/material/shape/StateListCornerSize;
.super Ljava/lang/Object;
.source "StateListCornerSize.java"

.field private final static INITIAL_CAPACITY:I = 10

.field cornerSizes:[Lcom/google/android/material/shape/CornerSize;

.field private defaultCornerSize:Lcom/google/android/material/shape/CornerSize;

.field stateCount:I

.field stateSpecs:[[I

.method public constructor <init>()V
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 10
  .line 53
    new-array v1, v0, [[I
    iput-object v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
  .line 54
    new-array v0, v0, [Lcom/google/android/material/shape/CornerSize;
    iput-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    return-void
.end method

.method private addStateCornerSize([ILcom/google/android/material/shape/CornerSize;)V
  .registers 5
  .line 200
    iget v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    if-eqz v0, :L0
    array-length v1, p1
    if-nez v1, :L1
  :L0
  .line 201
    iput-object p2, p0, Lcom/google/android/material/shape/StateListCornerSize;->defaultCornerSize:Lcom/google/android/material/shape/CornerSize;
  :L1
  .line 203
    iget-object v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
    array-length v1, v1
    if-lt v0, v1, :L2
    add-int/lit8 v1, v0, 10
  .line 204
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/shape/StateListCornerSize;->growArray(II)V
  :L2
  .line 206
    iget-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
    iget v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    aput-object p1, v0, v1
  .line 207
    iget-object p1, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    aput-object p2, p1, v1
    add-int/lit8 v1, v1, 1
  .line 208
    iput v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    return-void
.end method

.method public static create(Landroid/content/Context;Landroid/content/res/TypedArray;ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/StateListCornerSize;
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L1 .. :L2 } :L15
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L15
  .catch Landroid/content/res/Resources$NotFoundException; { :L1 .. :L2 } :L15
  .catchall { :L2 .. :L5 } :L9
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L6 .. :L7 } :L15
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L15
  .catch Landroid/content/res/Resources$NotFoundException; { :L6 .. :L7 } :L15
  .catchall { :L8 .. :L9 } :L9
  .catchall { :L10 .. :L11 } :L12
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L13 .. :L15 } :L15
  .catch Ljava/io/IOException; { :L13 .. :L15 } :L15
  .catch Landroid/content/res/Resources$NotFoundException; { :L13 .. :L15 } :L15
  .registers 8
    const/4 v0, 0
  .line 78
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v0
    if-nez v0, :L0
  .line 80
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getCornerSize(Landroid/content/res/TypedArray;ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/CornerSize;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/shape/StateListCornerSize;->create(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object p0
    return-object p0
  :L0
  .line 82
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;
    move-result-object v1
  .line 83
    const-string/jumbo v2, "xml"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 84
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getCornerSize(Landroid/content/res/TypedArray;ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/CornerSize;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/shape/StateListCornerSize;->create(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object p0
    return-object p0
  :L1
  .line 86
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;
    move-result-object p1
  :L2
  .line 87
    new-instance p2, Lcom/google/android/material/shape/StateListCornerSize;
    invoke-direct { p2 }, Lcom/google/android/material/shape/StateListCornerSize;-><init>()V
  .line 88
    invoke-static { p1 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object v0
  :L3
  .line 91
    invoke-interface { p1 }, Landroid/content/res/XmlResourceParser;->next()I
    move-result v1
    const/4 v2, 2
    if-eq v1, v2, :L4
    const/4 v3, 1
    if-eq v1, v3, :L4
    goto :L3
  :L4
    if-ne v1, v2, :L8
  .line 98
    invoke-interface { p1 }, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;
    move-result-object v1
  .line 99
    const-string v2, "selector"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L5
  .line 100
    invoke-virtual { p0 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    invoke-direct { p2, p0, p1, v0, v1 }, Lcom/google/android/material/shape/StateListCornerSize;->loadCornerSizesFromItems(Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
  :L5
    if-eqz p1, :L7
  :L6
  .line 103
    invoke-interface { p1 }, Landroid/content/res/XmlResourceParser;->close()V
  :L7
    return-object p2
  :L8
  .line 96
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;
    const-string p2, "No start tag found"
    invoke-direct { p0, p2 }, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V
    throw p0
  :L9
    move-exception p0
    if-eqz p1, :L14
  :L10
  .line 86
    invoke-interface { p1 }, Landroid/content/res/XmlResourceParser;->close()V
  :L11
    goto :L14
  :L12
    move-exception p1
  :L13
    invoke-virtual { p0, p1 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L14
    throw p0
  :L15
  .line 104
    invoke-static { p3 }, Lcom/google/android/material/shape/StateListCornerSize;->create(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object p0
    return-object p0
.end method

.method public static create(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/StateListCornerSize;
  .registers 3
  .line 110
    new-instance v0, Lcom/google/android/material/shape/StateListCornerSize;
    invoke-direct { v0 }, Lcom/google/android/material/shape/StateListCornerSize;-><init>()V
  .line 111
    sget-object v1, Landroid/util/StateSet;->WILD_CARD:[I
    invoke-direct { v0, v1, p0 }, Lcom/google/android/material/shape/StateListCornerSize;->addStateCornerSize([ILcom/google/android/material/shape/CornerSize;)V
    return-object v0
.end method

.method private growArray(II)V
  .registers 6
  .line 212
    new-array v0, p2, [[I
  .line 213
    iget-object v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
    const/4 v2, 0
    invoke-static { v1, v2, v0, v2, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 214
    iput-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
  .line 215
    new-array p2, p2, [Lcom/google/android/material/shape/CornerSize;
  .line 216
    iget-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    invoke-static { v0, v2, p2, v2, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 217
    iput-object p2, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    return-void
.end method

.method private indexOfStateSet([I)I
  .registers 5
  .line 147
    iget-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
    const/4 v1, 0
  :L0
  .line 148
    iget v2, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    if-ge v1, v2, :L2
  .line 149
    aget-object v2, v0, v1
    invoke-static { v2, p1 }, Landroid/util/StateSet;->stateSetMatches([I[I)Z
    move-result v2
    if-eqz v2, :L1
    return v1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, -1
    return p1
.end method

.method private loadCornerSizesFromItems(Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 16
  .line 162
    invoke-interface { p2 }, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I
    move-result v0
    const/4 v1, 1
    add-int/2addr v0, v1
  :L0
  .line 166
    invoke-interface { p2 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result v2
    if-eq v2, v1, :L10
  .line 167
    invoke-interface { p2 }, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I
    move-result v3
    if-ge v3, v0, :L1
    const/4 v4, 3
    if-eq v2, v4, :L10
  :L1
    const/4 v4, 2
    if-ne v2, v4, :L0
    if-gt v3, v0, :L0
  .line 170
    invoke-interface { p2 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "item"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    goto :L0
  :L2
  .line 174
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const/4 v3, 0
    if-nez p4, :L3
  .line 177
    sget-object v4, Lcom/google/android/material/R$styleable;->ShapeAppearance:[I
    invoke-virtual { v2, p3, v4 }, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v2
    goto :L4
  :L3
  .line 178
    sget-object v2, Lcom/google/android/material/R$styleable;->ShapeAppearance:[I
    invoke-virtual { p4, p3, v2, v3, v3 }, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object v2
  :L4
  .line 180
    sget v4, Lcom/google/android/material/R$styleable;->ShapeAppearance_cornerSize:I
    new-instance v5, Lcom/google/android/material/shape/AbsoluteCornerSize;
    const/4 v6, 0
    invoke-direct { v5, v6 }, Lcom/google/android/material/shape/AbsoluteCornerSize;-><init>(F)V
  .line 181
    invoke-static { v2, v4, v5 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getCornerSize(Landroid/content/res/TypedArray;ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/CornerSize;
    move-result-object v4
  .line 182
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 186
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getAttributeCount()I
    move-result v2
  .line 187
    new-array v5, v2, [I
    move v6, v3
    move v7, v6
  :L5
    if-ge v6, v2, :L9
  .line 189
    invoke-interface { p3, v6 }, Landroid/util/AttributeSet;->getAttributeNameResource(I)I
    move-result v8
  .line 190
    sget v9, Lcom/google/android/material/R$attr;->cornerSize:I
    if-eq v8, v9, :L8
    add-int/lit8 v9, v7, 1
  .line 191
    invoke-interface { p3, v6, v3 }, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z
    move-result v10
    if-eqz v10, :L6
    goto :L7
  :L6
    neg-int v8, v8
  :L7
    aput v8, v5, v7
    move v7, v9
  :L8
    add-int/lit8 v6, v6, 1
    goto :L5
  :L9
  .line 194
    invoke-static { v5, v7 }, Landroid/util/StateSet;->trimStateSet([II)[I
    move-result-object v2
  .line 195
    invoke-direct { p0, v2, v4 }, Lcom/google/android/material/shape/StateListCornerSize;->addStateCornerSize([ILcom/google/android/material/shape/CornerSize;)V
    goto :L0
  :L10
    return-void
.end method

.method public getCornerSizeForState([I)Lcom/google/android/material/shape/CornerSize;
  .registers 3
  .line 139
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/StateListCornerSize;->indexOfStateSet([I)I
    move-result p1
    if-gez p1, :L0
  .line 141
    sget-object p1, Landroid/util/StateSet;->WILD_CARD:[I
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/StateListCornerSize;->indexOfStateSet([I)I
    move-result p1
  :L0
    if-gez p1, :L1
  .line 143
    iget-object p1, p0, Lcom/google/android/material/shape/StateListCornerSize;->defaultCornerSize:Lcom/google/android/material/shape/CornerSize;
    goto :L2
  :L1
    iget-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    aget-object p1, v0, p1
  :L2
    return-object p1
.end method

.method public getDefaultCornerSize()Lcom/google/android/material/shape/CornerSize;
  .registers 2
  .line 134
    iget-object v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->defaultCornerSize:Lcom/google/android/material/shape/CornerSize;
    return-object v0
.end method

.method public isStateful()Z
  .registers 3
  .line 129
    iget v0, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    const/4 v1, 1
    if-le v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method public withTransformedCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;)Lcom/google/android/material/shape/StateListCornerSize;
  .registers 7
  .line 117
    new-instance v0, Lcom/google/android/material/shape/StateListCornerSize;
    invoke-direct { v0 }, Lcom/google/android/material/shape/StateListCornerSize;-><init>()V
  .line 118
    iget v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    iput v1, v0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
  .line 119
    iget-object v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
    array-length v1, v1
    new-array v1, v1, [[I
    iput-object v1, v0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
  .line 120
    iget-object v2, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateSpecs:[[I
    array-length v3, v2
    const/4 v4, 0
    invoke-static { v2, v4, v1, v4, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 121
    iget-object v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    array-length v1, v1
    new-array v1, v1, [Lcom/google/android/material/shape/CornerSize;
    iput-object v1, v0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
  :L0
  .line 122
    iget v1, p0, Lcom/google/android/material/shape/StateListCornerSize;->stateCount:I
    if-ge v4, v1, :L1
  .line 123
    iget-object v1, v0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    iget-object v2, p0, Lcom/google/android/material/shape/StateListCornerSize;->cornerSizes:[Lcom/google/android/material/shape/CornerSize;
    aget-object v2, v2, v4
    invoke-interface { p1, v2 }, Lcom/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator;->apply(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/CornerSize;
    move-result-object v2
    aput-object v2, v1, v4
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    return-object v0
.end method
