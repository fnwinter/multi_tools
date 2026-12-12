.class Lcom/hbb20/CountryCodeDialog;
.super Ljava/lang/Object;
.source "CountryCodeDialog.java"

.field static context:Landroid/content/Context;

.field static dialog:Landroid/app/Dialog;

.field private final static sCursorDrawableField:Ljava/lang/reflect/Field;

.field private final static sCursorDrawableResourceField:Ljava/lang/reflect/Field;

.field private final static sEditorField:Ljava/lang/reflect/Field;

.method static constructor <clinit>()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L7
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L6
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L5
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L9
  .registers 6
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 50
    const-class v2, Landroid/widget/TextView;
    const-string v3, "mCursorDrawableRes"
    invoke-virtual { v2, v3 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v2
  :L1
  .line 51
    invoke-virtual { v2, v0 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 56
    const-class v3, Landroid/widget/TextView;
    const-string v4, "mEditor"
    invoke-virtual { v3, v4 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v3
  :L2
  .line 57
    invoke-virtual { v3, v0 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 58
    invoke-virtual { v3 }, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;
    move-result-object v4
  .line 60
    const-string v5, "mCursorDrawable"
    invoke-virtual { v4, v5 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v4
  :L3
  .line 61
    invoke-virtual { v4, v0 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  :L4
    const/4 v0, 0
    goto :L9
  :L5
    move-object v4, v1
    goto :L9
  :L6
    move-object v3, v1
    goto :L8
  :L7
    move-object v2, v1
    move-object v3, v2
  :L8
    move-object v4, v3
  :L9
    if-eqz v0, :L10
  .line 66
    sput-object v1, Lcom/hbb20/CountryCodeDialog;->sEditorField:Ljava/lang/reflect/Field;
  .line 67
    sput-object v1, Lcom/hbb20/CountryCodeDialog;->sCursorDrawableField:Ljava/lang/reflect/Field;
  .line 68
    sput-object v1, Lcom/hbb20/CountryCodeDialog;->sCursorDrawableResourceField:Ljava/lang/reflect/Field;
    goto :L11
  :L10
  .line 70
    sput-object v3, Lcom/hbb20/CountryCodeDialog;->sEditorField:Ljava/lang/reflect/Field;
  .line 71
    sput-object v4, Lcom/hbb20/CountryCodeDialog;->sCursorDrawableField:Ljava/lang/reflect/Field;
  .line 72
    sput-object v2, Lcom/hbb20/CountryCodeDialog;->sCursorDrawableResourceField:Ljava/lang/reflect/Field;
  :L11
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
  .registers 1
  .line 36
    invoke-static { p0 }, Lcom/hbb20/CountryCodeDialog;->hideKeyboard(Landroid/content/Context;)V
    return-void
.end method

.method static clear()V
  .registers 1
  .line 302
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 303
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  :L0
    const/4 v0, 0
  .line 305
    sput-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
  .line 306
    sput-object v0, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    return-void
.end method

.method private static getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "id"
    }
  .end annotation
  .registers 2
  .line 313
    invoke-virtual { p0, p1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method private static hideKeyboard(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 273
    instance-of v0, p0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 274
    check-cast p0, Landroid/app/Activity;
  .line 275
    const-string v0, "input_method"
    invoke-virtual { p0, v0 }, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
  .line 277
    invoke-virtual { p0 }, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    if-nez v1, :L0
  .line 280
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  :L0
  .line 282
    invoke-virtual { v1 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object p0
    const/4 v1, 0
    invoke-virtual { v0, p0, v1 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  :L1
    return-void
.end method

.method public static openCountryCodeDialog(Lcom/hbb20/CountryCodePicker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "codePicker"
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 77
    invoke-static { p0, v0 }, Lcom/hbb20/CountryCodeDialog;->openCountryCodeDialog(Lcom/hbb20/CountryCodePicker;Ljava/lang/String;)V
    return-void
.end method

.method public static openCountryCodeDialog(Lcom/hbb20/CountryCodePicker;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16
    }
    names = {
      "codePicker",
      "countryNameCode"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L3 } :L4
  .catch Ljava/lang/Exception; { :L16 .. :L17 } :L18
  .registers 19
    move-object/from16 v10, p0
    move-object/from16 v11, p1
  .line 82
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    sput-object v0, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
  .line 83
    new-instance v0, Landroid/app/Dialog;
    sget-object v1, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
  .line 84
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->refreshCustomMasterList()V
  .line 85
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->refreshPreferredCountries()V
  .line 86
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    invoke-static { v0, v10 }, Lcom/hbb20/CCPCountry;->getCustomMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker;)Ljava/util/List;
    move-result-object v12
  .line 87
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    const/4 v13, 1
    invoke-virtual { v0, v13 }, Landroid/app/Dialog;->requestWindowFeature(I)Z
  .line 88
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget v1, Lcom/hbb20/R$layout;->layout_picker_dialog:I
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setContentView(I)V
  .line 89
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    sget-object v1, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    const v2, 17170445
    invoke-static { v1, v2 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 93
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v1, Lcom/hbb20/R$id;->recycler_countryDialog:I
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v14, v0
    check-cast v14, Landroidx/recyclerview/widget/RecyclerView;
  .line 94
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v1, Lcom/hbb20/R$id;->textView_title:I
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Landroid/widget/TextView;
  .line 95
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v2, Lcom/hbb20/R$id;->rl_query_holder:I
    invoke-virtual { v0, v2 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v5, v0
    check-cast v5, Landroid/widget/RelativeLayout;
  .line 96
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v2, Lcom/hbb20/R$id;->img_clear_query:I
    invoke-virtual { v0, v2 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v9, v0
    check-cast v9, Landroid/widget/ImageView;
  .line 97
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v2, Lcom/hbb20/R$id;->editText_search:I
    invoke-virtual { v0, v2 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v6, v0
    check-cast v6, Landroid/widget/EditText;
  .line 98
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v2, Lcom/hbb20/R$id;->textView_noresult:I
    invoke-virtual { v0, v2 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v7, v0
    check-cast v7, Landroid/widget/TextView;
  .line 99
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v2, Lcom/hbb20/R$id;->cardViewRoot:I
    invoke-virtual { v0, v2 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v2, v0
    check-cast v2, Landroidx/cardview/widget/CardView;
  .line 100
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v3, Lcom/hbb20/R$id;->img_dismiss:I
    invoke-virtual { v0, v3 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    move-object v3, v0
    check-cast v3, Landroid/widget/ImageView;
  .line 103
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->isSearchAllowed()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->isDialogKeyboardAutoPopup()Z
    move-result v0
    if-eqz v0, :L0
  .line 104
    new-instance v0, Landroidx/core/view/WindowInsetsControllerCompat;
    sget-object v4, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-virtual { v4 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    invoke-direct { v0, v4, v6 }, Landroidx/core/view/WindowInsetsControllerCompat;-><init>(Landroid/view/Window;Landroid/view/View;)V
  .line 105
    invoke-static { }, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I
    move-result v4
    invoke-virtual { v0, v4 }, Landroidx/core/view/WindowInsetsControllerCompat;->show(I)V
  .line 106
    invoke-virtual { v6 }, Landroid/widget/EditText;->requestFocus()Z
    goto :L1
  :L0
  .line 108
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/4 v4, 2
    invoke-virtual { v0, v4 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L1
  .line 113
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    if-eqz v0, :L5
  .line 114
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result v0
    const/16 v4, -99
    if-eq v0, v4, :L2
  .line 115
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result v4
    invoke-virtual { v7, v0, v4 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 116
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result v4
    invoke-virtual { v6, v0, v4 }, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 117
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result v4
    invoke-virtual { v1, v0, v4 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    goto :L5
  :L2
  .line 119
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 120
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V
  .line 121
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L3
    goto :L5
  :L4
    move-exception v0
  .line 125
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L5
  .line 129
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogBackgroundColor()I
    move-result v0
    if-eqz v0, :L6
  .line 130
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogBackgroundColor()I
    move-result v0
    invoke-virtual { v2, v0 }, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V
  :L6
  .line 133
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogBackgroundResId()I
    move-result v0
    if-eqz v0, :L7
  .line 134
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogBackgroundResId()I
    move-result v0
    invoke-virtual { v2, v0 }, Landroidx/cardview/widget/CardView;->setBackgroundResource(I)V
  :L7
  .line 137
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogCornerRadius()F
    move-result v0
    invoke-virtual { v2, v0 }, Landroidx/cardview/widget/CardView;->setRadius(F)V
  .line 140
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->isShowCloseIcon()Z
    move-result v0
    const/4 v15, 0
    const/16 v8, 8
    if-eqz v0, :L8
  .line 141
    invoke-virtual { v3, v15 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 142
    new-instance v0, Lcom/hbb20/CountryCodeDialog$1;
    invoke-direct { v0 }, Lcom/hbb20/CountryCodeDialog$1;-><init>()V
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L9
  :L8
  .line 149
    invoke-virtual { v3, v8 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L9
  .line 153
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getCcpDialogShowTitle()Z
    move-result v0
    if-nez v0, :L10
  .line 154
    invoke-virtual { v1, v8 }, Landroid/widget/TextView;->setVisibility(I)V
  :L10
  .line 158
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTextColor()I
    move-result v0
    if-eqz v0, :L11
  .line 159
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTextColor()I
    move-result v0
  .line 160
    invoke-virtual { v9, v0 }, Landroid/widget/ImageView;->setColorFilter(I)V
  .line 161
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setColorFilter(I)V
  .line 162
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 163
    invoke-virtual { v7, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 164
    invoke-virtual { v6, v0 }, Landroid/widget/EditText;->setTextColor(I)V
  .line 165
    invoke-static { v0 }, Landroid/graphics/Color;->red(I)I
    move-result v2
    invoke-static { v0 }, Landroid/graphics/Color;->green(I)I
    move-result v3
    invoke-static { v0 }, Landroid/graphics/Color;->blue(I)I
    move-result v0
    const/16 v4, 100
    invoke-static { v4, v2, v3, v0 }, Landroid/graphics/Color;->argb(IIII)I
    move-result v0
    invoke-virtual { v6, v0 }, Landroid/widget/EditText;->setHintTextColor(I)V
  :L11
  .line 170
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogSearchEditTextTintColor()I
    move-result v0
    if-eqz v0, :L12
  .line 172
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogSearchEditTextTintColor()I
    move-result v0
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/EditText;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .line 173
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogSearchEditTextTintColor()I
    move-result v0
    invoke-static { v6, v0 }, Lcom/hbb20/CountryCodeDialog;->setCursorColor(Landroid/widget/EditText;I)V
  :L12
  .line 179
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogTitle()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 180
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getSearchHintText()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 181
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getNoResultACK()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 184
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->isSearchAllowed()Z
    move-result v0
    if-nez v0, :L13
  .line 185
    invoke-virtual { v14 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -2
  .line 186
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 187
    invoke-virtual { v14, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L13
  .line 190
    new-instance v0, Lcom/hbb20/CountryCodeAdapter;
    sget-object v2, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    sget-object v16, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    move-object v1, v0
    move-object v3, v12
    move-object/from16 v4, p0
    move v15, v8
    move-object/from16 v8, v16
    invoke-direct/range { v1 .. v9 }, Lcom/hbb20/CountryCodeAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/hbb20/CountryCodePicker;Landroid/widget/RelativeLayout;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/widget/ImageView;)V
  .line 191
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    sget-object v2, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    invoke-virtual { v14, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 192
    invoke-virtual { v14, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 195
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    sget v1, Lcom/hbb20/R$id;->fastscroll:I
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/futuremind/recyclerviewfastscroll/FastScroller;
  .line 196
    invoke-virtual { v0, v14 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 197
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->isShowFastScroller()Z
    move-result v1
    if-eqz v1, :L19
  .line 198
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getFastScrollerBubbleColor()I
    move-result v1
    if-eqz v1, :L14
  .line 199
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getFastScrollerBubbleColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setBubbleColor(I)V
  :L14
  .line 202
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getFastScrollerHandleColor()I
    move-result v1
    if-eqz v1, :L15
  .line 203
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getFastScrollerHandleColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setHandleColor(I)V
  :L15
  .line 206
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getFastScrollerBubbleTextAppearance()I
    move-result v1
    if-eqz v1, :L20
  :L16
  .line 208
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getFastScrollerBubbleTextAppearance()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setBubbleTextAppearance(I)V
  :L17
    goto :L20
  :L18
    move-exception v0
  .line 210
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    goto :L20
  :L19
  .line 215
    invoke-virtual { v0, v15 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setVisibility(I)V
  :L20
  .line 218
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    new-instance v1, Lcom/hbb20/CountryCodeDialog$2;
    invoke-direct { v1, v10 }, Lcom/hbb20/CountryCodeDialog$2;-><init>(Lcom/hbb20/CountryCodePicker;)V
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
  .line 228
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    new-instance v1, Lcom/hbb20/CountryCodeDialog$3;
    invoke-direct { v1, v10 }, Lcom/hbb20/CountryCodeDialog$3;-><init>(Lcom/hbb20/CountryCodePicker;)V
    invoke-virtual { v0, v1 }, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    if-eqz v11, :L27
  .line 241
    iget-object v0, v10, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    if-eqz v0, :L22
  .line 242
    iget-object v0, v10, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L21
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L22
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
  .line 243
    iget-object v1, v1, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v1, v11 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L21
    goto :L27
  :L22
  .line 254
    iget-object v0, v10, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    if-eqz v0, :L23
    iget-object v0, v10, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L23
  .line 255
    iget-object v0, v10, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/2addr v0, v13
    goto :L24
  :L23
    const/4 v0, 0
  :L24
    const/4 v15, 0
  :L25
  .line 257
    invoke-interface { v12 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v15, v1, :L27
  .line 258
    invoke-interface { v12, v15 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
    iget-object v1, v1, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v1, v11 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L26
    add-int/2addr v15, v0
  .line 259
    invoke-virtual { v14, v15 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
    goto :L27
  :L26
    add-int/lit8 v15, v15, 1
    goto :L25
  :L27
  .line 266
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->show()V
  .line 267
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    move-result-object v0
    if-eqz v0, :L28
  .line 268
    invoke-virtual/range { p0 .. p0 }, Lcom/hbb20/CountryCodePicker;->getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    move-result-object v0
    sget-object v1, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-interface { v0, v1 }, Lcom/hbb20/CountryCodePicker$DialogEventsListener;->onCcpDialogOpen(Landroid/app/Dialog;)V
  :L28
    return-void
.end method

.method static setCursorColor(Landroid/widget/EditText;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "editText",
      "color"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 5
  .line 287
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->sCursorDrawableField:Ljava/lang/reflect/Field;
    if-nez v0, :L0
    return-void
  :L0
  .line 291
    invoke-virtual { p0 }, Landroid/widget/EditText;->getContext()Landroid/content/Context;
    move-result-object v1
    sget-object v2, Lcom/hbb20/CountryCodeDialog;->sCursorDrawableResourceField:Ljava/lang/reflect/Field;
  .line 292
    invoke-virtual { v2, p0 }, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v2
  .line 291
    invoke-static { v1, v2 }, Lcom/hbb20/CountryCodeDialog;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 293
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v1, p1, v2 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 295
    sget-object p1, Lcom/hbb20/CountryCodeDialog;->sEditorField:Ljava/lang/reflect/Field;
    invoke-virtual { p1, p0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    const/4 p1, 2
    new-array p1, p1, [Landroid/graphics/drawable/Drawable;
    const/4 v2, 0
    aput-object v1, p1, v2
    const/4 v2, 1
    aput-object v1, p1, v2
  .line 294
    invoke-virtual { v0, p0, p1 }, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
  :L1
    return-void
.end method
