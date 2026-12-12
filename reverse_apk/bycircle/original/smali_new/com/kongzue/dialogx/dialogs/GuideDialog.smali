.class public Lcom/kongzue/dialogx/dialogs/GuideDialog;
.super Lcom/kongzue/dialogx/dialogs/CustomDialog;
.source "GuideDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  }
.end annotation

.field protected maskColor:I

.field protected onStageLightPathClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected stageLightFilletRadius:F

.field stageLightPaint:Landroid/graphics/Paint;

.field stageLightPathStub:Landroid/view/View;

.field protected stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;

.field protected tipImage:Landroid/graphics/drawable/Drawable;

.method protected constructor <init>()V
  .registers 2
  .line 57
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;-><init>()V
  .line 50
    sget-object v0, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->CIRCLE_OUTSIDE:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    const/4 v0, -1
  .line 53
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->maskColor:I
  .line 58
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_alpha_enter:I
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->enterAnimResId:I
  .line 59
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->exitAnimResId:I
    const/16 v0, 81
  .line 60
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
    return-void
.end method

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImageResId"
    }
  .end annotation
  .registers 3
  .line 106
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 107
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(ILcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "tipImageResId",
      "align"
    }
  .end annotation
  .registers 4
  .line 121
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 122
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 123
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 111
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 112
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "tipImage",
      "align"
    }
  .end annotation
  .registers 5
  .line 127
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 128
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 129
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImage"
    }
  .end annotation
  .registers 2
  .line 116
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 117
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "tipImage",
      "align"
    }
  .end annotation
  .registers 3
  .line 133
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 134
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 135
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "tipImageResId"
    }
  .end annotation
  .registers 3
  .line 150
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 151
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 152
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "tipImageResId",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 4
  .line 189
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 190
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 191
    iput p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
  .line 192
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 156
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 157
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 158
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-direct { p1, v0, p2 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/graphics/Bitmap;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 4
  .line 196
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 197
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 198
    iput p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
  .line 199
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    invoke-direct { p1, p3, p2 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "tipImage"
    }
  .end annotation
  .registers 3
  .line 162
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 163
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 164
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 4
  .line 203
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 204
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 205
    iput p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
  .line 206
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType"
    }
  .end annotation
  .registers 3
  .line 68
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 69
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 70
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImageResId"
    }
  .end annotation
  .registers 4
  .line 168
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 169
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 170
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 171
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, p3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImageResId",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 5
  .line 82
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 83
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 84
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, p3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 85
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 86
    iput p4, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 175
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 176
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 177
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 178
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object p2
    invoke-direct { p1, p2, p3 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/Bitmap;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 6
  .line 90
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 91
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 92
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-direct { p1, v0, p3 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 93
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 94
    iput p4, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 182
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 183
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 184
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 185
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/drawable/Drawable;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 5
  .line 98
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 99
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 100
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 101
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 102
    iput p4, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Lcom/kongzue/dialogx/interfaces/OnBindView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "onBindView",
      "alignBaseViewGravity"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;I)V"
    }
  .end annotation
  .registers 5
  .line 74
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 75
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 76
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 77
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 78
    iput p4, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 139
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 140
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onBindView",
      "align"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 144
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
  .line 145
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 146
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    return-void
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .registers 1
  .line 64
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>()V
    return-object v0
.end method

.method private getStageLightPaint()Landroid/graphics/Paint;
  .registers 3
  .line 632
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPaint:Landroid/graphics/Paint;
    if-nez v0, :L0
  .line 633
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPaint:Landroid/graphics/Paint;
    const/high16 v1, -1
  .line 634
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 635
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 636
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  :L0
  .line 638
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPaint:Landroid/graphics/Paint;
    return-object v0
.end method

