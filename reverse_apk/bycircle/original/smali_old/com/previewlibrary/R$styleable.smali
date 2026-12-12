.class public final Lcom/previewlibrary/R$styleable;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/previewlibrary/R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "styleable"
.end annotation

.field public static BezierBannerView:[I

.field public static BezierBannerView_selectedColor:I = 0

.field public static BezierBannerView_selectedRaduis:I = 1

.field public static BezierBannerView_spacing:I = 2

.field public static BezierBannerView_unSelectedColor:I = 3

.field public static BezierBannerView_unSelectedRaduis:I = 4

.field public static FontFamily:[I

.field public static FontFamilyFont:[I

.field public static FontFamilyFont_android_font:I = 0

.field public static FontFamilyFont_android_fontStyle:I = 2

.field public static FontFamilyFont_android_fontVariationSettings:I = 4

.field public static FontFamilyFont_android_fontWeight:I = 1

.field public static FontFamilyFont_android_ttcIndex:I = 3

.field public static FontFamilyFont_font:I = 5

.field public static FontFamilyFont_fontStyle:I = 6

.field public static FontFamilyFont_fontVariationSettings:I = 7

.field public static FontFamilyFont_fontWeight:I = 8

.field public static FontFamilyFont_ttcIndex:I = 9

.field public static FontFamily_fontProviderAuthority:I = 0

.field public static FontFamily_fontProviderCerts:I = 1

.field public static FontFamily_fontProviderFetchStrategy:I = 2

.field public static FontFamily_fontProviderFetchTimeout:I = 3

.field public static FontFamily_fontProviderPackage:I = 4

.field public static FontFamily_fontProviderQuery:I = 5

.field public static FontFamily_fontProviderSystemFontFamily:I = 6

.method public static constructor <clinit>()V
  .registers 5
    const v0, 2130970313
    const v1, 2130970314
    const v2, 2130969793
    const v3, 2130969794
    const v4, 2130969847
    filled-new-array { v2, v3, v4, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/previewlibrary/R$styleable;->BezierBannerView:[I
    const/4 v0, 7
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/previewlibrary/R$styleable;->FontFamily:[I
    const/16 v0, 10
    new-array v0, v0, [I
    fill-array-data v0, :L1
    sput-object v0, Lcom/previewlibrary/R$styleable;->FontFamilyFont:[I
    return-void
  :L0
  .array-data 4
    -116t 2t 4t 127t
    -115t 2t 4t 127t
    -114t 2t 4t 127t
    -113t 2t 4t 127t
    -112t 2t 4t 127t
    -111t 2t 4t 127t
    -110t 2t 4t 127t
  .end array-data
  :L1
  .array-data 4
    50t 5t 1t 1t
    51t 5t 1t 1t
    63t 5t 1t 1t
    111t 5t 1t 1t
    112t 5t 1t 1t
    -118t 2t 4t 127t
    -109t 2t 4t 127t
    -108t 2t 4t 127t
    -107t 2t 4t 127t
    -72t 6t 4t 127t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
