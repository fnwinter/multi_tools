.class public final Lcom/google/android/material/badge/BadgeState;
.super Ljava/lang/Object;
.source "BadgeState.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/badge/BadgeState$State;
  }
.end annotation

.field private final static BADGE_RESOURCE_TAG:Ljava/lang/String; = "badge"

.field badgeFixedEdge:I

.field final badgeHeight:F

.field final badgeRadius:F

.field final badgeWidth:F

.field final badgeWithTextHeight:F

.field final badgeWithTextRadius:F

.field final badgeWithTextWidth:F

.field private final currentState:Lcom/google/android/material/badge/BadgeState$State;

.field final horizontalInset:I

.field final horizontalInsetWithText:I

.field offsetAlignmentMode:I

.field private final overridingState:Lcom/google/android/material/badge/BadgeState$State;

.method constructor <init>(Landroid/content/Context;IIILcom/google/android/material/badge/BadgeState$State;)V
  .registers 11
  .line 92
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 70
    new-instance v0, Lcom/google/android/material/badge/BadgeState$State;
    invoke-direct { v0 }, Lcom/google/android/material/badge/BadgeState$State;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    if-nez p5, :L0
  .line 94
    new-instance p5, Lcom/google/android/material/badge/BadgeState$State;
    invoke-direct { p5 }, Lcom/google/android/material/badge/BadgeState$State;-><init>()V
  :L0
    if-eqz p2, :L1
  .line 97
    invoke-static { p5, p2 }, Lcom/google/android/material/badge/BadgeState$State;->access$002(Lcom/google/android/material/badge/BadgeState$State;I)I
  :L1
  .line 100
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$000(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p2
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/google/android/material/badge/BadgeState;->generateTypedArray(Landroid/content/Context;III)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 102
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p3
  .line 103
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeRadius:I
    const/4 v1, -1
  .line 104
    invoke-virtual { p2, p4, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p4
    int-to-float p4, p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeRadius:F
  .line 108
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p4
    sget v2, Lcom/google/android/material/R$dimen;->mtrl_badge_horizontal_edge_offset:I
  .line 109
    invoke-virtual { p4, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->horizontalInset:I
  .line 113
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p4
    sget v2, Lcom/google/android/material/R$dimen;->mtrl_badge_text_horizontal_edge_offset:I
  .line 114
    invoke-virtual { p4, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->horizontalInsetWithText:I
  .line 116
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeWithTextRadius:I
  .line 117
    invoke-virtual { p2, p4, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p4
    int-to-float p4, p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeWithTextRadius:F
  .line 118
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeWidth:I
    sget v2, Lcom/google/android/material/R$dimen;->m3_badge_size:I
  .line 119
    invoke-virtual { p3, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v2
    invoke-virtual { p2, p4, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeWidth:F
  .line 120
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeWithTextWidth:I
    sget v2, Lcom/google/android/material/R$dimen;->m3_badge_with_text_size:I
  .line 123
    invoke-virtual { p3, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v2
  .line 121
    invoke-virtual { p2, p4, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeWithTextWidth:F
  .line 124
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeHeight:I
    sget v2, Lcom/google/android/material/R$dimen;->m3_badge_size:I
  .line 125
    invoke-virtual { p3, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v2
    invoke-virtual { p2, p4, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeHeight:F
  .line 126
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeWithTextHeight:I
    sget v2, Lcom/google/android/material/R$dimen;->m3_badge_with_text_size:I
  .line 129
    invoke-virtual { p3, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v2
  .line 127
    invoke-virtual { p2, p4, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeWithTextHeight:F
  .line 131
    sget p4, Lcom/google/android/material/R$styleable;->Badge_offsetAlignmentMode:I
    const/4 v2, 1
  .line 132
    invoke-virtual { p2, p4, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->offsetAlignmentMode:I
  .line 134
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeFixedEdge:I
    const/4 v3, 0
  .line 135
    invoke-virtual { p2, p4, v3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p4
    iput p4, p0, Lcom/google/android/material/badge/BadgeState;->badgeFixedEdge:I
  .line 137
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$100(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    const/4 v4, -2
    if-ne p4, v4, :L2
    const/16 p4, 255
    goto :L3
  :L2
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$100(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
  :L3
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$102(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 142
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$200(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    if-eq p4, v4, :L4
  .line 143
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$200(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$202(Lcom/google/android/material/badge/BadgeState$State;I)I
    goto :L6
  :L4
  .line 144
    sget p4, Lcom/google/android/material/R$styleable;->Badge_number:I
    invoke-virtual { p2, p4 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p4
    if-eqz p4, :L5
  .line 145
    sget p4, Lcom/google/android/material/R$styleable;->Badge_number:I
    invoke-virtual { p2, p4, v3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p4
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$202(Lcom/google/android/material/badge/BadgeState$State;I)I
    goto :L6
  :L5
  .line 147
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$202(Lcom/google/android/material/badge/BadgeState$State;I)I
  :L6
  .line 150
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/String;
    move-result-object p4
    if-eqz p4, :L7
  .line 151
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/String;
    move-result-object p4
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/String;)Ljava/lang/String;
    goto :L8
  :L7
  .line 152
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeText:I
    invoke-virtual { p2, p4 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p4
    if-eqz p4, :L8
  .line 153
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeText:I
    invoke-virtual { p2, p4 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object p4
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/String;)Ljava/lang/String;
  :L8
  .line 156
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/CharSequence;
    move-result-object p4
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 159
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/CharSequence;
    move-result-object p4
    if-nez p4, :L9
  .line 160
    sget p4, Lcom/google/android/material/R$string;->mtrl_badge_numberless_content_description:I
    invoke-virtual { p1, p4 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p4
    goto :L10
  :L9
  .line 161
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/CharSequence;
    move-result-object p4
  :L10
  .line 158
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 164
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$600(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    if-nez p4, :L11
  .line 165
    sget p4, Lcom/google/android/material/R$plurals;->mtrl_badge_content_description:I
    goto :L12
  :L11
  .line 166
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$600(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
  :L12
  .line 163
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$602(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 169
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$700(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    if-nez p4, :L13
  .line 170
    sget p4, Lcom/google/android/material/R$string;->mtrl_exceed_max_badge_number_content_description:I
    goto :L14
  :L13
  .line 171
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$700(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
  :L14
  .line 168
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$702(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 173
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Boolean;
    move-result-object p4
    if-eqz p4, :L16
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Boolean;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p4
    if-eqz p4, :L15
    goto :L16
  :L15
    move v2, v3
  :L16
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p4
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Boolean;)Ljava/lang/Boolean;
  .line 176
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$900(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    if-ne p4, v4, :L17
  .line 177
    sget p4, Lcom/google/android/material/R$styleable;->Badge_maxCharacterCount:I
    invoke-virtual { p2, p4, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p4
    goto :L18
  :L17
  .line 178
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$900(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
  :L18
  .line 175
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$902(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 181
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1000(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
    if-ne p4, v4, :L19
  .line 182
    sget p4, Lcom/google/android/material/R$styleable;->Badge_maxNumber:I
    invoke-virtual { p2, p4, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p4
    goto :L20
  :L19
  .line 183
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1000(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result p4
  :L20
  .line 180
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1002(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 186
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-nez p4, :L21
  .line 187
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeShapeAppearance:I
    sget v1, Lcom/google/android/material/R$style;->ShapeAppearance_M3_Sys_Shape_Corner_Full:I
    invoke-virtual { p2, p4, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p4
    goto :L22
  :L21
  .line 190
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Integer;->intValue()I
    move-result p4
  :L22
  .line 186
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
  .line 185
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1102(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 193
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-nez p4, :L23
  .line 194
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeShapeAppearanceOverlay:I
    invoke-virtual { p2, p4, v3 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p4
    goto :L24
  :L23
  .line 195
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Integer;->intValue()I
    move-result p4
  :L24
  .line 193
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
  .line 192
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1202(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 198
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-nez p4, :L25
  .line 199
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeWithTextShapeAppearance:I
    sget v1, Lcom/google/android/material/R$style;->ShapeAppearance_M3_Sys_Shape_Corner_Full:I
    invoke-virtual { p2, p4, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p4
    goto :L26
  :L25
  .line 202
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Integer;->intValue()I
    move-result p4
  :L26
  .line 198
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
  .line 197
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 205
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-nez p4, :L27
  .line 206
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeWithTextShapeAppearanceOverlay:I
    invoke-virtual { p2, p4, v3 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p4
    goto :L28
  :L27
  .line 207
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Integer;->intValue()I
    move-result p4
  :L28
  .line 205
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
  .line 204
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 210
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-nez p4, :L29
  .line 211
    sget p4, Lcom/google/android/material/R$styleable;->Badge_backgroundColor:I
    invoke-static { p1, p2, p4 }, Lcom/google/android/material/badge/BadgeState;->readColorFromAttributes(Landroid/content/Context;Landroid/content/res/TypedArray;I)I
    move-result p4
    goto :L30
  :L29
  .line 212
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Integer;->intValue()I
    move-result p4
  :L30
  .line 210
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
  .line 209
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 215
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-nez p4, :L31
  .line 216
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeTextAppearance:I
    sget v1, Lcom/google/android/material/R$style;->TextAppearance_MaterialComponents_Badge:I
    invoke-virtual { p2, p4, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p4
    goto :L32
  :L31
  .line 219
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/Integer;->intValue()I
    move-result p4
  :L32
  .line 215
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
  .line 214
    invoke-static { v0, p4 }, Lcom/google/android/material/badge/BadgeState$State;->access$1602(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 223
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1700(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p4
    if-eqz p4, :L33
  .line 224
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1700(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    goto :L35
  :L33
  .line 225
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeTextColor:I
    invoke-virtual { p2, p4 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p4
    if-eqz p4, :L34
  .line 226
    sget p4, Lcom/google/android/material/R$styleable;->Badge_badgeTextColor:I
  .line 227
    invoke-static { p1, p2, p4 }, Lcom/google/android/material/badge/BadgeState;->readColorFromAttributes(Landroid/content/Context;Landroid/content/res/TypedArray;I)I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 226
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    goto :L35
  :L34
  .line 229
    new-instance p4, Lcom/google/android/material/resources/TextAppearance;
  .line 230
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-direct { p4, p1, v1 }, Lcom/google/android/material/resources/TextAppearance;-><init>(Landroid/content/Context;I)V
  .line 231
    invoke-virtual { p4 }, Lcom/google/android/material/resources/TextAppearance;->getTextColor()Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  :L35
  .line 235
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L36
  .line 236
    sget p1, Lcom/google/android/material/R$styleable;->Badge_badgeGravity:I
    const p4, 8388661
    invoke-virtual { p2, p1, p4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    goto :L37
  :L36
  .line 237
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L37
  .line 235
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 234
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 240
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1900(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L38
  .line 241
    sget p1, Lcom/google/android/material/R$styleable;->Badge_badgeWidePadding:I
    sget p4, Lcom/google/android/material/R$dimen;->mtrl_badge_long_text_horizontal_padding:I
  .line 243
    invoke-virtual { p3, p4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p4
  .line 241
    invoke-virtual { p2, p1, p4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    goto :L39
  :L38
  .line 244
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$1900(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L39
  .line 240
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 239
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1902(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 246
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2000(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L40
  .line 247
    sget p1, Lcom/google/android/material/R$styleable;->Badge_badgeVerticalPadding:I
    sget p4, Lcom/google/android/material/R$dimen;->m3_badge_with_text_vertical_padding:I
  .line 249
    invoke-virtual { p3, p4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p3
  .line 247
    invoke-virtual { p2, p1, p3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    goto :L41
  :L40
  .line 250
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2000(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L41
  .line 246
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 245
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2002(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 253
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L42
  .line 254
    sget p1, Lcom/google/android/material/R$styleable;->Badge_horizontalOffset:I
    invoke-virtual { p2, p1, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    goto :L43
  :L42
  .line 255
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L43
  .line 253
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 252
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2102(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 258
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L44
  .line 259
    sget p1, Lcom/google/android/material/R$styleable;->Badge_verticalOffset:I
    invoke-virtual { p2, p1, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    goto :L45
  :L44
  .line 260
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L45
  .line 258
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 257
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2202(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 266
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L46
  .line 267
    sget p1, Lcom/google/android/material/R$styleable;->Badge_horizontalOffsetWithText:I
  .line 269
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/Integer;->intValue()I
    move-result p3
  .line 267
    invoke-virtual { p2, p1, p3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    goto :L47
  :L46
  .line 270
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L47
  .line 266
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 265
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 273
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L48
  .line 274
    sget p1, Lcom/google/android/material/R$styleable;->Badge_verticalOffsetWithText:I
  .line 275
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/Integer;->intValue()I
    move-result p3
  .line 274
    invoke-virtual { p2, p1, p3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    goto :L49
  :L48
  .line 276
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L49
  .line 273
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 272
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 279
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L50
  .line 280
    sget p1, Lcom/google/android/material/R$styleable;->Badge_largeFontVerticalOffsetAdjustment:I
    invoke-virtual { p2, p1, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    goto :L51
  :L50
  .line 282
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L51
  .line 279
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 278
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 285
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L52
    move p1, v3
    goto :L53
  :L52
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L53
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 284
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2602(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 288
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2700(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    if-nez p1, :L54
    move p1, v3
    goto :L55
  :L54
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2700(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L55
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 287
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 291
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Boolean;
    move-result-object p1
    if-nez p1, :L56
  .line 292
    sget p1, Lcom/google/android/material/R$styleable;->Badge_autoAdjustToWithinGrandparentBounds:I
    invoke-virtual { p2, p1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    goto :L57
  :L56
  .line 293
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Boolean;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
  :L57
  .line 291
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
  .line 290
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Boolean;)Ljava/lang/Boolean;
  .line 295
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 297
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2900(Lcom/google/android/material/badge/BadgeState$State;)Ljava/util/Locale;
    move-result-object p1
    if-nez p1, :L58
  .line 300
    sget-object p1, Ljava/util/Locale$Category;->FORMAT:Ljava/util/Locale$Category;
    invoke-static { p1 }, Ljava/util/Locale;->getDefault(Ljava/util/Locale$Category;)Ljava/util/Locale;
    move-result-object p1
  .line 298
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2902(Lcom/google/android/material/badge/BadgeState$State;Ljava/util/Locale;)Ljava/util/Locale;
    goto :L59
  :L58
  .line 303
    invoke-static { p5 }, Lcom/google/android/material/badge/BadgeState$State;->access$2900(Lcom/google/android/material/badge/BadgeState$State;)Ljava/util/Locale;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2902(Lcom/google/android/material/badge/BadgeState$State;Ljava/util/Locale;)Ljava/util/Locale;
  :L59
  .line 306
    iput-object p5, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    return-void
.end method

.method private generateTypedArray(Landroid/content/Context;III)Landroid/content/res/TypedArray;
  .registers 12
    const/4 v0, 0
    if-eqz p2, :L0
  .line 317
    const-string v1, "badge"
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/drawable/DrawableUtils;->parseDrawableXml(Landroid/content/Context;ILjava/lang/CharSequence;)Landroid/util/AttributeSet;
    move-result-object p2
  .line 318
    invoke-interface { p2 }, Landroid/util/AttributeSet;->getStyleAttribute()I
    move-result v1
    move-object v2, p2
    goto :L1
  :L0
    const/4 p2, 0
    move-object v2, p2
    move v1, v0
  :L1
    if-nez v1, :L2
    move v5, p4
    goto :L3
  :L2
    move v5, v1
  :L3
  .line 324
    sget-object v3, Lcom/google/android/material/R$styleable;->Badge:[I
    new-array v6, v0, [I
    move-object v1, p1
    move v4, p3
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p1
    return-object p1
.end method

.method private static readColorFromAttributes(Landroid/content/Context;Landroid/content/res/TypedArray;I)I
  .registers 3
  .line 630
    invoke-static { p0, p1, p2 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result p0
    return p0
.end method

.method clearNumber()V
  .registers 2
    const/4 v0, -1
  .line 355
    invoke-virtual { p0, v0 }, Lcom/google/android/material/badge/BadgeState;->setNumber(I)V
    return-void
.end method

.method clearText()V
  .registers 2
    const/4 v0, 0
  .line 372
    invoke-virtual { p0, v0 }, Lcom/google/android/material/badge/BadgeState;->setText(Ljava/lang/String;)V
    return-void
.end method

.method getAdditionalHorizontalOffset()I
  .registers 2
  .line 550
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getAdditionalVerticalOffset()I
  .registers 2
  .line 560
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2700(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getAlpha()I
  .registers 2
  .line 376
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$100(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    return v0
.end method

.method getBackgroundColor()I
  .registers 2
  .line 404
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeGravity()I
  .registers 2
  .line 470
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeHorizontalPadding()I
  .registers 2
  .line 480
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1900(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeShapeAppearanceOverlayResId()I
  .registers 2
  .line 442
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeShapeAppearanceResId()I
  .registers 2
  .line 433
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeTextColor()I
  .registers 2
  .line 414
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1700(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeVerticalPadding()I
  .registers 2
  .line 490
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2000(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeWithTextShapeAppearanceOverlayResId()I
  .registers 2
  .line 460
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getBadgeWithTextShapeAppearanceResId()I
  .registers 2
  .line 451
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getContentDescriptionExceedsMaxBadgeNumberStringResource()I
  .registers 2
  .line 598
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$700(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    return v0
.end method

.method getContentDescriptionForText()Ljava/lang/CharSequence;
  .registers 2
  .line 569
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method getContentDescriptionNumberless()Ljava/lang/CharSequence;
  .registers 2
  .line 578
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method getContentDescriptionQuantityStrings()I
  .registers 2
  .line 588
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$600(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    return v0
.end method

.method getHorizontalOffsetWithText()I
  .registers 2
  .line 520
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getHorizontalOffsetWithoutText()I
  .registers 2
  .line 500
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2100(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getLargeFontVerticalOffsetAdjustment()I
  .registers 2
  .line 540
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2500(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getMaxCharacterCount()I
  .registers 2
  .line 385
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$900(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    return v0
.end method

.method getMaxNumber()I
  .registers 2
  .line 394
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1000(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    return v0
.end method

.method getNumber()I
  .registers 2
  .line 346
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$200(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    return v0
.end method

.method getNumberLocale()Ljava/util/Locale;
  .registers 2
  .line 607
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2900(Lcom/google/android/material/badge/BadgeState$State;)Ljava/util/Locale;
    move-result-object v0
    return-object v0
.end method

.method getOverridingState()Lcom/google/android/material/badge/BadgeState$State;
  .registers 2
  .line 329
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    return-object v0
.end method

.method getText()Ljava/lang/String;
  .registers 2
  .line 363
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method getTextAppearanceResId()I
  .registers 2
  .line 424
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$1600(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getVerticalOffsetWithText()I
  .registers 2
  .line 530
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2400(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method getVerticalOffsetWithoutText()I
  .registers 2
  .line 510
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2200(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method hasNumber()Z
  .registers 3
  .line 342
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$200(Lcom/google/android/material/badge/BadgeState$State;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method hasText()Z
  .registers 2
  .line 359
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$300(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method isAutoAdjustedToGrandparentBounds()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 618
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$2800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
.end method

.method isVisible()Z
  .registers 2
  .line 333
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeState$State;->access$800(Lcom/google/android/material/badge/BadgeState$State;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
.end method

.method setAdditionalHorizontalOffset(I)V
  .registers 4
  .line 554
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2602(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 555
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2602(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setAdditionalVerticalOffset(I)V
  .registers 4
  .line 564
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 565
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setAlpha(I)V
  .registers 3
  .line 380
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$102(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 381
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$102(Lcom/google/android/material/badge/BadgeState$State;I)I
    return-void
.end method

.method setAutoAdjustToGrandparentBounds(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 624
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Boolean;)Ljava/lang/Boolean;
  .line 625
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    return-void
.end method

.method setBackgroundColor(I)V
  .registers 4
  .line 408
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 409
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeGravity(I)V
  .registers 4
  .line 474
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 475
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeHorizontalPadding(I)V
  .registers 4
  .line 484
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1902(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 485
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1902(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeShapeAppearanceOverlayResId(I)V
  .registers 4
  .line 446
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1202(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 447
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1202(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeShapeAppearanceResId(I)V
  .registers 4
  .line 437
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1102(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 438
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1102(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeTextColor(I)V
  .registers 4
  .line 418
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 419
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1702(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeVerticalPadding(I)V
  .registers 4
  .line 494
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2002(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 495
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2002(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeWithTextShapeAppearanceOverlayResId(I)V
  .registers 4
  .line 464
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 465
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setBadgeWithTextShapeAppearanceResId(I)V
  .registers 4
  .line 455
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 456
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setContentDescriptionExceedsMaxBadgeNumberStringResource(I)V
  .registers 3
  .line 602
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$702(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 603
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$702(Lcom/google/android/material/badge/BadgeState$State;I)I
    return-void
.end method

.method setContentDescriptionForText(Ljava/lang/CharSequence;)V
  .registers 3
  .line 573
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 574
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    return-void
.end method

.method setContentDescriptionNumberless(Ljava/lang/CharSequence;)V
  .registers 3
  .line 582
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 583
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    return-void
.end method

.method setContentDescriptionQuantityStringsResource(I)V
  .registers 3
  .line 592
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$602(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 593
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$602(Lcom/google/android/material/badge/BadgeState$State;I)I
    return-void
.end method

.method setHorizontalOffsetWithText(I)V
  .registers 4
  .line 524
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 525
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setHorizontalOffsetWithoutText(I)V
  .registers 4
  .line 504
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2102(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 505
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2102(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setLargeFontVerticalOffsetAdjustment(I)V
  .registers 4
  .line 544
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 545
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2502(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setMaxCharacterCount(I)V
  .registers 3
  .line 389
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$902(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 390
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$902(Lcom/google/android/material/badge/BadgeState$State;I)I
    return-void
.end method

.method setMaxNumber(I)V
  .registers 3
  .line 398
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1002(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 399
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1002(Lcom/google/android/material/badge/BadgeState$State;I)I
    return-void
.end method

.method setNumber(I)V
  .registers 3
  .line 350
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$202(Lcom/google/android/material/badge/BadgeState$State;I)I
  .line 351
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$202(Lcom/google/android/material/badge/BadgeState$State;I)I
    return-void
.end method

.method setNumberLocale(Ljava/util/Locale;)V
  .registers 3
  .line 611
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2902(Lcom/google/android/material/badge/BadgeState$State;Ljava/util/Locale;)Ljava/util/Locale;
  .line 612
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2902(Lcom/google/android/material/badge/BadgeState$State;Ljava/util/Locale;)Ljava/util/Locale;
    return-void
.end method

.method setText(Ljava/lang/String;)V
  .registers 3
  .line 367
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/String;)Ljava/lang/String;
  .line 368
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$302(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/String;)Ljava/lang/String;
    return-void
.end method

.method setTextAppearanceResId(I)V
  .registers 4
  .line 428
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1602(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 429
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$1602(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setVerticalOffsetWithText(I)V
  .registers 4
  .line 534
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 535
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2402(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setVerticalOffsetWithoutText(I)V
  .registers 4
  .line 514
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2202(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
  .line 515
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$2202(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Integer;)Ljava/lang/Integer;
    return-void
.end method

.method setVisible(Z)V
  .registers 4
  .line 337
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->overridingState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/badge/BadgeState$State;->access$802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Boolean;)Ljava/lang/Boolean;
  .line 338
    iget-object v0, p0, Lcom/google/android/material/badge/BadgeState;->currentState:Lcom/google/android/material/badge/BadgeState$State;
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeState$State;->access$802(Lcom/google/android/material/badge/BadgeState$State;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    return-void
.end method