.method public static show(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImageResId"
    }
  .end annotation
  .registers 2
  .line 224
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(ILcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "tipImageResId",
      "align"
    }
  .end annotation
  .registers 3
  .line 236
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(ILcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
  .line 237
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .line 238
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImage"
    }
  .end annotation
  .registers 2
  .line 228
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/graphics/Bitmap;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/graphics/Bitmap;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "tipImage",
      "align"
    }
  .end annotation
  .registers 3
  .line 242
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/graphics/Bitmap;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
  .line 243
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .line 244
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImage"
    }
  .end annotation
  .registers 2
  .line 232
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/graphics/drawable/Drawable;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "tipImage",
      "align"
    }
  .end annotation
  .registers 3
  .line 248
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/graphics/drawable/Drawable;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "tipImageResId"
    }
  .end annotation
  .registers 3
  .line 272
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;II)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "tipImageResId",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 4
  .line 296
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;II)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "tipImage"
    }
  .end annotation
  .registers 3
  .line 276
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Landroid/graphics/Bitmap;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Landroid/graphics/Bitmap;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 4
  .line 300
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Landroid/graphics/Bitmap;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "tipImage"
    }
  .end annotation
  .registers 3
  .line 280
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Landroid/graphics/drawable/Drawable;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 4
  .line 304
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType"
    }
  .end annotation
  .registers 3
  .line 252
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImageResId"
    }
  .end annotation
  .registers 4
  .line 284
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;II)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImageResId",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 5
  .line 260
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;II)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 288
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/Bitmap;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/Bitmap;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 5
  .line 264
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/Bitmap;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 292
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/drawable/Drawable;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "tipImage",
      "alignBaseViewGravity"
    }
  .end annotation
  .registers 5
  .line 268
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Landroid/graphics/drawable/Drawable;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Lcom/kongzue/dialogx/interfaces/OnBindView;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "stageLightType",
      "onBindView",
      "alignBaseViewGravity"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;I)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 5
  .line 256
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Landroid/view/View;Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;Lcom/kongzue/dialogx/interfaces/OnBindView;I)V
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 2
  .line 211
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 212
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    return-object v0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onBindView",
      "align"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;",
      ")",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 3
  .line 217
    new-instance v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 218
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .line 219
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    return-object v0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 320
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .registers 2
  .line 352
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 694
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getOnStageLightPathClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 684
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onStageLightPathClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getStageLightFilletRadius()F
  .registers 2
  .line 674
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightFilletRadius:F
    return v0
.end method

.method public getStageLightType()Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .registers 2
  .line 642
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    return-object v0
.end method

