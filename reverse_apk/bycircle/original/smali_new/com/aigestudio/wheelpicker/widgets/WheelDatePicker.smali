.class public final Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;
.super Landroid/widget/LinearLayout;
.implements Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
.implements Lcom/aigestudio/wheelpicker/IDebug;
.implements Lcom/aigestudio/wheelpicker/IWheelPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelDatePicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelYearPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelMonthPicker;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelDayPicker;
.source "WheelDatePicker.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$Companion;,
    Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u00a0\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0010 \n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008&\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u001e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 \u00c1\u00012\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u00042\u00020\u00052\u00020\u00062\u00020\u00072\u00020\u0008:\u0004\u00c1\u0001\u00c2\u0001B\u001b\u0008\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u00a2\u0006\u0002\u0010\rJ\t\u0010\u00ae\u0001\u001a\u000206H\u0017J(\u0010\u00af\u0001\u001a\u00030\u00b0\u00012\u0008\u0010\u00b1\u0001\u001a\u00030\u00b2\u00012\t\u0010(\u001a\u0005\u0018\u00010\u00b3\u00012\u0007\u0010\u00b4\u0001\u001a\u00020\u000fH\u0016J\u0013\u0010\u00b5\u0001\u001a\u00030\u00b0\u00012\u0007\u0010\u00b6\u0001\u001a\u000206H\u0016J\n\u0010\u00b7\u0001\u001a\u00030\u00b0\u0001H\u0002J\u0015\u0010\u00b8\u0001\u001a\u00030\u00b0\u00012\t\u0010\u00b9\u0001\u001a\u0004\u0018\u00010lH\u0016J\u0015\u0010\u00ba\u0001\u001a\u00030\u00b0\u00012\t\u0010\u00b9\u0001\u001a\u0004\u0018\u00010\u0002H\u0017J\u0016\u0010\u00bb\u0001\u001a\u00030\u00b0\u00012\n\u0010\u00b9\u0001\u001a\u0005\u0018\u00010\u00bc\u0001H\u0017J\u0013\u0010\u00bd\u0001\u001a\u00030\u00b0\u00012\u0007\u0010\u00be\u0001\u001a\u000206H\u0017J\u001b\u0010\u00bf\u0001\u001a\u00030\u00b0\u00012\u0007\u0010\u0081\u0001\u001a\u00020\u000f2\u0006\u0010h\u001a\u00020\u000fH\u0016J\u001c\u0010\u00c0\u0001\u001a\u00030\u00b0\u00012\u0007\u0010\u00aa\u0001\u001a\u00020\u000f2\u0007\u0010\u00a6\u0001\u001a\u00020\u000fH\u0016R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u00020\u00138VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u000f8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0018R\u001a\u0010\u0019\u001a\u00020\u000f8VX\u0097\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u001a\u0010\u001b\u001a\u0004\u0008\u001c\u0010\u0018R\u0014\u0010\u001d\u001a\u00020\u000f8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u0018R\u0014\u0010\u001f\u001a\u00020\u000f8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008 \u0010\u0018R$\u0010\"\u001a\u00020\u000f2\u0006\u0010!\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008#\u0010\u0018\"\u0004\u0008$\u0010%R6\u0010(\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010'2\u000c\u0010&\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010'8V@VX\u0097\u000e\u00a2\u0006\u0012\u0012\u0004\u0008)\u0010\u001b\u001a\u0004\u0008*\u0010+\"\u0004\u0008,\u0010-R$\u0010.\u001a\u00020\u000f2\u0006\u0010!\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008/\u0010\u0018\"\u0004\u00080\u0010%R$\u00102\u001a\u00020\u000f2\u0006\u00101\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u00083\u0010\u0018\"\u0004\u00084\u0010%R$\u00107\u001a\u0002062\u0006\u00105\u001a\u0002068V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u00087\u00108\"\u0004\u00089\u0010:R$\u0010<\u001a\u0002062\u0006\u0010;\u001a\u0002068V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008<\u00108\"\u0004\u0008=\u0010:R$\u0010>\u001a\u0002062\u0006\u0010>\u001a\u0002068V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008>\u00108\"\u0004\u0008?\u0010:R$\u0010@\u001a\u0002062\u0006\u0010@\u001a\u0002068V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008@\u00108\"\u0004\u0008A\u0010:R$\u0010C\u001a\u0002062\u0006\u0010B\u001a\u0002068V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008C\u00108\"\u0004\u0008D\u0010:R*\u0010E\u001a\u00020\u000f2\u0006\u0010&\u001a\u00020\u000f8V@VX\u0097\u000e\u00a2\u0006\u0012\u0012\u0004\u0008F\u0010\u001b\u001a\u0004\u0008G\u0010\u0018\"\u0004\u0008H\u0010%R$\u0010J\u001a\u00020\u000f2\u0006\u0010I\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008K\u0010\u0018\"\u0004\u0008L\u0010%R$\u0010M\u001a\u00020\u000f2\u0006\u0010I\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008N\u0010\u0018\"\u0004\u0008O\u0010%R$\u0010P\u001a\u00020\u000f2\u0006\u0010I\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008Q\u0010\u0018\"\u0004\u0008R\u0010%R$\u0010T\u001a\u00020\u000f2\u0006\u0010S\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008U\u0010\u0018\"\u0004\u0008V\u0010%R$\u0010W\u001a\u00020\u000f2\u0006\u0010!\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008X\u0010\u0018\"\u0004\u0008Y\u0010%R$\u0010Z\u001a\u00020\u000f2\u0006\u00101\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008[\u0010\u0018\"\u0004\u0008\\\u0010%R.\u0010^\u001a\u0004\u0018\u00010]2\u0008\u0010&\u001a\u0004\u0018\u00010]8V@VX\u0097\u000e\u00a2\u0006\u0012\u0012\u0004\u0008_\u0010\u001b\u001a\u0004\u0008`\u0010a\"\u0004\u0008b\u0010cR*\u0010d\u001a\u00020\u000f2\u0006\u0010&\u001a\u00020\u000f8V@VX\u0097\u000e\u00a2\u0006\u0012\u0012\u0004\u0008e\u0010\u001b\u001a\u0004\u0008f\u0010\u0018\"\u0004\u0008g\u0010%R$\u0010h\u001a\u00020\u000f2\u0006\u0010h\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008i\u0010\u0018\"\u0004\u0008j\u0010%R\u0010\u0010k\u001a\u0004\u0018\u00010lX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010m\u001a\u00020nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010o\u001a\u00020pX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010q\u001a\u00020rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010t\u001a\u00020\u000f2\u0006\u0010s\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008u\u0010\u0018\"\u0004\u0008v\u0010%R*\u0010w\u001a\u00020\u000f2\u0006\u0010&\u001a\u00020\u000f8V@VX\u0097\u000e\u00a2\u0006\u0012\u0012\u0004\u0008x\u0010\u001b\u001a\u0004\u0008y\u0010\u0018\"\u0004\u0008z\u0010%R$\u0010{\u001a\u00020\u000f2\u0006\u0010!\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008|\u0010\u0018\"\u0004\u0008}\u0010%R%\u0010~\u001a\u00020\u000f2\u0006\u0010h\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\r\u001a\u0004\u0008\u0010\u0018\"\u0005\u0008\u0080\u0001\u0010%R(\u0010\u0082\u0001\u001a\u00020\u000f2\u0007\u0010\u0081\u0001\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000e\u001a\u0005\u0008\u0083\u0001\u0010\u0018\"\u0005\u0008\u0084\u0001\u0010%R\u0018\u0010\u0085\u0001\u001a\u00030\u0086\u00018VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u0087\u0001\u0010\u0088\u0001R\u0018\u0010\u0089\u0001\u001a\u00030\u0086\u00018VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u008a\u0001\u0010\u0088\u0001R\u0018\u0010\u008b\u0001\u001a\u00030\u0086\u00018VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u008c\u0001\u0010\u0088\u0001R\u0010\u0010\u008d\u0001\u001a\u00030\u0086\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u008e\u0001\u001a\u00030\u0086\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u008f\u0001\u001a\u00030\u0086\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R0\u0010\u0092\u0001\u001a\u0005\u0018\u00010\u0091\u00012\n\u0010\u0090\u0001\u001a\u0005\u0018\u00010\u0091\u00018V@VX\u0096\u000e\u00a2\u0006\u0010\u001a\u0006\u0008\u0093\u0001\u0010\u0094\u0001\"\u0006\u0008\u0095\u0001\u0010\u0096\u0001R(\u0010\u0098\u0001\u001a\u00020\u000f2\u0007\u0010\u0097\u0001\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000e\u001a\u0005\u0008\u0099\u0001\u0010\u0018\"\u0005\u0008\u009a\u0001\u0010%R\u0017\u0010\u009b\u0001\u001a\u00020n8VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u009c\u0001\u0010\u009d\u0001R\u0017\u0010\u009e\u0001\u001a\u00020p8VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u009f\u0001\u0010\u00a0\u0001R\u0017\u0010\u00a1\u0001\u001a\u00020r8VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u00a2\u0001\u0010\u00a3\u0001R(\u0010\u0081\u0001\u001a\u00020\u000f2\u0007\u0010\u0081\u0001\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000e\u001a\u0005\u0008\u00a4\u0001\u0010\u0018\"\u0005\u0008\u00a5\u0001\u0010%R(\u0010\u00a7\u0001\u001a\u00020\u000f2\u0007\u0010\u00a6\u0001\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000e\u001a\u0005\u0008\u00a8\u0001\u0010\u0018\"\u0005\u0008\u00a9\u0001\u0010%R(\u0010\u00ab\u0001\u001a\u00020\u000f2\u0007\u0010\u00aa\u0001\u001a\u00020\u000f8V@VX\u0096\u000e\u00a2\u0006\u000e\u001a\u0005\u0008\u00ac\u0001\u0010\u0018\"\u0005\u0008\u00ad\u0001\u0010%\u00a8\u0006\u00c3\u0001"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;",
    "Landroid/widget/LinearLayout;",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;",
    "Lcom/aigestudio/wheelpicker/IDebug;",
    "Lcom/aigestudio/wheelpicker/IWheelPicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelDatePicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelYearPicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelMonthPicker;",
    "Lcom/aigestudio/wheelpicker/widgets/IWheelDayPicker;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
    "_day",
    "",
    "_month",
    "_year",
    "currentDate",
    "Ljava/util/Date;",
    "getCurrentDate",
    "()Ljava/util/Date;",
    "currentDay",
    "getCurrentDay",
    "()I",
    "currentItemPosition",
    "getCurrentItemPosition$annotations",
    "()V",
    "getCurrentItemPosition",
    "currentMonth",
    "getCurrentMonth",
    "currentYear",
    "getCurrentYear",
    "color",
    "curtainColor",
    "getCurtainColor",
    "setCurtainColor",
    "(I)V",
    "<anonymous parameter 0>",
    "",
    "data",
    "getData$annotations",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "indicatorColor",
    "getIndicatorColor",
    "setIndicatorColor",
    "size",
    "indicatorSize",
    "getIndicatorSize",
    "setIndicatorSize",
    "hasAtmospheric",
    "",
    "isAtmospheric",
    "()Z",
    "setAtmospheric",
    "(Z)V",
    "hasCurtain",
    "isCurtain",
    "setCurtain",
    "isCurved",
    "setCurved",
    "isCyclic",
    "setCyclic",
    "hasIndicator",
    "isIndicator",
    "setIndicator",
    "itemAlign",
    "getItemAlign$annotations",
    "getItemAlign",
    "setItemAlign",
    "align",
    "itemAlignDay",
    "getItemAlignDay",
    "setItemAlignDay",
    "itemAlignMonth",
    "getItemAlignMonth",
    "setItemAlignMonth",
    "itemAlignYear",
    "getItemAlignYear",
    "setItemAlignYear",
    "space",
    "itemSpace",
    "getItemSpace",
    "setItemSpace",
    "itemTextColor",
    "getItemTextColor",
    "setItemTextColor",
    "itemTextSize",
    "getItemTextSize",
    "setItemTextSize",
    "",
    "maximumWidthText",
    "getMaximumWidthText$annotations",
    "getMaximumWidthText",
    "()Ljava/lang/String;",
    "setMaximumWidthText",
    "(Ljava/lang/String;)V",
    "maximumWidthTextPosition",
    "getMaximumWidthTextPosition$annotations",
    "getMaximumWidthTextPosition",
    "setMaximumWidthTextPosition",
    "month",
    "getMonth",
    "setMonth",
    "onDateSelectedListener",
    "Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;",
    "pickerDay",
    "Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;",
    "pickerMonth",
    "Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;",
    "pickerYear",
    "Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;",
    "day",
    "selectedDay",
    "getSelectedDay",
    "setSelectedDay",
    "selectedItemPosition",
    "getSelectedItemPosition$annotations",
    "getSelectedItemPosition",
    "setSelectedItemPosition",
    "selectedItemTextColor",
    "getSelectedItemTextColor",
    "setSelectedItemTextColor",
    "selectedMonth",
    "getSelectedMonth",
    "setSelectedMonth",
    "year",
    "selectedYear",
    "getSelectedYear",
    "setSelectedYear",
    "textViewDay",
    "Landroid/widget/TextView;",
    "getTextViewDay",
    "()Landroid/widget/TextView;",
    "textViewMonth",
    "getTextViewMonth",
    "textViewYear",
    "getTextViewYear",
    "tvDay",
    "tvMonth",
    "tvYear",
    "tf",
    "Landroid/graphics/Typeface;",
    "typeface",
    "getTypeface",
    "()Landroid/graphics/Typeface;",
    "setTypeface",
    "(Landroid/graphics/Typeface;)V",
    "count",
    "visibleItemCount",
    "getVisibleItemCount",
    "setVisibleItemCount",
    "wheelDayPicker",
    "getWheelDayPicker",
    "()Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;",
    "wheelMonthPicker",
    "getWheelMonthPicker",
    "()Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;",
    "wheelYearPicker",
    "getWheelYearPicker",
    "()Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;",
    "getYear",
    "setYear",
    "end",
    "yearEnd",
    "getYearEnd",
    "setYearEnd",
    "start",
    "yearStart",
    "getYearStart",
    "setYearStart",
    "hasSameWidth",
    "onItemSelected",
    "",
    "picker",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "",
    "position",
    "setDebug",
    "isDebug",
    "setMaximumWidthTextYear",
    "setOnDateSelectedListener",
    "listener",
    "setOnItemSelectedListener",
    "setOnWheelChangeListener",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;",
    "setSameWidth",
    "hasSameSize",
    "setYearAndMonth",
    "setYearFrame",
    "Companion",
    "OnDateSelectedListener",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static $stable:I

.field public final static Companion:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$Companion;

.field private final static SDF:Ljava/text/SimpleDateFormat;

.field private _day:I

.field private _month:I

.field private _year:I

.field private onDateSelectedListener:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;

.field private final pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;

.field private final pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;

.field private final pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;

.field private final tvDay:Landroid/widget/TextView;

.field private final tvMonth:Landroid/widget/TextView;

.field private final tvYear:Landroid/widget/TextView;

.method static constructor <clinit>()V
  .registers 3
    new-instance v0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->Companion:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$Companion;
    const/16 v0, 8
    sput v0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->$stable:I
  .line 24
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-M-d"
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    sput-object v0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->SDF:Ljava/text/SimpleDateFormat;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p0, p1, v0, v1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 20
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 60
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    sget p2, Lcom/aigestudio/wheelpicker/R$layout;->view_wheel_date_picker:I
    move-object v0, p0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { p1, p2, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
  .line 62
    sget p1, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_year:I
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->findViewById(I)Landroid/view/View;
    move-result-object p1
    const-string p2, "findViewById(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
  .line 63
    sget v0, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_month:I
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-static { v0, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
  .line 64
    sget v1, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_day:I
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->findViewById(I)Landroid/view/View;
    move-result-object v1
    invoke-static { v1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
  .line 65
    move-object v2, p0
    check-cast v2, Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
    invoke-virtual { p1, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
  .line 66
    invoke-virtual { v0, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
  .line 67
    invoke-virtual { v1, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
  .line 69
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setMaximumWidthTextYear()V
  .line 70
    const-string v2, "00"
    invoke-virtual { v0, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setMaximumWidthText(Ljava/lang/String;)V
  .line 71
    invoke-virtual { v1, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setMaximumWidthText(Ljava/lang/String;)V
  .line 73
    sget v2, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_year_tv:I
    invoke-virtual { p0, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->findViewById(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Landroid/widget/TextView;
    iput-object v2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->tvYear:Landroid/widget/TextView;
  .line 74
    sget v2, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_month_tv:I
    invoke-virtual { p0, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->findViewById(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Landroid/widget/TextView;
    iput-object v2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->tvMonth:Landroid/widget/TextView;
  .line 75
    sget v2, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_day_tv:I
    invoke-virtual { p0, v2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->findViewById(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Landroid/widget/TextView;
    iput-object v2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->tvDay:Landroid/widget/TextView;
  .line 77
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurrentYear()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
  .line 78
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getCurrentMonth()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
  .line 79
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getCurrentDay()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_day:I
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
    const/4 p2, 0
  :L0
  .line 17
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public static synthetic getCurrentItemPosition$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method public static synthetic getData$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method public static synthetic getItemAlign$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method public static synthetic getMaximumWidthText$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method public static synthetic getMaximumWidthTextPosition$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method public static synthetic getSelectedItemPosition$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method private final setMaximumWidthTextYear()V
  .registers 5
  .line 83
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getData()Ljava/util/List;
    move-result-object v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 84
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L2
  :L1
    return-void
  :L2
  .line 85
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 86
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 87
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v2, 0
  :L3
    if-ge v2, v0, :L4
    const-string v3, "0"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
  .line 88
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setMaximumWidthText(Ljava/lang/String;)V
    return-void
.end method

.method public getCurrentDate()Ljava/util/Date;
  .catch Ljava/text/ParseException; { :L0 .. :L1 } :L2
  .registers 4
  .line 358
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 45
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_day:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 360
    sget-object v1, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->SDF:Ljava/text/SimpleDateFormat;
    invoke-virtual { v1, v0 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v0
    if-nez v0, :L1
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 362
    invoke-virtual { v0 }, Ljava/text/ParseException;->printStackTrace()V
  .line 363
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    return-object v0
.end method

.method public getCurrentDay()I
  .registers 2
  .line 431
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getCurrentDay()I
    move-result v0
    return v0
.end method

.method public getCurrentItemPosition()I
  .registers 3
  .line 154
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You can not get position of current item from WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getCurrentMonth()I
  .registers 2
  .line 421
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getCurrentMonth()I
    move-result v0
    return v0
.end method

.method public getCurrentYear()I
  .registers 2
  .line 410
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurrentYear()I
    move-result v0
    return v0
.end method

.method public getCurtainColor()I
  .registers 3
  .line 301
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurtainColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getCurtainColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 302
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getCurtainColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getCurtainColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 304
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getCurtainColor()I
    move-result v0
    return v0
  :L0
  .line 306
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get curtain color correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getData()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
  .registers 3
  .line 158
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You can not get data source from WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getIndicatorColor()I
  .registers 3
  .line 278
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getIndicatorColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getIndicatorColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 279
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getIndicatorColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getIndicatorColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 281
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getIndicatorColor()I
    move-result v0
    return v0
  :L0
  .line 283
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get indicator color correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getIndicatorSize()I
  .registers 3
  .line 263
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getIndicatorSize()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getIndicatorSize()I
    move-result v1
    if-ne v0, v1, :L0
  .line 264
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getIndicatorSize()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getIndicatorSize()I
    move-result v1
    if-ne v0, v1, :L0
  .line 266
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getIndicatorSize()I
    move-result v0
    return v0
  :L0
  .line 268
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get indicator size correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getItemAlign()I
  .registers 3
  .line 332
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You can not get item align from WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getItemAlignDay()I
  .registers 2
  .line 380
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getItemAlign()I
    move-result v0
    return v0
.end method

.method public getItemAlignMonth()I
  .registers 2
  .line 374
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemAlign()I
    move-result v0
    return v0
.end method

.method public getItemAlignYear()I
  .registers 2
  .line 368
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemAlign()I
    move-result v0
    return v0
.end method

.method public getItemSpace()I
  .registers 3
  .line 240
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemSpace()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemSpace()I
    move-result v1
    if-ne v0, v1, :L0
  .line 241
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemSpace()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getItemSpace()I
    move-result v1
    if-ne v0, v1, :L0
  .line 243
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemSpace()I
    move-result v0
    return v0
  :L0
  .line 245
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get item space correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getItemTextColor()I
  .registers 3
  .line 210
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemTextColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemTextColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 211
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemTextColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getItemTextColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 213
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemTextColor()I
    move-result v0
    return v0
  :L0
  .line 215
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get color of item text correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getItemTextSize()I
  .registers 3
  .line 225
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemTextSize()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemTextSize()I
    move-result v1
    if-ne v0, v1, :L0
  .line 226
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getItemTextSize()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getItemTextSize()I
    move-result v1
    if-ne v0, v1, :L0
  .line 228
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getItemTextSize()I
    move-result v0
    return v0
  :L0
  .line 230
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get size of item text correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getMaximumWidthText()Ljava/lang/String;
  .registers 3
  .line 181
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You can not get maximum width text from WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getMaximumWidthTextPosition()I
  .registers 3
  .line 188
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You can not get maximum width text position from WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getMonth()I
  .registers 2
  .line 450
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getSelectedMonth()I
    move-result v0
    return v0
.end method

.method public getSelectedDay()I
  .registers 2
  .line 424
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getSelectedDay()I
    move-result v0
    return v0
.end method

.method public getSelectedItemPosition()I
  .registers 3
  .line 147
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You can not get position of selected item from WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getSelectedItemTextColor()I
  .registers 3
  .line 195
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getSelectedItemTextColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getSelectedItemTextColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 196
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getSelectedItemTextColor()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getSelectedItemTextColor()I
    move-result v1
    if-ne v0, v1, :L0
  .line 198
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getSelectedItemTextColor()I
    move-result v0
    return v0
  :L0
  .line 200
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get color of selected item text correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getSelectedMonth()I
  .registers 2
  .line 413
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getSelectedMonth()I
    move-result v0
    return v0
.end method

.method public getSelectedYear()I
  .registers 2
  .line 402
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getSelectedYear()I
    move-result v0
    return v0
.end method

.method public getTextViewDay()Landroid/widget/TextView;
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->tvDay:Landroid/widget/TextView;
    return-object v0
.end method

.method public getTextViewMonth()Landroid/widget/TextView;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->tvMonth:Landroid/widget/TextView;
    return-object v0
.end method

.method public getTextViewYear()Landroid/widget/TextView;
  .registers 2
  .line 51
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->tvYear:Landroid/widget/TextView;
    return-object v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
  .registers 3
  .line 339
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 340
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 342
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
  :L0
  .line 344
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Can not get typeface correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getVisibleItemCount()I
  .registers 3
  .line 119
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getVisibleItemCount()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getVisibleItemCount()I
    move-result v1
    if-ne v0, v1, :L0
  .line 120
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->getVisibleItemCount()I
    move-result v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getVisibleItemCount()I
    move-result v1
    if-ne v0, v1, :L0
  .line 122
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getVisibleItemCount()I
    move-result v0
    return v0
  :L0
  .line 124
    new-instance v0, Ljava/lang/ArithmeticException;
    const-string v1, "Can not get visible item count correctly from WheelDatePicker!"
    invoke-direct { v0, v1 }, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getWheelDayPicker()Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    return-object v0
.end method

.method public getWheelMonthPicker()Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
  .registers 2
  .line 45
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    return-object v0
.end method

.method public getWheelYearPicker()Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    return-object v0
.end method

.method public getYear()I
  .registers 2
  .line 442
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getSelectedYear()I
    move-result v0
    return v0
.end method

.method public getYearEnd()I
  .registers 2
  .line 396
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getYearEnd()I
    move-result v0
    return v0
.end method

.method public getYearStart()I
  .registers 2
  .line 390
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->getYearStart()I
    move-result v0
    return v0
.end method

.method public hasSameWidth()Z
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 3
  .line 171
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "You don't need to set same width for WheelDatePicker"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public isAtmospheric()Z
  .registers 2
  .line 315
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->isAtmospheric()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->isAtmospheric()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->isAtmospheric()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isCurtain()Z
  .registers 2
  .line 292
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->isCurtain()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->isCurtain()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->isCurtain()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isCurved()Z
  .registers 2
  .line 323
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->isCurved()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->isCurved()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->isCurved()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isCyclic()Z
  .registers 2
  .line 133
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->isCyclic()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->isCyclic()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->isCyclic()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isIndicator()Z
  .registers 2
  .line 254
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->isIndicator()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->isIndicator()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->isIndicator()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  .catch Ljava/text/ParseException; { :L2 .. :L3 } :L4
  .registers 5
    const-string p3, "picker"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 92
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getId()I
    move-result p3
    sget v0, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_year:I
    if-ne p3, v0, :L0
  .line 93
    invoke-static { p2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
  .line 94
    iget-object p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { p2, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setYear(I)V
    goto :L1
  :L0
  .line 95
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getId()I
    move-result p1
    sget p3, Lcom/aigestudio/wheelpicker/R$id;->wheel_date_picker_month:I
    if-ne p1, p3, :L1
  .line 96
    invoke-static { p2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
  .line 97
    iget-object p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { p2, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setMonth(I)V
  :L1
  .line 99
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->getCurrentDay()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_day:I
  .line 100
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    iget p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const/16 p2, 45
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    iget p3, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    iget p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_day:I
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L2
  .line 102
    sget-object p2, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->SDF:Ljava/text/SimpleDateFormat;
    invoke-virtual { p2, p1 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p1
    if-eqz p1, :L5
  .line 104
    iget-object p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->onDateSelectedListener:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;
    if-eqz p2, :L5
    invoke-interface { p2, p0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;->onDateSelected(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V
  :L3
    return-void
  :L4
    move-exception p1
  .line 107
    invoke-virtual { p1 }, Ljava/text/ParseException;->printStackTrace()V
  :L5
    return-void
.end method

.method public setAtmospheric(Z)V
  .registers 3
  .line 317
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setAtmospheric(Z)V
  .line 318
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setAtmospheric(Z)V
  .line 319
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setAtmospheric(Z)V
    return-void
.end method

.method public setCurtain(Z)V
  .registers 3
  .line 294
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setCurtain(Z)V
  .line 295
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setCurtain(Z)V
  .line 296
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setCurtain(Z)V
    return-void
.end method

.method public setCurtainColor(I)V
  .registers 3
  .line 309
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setCurtainColor(I)V
  .line 310
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setCurtainColor(I)V
  .line 311
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setCurtainColor(I)V
    return-void
.end method

.method public setCurved(Z)V
  .registers 3
  .line 325
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setCurved(Z)V
  .line 326
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setCurved(Z)V
  .line 327
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setCurved(Z)V
    return-void
.end method

.method public setCyclic(Z)V
  .registers 3
  .line 135
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setCyclic(Z)V
  .line 136
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setCyclic(Z)V
  .line 137
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setCyclic(Z)V
    return-void
.end method

.method public setData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 160
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You don't need to set data source for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setDebug(Z)V
  .registers 3
  .line 112
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setDebug(Z)V
  .line 113
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setDebug(Z)V
  .line 114
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setDebug(Z)V
    return-void
.end method

.method public setIndicator(Z)V
  .registers 3
  .line 256
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setIndicator(Z)V
  .line 257
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setIndicator(Z)V
  .line 258
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setIndicator(Z)V
    return-void
.end method

.method public setIndicatorColor(I)V
  .registers 3
  .line 286
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setIndicatorColor(I)V
  .line 287
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setIndicatorColor(I)V
  .line 288
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setIndicatorColor(I)V
    return-void
.end method

.method public setIndicatorSize(I)V
  .registers 3
  .line 271
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setIndicatorSize(I)V
  .line 272
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setIndicatorSize(I)V
  .line 273
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setIndicatorSize(I)V
    return-void
.end method

.method public setItemAlign(I)V
  .registers 3
  .line 334
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You don't need to set item align for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setItemAlignDay(I)V
  .registers 3
  .line 382
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setItemAlign(I)V
    return-void
.end method

.method public setItemAlignMonth(I)V
  .registers 3
  .line 376
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setItemAlign(I)V
    return-void
.end method

.method public setItemAlignYear(I)V
  .registers 3
  .line 370
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setItemAlign(I)V
    return-void
.end method

.method public setItemSpace(I)V
  .registers 3
  .line 248
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setItemSpace(I)V
  .line 249
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setItemSpace(I)V
  .line 250
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setItemSpace(I)V
    return-void
.end method

.method public setItemTextColor(I)V
  .registers 3
  .line 218
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setItemTextColor(I)V
  .line 219
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setItemTextColor(I)V
  .line 220
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setItemTextColor(I)V
    return-void
.end method

.method public setItemTextSize(I)V
  .registers 3
  .line 233
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setItemTextSize(I)V
  .line 234
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setItemTextSize(I)V
  .line 235
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setItemTextSize(I)V
    return-void
.end method

.method public setMaximumWidthText(Ljava/lang/String;)V
  .registers 3
  .line 183
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You don't need to set maximum width text for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMaximumWidthTextPosition(I)V
  .registers 3
  .line 190
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You don't need to set maximum width text position for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMonth(I)V
  .registers 3
  .line 452
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
  .line 453
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setSelectedMonth(I)V
  .line 454
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setMonth(I)V
    return-void
.end method

.method public setOnDateSelectedListener(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;)V
  .registers 2
  .line 353
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->onDateSelectedListener:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;
    return-void
.end method

.method public setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 3
  .line 142
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You can not set OnItemSelectedListener for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOnWheelChangeListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;)V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 3
  .line 176
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "WheelDatePicker unsupport set OnWheelChangeListener"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSameWidth(Z)V
  .annotation runtime Lkotlin/Deprecated;
    message = "Unsupported"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "nothing"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 3
  .line 166
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You don't need to set same width for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSelectedDay(I)V
  .registers 3
  .line 426
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_day:I
  .line 427
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setSelectedDay(I)V
    return-void
.end method

.method public setSelectedItemPosition(I)V
  .registers 3
  .line 149
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "You can not set position of selected item for WheelDatePicker"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSelectedItemTextColor(I)V
  .registers 3
  .line 203
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setSelectedItemTextColor(I)V
  .line 204
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setSelectedItemTextColor(I)V
  .line 205
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setSelectedItemTextColor(I)V
    return-void
.end method

.method public setSelectedMonth(I)V
  .registers 3
  .line 415
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
  .line 416
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setSelectedMonth(I)V
  .line 417
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setMonth(I)V
    return-void
.end method

.method public setSelectedYear(I)V
  .registers 3
  .line 404
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
  .line 405
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setSelectedYear(I)V
  .line 406
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setYear(I)V
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 347
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setTypeface(Landroid/graphics/Typeface;)V
  .line 348
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setTypeface(Landroid/graphics/Typeface;)V
  .line 349
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setTypeface(Landroid/graphics/Typeface;)V
    return-void
.end method

.method public setVisibleItemCount(I)V
  .registers 3
  .line 127
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setVisibleItemCount(I)V
  .line 128
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setVisibleItemCount(I)V
  .line 129
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setVisibleItemCount(I)V
    return-void
.end method

.method public setYear(I)V
  .registers 3
  .line 444
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
  .line 445
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setSelectedYear(I)V
  .line 446
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setYear(I)V
    return-void
.end method

.method public setYearAndMonth(II)V
  .registers 4
  .line 434
    iput p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_year:I
  .line 435
    iput p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->_month:I
  .line 436
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setSelectedYear(I)V
  .line 437
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerMonth:Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
    invoke-virtual { v0, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;->setSelectedMonth(I)V
  .line 438
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerDay:Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
    invoke-virtual { v0, p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;->setYearAndMonth(II)V
    return-void
.end method

.method public setYearEnd(I)V
  .registers 3
  .line 398
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setYearEnd(I)V
    return-void
.end method

.method public setYearFrame(II)V
  .registers 4
  .line 386
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setYearFrame(II)V
    return-void
.end method

.method public setYearStart(I)V
  .registers 3
  .line 392
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->pickerYear:Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;->setYearStart(I)V
    return-void
.end method