.method public getTipImage()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 652
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method protected onDialogRefreshUI()V
  .registers 4
  .line 531
    invoke-super { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onDialogRefreshUI()V
  .line 532
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 533
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setFocusable(Z)V
  .line 534
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setFocusableInTouchMode(Z)V
  .line 535
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 536
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setClickable(Z)V
  .line 538
    new-instance v0, Landroid/widget/ImageView;
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 539
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    const/4 v1, 1
  .line 540
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V
  .line 541
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v2, -2
    invoke-direct { v1, v2, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 542
    new-instance v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$1;
    invoke-direct { v1, p0, v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$1;-><init>(Lcom/kongzue/dialogx/dialogs/GuideDialog;Landroid/view/View;)V
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 548
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v1
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
  .line 550
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getOnStageLightPathClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
    if-eqz v0, :L1
  .line 551
    new-instance v0, Landroid/view/View;
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
  .line 552
    new-instance v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$2;-><init>(Lcom/kongzue/dialogx/dialogs/GuideDialog;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 560
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->addView(Landroid/view/View;)V
    return-void
  :L1
  .line 562
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/view/ViewGroup;
    if-eqz v0, :L2
  .line 563
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L2
    return-void
.end method

.method protected onDialogShow()V
  .registers 3
  .line 521
    invoke-super { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onDialogShow()V
  .line 522
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
    if-nez v0, :L1
  .line 523
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->maskColor:I
    const/4 v1, -1
    if-ne v0, v1, :L0
    sget v0, Lcom/kongzue/dialogx/R$color;->black50:I
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getColor(I)I
    move-result v0
  :L0
    invoke-super { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L1
    return-void
.end method

.method protected onGetBaseViewLoc([I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseViewLoc"
    }
  .end annotation
  .registers 15
  .line 570
    invoke-super { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onGetBaseViewLoc([I)V
  .line 571
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 574
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v1
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 575
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v2, 0
  .line 577
    aget v2, p1, v2
    const/4 v3, 1
  .line 578
    aget v4, p1, v3
    const/4 v5, 2
  .line 579
    aget v6, p1, v5
    const/4 v7, 3
  .line 580
    aget p1, p1, v7
  .line 581
    div-int/lit8 v8, v6, 2
  .line 582
    div-int/lit8 v9, p1, 2
  .line 584
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    if-eqz v10, :L4
    invoke-virtual { v10 }, Landroid/view/View;->getX()F
    move-result v10
    int-to-float v11, v2
    cmpl-float v10, v10, v11
    if-nez v10, :L1
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getY()F
    move-result v10
    int-to-float v12, v4
    cmpl-float v10, v10, v12
    if-eqz v10, :L4
  :L1
  .line 585
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v10
    check-cast v10, Landroid/widget/RelativeLayout$LayoutParams;
    if-nez v10, :L2
  .line 587
    new-instance v10, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v10, v6, p1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    goto :L3
  :L2
  .line 589
    iput v6, v10, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 590
    iput p1, v10, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  :L3
  .line 592
    iget-object v12, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v12, v10 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 593
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    invoke-virtual { v10, v11 }, Landroid/view/View;->setX(F)V
  .line 594
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPathStub:Landroid/view/View;
    int-to-float v11, v4
    invoke-virtual { v10, v11 }, Landroid/view/View;->setY(F)V
  :L4
  .line 597
    sget-object v10, Lcom/kongzue/dialogx/dialogs/GuideDialog$3;->$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I
    iget-object v11, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    invoke-virtual { v11 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->ordinal()I
    move-result v11
    aget v10, v10, v11
    if-eq v10, v3, :L9
    if-eq v10, v5, :L8
    if-eq v10, v7, :L7
    const/4 v3, 4
    if-eq v10, v3, :L6
    const/4 v3, 5
    if-eq v10, v3, :L5
    goto/16 :L10
  :L5
  .line 618
    invoke-static { v6, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
  .line 619
    new-instance v3, Landroid/graphics/RectF;
    add-int/2addr v2, v8
    div-int/lit8 v5, p1, 2
    sub-int/2addr v2, v5
    int-to-float v6, v2
    add-int/2addr v4, v9
    sub-int/2addr v4, v5
    int-to-float v5, v4
    add-int/2addr v2, p1
    int-to-float v2, v2
    add-int/2addr v4, p1
    int-to-float p1, v4
    invoke-direct { v3, v6, v5, v2, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightFilletRadius:F
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getStageLightPaint()Landroid/graphics/Paint;
    move-result-object v2
    invoke-virtual { v1, v3, p1, p1, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    goto :L10
  :L6
  .line 613
    invoke-static { v6, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
  .line 614
    new-instance v3, Landroid/graphics/RectF;
    add-int/2addr v2, v8
    div-int/lit8 v5, p1, 2
    sub-int/2addr v2, v5
    int-to-float v6, v2
    add-int/2addr v4, v9
    sub-int/2addr v4, v5
    int-to-float v5, v4
    add-int/2addr v2, p1
    int-to-float v2, v2
    add-int/2addr v4, p1
    int-to-float p1, v4
    invoke-direct { v3, v6, v5, v2, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightFilletRadius:F
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getStageLightPaint()Landroid/graphics/Paint;
    move-result-object v2
    invoke-virtual { v1, v3, p1, p1, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    goto :L10
  :L7
  .line 609
    new-instance v3, Landroid/graphics/RectF;
    int-to-float v5, v2
    int-to-float v7, v4
    add-int/2addr v2, v6
    int-to-float v2, v2
    add-int/2addr v4, p1
    int-to-float p1, v4
    invoke-direct { v3, v5, v7, v2, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightFilletRadius:F
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getStageLightPaint()Landroid/graphics/Paint;
    move-result-object v2
    invoke-virtual { v1, v3, p1, p1, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    goto :L10
  :L8
  .line 604
    invoke-static { v6, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    div-int/2addr p1, v5
    add-int/2addr v2, v8
    int-to-float v2, v2
    add-int/2addr v4, v9
    int-to-float v3, v4
    int-to-float p1, p1
  .line 605
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getStageLightPaint()Landroid/graphics/Paint;
    move-result-object v4
    invoke-virtual { v1, v2, v3, p1, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    goto :L10
  :L9
    mul-int p1, v8, v8
    mul-int v3, v9, v9
    add-int/2addr p1, v3
    int-to-double v5, p1
  .line 599
    invoke-static { v5, v6 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v5
    double-to-int p1, v5
    add-int/2addr v2, v8
    int-to-float v2, v2
    add-int/2addr v4, v9
    int-to-float v3, v4
    int-to-float p1, p1
  .line 600
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getStageLightPaint()Landroid/graphics/Paint;
    move-result-object v4
    invoke-virtual { v1, v2, v3, p1, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L10
  .line 623
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightPaint:Landroid/graphics/Paint;
    const/4 v2, 0
    invoke-virtual { p1, v2 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
  .line 624
    iget p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->maskColor:I
    const/4 v2, -1
    if-ne p1, v2, :L11
    sget p1, Lcom/kongzue/dialogx/R$color;->black50:I
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getColor(I)I
    move-result p1
  :L11
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_OUT:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v1, p1, v2 }, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V
  .line 625
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { p1, v1, v0 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
  .line 626
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public bridge synthetic removeCustomView()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .registers 2
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->removeCustomView()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object v0
    return-object v0
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .registers 2
  .line 362
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 363
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setAlign(Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "align"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAlign(Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setAlign(Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "align"
    }
  .end annotation
  .registers 2
  .line 384
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    return-object p0
.end method

.method public bridge synthetic setAlignBaseViewGravity(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "alignGravity"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAlignBaseViewGravity(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "baseView",
      "alignGravity"
    }
  .end annotation
  .registers 3
  .line 40
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setAlignBaseViewGravity(Landroid/view/View;IIIII)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      "baseView",
      "alignGravity",
      "marginLeft",
      "marginTop",
      "marginRight",
      "marginBottom"
    }
  .end annotation
  .registers 7
  .line 40
    invoke-virtual/range { p0 .. p6 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAlignBaseViewGravity(Landroid/view/View;IIIII)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setAlignBaseViewGravity(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "alignGravity"
    }
  .end annotation
  .registers 3
  .line 444
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
  .line 445
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
    if-eqz p1, :L0
    const/4 p1, 4
  .line 446
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseViewLoc:[I
  .line 447
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseViewLoc:[I
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  :L0
    const/4 p1, 1
  .line 449
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    return-object p0
.end method

.method public setAlignBaseViewGravity(Landroid/view/View;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseView"
    }
  .end annotation
  .registers 3
  .line 436
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
    const/4 v0, 4
  .line 437
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseViewLoc:[I
  .line 438
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseViewLoc:[I
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 p1, 1
  .line 439
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    return-object p0
.end method

.method public setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "alignGravity"
    }
  .end annotation
  .registers 3
  .line 427
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseView:Landroid/view/View;
  .line 428
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->alignViewGravity:I
    const/4 p2, 4
  .line 429
    new-array p2, p2, [I
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseViewLoc:[I
  .line 430
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->baseViewLoc:[I
    invoke-virtual { p1, p2 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 p1, 1
  .line 431
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    return-object p0
.end method

.method public setAlignBaseViewGravity(Landroid/view/View;IIIII)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "baseView",
      "alignGravity",
      "marginLeft",
      "marginTop",
      "marginRight",
      "marginBottom"
    }
  .end annotation
  .registers 7
  .line 455
    filled-new-array { p3, p4, p5, p6 }, [I
    move-result-object p3
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
  .line 456
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setAnimResId(II)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "enterAnimResId",
      "exitAnimResId"
    }
  .end annotation
  .registers 3
  .line 40
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAnimResId(II)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "enterAnimResId",
      "exitAnimResId"
    }
  .end annotation
  .registers 3
  .line 378
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->enterAnimResId:I
  .line 379
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->exitAnimResId:I
    return-object p0
.end method

.method public bridge synthetic setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "autoUnsafePlacePadding"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoUnsafePlacePadding"
    }
  .end annotation
  .registers 2
  .line 389
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->autoUnsafePlacePadding:Z
  .line 390
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setBaseViewMargin(IIII)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096
    }
    names = {
      "marginLeft",
      "marginTop",
      "marginRight",
      "marginBottom"
    }
  .end annotation
  .registers 5
  .line 40
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBaseViewMargin(IIII)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setBaseViewMargin([I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "marginRelativeBaseView"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBaseViewMargin([I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBaseViewMargin(IIII)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "marginLeft",
      "marginTop",
      "marginRight",
      "marginBottom"
    }
  .end annotation
  .registers 5
  .line 466
    filled-new-array { p1, p2, p3, p4 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
    return-object p0
.end method

.method public setBaseViewMargin([I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginRelativeBaseView"
    }
  .end annotation
  .registers 2
  .line 460
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
    return-object p0
.end method

.method public bridge synthetic setBaseViewMarginBottom(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "marginBottom"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBaseViewMarginBottom(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBaseViewMarginBottom(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginBottom"
    }
  .end annotation
  .registers 4
  .line 486
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
    const/4 v1, 3
    aput p1, v0, v1
    return-object p0
.end method

.method public bridge synthetic setBaseViewMarginLeft(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBaseViewMarginLeft(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBaseViewMarginLeft(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginLeft"
    }
  .end annotation
  .registers 4
  .line 471
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
    const/4 v1, 0
    aput p1, v0, v1
    return-object p0
.end method

.method public bridge synthetic setBaseViewMarginRight(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "marginRight"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBaseViewMarginRight(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBaseViewMarginRight(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginRight"
    }
  .end annotation
  .registers 4
  .line 481
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
    const/4 v1, 2
    aput p1, v0, v1
    return-object p0
.end method

.method public bridge synthetic setBaseViewMarginTop(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "marginTop"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBaseViewMarginTop(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBaseViewMarginTop(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "marginTop"
    }
  .end annotation
  .registers 4
  .line 476
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->marginRelativeBaseView:[I
    const/4 v1, 1
    aput p1, v0, v1
    return-object p0
.end method

.method public bridge synthetic setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 422
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public bridge synthetic setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 346
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 347
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBindView"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 2
  .line 356
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 357
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 417
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public bridge synthetic setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogLifecycleCallback"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogLifecycleCallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 3
  .line 324
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 325
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public bridge synthetic setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 2
  .line 698
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public bridge synthetic setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 40
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 407
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public bridge synthetic setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "enterAnimResId"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimResId"
    }
  .end annotation
  .registers 2
  .line 368
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->enterAnimResId:I
    return-object p0
.end method

.method public bridge synthetic setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 40
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 412
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public bridge synthetic setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "exitAnimResId"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimResId"
    }
  .end annotation
  .registers 2
  .line 373
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->exitAnimResId:I
    return-object p0
.end method

.method public bridge synthetic setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "fullscreen"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setFullScreen(Z)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fullscreen"
    }
  .end annotation
  .registers 2
  .line 395
    iget-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->autoUnsafePlacePadding:Z
    xor-int/lit8 p1, p1, 1
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->autoUnsafePlacePadding:Z
  .line 396
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setHeight(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "height"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setHeight(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setHeight(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "height"
    }
  .end annotation
  .registers 2
  .line 509
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->height:I
  .line 510
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 401
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->maskColor:I
  .line 402
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 2
  .line 330
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 331
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 2
  .line 515
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setOnStageLightPathClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onStageLightPathClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/GuideDialog;"
    }
  .end annotation
  .registers 2
  .line 688
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->onStageLightPathClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 689
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public setStageLightFilletRadius(F)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stageLightFilletRadius"
    }
  .end annotation
  .registers 2
  .line 678
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightFilletRadius:F
  .line 679
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public setStageLightType(Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stageLightType"
    }
  .end annotation
  .registers 2
  .line 646
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->stageLightType:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
  .line 647
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 336
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public bridge synthetic setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 341
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setTipImage(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImageResId"
    }
  .end annotation
  .registers 3
  .line 656
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 657
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public setTipImage(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImage"
    }
  .end annotation
  .registers 4
  .line 662
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 663
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public setTipImage(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tipImage"
    }
  .end annotation
  .registers 2
  .line 668
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->tipImage:Landroid/graphics/drawable/Drawable;
  .line 669
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setWidth(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "width"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->setWidth(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public setWidth(I)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "width"
    }
  .end annotation
  .registers 2
  .line 497
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog;->width:I
  .line 498
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .registers 2
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object p1
    return-object p1
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .registers 1
  .line 309
    invoke-super { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object p0
.end method

.method public show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/GuideDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 2
  .line 314
    invoke-super { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 40
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->show()Lcom/kongzue/dialogx/dialogs/GuideDialog;
    move-result-object v0
    return-object v0
.end method
