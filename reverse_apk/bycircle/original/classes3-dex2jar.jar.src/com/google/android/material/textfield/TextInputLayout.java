package com.google.android.material.textfield;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Editable;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStructure;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityEvent;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.R;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.AppCompatDrawableManager;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.DrawableUtils;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.text.BidiFormatter;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.widget.TextViewCompat;
import androidx.customview.view.AbsSavedState;
import androidx.transition.Fade;
import androidx.transition.Transition;
import androidx.transition.TransitionManager;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.internal.CollapsingTextHelper;
import com.google.android.material.internal.DescendantOffsetUtils;
import com.google.android.material.internal.StaticLayoutBuilderCompat;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.CornerTreatment;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Iterator;
import java.util.LinkedHashSet;

public class TextInputLayout extends LinearLayout implements ViewTreeObserver.OnGlobalLayoutListener {
  public static final int BOX_BACKGROUND_FILLED = 1;
  
  public static final int BOX_BACKGROUND_NONE = 0;
  
  public static final int BOX_BACKGROUND_OUTLINE = 2;
  
  private static final int DEFAULT_PLACEHOLDER_FADE_DURATION = 87;
  
  private static final int DEF_STYLE_RES = R.style.Widget_Design_TextInputLayout;
  
  private static final int[][] EDIT_TEXT_BACKGROUND_RIPPLE_STATE;
  
  public static final int END_ICON_CLEAR_TEXT = 2;
  
  public static final int END_ICON_CUSTOM = -1;
  
  public static final int END_ICON_DROPDOWN_MENU = 3;
  
  public static final int END_ICON_NONE = 0;
  
  public static final int END_ICON_PASSWORD_TOGGLE = 1;
  
  private static final int INVALID_MAX_LENGTH = -1;
  
  private static final int LABEL_SCALE_ANIMATION_DURATION = 167;
  
  private static final String LOG_TAG = "TextInputLayout";
  
  private static final int NO_WIDTH = -1;
  
  private static final int PLACEHOLDER_START_DELAY = 67;
  
  private static final String TAG = "TextInputLayout";
  
  private ValueAnimator animator;
  
  private boolean areCornerRadiiRtl;
  
  private MaterialShapeDrawable boxBackground;
  
  private boolean boxBackgroundApplied;
  
  private int boxBackgroundColor;
  
  private int boxBackgroundMode;
  
  private int boxCollapsedPaddingTopPx;
  
  private final int boxLabelCutoutPaddingPx;
  
  private int boxStrokeColor;
  
  private int boxStrokeWidthDefaultPx;
  
  private int boxStrokeWidthFocusedPx;
  
  private int boxStrokeWidthPx;
  
  private MaterialShapeDrawable boxUnderlineDefault;
  
  private MaterialShapeDrawable boxUnderlineFocused;
  
  final CollapsingTextHelper collapsingTextHelper;
  
  boolean counterEnabled;
  
  private int counterMaxLength;
  
  private int counterOverflowTextAppearance;
  
  private ColorStateList counterOverflowTextColor;
  
  private boolean counterOverflowed;
  
  private int counterTextAppearance;
  
  private ColorStateList counterTextColor;
  
  private TextView counterView;
  
  private ColorStateList cursorColor;
  
  private ColorStateList cursorErrorColor;
  
  private int defaultFilledBackgroundColor;
  
  private ColorStateList defaultHintTextColor;
  
  private int defaultStrokeColor;
  
  private int disabledColor;
  
  private int disabledFilledBackgroundColor;
  
  EditText editText;
  
  private final LinkedHashSet<OnEditTextAttachedListener> editTextAttachedListeners = new LinkedHashSet<>();
  
  private Drawable endDummyDrawable;
  
  private int endDummyDrawableWidth;
  
  private final EndCompoundLayout endLayout;
  
  private boolean expandedHintEnabled;
  
  private final int extraSpaceBetweenPlaceholderAndHint;
  
  private StateListDrawable filledDropDownMenuBackground;
  
  private int focusedFilledBackgroundColor;
  
  private int focusedStrokeColor;
  
  private ColorStateList focusedTextColor;
  
  private boolean globalLayoutListenerAdded;
  
  private CharSequence hint;
  
  private boolean hintAnimationEnabled;
  
  private boolean hintEnabled;
  
  private boolean hintExpanded;
  
  private int hoveredFilledBackgroundColor;
  
  private int hoveredStrokeColor;
  
  private boolean inDrawableStateChanged;
  
  private final IndicatorViewController indicatorViewController = new IndicatorViewController(this);
  
  private final FrameLayout inputFrame;
  
  private boolean isProvidingHint;
  
  private LengthCounter lengthCounter = new TextInputLayout$$ExternalSyntheticLambda1();
  
  private int maxEms = -1;
  
  private int maxWidth = -1;
  
  private int minEms = -1;
  
  private int minWidth = -1;
  
  private Drawable originalEditTextEndDrawable;
  
  int originalEditTextMinimumHeight;
  
  private CharSequence originalHint;
  
  private MaterialShapeDrawable outlinedDropDownMenuBackground;
  
  private boolean placeholderEnabled;
  
  private Fade placeholderFadeIn;
  
  private Fade placeholderFadeOut;
  
  private CharSequence placeholderText;
  
  private int placeholderTextAppearance;
  
  private ColorStateList placeholderTextColor;
  
  private TextView placeholderTextView;
  
  private boolean restoringSavedState;
  
  private ShapeAppearanceModel shapeAppearanceModel;
  
  private Drawable startDummyDrawable;
  
  private int startDummyDrawableWidth;
  
  private final StartCompoundLayout startLayout;
  
  private ColorStateList strokeErrorColor;
  
  private final Rect tmpBoundsRect = new Rect();
  
  private final Rect tmpRect = new Rect();
  
  private final RectF tmpRectF = new RectF();
  
  private Typeface typeface;
  
  static {
    int[] arrayOfInt = new int[0];
    EDIT_TEXT_BACKGROUND_RIPPLE_STATE = new int[][] { { 16842919 }, arrayOfInt };
  }
  
  public TextInputLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public TextInputLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.textInputStyle);
  }
  
  public TextInputLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    CollapsingTextHelper collapsingTextHelper = new CollapsingTextHelper((View)this);
    this.collapsingTextHelper = collapsingTextHelper;
    this.globalLayoutListenerAdded = false;
    Context context = getContext();
    setOrientation(1);
    setWillNotDraw(false);
    setAddStatesFromChildren(true);
    FrameLayout frameLayout = new FrameLayout(context);
    this.inputFrame = frameLayout;
    frameLayout.setAddStatesFromChildren(true);
    collapsingTextHelper.setTextSizeInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    collapsingTextHelper.setPositionInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    collapsingTextHelper.setCollapsedTextGravity(8388659);
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(context, paramAttributeSet, R.styleable.TextInputLayout, paramInt, i, new int[] { R.styleable.TextInputLayout_counterTextAppearance, R.styleable.TextInputLayout_counterOverflowTextAppearance, R.styleable.TextInputLayout_errorTextAppearance, R.styleable.TextInputLayout_helperTextTextAppearance, R.styleable.TextInputLayout_hintTextAppearance });
    StartCompoundLayout startCompoundLayout = new StartCompoundLayout(this, tintTypedArray);
    this.startLayout = startCompoundLayout;
    this.hintEnabled = tintTypedArray.getBoolean(R.styleable.TextInputLayout_hintEnabled, true);
    setHint(tintTypedArray.getText(R.styleable.TextInputLayout_android_hint));
    this.hintAnimationEnabled = tintTypedArray.getBoolean(R.styleable.TextInputLayout_hintAnimationEnabled, true);
    this.expandedHintEnabled = tintTypedArray.getBoolean(R.styleable.TextInputLayout_expandedHintEnabled, true);
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_android_minEms)) {
      setMinEms(tintTypedArray.getInt(R.styleable.TextInputLayout_android_minEms, -1));
    } else if (tintTypedArray.hasValue(R.styleable.TextInputLayout_android_minWidth)) {
      setMinWidth(tintTypedArray.getDimensionPixelSize(R.styleable.TextInputLayout_android_minWidth, -1));
    } 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_android_maxEms)) {
      setMaxEms(tintTypedArray.getInt(R.styleable.TextInputLayout_android_maxEms, -1));
    } else if (tintTypedArray.hasValue(R.styleable.TextInputLayout_android_maxWidth)) {
      setMaxWidth(tintTypedArray.getDimensionPixelSize(R.styleable.TextInputLayout_android_maxWidth, -1));
    } 
    this.shapeAppearanceModel = ShapeAppearanceModel.builder(context, paramAttributeSet, paramInt, i).build();
    this.boxLabelCutoutPaddingPx = context.getResources().getDimensionPixelOffset(R.dimen.mtrl_textinput_box_label_cutout_padding);
    this.boxCollapsedPaddingTopPx = tintTypedArray.getDimensionPixelOffset(R.styleable.TextInputLayout_boxCollapsedPaddingTop, 0);
    this.extraSpaceBetweenPlaceholderAndHint = getResources().getDimensionPixelSize(R.dimen.m3_multiline_hint_filled_text_extra_space);
    this.boxStrokeWidthDefaultPx = tintTypedArray.getDimensionPixelSize(R.styleable.TextInputLayout_boxStrokeWidth, context.getResources().getDimensionPixelSize(R.dimen.mtrl_textinput_box_stroke_width_default));
    this.boxStrokeWidthFocusedPx = tintTypedArray.getDimensionPixelSize(R.styleable.TextInputLayout_boxStrokeWidthFocused, context.getResources().getDimensionPixelSize(R.dimen.mtrl_textinput_box_stroke_width_focused));
    this.boxStrokeWidthPx = this.boxStrokeWidthDefaultPx;
    float f2 = tintTypedArray.getDimension(R.styleable.TextInputLayout_boxCornerRadiusTopStart, -1.0F);
    float f4 = tintTypedArray.getDimension(R.styleable.TextInputLayout_boxCornerRadiusTopEnd, -1.0F);
    float f1 = tintTypedArray.getDimension(R.styleable.TextInputLayout_boxCornerRadiusBottomEnd, -1.0F);
    float f3 = tintTypedArray.getDimension(R.styleable.TextInputLayout_boxCornerRadiusBottomStart, -1.0F);
    ShapeAppearanceModel.Builder builder = this.shapeAppearanceModel.toBuilder();
    if (f2 >= 0.0F)
      builder.setTopLeftCornerSize(f2); 
    if (f4 >= 0.0F)
      builder.setTopRightCornerSize(f4); 
    if (f1 >= 0.0F)
      builder.setBottomRightCornerSize(f1); 
    if (f3 >= 0.0F)
      builder.setBottomLeftCornerSize(f3); 
    this.shapeAppearanceModel = builder.build();
    ColorStateList colorStateList = MaterialResources.getColorStateList(context, tintTypedArray, R.styleable.TextInputLayout_boxBackgroundColor);
    if (colorStateList != null) {
      paramInt = colorStateList.getDefaultColor();
      this.defaultFilledBackgroundColor = paramInt;
      this.boxBackgroundColor = paramInt;
      if (colorStateList.isStateful()) {
        this.disabledFilledBackgroundColor = colorStateList.getColorForState(new int[] { -16842910 }, -1);
        this.focusedFilledBackgroundColor = colorStateList.getColorForState(new int[] { 16842908, 16842910 }, -1);
        this.hoveredFilledBackgroundColor = colorStateList.getColorForState(new int[] { 16843623, 16842910 }, -1);
      } else {
        this.focusedFilledBackgroundColor = this.defaultFilledBackgroundColor;
        colorStateList = AppCompatResources.getColorStateList(context, R.color.mtrl_filled_background_color);
        this.disabledFilledBackgroundColor = colorStateList.getColorForState(new int[] { -16842910 }, -1);
        this.hoveredFilledBackgroundColor = colorStateList.getColorForState(new int[] { 16843623 }, -1);
      } 
    } else {
      this.boxBackgroundColor = 0;
      this.defaultFilledBackgroundColor = 0;
      this.disabledFilledBackgroundColor = 0;
      this.focusedFilledBackgroundColor = 0;
      this.hoveredFilledBackgroundColor = 0;
    } 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_android_textColorHint)) {
      colorStateList = tintTypedArray.getColorStateList(R.styleable.TextInputLayout_android_textColorHint);
      this.focusedTextColor = colorStateList;
      this.defaultHintTextColor = colorStateList;
    } 
    colorStateList = MaterialResources.getColorStateList(context, tintTypedArray, R.styleable.TextInputLayout_boxStrokeColor);
    this.focusedStrokeColor = tintTypedArray.getColor(R.styleable.TextInputLayout_boxStrokeColor, 0);
    this.defaultStrokeColor = ContextCompat.getColor(context, R.color.mtrl_textinput_default_box_stroke_color);
    this.disabledColor = ContextCompat.getColor(context, R.color.mtrl_textinput_disabled_color);
    this.hoveredStrokeColor = ContextCompat.getColor(context, R.color.mtrl_textinput_hovered_box_stroke_color);
    if (colorStateList != null)
      setBoxStrokeColorStateList(colorStateList); 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_boxStrokeErrorColor))
      setBoxStrokeErrorColor(MaterialResources.getColorStateList(context, tintTypedArray, R.styleable.TextInputLayout_boxStrokeErrorColor)); 
    if (tintTypedArray.getResourceId(R.styleable.TextInputLayout_hintTextAppearance, -1) != -1)
      setHintTextAppearance(tintTypedArray.getResourceId(R.styleable.TextInputLayout_hintTextAppearance, 0)); 
    this.cursorColor = tintTypedArray.getColorStateList(R.styleable.TextInputLayout_cursorColor);
    this.cursorErrorColor = tintTypedArray.getColorStateList(R.styleable.TextInputLayout_cursorErrorColor);
    int k = tintTypedArray.getResourceId(R.styleable.TextInputLayout_errorTextAppearance, 0);
    CharSequence charSequence3 = tintTypedArray.getText(R.styleable.TextInputLayout_errorContentDescription);
    i = tintTypedArray.getInt(R.styleable.TextInputLayout_errorAccessibilityLiveRegion, 1);
    boolean bool3 = tintTypedArray.getBoolean(R.styleable.TextInputLayout_errorEnabled, false);
    paramInt = tintTypedArray.getResourceId(R.styleable.TextInputLayout_helperTextTextAppearance, 0);
    boolean bool1 = tintTypedArray.getBoolean(R.styleable.TextInputLayout_helperTextEnabled, false);
    CharSequence charSequence1 = tintTypedArray.getText(R.styleable.TextInputLayout_helperText);
    int j = tintTypedArray.getResourceId(R.styleable.TextInputLayout_placeholderTextAppearance, 0);
    CharSequence charSequence2 = tintTypedArray.getText(R.styleable.TextInputLayout_placeholderText);
    boolean bool4 = tintTypedArray.getBoolean(R.styleable.TextInputLayout_counterEnabled, false);
    setCounterMaxLength(tintTypedArray.getInt(R.styleable.TextInputLayout_counterMaxLength, -1));
    this.counterTextAppearance = tintTypedArray.getResourceId(R.styleable.TextInputLayout_counterTextAppearance, 0);
    this.counterOverflowTextAppearance = tintTypedArray.getResourceId(R.styleable.TextInputLayout_counterOverflowTextAppearance, 0);
    setBoxBackgroundMode(tintTypedArray.getInt(R.styleable.TextInputLayout_boxBackgroundMode, 0));
    setErrorContentDescription(charSequence3);
    setErrorAccessibilityLiveRegion(i);
    setCounterOverflowTextAppearance(this.counterOverflowTextAppearance);
    setHelperTextTextAppearance(paramInt);
    setErrorTextAppearance(k);
    setCounterTextAppearance(this.counterTextAppearance);
    setPlaceholderText(charSequence2);
    setPlaceholderTextAppearance(j);
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_errorTextColor))
      setErrorTextColor(tintTypedArray.getColorStateList(R.styleable.TextInputLayout_errorTextColor)); 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_helperTextTextColor))
      setHelperTextColor(tintTypedArray.getColorStateList(R.styleable.TextInputLayout_helperTextTextColor)); 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_hintTextColor))
      setHintTextColor(tintTypedArray.getColorStateList(R.styleable.TextInputLayout_hintTextColor)); 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_counterTextColor))
      setCounterTextColor(tintTypedArray.getColorStateList(R.styleable.TextInputLayout_counterTextColor)); 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_counterOverflowTextColor))
      setCounterOverflowTextColor(tintTypedArray.getColorStateList(R.styleable.TextInputLayout_counterOverflowTextColor)); 
    if (tintTypedArray.hasValue(R.styleable.TextInputLayout_placeholderTextColor))
      setPlaceholderTextColor(tintTypedArray.getColorStateList(R.styleable.TextInputLayout_placeholderTextColor)); 
    EndCompoundLayout endCompoundLayout = new EndCompoundLayout(this, tintTypedArray);
    this.endLayout = endCompoundLayout;
    boolean bool2 = tintTypedArray.getBoolean(R.styleable.TextInputLayout_android_enabled, true);
    setHintMaxLines(tintTypedArray.getInt(R.styleable.TextInputLayout_hintMaxLines, 1));
    tintTypedArray.recycle();
    setImportantForAccessibility(2);
    setImportantForAutofill(1);
    frameLayout.addView((View)startCompoundLayout);
    frameLayout.addView((View)endCompoundLayout);
    addView((View)frameLayout);
    setEnabled(bool2);
    setHelperTextEnabled(bool1);
    setErrorEnabled(bool3);
    setCounterEnabled(bool4);
    setHelperText(charSequence1);
  }
  
  private void addPlaceholderTextView() {
    TextView textView = this.placeholderTextView;
    if (textView != null) {
      this.inputFrame.addView((View)textView);
      this.placeholderTextView.setVisibility(0);
    } 
  }
  
  private void adjustFilledEditTextPaddingForLargeFont() {
    if (this.editText != null && this.boxBackgroundMode == 1)
      if (!isHintTextSingleLine()) {
        EditText editText = this.editText;
        editText.setPaddingRelative(editText.getPaddingStart(), (int)(this.collapsingTextHelper.getCollapsedTextHeight() + this.extraSpaceBetweenPlaceholderAndHint), this.editText.getPaddingEnd(), getResources().getDimensionPixelSize(R.dimen.material_filled_edittext_font_1_3_padding_bottom));
      } else if (MaterialResources.isFontScaleAtLeast2_0(getContext())) {
        EditText editText = this.editText;
        editText.setPaddingRelative(editText.getPaddingStart(), getResources().getDimensionPixelSize(R.dimen.material_filled_edittext_font_2_0_padding_top), this.editText.getPaddingEnd(), getResources().getDimensionPixelSize(R.dimen.material_filled_edittext_font_2_0_padding_bottom));
      } else if (MaterialResources.isFontScaleAtLeast1_3(getContext())) {
        EditText editText = this.editText;
        editText.setPaddingRelative(editText.getPaddingStart(), getResources().getDimensionPixelSize(R.dimen.material_filled_edittext_font_1_3_padding_top), this.editText.getPaddingEnd(), getResources().getDimensionPixelSize(R.dimen.material_filled_edittext_font_1_3_padding_bottom));
      }  
  }
  
  private void applyBoxAttributes() {
    MaterialShapeDrawable materialShapeDrawable = this.boxBackground;
    if (materialShapeDrawable == null)
      return; 
    ShapeAppearanceModel shapeAppearanceModel2 = materialShapeDrawable.getShapeAppearanceModel();
    ShapeAppearanceModel shapeAppearanceModel1 = this.shapeAppearanceModel;
    if (shapeAppearanceModel2 != shapeAppearanceModel1)
      this.boxBackground.setShapeAppearanceModel(shapeAppearanceModel1); 
    if (canDrawOutlineStroke())
      this.boxBackground.setStroke(this.boxStrokeWidthPx, this.boxStrokeColor); 
    int i = calculateBoxBackgroundColor();
    this.boxBackgroundColor = i;
    this.boxBackground.setFillColor(ColorStateList.valueOf(i));
    applyBoxUnderlineAttributes();
    updateEditTextBoxBackgroundIfNeeded();
  }
  
  private void applyBoxUnderlineAttributes() {
    if (this.boxUnderlineDefault != null && this.boxUnderlineFocused != null) {
      if (canDrawStroke()) {
        ColorStateList colorStateList;
        MaterialShapeDrawable materialShapeDrawable = this.boxUnderlineDefault;
        if (this.editText.isFocused()) {
          colorStateList = ColorStateList.valueOf(this.defaultStrokeColor);
        } else {
          colorStateList = ColorStateList.valueOf(this.boxStrokeColor);
        } 
        materialShapeDrawable.setFillColor(colorStateList);
        this.boxUnderlineFocused.setFillColor(ColorStateList.valueOf(this.boxStrokeColor));
      } 
      invalidate();
    } 
  }
  
  private void applyCutoutPadding(RectF paramRectF) {
    paramRectF.left -= this.boxLabelCutoutPaddingPx;
    paramRectF.right += this.boxLabelCutoutPaddingPx;
  }
  
  private void assignBoxBackgroundByMode() {
    int i = this.boxBackgroundMode;
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          if (this.hintEnabled && !(this.boxBackground instanceof CutoutDrawable)) {
            this.boxBackground = CutoutDrawable.create(this.shapeAppearanceModel);
          } else {
            this.boxBackground = new MaterialShapeDrawable(this.shapeAppearanceModel);
          } 
          this.boxUnderlineDefault = null;
          this.boxUnderlineFocused = null;
        } else {
          throw new IllegalArgumentException(this.boxBackgroundMode + " is illegal; only @BoxBackgroundMode constants are supported.");
        } 
      } else {
        this.boxBackground = new MaterialShapeDrawable(this.shapeAppearanceModel);
        this.boxUnderlineDefault = new MaterialShapeDrawable();
        this.boxUnderlineFocused = new MaterialShapeDrawable();
      } 
    } else {
      this.boxBackground = null;
      this.boxUnderlineDefault = null;
      this.boxUnderlineFocused = null;
    } 
  }
  
  private int calculateBoxBackgroundColor() {
    int i = this.boxBackgroundColor;
    if (this.boxBackgroundMode == 1)
      i = MaterialColors.layer(MaterialColors.getColor((View)this, R.attr.colorSurface, 0), this.boxBackgroundColor); 
    return i;
  }
  
  private Rect calculateCollapsedTextBounds(Rect paramRect) {
    if (this.editText != null) {
      Rect rect = this.tmpBoundsRect;
      boolean bool = ViewUtils.isLayoutRtl((View)this);
      rect.bottom = paramRect.bottom;
      int i = this.boxBackgroundMode;
      if (i != 1) {
        if (i != 2) {
          rect.left = getLabelLeftBoundAlignedWithPrefixAndSuffix(paramRect.left, bool);
          rect.top = getPaddingTop();
          rect.right = getLabelRightBoundAlignedWithPrefixAndSuffix(paramRect.right, bool);
          return rect;
        } 
        paramRect.left += this.editText.getPaddingLeft();
        paramRect.top -= calculateLabelMarginTop();
        paramRect.right -= this.editText.getPaddingRight();
        return rect;
      } 
      rect.left = getLabelLeftBoundAlignedWithPrefixAndSuffix(paramRect.left, bool);
      paramRect.top += this.boxCollapsedPaddingTopPx;
      rect.right = getLabelRightBoundAlignedWithPrefixAndSuffix(paramRect.right, bool);
      return rect;
    } 
    throw new IllegalStateException();
  }
  
  private int calculateExpandedLabelBottom(Rect paramRect1, Rect paramRect2, float paramFloat) {
    return isSingleLineFilledTextField() ? (int)(paramRect2.top + paramFloat) : (paramRect1.bottom - this.editText.getCompoundPaddingBottom());
  }
  
  private int calculateExpandedLabelTop(Rect paramRect, float paramFloat) {
    byte b;
    if (isSingleLineFilledTextField())
      return (int)(paramRect.centerY() - paramFloat / 2.0F); 
    if (this.boxBackgroundMode == 0 && !isHintTextSingleLine()) {
      b = (int)(this.collapsingTextHelper.getExpandedTextSingleLineHeight() / 2.0F);
    } else {
      b = 0;
    } 
    return paramRect.top + this.editText.getCompoundPaddingTop() - b;
  }
  
  private Rect calculateExpandedTextBounds(Rect paramRect) {
    if (this.editText != null) {
      float f;
      Rect rect = this.tmpBoundsRect;
      if (isHintTextSingleLine()) {
        f = this.collapsingTextHelper.getExpandedTextSingleLineHeight();
      } else {
        f = this.collapsingTextHelper.getExpandedTextFullSingleLineHeight() * this.collapsingTextHelper.getExpandedLineCount();
      } 
      paramRect.left += this.editText.getCompoundPaddingLeft();
      rect.top = calculateExpandedLabelTop(paramRect, f);
      paramRect.right -= this.editText.getCompoundPaddingRight();
      rect.bottom = calculateExpandedLabelBottom(paramRect, rect, f);
      return rect;
    } 
    throw new IllegalStateException();
  }
  
  private int calculateLabelMarginTop() {
    if (!this.hintEnabled)
      return 0; 
    int i = this.boxBackgroundMode;
    return (i != 0) ? ((i != 2) ? 0 : (isHintTextSingleLine() ? (int)(this.collapsingTextHelper.getCollapsedTextHeight() / 2.0F) : Math.max(0, (int)(this.collapsingTextHelper.getCollapsedTextHeight() - this.collapsingTextHelper.getCollapsedSingleLineHeight() / 2.0F)))) : (int)this.collapsingTextHelper.getCollapsedTextHeight();
  }
  
  private boolean canDrawOutlineStroke() {
    boolean bool;
    if (this.boxBackgroundMode == 2 && canDrawStroke()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean canDrawStroke() {
    boolean bool;
    if (this.boxStrokeWidthPx > -1 && this.boxStrokeColor != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void closeCutout() {
    if (cutoutEnabled())
      ((CutoutDrawable)this.boxBackground).removeCutout(); 
  }
  
  private void collapseHint(boolean paramBoolean) {
    ValueAnimator valueAnimator = this.animator;
    if (valueAnimator != null && valueAnimator.isRunning())
      this.animator.cancel(); 
    if (paramBoolean && this.hintAnimationEnabled) {
      animateToExpansionFraction(1.0F);
    } else {
      this.collapsingTextHelper.setExpansionFraction(1.0F);
    } 
    this.hintExpanded = false;
    if (cutoutEnabled())
      openCutout(); 
    updatePlaceholderText();
    this.startLayout.onHintStateChanged(false);
    this.endLayout.onHintStateChanged(false);
  }
  
  private Fade createPlaceholderFadeTransition() {
    Fade fade = new Fade();
    fade.setDuration(MotionUtils.resolveThemeDuration(getContext(), R.attr.motionDurationShort2, 87));
    fade.setInterpolator(MotionUtils.resolveThemeInterpolator(getContext(), R.attr.motionEasingLinearInterpolator, AnimationUtils.LINEAR_INTERPOLATOR));
    return fade;
  }
  
  private boolean cutoutEnabled() {
    boolean bool;
    if (this.hintEnabled && !TextUtils.isEmpty(this.hint) && this.boxBackground instanceof CutoutDrawable) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void dispatchOnEditTextAttached() {
    Iterator<OnEditTextAttachedListener> iterator = this.editTextAttachedListeners.iterator();
    while (iterator.hasNext())
      ((OnEditTextAttachedListener)iterator.next()).onEditTextAttached(this); 
  }
  
  private void drawBoxUnderline(Canvas paramCanvas) {
    if (this.boxUnderlineFocused != null) {
      MaterialShapeDrawable materialShapeDrawable = this.boxUnderlineDefault;
      if (materialShapeDrawable != null) {
        materialShapeDrawable.draw(paramCanvas);
        if (this.editText.isFocused()) {
          Rect rect2 = this.boxUnderlineFocused.getBounds();
          Rect rect1 = this.boxUnderlineDefault.getBounds();
          float f = this.collapsingTextHelper.getExpansionFraction();
          int i = rect1.centerX();
          rect2.left = AnimationUtils.lerp(i, rect1.left, f);
          rect2.right = AnimationUtils.lerp(i, rect1.right, f);
          this.boxUnderlineFocused.draw(paramCanvas);
        } 
      } 
    } 
  }
  
  private void drawHint(Canvas paramCanvas) {
    if (this.hintEnabled)
      this.collapsingTextHelper.draw(paramCanvas); 
  }
  
  private void expandHint(boolean paramBoolean) {
    ValueAnimator valueAnimator = this.animator;
    if (valueAnimator != null && valueAnimator.isRunning())
      this.animator.cancel(); 
    if (paramBoolean && this.hintAnimationEnabled) {
      animateToExpansionFraction(0.0F);
    } else {
      this.collapsingTextHelper.setExpansionFraction(0.0F);
    } 
    if (cutoutEnabled() && ((CutoutDrawable)this.boxBackground).hasCutout())
      closeCutout(); 
    this.hintExpanded = true;
    hidePlaceholderText();
    this.startLayout.onHintStateChanged(true);
    this.endLayout.onHintStateChanged(true);
  }
  
  private MaterialShapeDrawable getDropDownMaterialShapeDrawable(boolean paramBoolean) {
    float f1;
    float f2;
    float f3 = getResources().getDimensionPixelOffset(R.dimen.mtrl_shape_corner_size_small_component);
    if (paramBoolean) {
      f1 = f3;
    } else {
      f1 = 0.0F;
    } 
    EditText editText = this.editText;
    if (editText instanceof MaterialAutoCompleteTextView) {
      f2 = ((MaterialAutoCompleteTextView)editText).getPopupElevation();
    } else {
      f2 = getResources().getDimensionPixelOffset(R.dimen.m3_comp_outlined_autocomplete_menu_container_elevation);
    } 
    int i = getResources().getDimensionPixelOffset(R.dimen.mtrl_exposed_dropdown_menu_popup_vertical_padding);
    ShapeAppearanceModel shapeAppearanceModel = ShapeAppearanceModel.builder().setTopLeftCornerSize(f1).setTopRightCornerSize(f1).setBottomLeftCornerSize(f3).setBottomRightCornerSize(f3).build();
    editText = this.editText;
    if (editText instanceof MaterialAutoCompleteTextView) {
      ColorStateList colorStateList = ((MaterialAutoCompleteTextView)editText).getDropDownBackgroundTintList();
    } else {
      editText = null;
    } 
    MaterialShapeDrawable materialShapeDrawable = MaterialShapeDrawable.createWithElevationOverlay(getContext(), f2, (ColorStateList)editText);
    materialShapeDrawable.setShapeAppearanceModel(shapeAppearanceModel);
    materialShapeDrawable.setPadding(0, i, 0, i);
    return materialShapeDrawable;
  }
  
  private Drawable getEditTextBoxBackground() {
    EditText editText = this.editText;
    if (!(editText instanceof AutoCompleteTextView) || EditTextUtils.isEditable(editText))
      return (Drawable)this.boxBackground; 
    int i = MaterialColors.getColor((View)this.editText, R.attr.colorControlHighlight);
    int j = this.boxBackgroundMode;
    return (j == 2) ? getOutlinedBoxBackgroundWithRipple(getContext(), this.boxBackground, i, EDIT_TEXT_BACKGROUND_RIPPLE_STATE) : ((j == 1) ? getFilledBoxBackgroundWithRipple(this.boxBackground, this.boxBackgroundColor, i, EDIT_TEXT_BACKGROUND_RIPPLE_STATE) : null);
  }
  
  private static Drawable getFilledBoxBackgroundWithRipple(MaterialShapeDrawable paramMaterialShapeDrawable, int paramInt1, int paramInt2, int[][] paramArrayOfint) {
    return (Drawable)new RippleDrawable(new ColorStateList(paramArrayOfint, new int[] { MaterialColors.layer(paramInt2, paramInt1, 0.1F), paramInt1 }), (Drawable)paramMaterialShapeDrawable, (Drawable)paramMaterialShapeDrawable);
  }
  
  private int getLabelLeftBoundAlignedWithPrefixAndSuffix(int paramInt, boolean paramBoolean) {
    if (!paramBoolean && getPrefixText() != null) {
      int j = this.startLayout.getPrefixTextStartOffset();
      return paramInt + j;
    } 
    if (paramBoolean && getSuffixText() != null) {
      int j = this.endLayout.getSuffixTextEndOffset();
      return paramInt + j;
    } 
    int i = this.editText.getCompoundPaddingLeft();
    return paramInt + i;
  }
  
  private int getLabelRightBoundAlignedWithPrefixAndSuffix(int paramInt, boolean paramBoolean) {
    if (!paramBoolean && getSuffixText() != null) {
      int j = this.endLayout.getSuffixTextEndOffset();
      return paramInt - j;
    } 
    if (paramBoolean && getPrefixText() != null) {
      int j = this.startLayout.getPrefixTextStartOffset();
      return paramInt - j;
    } 
    int i = this.editText.getCompoundPaddingRight();
    return paramInt - i;
  }
  
  private Drawable getOrCreateFilledDropDownMenuBackground() {
    if (this.filledDropDownMenuBackground == null) {
      StateListDrawable stateListDrawable1 = new StateListDrawable();
      this.filledDropDownMenuBackground = stateListDrawable1;
      Drawable drawable = getOrCreateOutlinedDropDownMenuBackground();
      stateListDrawable1.addState(new int[] { 16842922 }, drawable);
      StateListDrawable stateListDrawable2 = this.filledDropDownMenuBackground;
      MaterialShapeDrawable materialShapeDrawable = getDropDownMaterialShapeDrawable(false);
      stateListDrawable2.addState(new int[0], (Drawable)materialShapeDrawable);
    } 
    return (Drawable)this.filledDropDownMenuBackground;
  }
  
  private Drawable getOrCreateOutlinedDropDownMenuBackground() {
    if (this.outlinedDropDownMenuBackground == null)
      this.outlinedDropDownMenuBackground = getDropDownMaterialShapeDrawable(true); 
    return (Drawable)this.outlinedDropDownMenuBackground;
  }
  
  private static Drawable getOutlinedBoxBackgroundWithRipple(Context paramContext, MaterialShapeDrawable paramMaterialShapeDrawable, int paramInt, int[][] paramArrayOfint) {
    int i = MaterialColors.getColor(paramContext, R.attr.colorSurface, "TextInputLayout");
    MaterialShapeDrawable materialShapeDrawable1 = new MaterialShapeDrawable(paramMaterialShapeDrawable.getShapeAppearanceModel());
    paramInt = MaterialColors.layer(paramInt, i, 0.1F);
    materialShapeDrawable1.setFillColor(new ColorStateList(paramArrayOfint, new int[] { paramInt, 0 }));
    materialShapeDrawable1.setTint(i);
    ColorStateList colorStateList = new ColorStateList(paramArrayOfint, new int[] { paramInt, i });
    MaterialShapeDrawable materialShapeDrawable2 = new MaterialShapeDrawable(paramMaterialShapeDrawable.getShapeAppearanceModel());
    materialShapeDrawable2.setTint(-1);
    return (Drawable)new LayerDrawable(new Drawable[] { (Drawable)new RippleDrawable(colorStateList, (Drawable)materialShapeDrawable1, (Drawable)materialShapeDrawable2), (Drawable)paramMaterialShapeDrawable });
  }
  
  private void hidePlaceholderText() {
    TextView textView = this.placeholderTextView;
    if (textView != null && this.placeholderEnabled) {
      textView.setText(null);
      TransitionManager.beginDelayedTransition((ViewGroup)this.inputFrame, (Transition)this.placeholderFadeOut);
      this.placeholderTextView.setVisibility(4);
    } 
  }
  
  private boolean isHintTextSingleLine() {
    int i = getHintMaxLines();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  private boolean isOnError() {
    return (shouldShowError() || (this.counterView != null && this.counterOverflowed));
  }
  
  private boolean isSingleLineFilledTextField() {
    int i = this.boxBackgroundMode;
    boolean bool = true;
    if (i != 1 || this.editText.getMinLines() > 1)
      bool = false; 
    return bool;
  }
  
  private void onApplyBoxBackgroundMode() {
    assignBoxBackgroundByMode();
    updateEditTextBoxBackgroundIfNeeded();
    updateTextInputBoxState();
    updateBoxCollapsedPaddingTop();
    adjustFilledEditTextPaddingForLargeFont();
    if (this.boxBackgroundMode != 0)
      updateInputLayoutMargins(); 
    setDropDownMenuBackgroundIfNeeded();
  }
  
  private void openCutout() {
    if (!cutoutEnabled())
      return; 
    RectF rectF = this.tmpRectF;
    this.collapsingTextHelper.getCollapsedTextBottomTextBounds(rectF, this.editText.getWidth(), this.editText.getGravity());
    if (rectF.width() > 0.0F && rectF.height() > 0.0F) {
      applyCutoutPadding(rectF);
      rectF.offset(-getPaddingLeft(), -getPaddingTop() - rectF.height() / 2.0F + this.boxStrokeWidthPx);
      rectF.top = 0.0F;
      ((CutoutDrawable)this.boxBackground).setCutout(rectF);
    } 
  }
  
  private void recalculateCutout() {
    if (cutoutEnabled() && !this.hintExpanded) {
      closeCutout();
      openCutout();
    } 
  }
  
  private static void recursiveSetEnabled(ViewGroup paramViewGroup, boolean paramBoolean) {
    int i = paramViewGroup.getChildCount();
    for (byte b = 0; b < i; b++) {
      View view = paramViewGroup.getChildAt(b);
      view.setEnabled(paramBoolean);
      if (view instanceof ViewGroup)
        recursiveSetEnabled((ViewGroup)view, paramBoolean); 
    } 
  }
  
  private void removePlaceholderTextView() {
    TextView textView = this.placeholderTextView;
    if (textView != null)
      textView.setVisibility(8); 
  }
  
  private void setDropDownMenuBackgroundIfNeeded() {
    EditText editText = this.editText;
    if (!(editText instanceof AutoCompleteTextView))
      return; 
    AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView)editText;
    if (autoCompleteTextView.getDropDownBackground() == null) {
      int i = this.boxBackgroundMode;
      if (i == 2) {
        autoCompleteTextView.setDropDownBackgroundDrawable(getOrCreateOutlinedDropDownMenuBackground());
      } else if (i == 1) {
        autoCompleteTextView.setDropDownBackgroundDrawable(getOrCreateFilledDropDownMenuBackground());
      } 
    } 
  }
  
  private void setEditText(final EditText editText) {
    if (this.editText == null) {
      if (getEndIconMode() != 3 && !(editText instanceof TextInputEditText))
        Log.i("TextInputLayout", "EditText added is not a TextInputEditText. Please switch to using that class instead."); 
      this.editText = editText;
      int i = this.minEms;
      if (i != -1) {
        setMinEms(i);
      } else {
        setMinWidth(this.minWidth);
      } 
      i = this.maxEms;
      if (i != -1) {
        setMaxEms(i);
      } else {
        setMaxWidth(this.maxWidth);
      } 
      this.boxBackgroundApplied = false;
      onApplyBoxBackgroundMode();
      setTextInputAccessibilityDelegate(new AccessibilityDelegate(this));
      this.collapsingTextHelper.setTypefaces(this.editText.getTypeface());
      this.collapsingTextHelper.setExpandedTextSize(this.editText.getTextSize());
      this.collapsingTextHelper.setExpandedLetterSpacing(this.editText.getLetterSpacing());
      i = this.editText.getGravity();
      this.collapsingTextHelper.setCollapsedTextGravity(i & 0xFFFFFF8F | 0x30);
      this.collapsingTextHelper.setExpandedTextGravity(i);
      this.originalEditTextMinimumHeight = editText.getMinimumHeight();
      this.editText.addTextChangedListener(new TextWatcher() {
            int previousLineCount;
            
            final TextInputLayout this$0;
            
            final EditText val$editText;
            
            public void afterTextChanged(Editable param1Editable) {
              TextInputLayout textInputLayout = TextInputLayout.this;
              textInputLayout.updateLabelState(textInputLayout.restoringSavedState ^ true);
              if (TextInputLayout.this.counterEnabled)
                TextInputLayout.this.updateCounter(param1Editable); 
              if (TextInputLayout.this.placeholderEnabled)
                TextInputLayout.this.updatePlaceholderText(param1Editable); 
              int j = editText.getLineCount();
              int i = this.previousLineCount;
              if (j != i) {
                if (j < i && editText.getMinimumHeight() != TextInputLayout.this.originalEditTextMinimumHeight)
                  editText.setMinimumHeight(TextInputLayout.this.originalEditTextMinimumHeight); 
                this.previousLineCount = j;
              } 
            }
            
            public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
            
            public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
          });
      if (this.defaultHintTextColor == null)
        this.defaultHintTextColor = this.editText.getHintTextColors(); 
      if (this.hintEnabled) {
        if (TextUtils.isEmpty(this.hint)) {
          CharSequence charSequence = this.editText.getHint();
          this.originalHint = charSequence;
          setHint(charSequence);
          this.editText.setHint(null);
        } 
        this.isProvidingHint = true;
      } 
      if (Build.VERSION.SDK_INT >= 29)
        updateCursorColor(); 
      if (this.counterView != null)
        updateCounter(this.editText.getText()); 
      updateEditTextBackground();
      this.indicatorViewController.adjustIndicatorPadding();
      this.startLayout.bringToFront();
      this.endLayout.bringToFront();
      dispatchOnEditTextAttached();
      this.endLayout.updateSuffixTextViewPadding();
      if (!isEnabled())
        editText.setEnabled(false); 
      updateLabelState(false, true);
      return;
    } 
    throw new IllegalArgumentException("We already have an EditText, can only have one");
  }
  
  private void setHintInternal(CharSequence paramCharSequence) {
    if (!TextUtils.equals(paramCharSequence, this.hint)) {
      this.hint = paramCharSequence;
      this.collapsingTextHelper.setText(paramCharSequence);
      if (!this.hintExpanded)
        openCutout(); 
    } 
  }
  
  private void setPlaceholderTextEnabled(boolean paramBoolean) {
    if (this.placeholderEnabled == paramBoolean)
      return; 
    if (paramBoolean) {
      addPlaceholderTextView();
    } else {
      removePlaceholderTextView();
      this.placeholderTextView = null;
    } 
    this.placeholderEnabled = paramBoolean;
  }
  
  private boolean shouldUpdateEndDummyDrawable() {
    boolean bool;
    if ((this.endLayout.isErrorIconVisible() || (this.endLayout.hasEndIcon() && isEndIconVisible()) || this.endLayout.getSuffixText() != null) && this.endLayout.getMeasuredWidth() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldUpdateStartDummyDrawable() {
    boolean bool;
    if ((getStartIconDrawable() != null || (getPrefixText() != null && getPrefixTextView().getVisibility() == 0)) && this.startLayout.getMeasuredWidth() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void showPlaceholderText() {
    if (this.placeholderTextView != null && this.placeholderEnabled && !TextUtils.isEmpty(this.placeholderText)) {
      this.placeholderTextView.setText(this.placeholderText);
      TransitionManager.beginDelayedTransition((ViewGroup)this.inputFrame, (Transition)this.placeholderFadeIn);
      this.placeholderTextView.setVisibility(0);
      this.placeholderTextView.bringToFront();
    } 
  }
  
  private void updateBoxCollapsedPaddingTop() {
    if (this.boxBackgroundMode == 1)
      if (MaterialResources.isFontScaleAtLeast2_0(getContext())) {
        this.boxCollapsedPaddingTopPx = getResources().getDimensionPixelSize(R.dimen.material_font_2_0_box_collapsed_padding_top);
      } else if (MaterialResources.isFontScaleAtLeast1_3(getContext())) {
        this.boxCollapsedPaddingTopPx = getResources().getDimensionPixelSize(R.dimen.material_font_1_3_box_collapsed_padding_top);
      }  
  }
  
  private void updateBoxUnderlineBounds(Rect paramRect) {
    if (this.boxUnderlineDefault != null) {
      int i = paramRect.bottom;
      int j = this.boxStrokeWidthDefaultPx;
      this.boxUnderlineDefault.setBounds(paramRect.left, i - j, paramRect.right, paramRect.bottom);
    } 
    if (this.boxUnderlineFocused != null) {
      int i = paramRect.bottom;
      int j = this.boxStrokeWidthFocusedPx;
      this.boxUnderlineFocused.setBounds(paramRect.left, i - j, paramRect.right, paramRect.bottom);
    } 
  }
  
  private void updateCollapsingTextDimens(int paramInt) {
    this.collapsingTextHelper.updateTextHeights(paramInt);
    Rect rect = this.tmpRect;
    DescendantOffsetUtils.getDescendantRect((ViewGroup)this, (View)this.editText, rect);
    this.collapsingTextHelper.setCollapsedBounds(calculateCollapsedTextBounds(rect));
    updateInputLayoutMargins();
    adjustFilledEditTextPaddingForLargeFont();
    updateEditTextHeight(paramInt);
  }
  
  private void updateCounter() {
    if (this.counterView != null) {
      Editable editable;
      EditText editText = this.editText;
      if (editText == null) {
        editText = null;
      } else {
        editable = editText.getText();
      } 
      updateCounter(editable);
    } 
  }
  
  private static void updateCounterContentDescription(Context paramContext, TextView paramTextView, int paramInt1, int paramInt2, boolean paramBoolean) {
    int i;
    if (paramBoolean) {
      i = R.string.character_counter_overflowed_content_description;
    } else {
      i = R.string.character_counter_content_description;
    } 
    paramTextView.setContentDescription(paramContext.getString(i, new Object[] { Integer.valueOf(paramInt1), Integer.valueOf(paramInt2) }));
  }
  
  private void updateCounterTextAppearanceAndColor() {
    TextView textView = this.counterView;
    if (textView != null) {
      int i;
      if (this.counterOverflowed) {
        i = this.counterOverflowTextAppearance;
      } else {
        i = this.counterTextAppearance;
      } 
      setTextAppearanceCompatWithErrorFallback(textView, i);
      if (!this.counterOverflowed) {
        ColorStateList colorStateList = this.counterTextColor;
        if (colorStateList != null)
          this.counterView.setTextColor(colorStateList); 
      } 
      if (this.counterOverflowed) {
        ColorStateList colorStateList = this.counterOverflowTextColor;
        if (colorStateList != null)
          this.counterView.setTextColor(colorStateList); 
      } 
    } 
  }
  
  private void updateCursorColor() {
    ColorStateList colorStateList = this.cursorColor;
    if (colorStateList == null)
      colorStateList = MaterialColors.getColorStateListOrNull(getContext(), R.attr.colorControlActivated); 
    EditText editText = this.editText;
    if (editText != null && editText.getTextCursorDrawable() != null) {
      Drawable drawable = DrawableCompat.wrap(this.editText.getTextCursorDrawable()).mutate();
      ColorStateList colorStateList1 = colorStateList;
      if (isOnError()) {
        ColorStateList colorStateList2 = this.cursorErrorColor;
        colorStateList1 = colorStateList;
        if (colorStateList2 != null)
          colorStateList1 = colorStateList2; 
      } 
      drawable.setTintList(colorStateList1);
    } 
  }
  
  private void updateEditTextBoxBackground() {
    Drawable drawable = getEditTextBoxBackground();
    this.editText.setBackground(drawable);
  }
  
  private void updateEditTextHeight(int paramInt) {
    if (this.editText == null)
      return; 
    float f3 = this.collapsingTextHelper.getExpandedTextHeight();
    CharSequence charSequence = this.placeholderText;
    float f2 = 0.0F;
    float f1 = f2;
    if (charSequence != null) {
      TextPaint textPaint = new TextPaint(129);
      textPaint.set(this.placeholderTextView.getPaint());
      textPaint.setTextSize(this.placeholderTextView.getTextSize());
      textPaint.setTypeface(this.placeholderTextView.getTypeface());
      textPaint.setLetterSpacing(this.placeholderTextView.getLetterSpacing());
      try {
        boolean bool;
        StaticLayoutBuilderCompat staticLayoutBuilderCompat1 = StaticLayoutBuilderCompat.obtain(this.placeholderText, textPaint, paramInt);
        if (getLayoutDirection() == 1) {
          bool = true;
        } else {
          bool = false;
        } 
        StaticLayoutBuilderCompat staticLayoutBuilderCompat2 = staticLayoutBuilderCompat1.setIsRtl(bool).setIncludePad(true).setLineSpacing(this.placeholderTextView.getLineSpacingExtra(), this.placeholderTextView.getLineSpacingMultiplier());
        TextInputLayout$$ExternalSyntheticLambda2 textInputLayout$$ExternalSyntheticLambda2 = new TextInputLayout$$ExternalSyntheticLambda2();
        this(this);
        StaticLayout staticLayout = staticLayoutBuilderCompat2.setStaticLayoutBuilderConfigurer(textInputLayout$$ExternalSyntheticLambda2).build();
        if (this.boxBackgroundMode == 1) {
          f1 = this.collapsingTextHelper.getCollapsedTextHeight() + this.boxCollapsedPaddingTopPx + this.extraSpaceBetweenPlaceholderAndHint;
        } else {
          f1 = 0.0F;
        } 
        paramInt = staticLayout.getHeight();
        f1 = paramInt + f1;
      } catch (com.google.android.material.internal.StaticLayoutBuilderCompat.StaticLayoutBuilderCompatException staticLayoutBuilderCompatException) {
        Log.e("TextInputLayout", staticLayoutBuilderCompatException.getCause().getMessage(), (Throwable)staticLayoutBuilderCompatException);
        f1 = f2;
      } 
    } 
    f1 = Math.max(f3, f1);
    if (this.editText.getMeasuredHeight() < f1)
      this.editText.setMinimumHeight(Math.round(f1)); 
  }
  
  private boolean updateEditTextHeightBasedOnIcon() {
    if (this.editText == null)
      return false; 
    int i = Math.max(this.endLayout.getMeasuredHeight(), this.startLayout.getMeasuredHeight());
    if (this.editText.getMeasuredHeight() < i) {
      this.editText.setMinimumHeight(i);
      return true;
    } 
    return false;
  }
  
  private void updateInputLayoutMargins() {
    if (this.boxBackgroundMode != 1) {
      LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)this.inputFrame.getLayoutParams();
      int i = calculateLabelMarginTop();
      if (i != layoutParams.topMargin) {
        layoutParams.topMargin = i;
        this.inputFrame.requestLayout();
      } 
    } 
  }
  
  private void updateLabelState(boolean paramBoolean1, boolean paramBoolean2) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual isEnabled : ()Z
    //   4: istore #6
    //   6: aload_0
    //   7: getfield editText : Landroid/widget/EditText;
    //   10: astore #7
    //   12: iconst_1
    //   13: istore #4
    //   15: aload #7
    //   17: ifnull -> 36
    //   20: aload #7
    //   22: invokevirtual getText : ()Landroid/text/Editable;
    //   25: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   28: ifne -> 36
    //   31: iconst_1
    //   32: istore_3
    //   33: goto -> 38
    //   36: iconst_0
    //   37: istore_3
    //   38: aload_0
    //   39: getfield editText : Landroid/widget/EditText;
    //   42: astore #7
    //   44: aload #7
    //   46: ifnull -> 60
    //   49: aload #7
    //   51: invokevirtual hasFocus : ()Z
    //   54: ifeq -> 60
    //   57: goto -> 63
    //   60: iconst_0
    //   61: istore #4
    //   63: aload_0
    //   64: getfield defaultHintTextColor : Landroid/content/res/ColorStateList;
    //   67: astore #7
    //   69: aload #7
    //   71: ifnull -> 83
    //   74: aload_0
    //   75: getfield collapsingTextHelper : Lcom/google/android/material/internal/CollapsingTextHelper;
    //   78: aload #7
    //   80: invokevirtual setCollapsedAndExpandedTextColor : (Landroid/content/res/ColorStateList;)V
    //   83: iload #6
    //   85: ifne -> 147
    //   88: aload_0
    //   89: getfield defaultHintTextColor : Landroid/content/res/ColorStateList;
    //   92: astore #7
    //   94: aload #7
    //   96: ifnull -> 126
    //   99: aload_0
    //   100: getfield disabledColor : I
    //   103: istore #5
    //   105: aload #7
    //   107: iconst_1
    //   108: newarray int
    //   110: dup
    //   111: iconst_0
    //   112: ldc_w -16842910
    //   115: iastore
    //   116: iload #5
    //   118: invokevirtual getColorForState : ([II)I
    //   121: istore #5
    //   123: goto -> 132
    //   126: aload_0
    //   127: getfield disabledColor : I
    //   130: istore #5
    //   132: aload_0
    //   133: getfield collapsingTextHelper : Lcom/google/android/material/internal/CollapsingTextHelper;
    //   136: iload #5
    //   138: invokestatic valueOf : (I)Landroid/content/res/ColorStateList;
    //   141: invokevirtual setCollapsedAndExpandedTextColor : (Landroid/content/res/ColorStateList;)V
    //   144: goto -> 229
    //   147: aload_0
    //   148: invokevirtual shouldShowError : ()Z
    //   151: ifeq -> 171
    //   154: aload_0
    //   155: getfield collapsingTextHelper : Lcom/google/android/material/internal/CollapsingTextHelper;
    //   158: aload_0
    //   159: getfield indicatorViewController : Lcom/google/android/material/textfield/IndicatorViewController;
    //   162: invokevirtual getErrorViewTextColors : ()Landroid/content/res/ColorStateList;
    //   165: invokevirtual setCollapsedAndExpandedTextColor : (Landroid/content/res/ColorStateList;)V
    //   168: goto -> 229
    //   171: aload_0
    //   172: getfield counterOverflowed : Z
    //   175: ifeq -> 204
    //   178: aload_0
    //   179: getfield counterView : Landroid/widget/TextView;
    //   182: astore #7
    //   184: aload #7
    //   186: ifnull -> 204
    //   189: aload_0
    //   190: getfield collapsingTextHelper : Lcom/google/android/material/internal/CollapsingTextHelper;
    //   193: aload #7
    //   195: invokevirtual getTextColors : ()Landroid/content/res/ColorStateList;
    //   198: invokevirtual setCollapsedAndExpandedTextColor : (Landroid/content/res/ColorStateList;)V
    //   201: goto -> 229
    //   204: iload #4
    //   206: ifeq -> 229
    //   209: aload_0
    //   210: getfield focusedTextColor : Landroid/content/res/ColorStateList;
    //   213: astore #7
    //   215: aload #7
    //   217: ifnull -> 229
    //   220: aload_0
    //   221: getfield collapsingTextHelper : Lcom/google/android/material/internal/CollapsingTextHelper;
    //   224: aload #7
    //   226: invokevirtual setCollapsedTextColor : (Landroid/content/res/ColorStateList;)V
    //   229: iload_3
    //   230: ifne -> 274
    //   233: aload_0
    //   234: getfield expandedHintEnabled : Z
    //   237: ifeq -> 274
    //   240: aload_0
    //   241: invokevirtual isEnabled : ()Z
    //   244: ifeq -> 255
    //   247: iload #4
    //   249: ifeq -> 255
    //   252: goto -> 274
    //   255: iload_2
    //   256: ifne -> 266
    //   259: aload_0
    //   260: getfield hintExpanded : Z
    //   263: ifne -> 290
    //   266: aload_0
    //   267: iload_1
    //   268: invokespecial expandHint : (Z)V
    //   271: goto -> 290
    //   274: iload_2
    //   275: ifne -> 285
    //   278: aload_0
    //   279: getfield hintExpanded : Z
    //   282: ifeq -> 290
    //   285: aload_0
    //   286: iload_1
    //   287: invokespecial collapseHint : (Z)V
    //   290: return
  }
  
  private void updatePlaceholderMeasurementsBasedOnEditText() {
    if (this.placeholderTextView != null) {
      EditText editText = this.editText;
      if (editText != null) {
        int i = editText.getGravity();
        this.placeholderTextView.setGravity(i);
        this.placeholderTextView.setPadding(this.editText.getCompoundPaddingLeft(), this.editText.getCompoundPaddingTop(), this.editText.getCompoundPaddingRight(), this.editText.getCompoundPaddingBottom());
      } 
    } 
  }
  
  private void updatePlaceholderText() {
    Editable editable;
    EditText editText = this.editText;
    if (editText == null) {
      editText = null;
    } else {
      editable = editText.getText();
    } 
    updatePlaceholderText(editable);
  }
  
  private void updatePlaceholderText(Editable paramEditable) {
    if (this.lengthCounter.countLength(paramEditable) == 0 && !this.hintExpanded) {
      showPlaceholderText();
    } else {
      hidePlaceholderText();
    } 
  }
  
  private void updateStrokeErrorColor(boolean paramBoolean1, boolean paramBoolean2) {
    int i = this.strokeErrorColor.getDefaultColor();
    int j = this.strokeErrorColor.getColorForState(new int[] { 16843623, 16842910 }, i);
    int k = this.strokeErrorColor.getColorForState(new int[] { 16843518, 16842910 }, i);
    if (paramBoolean1) {
      this.boxStrokeColor = k;
    } else if (paramBoolean2) {
      this.boxStrokeColor = j;
    } else {
      this.boxStrokeColor = i;
    } 
  }
  
  public void addOnEditTextAttachedListener(OnEditTextAttachedListener paramOnEditTextAttachedListener) {
    this.editTextAttachedListeners.add(paramOnEditTextAttachedListener);
    if (this.editText != null)
      paramOnEditTextAttachedListener.onEditTextAttached(this); 
  }
  
  public void addOnEndIconChangedListener(OnEndIconChangedListener paramOnEndIconChangedListener) {
    this.endLayout.addOnEndIconChangedListener(paramOnEndIconChangedListener);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    if (paramView instanceof EditText) {
      FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(paramLayoutParams);
      layoutParams.gravity = layoutParams.gravity & 0xFFFFFF8F | 0x10;
      this.inputFrame.addView(paramView, (ViewGroup.LayoutParams)layoutParams);
      this.inputFrame.setLayoutParams(paramLayoutParams);
      updateInputLayoutMargins();
      setEditText((EditText)paramView);
    } else {
      super.addView(paramView, paramInt, paramLayoutParams);
    } 
  }
  
  void animateToExpansionFraction(float paramFloat) {
    if (this.collapsingTextHelper.getExpansionFraction() == paramFloat)
      return; 
    if (this.animator == null) {
      ValueAnimator valueAnimator = new ValueAnimator();
      this.animator = valueAnimator;
      valueAnimator.setInterpolator(MotionUtils.resolveThemeInterpolator(getContext(), R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
      this.animator.setDuration(MotionUtils.resolveThemeDuration(getContext(), R.attr.motionDurationMedium4, 167));
      this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final TextInputLayout this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              TextInputLayout.this.collapsingTextHelper.setExpansionFraction(((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
            }
          });
    } 
    this.animator.setFloatValues(new float[] { this.collapsingTextHelper.getExpansionFraction(), paramFloat });
    this.animator.start();
  }
  
  public void clearOnEditTextAttachedListeners() {
    this.editTextAttachedListeners.clear();
  }
  
  public void clearOnEndIconChangedListeners() {
    this.endLayout.clearOnEndIconChangedListeners();
  }
  
  boolean cutoutIsOpen() {
    boolean bool;
    if (cutoutEnabled() && ((CutoutDrawable)this.boxBackground).hasCutout()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void dispatchProvideAutofillStructure(ViewStructure paramViewStructure, int paramInt) {
    EditText editText = this.editText;
    if (editText == null) {
      super.dispatchProvideAutofillStructure(paramViewStructure, paramInt);
      return;
    } 
    CharSequence charSequence = this.originalHint;
    byte b = 0;
    if (charSequence != null) {
      boolean bool = this.isProvidingHint;
      this.isProvidingHint = false;
      charSequence = editText.getHint();
      this.editText.setHint(this.originalHint);
      try {
        super.dispatchProvideAutofillStructure(paramViewStructure, paramInt);
      } finally {
        this.editText.setHint(charSequence);
        this.isProvidingHint = bool;
      } 
    } else {
      paramViewStructure.setAutofillId(getAutofillId());
      onProvideAutofillStructure(paramViewStructure, paramInt);
      onProvideAutofillVirtualStructure(paramViewStructure, paramInt);
      paramViewStructure.setChildCount(this.inputFrame.getChildCount());
      while (b < this.inputFrame.getChildCount()) {
        View view = this.inputFrame.getChildAt(b);
        ViewStructure viewStructure = paramViewStructure.newChild(b);
        view.dispatchProvideAutofillStructure(viewStructure, paramInt);
        if (view == this.editText)
          viewStructure.setHint(getHint()); 
        b++;
      } 
    } 
  }
  
  protected void dispatchRestoreInstanceState(SparseArray<Parcelable> paramSparseArray) {
    this.restoringSavedState = true;
    super.dispatchRestoreInstanceState(paramSparseArray);
    this.restoringSavedState = false;
  }
  
  public void draw(Canvas paramCanvas) {
    super.draw(paramCanvas);
    drawHint(paramCanvas);
    drawBoxUnderline(paramCanvas);
  }
  
  protected void drawableStateChanged() {
    boolean bool1;
    if (this.inDrawableStateChanged)
      return; 
    boolean bool2 = true;
    this.inDrawableStateChanged = true;
    super.drawableStateChanged();
    int[] arrayOfInt = getDrawableState();
    CollapsingTextHelper collapsingTextHelper = this.collapsingTextHelper;
    if (collapsingTextHelper != null) {
      bool1 = collapsingTextHelper.setState(arrayOfInt);
    } else {
      bool1 = false;
    } 
    if (this.editText != null) {
      if (!isLaidOut() || !isEnabled())
        bool2 = false; 
      updateLabelState(bool2);
    } 
    updateEditTextBackground();
    updateTextInputBoxState();
    if (bool1)
      invalidate(); 
    this.inDrawableStateChanged = false;
  }
  
  public int getBaseline() {
    EditText editText = this.editText;
    return (editText != null) ? (editText.getBaseline() + getPaddingTop() + calculateLabelMarginTop()) : super.getBaseline();
  }
  
  MaterialShapeDrawable getBoxBackground() {
    int i = this.boxBackgroundMode;
    if (i == 1 || i == 2)
      return this.boxBackground; 
    throw new IllegalStateException();
  }
  
  public int getBoxBackgroundColor() {
    return this.boxBackgroundColor;
  }
  
  public int getBoxBackgroundMode() {
    return this.boxBackgroundMode;
  }
  
  public int getBoxCollapsedPaddingTop() {
    return this.boxCollapsedPaddingTopPx;
  }
  
  public float getBoxCornerRadiusBottomEnd() {
    float f;
    if (ViewUtils.isLayoutRtl((View)this)) {
      f = this.shapeAppearanceModel.getBottomLeftCornerSize().getCornerSize(this.tmpRectF);
    } else {
      f = this.shapeAppearanceModel.getBottomRightCornerSize().getCornerSize(this.tmpRectF);
    } 
    return f;
  }
  
  public float getBoxCornerRadiusBottomStart() {
    float f;
    if (ViewUtils.isLayoutRtl((View)this)) {
      f = this.shapeAppearanceModel.getBottomRightCornerSize().getCornerSize(this.tmpRectF);
    } else {
      f = this.shapeAppearanceModel.getBottomLeftCornerSize().getCornerSize(this.tmpRectF);
    } 
    return f;
  }
  
  public float getBoxCornerRadiusTopEnd() {
    float f;
    if (ViewUtils.isLayoutRtl((View)this)) {
      f = this.shapeAppearanceModel.getTopLeftCornerSize().getCornerSize(this.tmpRectF);
    } else {
      f = this.shapeAppearanceModel.getTopRightCornerSize().getCornerSize(this.tmpRectF);
    } 
    return f;
  }
  
  public float getBoxCornerRadiusTopStart() {
    float f;
    if (ViewUtils.isLayoutRtl((View)this)) {
      f = this.shapeAppearanceModel.getTopRightCornerSize().getCornerSize(this.tmpRectF);
    } else {
      f = this.shapeAppearanceModel.getTopLeftCornerSize().getCornerSize(this.tmpRectF);
    } 
    return f;
  }
  
  public int getBoxStrokeColor() {
    return this.focusedStrokeColor;
  }
  
  public ColorStateList getBoxStrokeErrorColor() {
    return this.strokeErrorColor;
  }
  
  public int getBoxStrokeWidth() {
    return this.boxStrokeWidthDefaultPx;
  }
  
  public int getBoxStrokeWidthFocused() {
    return this.boxStrokeWidthFocusedPx;
  }
  
  public int getCounterMaxLength() {
    return this.counterMaxLength;
  }
  
  CharSequence getCounterOverflowDescription() {
    if (this.counterEnabled && this.counterOverflowed) {
      TextView textView = this.counterView;
      if (textView != null)
        return textView.getContentDescription(); 
    } 
    return null;
  }
  
  public ColorStateList getCounterOverflowTextColor() {
    return this.counterOverflowTextColor;
  }
  
  public ColorStateList getCounterTextColor() {
    return this.counterTextColor;
  }
  
  public ColorStateList getCursorColor() {
    return this.cursorColor;
  }
  
  public ColorStateList getCursorErrorColor() {
    return this.cursorErrorColor;
  }
  
  public ColorStateList getDefaultHintTextColor() {
    return this.defaultHintTextColor;
  }
  
  public EditText getEditText() {
    return this.editText;
  }
  
  public CharSequence getEndIconContentDescription() {
    return this.endLayout.getEndIconContentDescription();
  }
  
  public Drawable getEndIconDrawable() {
    return this.endLayout.getEndIconDrawable();
  }
  
  public int getEndIconMinSize() {
    return this.endLayout.getEndIconMinSize();
  }
  
  public int getEndIconMode() {
    return this.endLayout.getEndIconMode();
  }
  
  public ImageView.ScaleType getEndIconScaleType() {
    return this.endLayout.getEndIconScaleType();
  }
  
  CheckableImageButton getEndIconView() {
    return this.endLayout.getEndIconView();
  }
  
  public CharSequence getError() {
    CharSequence charSequence;
    if (this.indicatorViewController.isErrorEnabled()) {
      charSequence = this.indicatorViewController.getErrorText();
    } else {
      charSequence = null;
    } 
    return charSequence;
  }
  
  public int getErrorAccessibilityLiveRegion() {
    return this.indicatorViewController.getErrorAccessibilityLiveRegion();
  }
  
  public CharSequence getErrorContentDescription() {
    return this.indicatorViewController.getErrorContentDescription();
  }
  
  public int getErrorCurrentTextColors() {
    return this.indicatorViewController.getErrorViewCurrentTextColor();
  }
  
  public Drawable getErrorIconDrawable() {
    return this.endLayout.getErrorIconDrawable();
  }
  
  public CharSequence getHelperText() {
    CharSequence charSequence;
    if (this.indicatorViewController.isHelperTextEnabled()) {
      charSequence = this.indicatorViewController.getHelperText();
    } else {
      charSequence = null;
    } 
    return charSequence;
  }
  
  public int getHelperTextCurrentTextColor() {
    return this.indicatorViewController.getHelperTextViewCurrentTextColor();
  }
  
  public CharSequence getHint() {
    CharSequence charSequence;
    if (this.hintEnabled) {
      charSequence = this.hint;
    } else {
      charSequence = null;
    } 
    return charSequence;
  }
  
  final float getHintCollapsedTextHeight() {
    return this.collapsingTextHelper.getCollapsedTextHeight();
  }
  
  final int getHintCurrentCollapsedTextColor() {
    return this.collapsingTextHelper.getCurrentCollapsedTextColor();
  }
  
  public int getHintMaxLines() {
    return this.collapsingTextHelper.getExpandedMaxLines();
  }
  
  public ColorStateList getHintTextColor() {
    return this.focusedTextColor;
  }
  
  public LengthCounter getLengthCounter() {
    return this.lengthCounter;
  }
  
  public int getMaxEms() {
    return this.maxEms;
  }
  
  public int getMaxWidth() {
    return this.maxWidth;
  }
  
  public int getMinEms() {
    return this.minEms;
  }
  
  public int getMinWidth() {
    return this.minWidth;
  }
  
  @Deprecated
  public CharSequence getPasswordVisibilityToggleContentDescription() {
    return this.endLayout.getPasswordVisibilityToggleContentDescription();
  }
  
  @Deprecated
  public Drawable getPasswordVisibilityToggleDrawable() {
    return this.endLayout.getPasswordVisibilityToggleDrawable();
  }
  
  public CharSequence getPlaceholderText() {
    CharSequence charSequence;
    if (this.placeholderEnabled) {
      charSequence = this.placeholderText;
    } else {
      charSequence = null;
    } 
    return charSequence;
  }
  
  public int getPlaceholderTextAppearance() {
    return this.placeholderTextAppearance;
  }
  
  public ColorStateList getPlaceholderTextColor() {
    return this.placeholderTextColor;
  }
  
  public CharSequence getPrefixText() {
    return this.startLayout.getPrefixText();
  }
  
  public ColorStateList getPrefixTextColor() {
    return this.startLayout.getPrefixTextColor();
  }
  
  public TextView getPrefixTextView() {
    return this.startLayout.getPrefixTextView();
  }
  
  public ShapeAppearanceModel getShapeAppearanceModel() {
    return this.shapeAppearanceModel;
  }
  
  public CharSequence getStartIconContentDescription() {
    return this.startLayout.getStartIconContentDescription();
  }
  
  public Drawable getStartIconDrawable() {
    return this.startLayout.getStartIconDrawable();
  }
  
  public int getStartIconMinSize() {
    return this.startLayout.getStartIconMinSize();
  }
  
  public ImageView.ScaleType getStartIconScaleType() {
    return this.startLayout.getStartIconScaleType();
  }
  
  public CharSequence getSuffixText() {
    return this.endLayout.getSuffixText();
  }
  
  public ColorStateList getSuffixTextColor() {
    return this.endLayout.getSuffixTextColor();
  }
  
  public TextView getSuffixTextView() {
    return this.endLayout.getSuffixTextView();
  }
  
  public Typeface getTypeface() {
    return this.typeface;
  }
  
  public boolean isCounterEnabled() {
    return this.counterEnabled;
  }
  
  public boolean isEndIconCheckable() {
    return this.endLayout.isEndIconCheckable();
  }
  
  public boolean isEndIconVisible() {
    return this.endLayout.isEndIconVisible();
  }
  
  public boolean isErrorEnabled() {
    return this.indicatorViewController.isErrorEnabled();
  }
  
  public boolean isExpandedHintEnabled() {
    return this.expandedHintEnabled;
  }
  
  final boolean isHelperTextDisplayed() {
    return this.indicatorViewController.helperTextIsDisplayed();
  }
  
  public boolean isHelperTextEnabled() {
    return this.indicatorViewController.isHelperTextEnabled();
  }
  
  public boolean isHintAnimationEnabled() {
    return this.hintAnimationEnabled;
  }
  
  public boolean isHintEnabled() {
    return this.hintEnabled;
  }
  
  final boolean isHintExpanded() {
    return this.hintExpanded;
  }
  
  @Deprecated
  public boolean isPasswordVisibilityToggleEnabled() {
    return this.endLayout.isPasswordVisibilityToggleEnabled();
  }
  
  public boolean isProvidingHint() {
    return this.isProvidingHint;
  }
  
  public boolean isStartIconCheckable() {
    return this.startLayout.isStartIconCheckable();
  }
  
  public boolean isStartIconVisible() {
    return this.startLayout.isStartIconVisible();
  }
  
  protected void onConfigurationChanged(Configuration paramConfiguration) {
    super.onConfigurationChanged(paramConfiguration);
    this.collapsingTextHelper.maybeUpdateFontWeightAdjustment(paramConfiguration);
  }
  
  public void onGlobalLayout() {
    this.endLayout.getViewTreeObserver().removeOnGlobalLayoutListener(this);
    this.globalLayoutListenerAdded = false;
    boolean bool2 = updateEditTextHeightBasedOnIcon();
    boolean bool1 = updateDummyDrawables();
    if (bool2 || bool1)
      this.editText.post(new TextInputLayout$$ExternalSyntheticLambda0(this)); 
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    EditText editText = this.editText;
    if (editText != null) {
      Rect rect = this.tmpRect;
      DescendantOffsetUtils.getDescendantRect((ViewGroup)this, (View)editText, rect);
      updateBoxUnderlineBounds(rect);
      if (this.hintEnabled) {
        this.collapsingTextHelper.setExpandedTextSize(this.editText.getTextSize());
        paramInt1 = this.editText.getGravity();
        this.collapsingTextHelper.setCollapsedTextGravity(paramInt1 & 0xFFFFFF8F | 0x30);
        this.collapsingTextHelper.setExpandedTextGravity(paramInt1);
        this.collapsingTextHelper.setCollapsedBounds(calculateCollapsedTextBounds(rect));
        this.collapsingTextHelper.setExpandedBounds(calculateExpandedTextBounds(rect));
        this.collapsingTextHelper.recalculate();
        if (cutoutEnabled() && !this.hintExpanded)
          openCutout(); 
      } 
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    if (!this.globalLayoutListenerAdded) {
      this.endLayout.getViewTreeObserver().addOnGlobalLayoutListener(this);
      this.globalLayoutListenerAdded = true;
    } 
    updatePlaceholderMeasurementsBasedOnEditText();
    this.endLayout.updateSuffixTextViewPadding();
    if (!isHintTextSingleLine())
      updateCollapsingTextDimens(this.editText.getMeasuredWidth() - this.editText.getCompoundPaddingLeft() - this.editText.getCompoundPaddingRight()); 
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    setError(savedState.error);
    if (savedState.isEndIconChecked)
      post(new Runnable() {
            final TextInputLayout this$0;
            
            public void run() {
              TextInputLayout.this.endLayout.checkEndIcon();
            }
          }); 
    requestLayout();
  }
  
  public void onRtlPropertiesChanged(int paramInt) {
    super.onRtlPropertiesChanged(paramInt);
    boolean bool = true;
    if (paramInt != 1)
      bool = false; 
    if (bool != this.areCornerRadiiRtl) {
      float f3 = this.shapeAppearanceModel.getTopLeftCornerSize().getCornerSize(this.tmpRectF);
      float f4 = this.shapeAppearanceModel.getTopRightCornerSize().getCornerSize(this.tmpRectF);
      float f1 = this.shapeAppearanceModel.getBottomLeftCornerSize().getCornerSize(this.tmpRectF);
      float f2 = this.shapeAppearanceModel.getBottomRightCornerSize().getCornerSize(this.tmpRectF);
      CornerTreatment cornerTreatment1 = this.shapeAppearanceModel.getTopLeftCorner();
      CornerTreatment cornerTreatment2 = this.shapeAppearanceModel.getTopRightCorner();
      CornerTreatment cornerTreatment3 = this.shapeAppearanceModel.getBottomLeftCorner();
      CornerTreatment cornerTreatment4 = this.shapeAppearanceModel.getBottomRightCorner();
      ShapeAppearanceModel shapeAppearanceModel = ShapeAppearanceModel.builder().setTopLeftCorner(cornerTreatment2).setTopRightCorner(cornerTreatment1).setBottomLeftCorner(cornerTreatment4).setBottomRightCorner(cornerTreatment3).setTopLeftCornerSize(f4).setTopRightCornerSize(f3).setBottomLeftCornerSize(f2).setBottomRightCornerSize(f1).build();
      this.areCornerRadiiRtl = bool;
      setShapeAppearanceModel(shapeAppearanceModel);
    } 
  }
  
  public Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    if (shouldShowError())
      savedState.error = getError(); 
    savedState.isEndIconChecked = this.endLayout.isEndIconChecked();
    return (Parcelable)savedState;
  }
  
  @Deprecated
  public void passwordVisibilityToggleRequested(boolean paramBoolean) {
    this.endLayout.togglePasswordVisibilityToggle(paramBoolean);
  }
  
  public void refreshEndIconDrawableState() {
    this.endLayout.refreshEndIconDrawableState();
  }
  
  public void refreshErrorIconDrawableState() {
    this.endLayout.refreshErrorIconDrawableState();
  }
  
  public void refreshStartIconDrawableState() {
    this.startLayout.refreshStartIconDrawableState();
  }
  
  public void removeOnEditTextAttachedListener(OnEditTextAttachedListener paramOnEditTextAttachedListener) {
    this.editTextAttachedListeners.remove(paramOnEditTextAttachedListener);
  }
  
  public void removeOnEndIconChangedListener(OnEndIconChangedListener paramOnEndIconChangedListener) {
    this.endLayout.removeOnEndIconChangedListener(paramOnEndIconChangedListener);
  }
  
  public void setBoxBackgroundColor(int paramInt) {
    if (this.boxBackgroundColor != paramInt) {
      this.boxBackgroundColor = paramInt;
      this.defaultFilledBackgroundColor = paramInt;
      this.focusedFilledBackgroundColor = paramInt;
      this.hoveredFilledBackgroundColor = paramInt;
      applyBoxAttributes();
    } 
  }
  
  public void setBoxBackgroundColorResource(int paramInt) {
    setBoxBackgroundColor(ContextCompat.getColor(getContext(), paramInt));
  }
  
  public void setBoxBackgroundColorStateList(ColorStateList paramColorStateList) {
    int i = paramColorStateList.getDefaultColor();
    this.defaultFilledBackgroundColor = i;
    this.boxBackgroundColor = i;
    this.disabledFilledBackgroundColor = paramColorStateList.getColorForState(new int[] { -16842910 }, -1);
    this.focusedFilledBackgroundColor = paramColorStateList.getColorForState(new int[] { 16842908, 16842910 }, -1);
    this.hoveredFilledBackgroundColor = paramColorStateList.getColorForState(new int[] { 16843623, 16842910 }, -1);
    applyBoxAttributes();
  }
  
  public void setBoxBackgroundMode(int paramInt) {
    if (paramInt == this.boxBackgroundMode)
      return; 
    this.boxBackgroundMode = paramInt;
    if (this.editText != null)
      onApplyBoxBackgroundMode(); 
  }
  
  public void setBoxCollapsedPaddingTop(int paramInt) {
    this.boxCollapsedPaddingTopPx = paramInt;
  }
  
  public void setBoxCornerFamily(int paramInt) {
    this.shapeAppearanceModel = this.shapeAppearanceModel.toBuilder().setTopLeftCorner(paramInt, this.shapeAppearanceModel.getTopLeftCornerSize()).setTopRightCorner(paramInt, this.shapeAppearanceModel.getTopRightCornerSize()).setBottomLeftCorner(paramInt, this.shapeAppearanceModel.getBottomLeftCornerSize()).setBottomRightCorner(paramInt, this.shapeAppearanceModel.getBottomRightCornerSize()).build();
    applyBoxAttributes();
  }
  
  public void setBoxCornerRadii(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    float f;
    boolean bool = ViewUtils.isLayoutRtl((View)this);
    this.areCornerRadiiRtl = bool;
    if (bool) {
      f = paramFloat2;
    } else {
      f = paramFloat1;
    } 
    if (!bool)
      paramFloat1 = paramFloat2; 
    if (bool) {
      paramFloat2 = paramFloat4;
    } else {
      paramFloat2 = paramFloat3;
    } 
    if (!bool)
      paramFloat3 = paramFloat4; 
    MaterialShapeDrawable materialShapeDrawable = this.boxBackground;
    if (materialShapeDrawable == null || materialShapeDrawable.getTopLeftCornerResolvedSize() != f || this.boxBackground.getTopRightCornerResolvedSize() != paramFloat1 || this.boxBackground.getBottomLeftCornerResolvedSize() != paramFloat2 || this.boxBackground.getBottomRightCornerResolvedSize() != paramFloat3) {
      this.shapeAppearanceModel = this.shapeAppearanceModel.toBuilder().setTopLeftCornerSize(f).setTopRightCornerSize(paramFloat1).setBottomLeftCornerSize(paramFloat2).setBottomRightCornerSize(paramFloat3).build();
      applyBoxAttributes();
    } 
  }
  
  public void setBoxCornerRadiiResources(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    setBoxCornerRadii(getContext().getResources().getDimension(paramInt1), getContext().getResources().getDimension(paramInt2), getContext().getResources().getDimension(paramInt4), getContext().getResources().getDimension(paramInt3));
  }
  
  public void setBoxStrokeColor(int paramInt) {
    if (this.focusedStrokeColor != paramInt) {
      this.focusedStrokeColor = paramInt;
      updateTextInputBoxState();
    } 
  }
  
  public void setBoxStrokeColorStateList(ColorStateList paramColorStateList) {
    if (paramColorStateList.isStateful()) {
      this.defaultStrokeColor = paramColorStateList.getDefaultColor();
      this.disabledColor = paramColorStateList.getColorForState(new int[] { -16842910 }, -1);
      this.hoveredStrokeColor = paramColorStateList.getColorForState(new int[] { 16843623, 16842910 }, -1);
      this.focusedStrokeColor = paramColorStateList.getColorForState(new int[] { 16842908, 16842910 }, -1);
    } else if (this.focusedStrokeColor != paramColorStateList.getDefaultColor()) {
      this.focusedStrokeColor = paramColorStateList.getDefaultColor();
    } 
    updateTextInputBoxState();
  }
  
  public void setBoxStrokeErrorColor(ColorStateList paramColorStateList) {
    if (this.strokeErrorColor != paramColorStateList) {
      this.strokeErrorColor = paramColorStateList;
      updateTextInputBoxState();
    } 
  }
  
  public void setBoxStrokeWidth(int paramInt) {
    this.boxStrokeWidthDefaultPx = paramInt;
    updateTextInputBoxState();
  }
  
  public void setBoxStrokeWidthFocused(int paramInt) {
    this.boxStrokeWidthFocusedPx = paramInt;
    updateTextInputBoxState();
  }
  
  public void setBoxStrokeWidthFocusedResource(int paramInt) {
    setBoxStrokeWidthFocused(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setBoxStrokeWidthResource(int paramInt) {
    setBoxStrokeWidth(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setCounterEnabled(boolean paramBoolean) {
    if (this.counterEnabled != paramBoolean) {
      if (paramBoolean) {
        AppCompatTextView appCompatTextView = new AppCompatTextView(getContext());
        this.counterView = (TextView)appCompatTextView;
        appCompatTextView.setId(R.id.textinput_counter);
        Typeface typeface = this.typeface;
        if (typeface != null)
          this.counterView.setTypeface(typeface); 
        this.counterView.setMaxLines(1);
        this.indicatorViewController.addIndicator(this.counterView, 2);
        ((ViewGroup.MarginLayoutParams)this.counterView.getLayoutParams()).setMarginStart(getResources().getDimensionPixelOffset(R.dimen.mtrl_textinput_counter_margin_start));
        updateCounterTextAppearanceAndColor();
        updateCounter();
      } else {
        this.indicatorViewController.removeIndicator(this.counterView, 2);
        this.counterView = null;
      } 
      this.counterEnabled = paramBoolean;
    } 
  }
  
  public void setCounterMaxLength(int paramInt) {
    if (this.counterMaxLength != paramInt) {
      if (paramInt > 0) {
        this.counterMaxLength = paramInt;
      } else {
        this.counterMaxLength = -1;
      } 
      if (this.counterEnabled)
        updateCounter(); 
    } 
  }
  
  public void setCounterOverflowTextAppearance(int paramInt) {
    if (this.counterOverflowTextAppearance != paramInt) {
      this.counterOverflowTextAppearance = paramInt;
      updateCounterTextAppearanceAndColor();
    } 
  }
  
  public void setCounterOverflowTextColor(ColorStateList paramColorStateList) {
    if (this.counterOverflowTextColor != paramColorStateList) {
      this.counterOverflowTextColor = paramColorStateList;
      updateCounterTextAppearanceAndColor();
    } 
  }
  
  public void setCounterTextAppearance(int paramInt) {
    if (this.counterTextAppearance != paramInt) {
      this.counterTextAppearance = paramInt;
      updateCounterTextAppearanceAndColor();
    } 
  }
  
  public void setCounterTextColor(ColorStateList paramColorStateList) {
    if (this.counterTextColor != paramColorStateList) {
      this.counterTextColor = paramColorStateList;
      updateCounterTextAppearanceAndColor();
    } 
  }
  
  public void setCursorColor(ColorStateList paramColorStateList) {
    if (this.cursorColor != paramColorStateList) {
      this.cursorColor = paramColorStateList;
      updateCursorColor();
    } 
  }
  
  public void setCursorErrorColor(ColorStateList paramColorStateList) {
    if (this.cursorErrorColor != paramColorStateList) {
      this.cursorErrorColor = paramColorStateList;
      if (isOnError())
        updateCursorColor(); 
    } 
  }
  
  public void setDefaultHintTextColor(ColorStateList paramColorStateList) {
    this.defaultHintTextColor = paramColorStateList;
    this.focusedTextColor = paramColorStateList;
    if (this.editText != null)
      updateLabelState(false); 
  }
  
  public void setEnabled(boolean paramBoolean) {
    recursiveSetEnabled((ViewGroup)this, paramBoolean);
    super.setEnabled(paramBoolean);
  }
  
  public void setEndIconActivated(boolean paramBoolean) {
    this.endLayout.setEndIconActivated(paramBoolean);
  }
  
  public void setEndIconCheckable(boolean paramBoolean) {
    this.endLayout.setEndIconCheckable(paramBoolean);
  }
  
  public void setEndIconContentDescription(int paramInt) {
    this.endLayout.setEndIconContentDescription(paramInt);
  }
  
  public void setEndIconContentDescription(CharSequence paramCharSequence) {
    this.endLayout.setEndIconContentDescription(paramCharSequence);
  }
  
  public void setEndIconDrawable(int paramInt) {
    this.endLayout.setEndIconDrawable(paramInt);
  }
  
  public void setEndIconDrawable(Drawable paramDrawable) {
    this.endLayout.setEndIconDrawable(paramDrawable);
  }
  
  public void setEndIconMinSize(int paramInt) {
    this.endLayout.setEndIconMinSize(paramInt);
  }
  
  public void setEndIconMode(int paramInt) {
    this.endLayout.setEndIconMode(paramInt);
  }
  
  public void setEndIconOnClickListener(View.OnClickListener paramOnClickListener) {
    this.endLayout.setEndIconOnClickListener(paramOnClickListener);
  }
  
  public void setEndIconOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.endLayout.setEndIconOnLongClickListener(paramOnLongClickListener);
  }
  
  public void setEndIconScaleType(ImageView.ScaleType paramScaleType) {
    this.endLayout.setEndIconScaleType(paramScaleType);
  }
  
  public void setEndIconTintList(ColorStateList paramColorStateList) {
    this.endLayout.setEndIconTintList(paramColorStateList);
  }
  
  public void setEndIconTintMode(PorterDuff.Mode paramMode) {
    this.endLayout.setEndIconTintMode(paramMode);
  }
  
  public void setEndIconVisible(boolean paramBoolean) {
    this.endLayout.setEndIconVisible(paramBoolean);
  }
  
  public void setError(CharSequence paramCharSequence) {
    if (!this.indicatorViewController.isErrorEnabled()) {
      if (TextUtils.isEmpty(paramCharSequence))
        return; 
      setErrorEnabled(true);
    } 
    if (!TextUtils.isEmpty(paramCharSequence)) {
      this.indicatorViewController.showError(paramCharSequence);
    } else {
      this.indicatorViewController.hideError();
    } 
  }
  
  public void setErrorAccessibilityLiveRegion(int paramInt) {
    this.indicatorViewController.setErrorAccessibilityLiveRegion(paramInt);
  }
  
  public void setErrorContentDescription(CharSequence paramCharSequence) {
    this.indicatorViewController.setErrorContentDescription(paramCharSequence);
  }
  
  public void setErrorEnabled(boolean paramBoolean) {
    this.indicatorViewController.setErrorEnabled(paramBoolean);
  }
  
  public void setErrorIconDrawable(int paramInt) {
    this.endLayout.setErrorIconDrawable(paramInt);
  }
  
  public void setErrorIconDrawable(Drawable paramDrawable) {
    this.endLayout.setErrorIconDrawable(paramDrawable);
  }
  
  public void setErrorIconOnClickListener(View.OnClickListener paramOnClickListener) {
    this.endLayout.setErrorIconOnClickListener(paramOnClickListener);
  }
  
  public void setErrorIconOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.endLayout.setErrorIconOnLongClickListener(paramOnLongClickListener);
  }
  
  public void setErrorIconTintList(ColorStateList paramColorStateList) {
    this.endLayout.setErrorIconTintList(paramColorStateList);
  }
  
  public void setErrorIconTintMode(PorterDuff.Mode paramMode) {
    this.endLayout.setErrorIconTintMode(paramMode);
  }
  
  public void setErrorTextAppearance(int paramInt) {
    this.indicatorViewController.setErrorTextAppearance(paramInt);
  }
  
  public void setErrorTextColor(ColorStateList paramColorStateList) {
    this.indicatorViewController.setErrorViewTextColor(paramColorStateList);
  }
  
  public void setExpandedHintEnabled(boolean paramBoolean) {
    if (this.expandedHintEnabled != paramBoolean) {
      this.expandedHintEnabled = paramBoolean;
      updateLabelState(false);
    } 
  }
  
  public void setHelperText(CharSequence paramCharSequence) {
    if (TextUtils.isEmpty(paramCharSequence)) {
      if (isHelperTextEnabled())
        setHelperTextEnabled(false); 
    } else {
      if (!isHelperTextEnabled())
        setHelperTextEnabled(true); 
      this.indicatorViewController.showHelper(paramCharSequence);
    } 
  }
  
  public void setHelperTextColor(ColorStateList paramColorStateList) {
    this.indicatorViewController.setHelperTextViewTextColor(paramColorStateList);
  }
  
  public void setHelperTextEnabled(boolean paramBoolean) {
    this.indicatorViewController.setHelperTextEnabled(paramBoolean);
  }
  
  public void setHelperTextTextAppearance(int paramInt) {
    this.indicatorViewController.setHelperTextAppearance(paramInt);
  }
  
  public void setHint(int paramInt) {
    CharSequence charSequence;
    if (paramInt != 0) {
      charSequence = getResources().getText(paramInt);
    } else {
      charSequence = null;
    } 
    setHint(charSequence);
  }
  
  public void setHint(CharSequence paramCharSequence) {
    if (this.hintEnabled) {
      setHintInternal(paramCharSequence);
      sendAccessibilityEvent(2048);
    } 
  }
  
  public void setHintAnimationEnabled(boolean paramBoolean) {
    this.hintAnimationEnabled = paramBoolean;
  }
  
  public void setHintEnabled(boolean paramBoolean) {
    if (paramBoolean != this.hintEnabled) {
      this.hintEnabled = paramBoolean;
      if (!paramBoolean) {
        this.isProvidingHint = false;
        if (!TextUtils.isEmpty(this.hint) && TextUtils.isEmpty(this.editText.getHint()))
          this.editText.setHint(this.hint); 
        setHintInternal((CharSequence)null);
      } else {
        CharSequence charSequence = this.editText.getHint();
        if (!TextUtils.isEmpty(charSequence)) {
          if (TextUtils.isEmpty(this.hint))
            setHint(charSequence); 
          this.editText.setHint(null);
        } 
        this.isProvidingHint = true;
      } 
      if (this.editText != null)
        updateInputLayoutMargins(); 
    } 
  }
  
  public void setHintMaxLines(int paramInt) {
    this.collapsingTextHelper.setCollapsedMaxLines(paramInt);
    this.collapsingTextHelper.setExpandedMaxLines(paramInt);
    requestLayout();
  }
  
  public void setHintTextAppearance(int paramInt) {
    this.collapsingTextHelper.setCollapsedTextAppearance(paramInt);
    this.focusedTextColor = this.collapsingTextHelper.getCollapsedTextColor();
    if (this.editText != null) {
      updateLabelState(false);
      updateInputLayoutMargins();
    } 
  }
  
  public void setHintTextColor(ColorStateList paramColorStateList) {
    if (this.focusedTextColor != paramColorStateList) {
      if (this.defaultHintTextColor == null)
        this.collapsingTextHelper.setCollapsedTextColor(paramColorStateList); 
      this.focusedTextColor = paramColorStateList;
      if (this.editText != null)
        updateLabelState(false); 
    } 
  }
  
  public void setLengthCounter(LengthCounter paramLengthCounter) {
    this.lengthCounter = paramLengthCounter;
  }
  
  public void setMaxEms(int paramInt) {
    this.maxEms = paramInt;
    EditText editText = this.editText;
    if (editText != null && paramInt != -1)
      editText.setMaxEms(paramInt); 
  }
  
  public void setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    EditText editText = this.editText;
    if (editText != null && paramInt != -1)
      editText.setMaxWidth(paramInt); 
  }
  
  public void setMaxWidthResource(int paramInt) {
    setMaxWidth(getContext().getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setMinEms(int paramInt) {
    this.minEms = paramInt;
    EditText editText = this.editText;
    if (editText != null && paramInt != -1)
      editText.setMinEms(paramInt); 
  }
  
  public void setMinWidth(int paramInt) {
    this.minWidth = paramInt;
    EditText editText = this.editText;
    if (editText != null && paramInt != -1)
      editText.setMinWidth(paramInt); 
  }
  
  public void setMinWidthResource(int paramInt) {
    setMinWidth(getContext().getResources().getDimensionPixelSize(paramInt));
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleContentDescription(int paramInt) {
    this.endLayout.setPasswordVisibilityToggleContentDescription(paramInt);
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleContentDescription(CharSequence paramCharSequence) {
    this.endLayout.setPasswordVisibilityToggleContentDescription(paramCharSequence);
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleDrawable(int paramInt) {
    this.endLayout.setPasswordVisibilityToggleDrawable(paramInt);
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleDrawable(Drawable paramDrawable) {
    this.endLayout.setPasswordVisibilityToggleDrawable(paramDrawable);
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleEnabled(boolean paramBoolean) {
    this.endLayout.setPasswordVisibilityToggleEnabled(paramBoolean);
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleTintList(ColorStateList paramColorStateList) {
    this.endLayout.setPasswordVisibilityToggleTintList(paramColorStateList);
  }
  
  @Deprecated
  public void setPasswordVisibilityToggleTintMode(PorterDuff.Mode paramMode) {
    this.endLayout.setPasswordVisibilityToggleTintMode(paramMode);
  }
  
  public void setPlaceholderText(CharSequence paramCharSequence) {
    if (this.placeholderTextView == null) {
      AppCompatTextView appCompatTextView = new AppCompatTextView(getContext());
      this.placeholderTextView = (TextView)appCompatTextView;
      appCompatTextView.setId(R.id.textinput_placeholder);
      this.placeholderTextView.setImportantForAccessibility(1);
      this.placeholderTextView.setAccessibilityLiveRegion(1);
      Fade fade = createPlaceholderFadeTransition();
      this.placeholderFadeIn = fade;
      fade.setStartDelay(67L);
      this.placeholderFadeOut = createPlaceholderFadeTransition();
      setPlaceholderTextAppearance(this.placeholderTextAppearance);
      setPlaceholderTextColor(this.placeholderTextColor);
      ViewCompat.setAccessibilityDelegate((View)this.placeholderTextView, new AccessibilityDelegateCompat() {
            final TextInputLayout this$0;
            
            public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
              super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
              param1AccessibilityNodeInfoCompat.setVisibleToUser(false);
            }
          });
    } 
    if (TextUtils.isEmpty(paramCharSequence)) {
      setPlaceholderTextEnabled(false);
    } else {
      if (!this.placeholderEnabled)
        setPlaceholderTextEnabled(true); 
      this.placeholderText = paramCharSequence;
    } 
    updatePlaceholderText();
  }
  
  public void setPlaceholderTextAppearance(int paramInt) {
    this.placeholderTextAppearance = paramInt;
    TextView textView = this.placeholderTextView;
    if (textView != null)
      TextViewCompat.setTextAppearance(textView, paramInt); 
  }
  
  public void setPlaceholderTextColor(ColorStateList paramColorStateList) {
    if (this.placeholderTextColor != paramColorStateList) {
      this.placeholderTextColor = paramColorStateList;
      TextView textView = this.placeholderTextView;
      if (textView != null && paramColorStateList != null)
        textView.setTextColor(paramColorStateList); 
    } 
  }
  
  public void setPrefixText(CharSequence paramCharSequence) {
    this.startLayout.setPrefixText(paramCharSequence);
  }
  
  public void setPrefixTextAppearance(int paramInt) {
    this.startLayout.setPrefixTextAppearance(paramInt);
  }
  
  public void setPrefixTextColor(ColorStateList paramColorStateList) {
    this.startLayout.setPrefixTextColor(paramColorStateList);
  }
  
  public void setShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    MaterialShapeDrawable materialShapeDrawable = this.boxBackground;
    if (materialShapeDrawable != null && materialShapeDrawable.getShapeAppearanceModel() != paramShapeAppearanceModel) {
      this.shapeAppearanceModel = paramShapeAppearanceModel;
      applyBoxAttributes();
    } 
  }
  
  public void setStartIconCheckable(boolean paramBoolean) {
    this.startLayout.setStartIconCheckable(paramBoolean);
  }
  
  public void setStartIconContentDescription(int paramInt) {
    CharSequence charSequence;
    if (paramInt != 0) {
      charSequence = getResources().getText(paramInt);
    } else {
      charSequence = null;
    } 
    setStartIconContentDescription(charSequence);
  }
  
  public void setStartIconContentDescription(CharSequence paramCharSequence) {
    this.startLayout.setStartIconContentDescription(paramCharSequence);
  }
  
  public void setStartIconDrawable(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setStartIconDrawable(drawable);
  }
  
  public void setStartIconDrawable(Drawable paramDrawable) {
    this.startLayout.setStartIconDrawable(paramDrawable);
  }
  
  public void setStartIconMinSize(int paramInt) {
    this.startLayout.setStartIconMinSize(paramInt);
  }
  
  public void setStartIconOnClickListener(View.OnClickListener paramOnClickListener) {
    this.startLayout.setStartIconOnClickListener(paramOnClickListener);
  }
  
  public void setStartIconOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.startLayout.setStartIconOnLongClickListener(paramOnLongClickListener);
  }
  
  public void setStartIconScaleType(ImageView.ScaleType paramScaleType) {
    this.startLayout.setStartIconScaleType(paramScaleType);
  }
  
  public void setStartIconTintList(ColorStateList paramColorStateList) {
    this.startLayout.setStartIconTintList(paramColorStateList);
  }
  
  public void setStartIconTintMode(PorterDuff.Mode paramMode) {
    this.startLayout.setStartIconTintMode(paramMode);
  }
  
  public void setStartIconVisible(boolean paramBoolean) {
    this.startLayout.setStartIconVisible(paramBoolean);
  }
  
  public void setSuffixText(CharSequence paramCharSequence) {
    this.endLayout.setSuffixText(paramCharSequence);
  }
  
  public void setSuffixTextAppearance(int paramInt) {
    this.endLayout.setSuffixTextAppearance(paramInt);
  }
  
  public void setSuffixTextColor(ColorStateList paramColorStateList) {
    this.endLayout.setSuffixTextColor(paramColorStateList);
  }
  
  void setTextAppearanceCompatWithErrorFallback(TextView paramTextView, int paramInt) {
    try {
      TextViewCompat.setTextAppearance(paramTextView, paramInt);
      paramInt = paramTextView.getTextColors().getDefaultColor();
      if (paramInt == -65281) {
        TextViewCompat.setTextAppearance(paramTextView, R.style.TextAppearance_AppCompat_Caption);
        paramTextView.setTextColor(ContextCompat.getColor(getContext(), R.color.design_error));
        return;
      } 
      return;
    } catch (Exception exception) {}
    TextViewCompat.setTextAppearance(paramTextView, R.style.TextAppearance_AppCompat_Caption);
    paramTextView.setTextColor(ContextCompat.getColor(getContext(), R.color.design_error));
  }
  
  public void setTextInputAccessibilityDelegate(AccessibilityDelegate paramAccessibilityDelegate) {
    EditText editText = this.editText;
    if (editText != null)
      ViewCompat.setAccessibilityDelegate((View)editText, paramAccessibilityDelegate); 
  }
  
  public void setTypeface(Typeface paramTypeface) {
    if (paramTypeface != this.typeface) {
      this.typeface = paramTypeface;
      this.collapsingTextHelper.setTypefaces(paramTypeface);
      this.indicatorViewController.setTypefaces(paramTypeface);
      TextView textView = this.counterView;
      if (textView != null)
        textView.setTypeface(paramTypeface); 
    } 
  }
  
  boolean shouldShowError() {
    return this.indicatorViewController.errorShouldBeShown();
  }
  
  void updateCounter(Editable paramEditable) {
    int j = this.lengthCounter.countLength(paramEditable);
    boolean bool = this.counterOverflowed;
    int i = this.counterMaxLength;
    if (i == -1) {
      this.counterView.setText(String.valueOf(j));
      this.counterView.setContentDescription(null);
      this.counterOverflowed = false;
    } else {
      boolean bool1;
      if (j > i) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.counterOverflowed = bool1;
      updateCounterContentDescription(getContext(), this.counterView, j, this.counterMaxLength, this.counterOverflowed);
      if (bool != this.counterOverflowed)
        updateCounterTextAppearanceAndColor(); 
      BidiFormatter bidiFormatter = BidiFormatter.getInstance();
      this.counterView.setText(bidiFormatter.unicodeWrap(getContext().getString(R.string.character_counter_pattern, new Object[] { Integer.valueOf(j), Integer.valueOf(this.counterMaxLength) })));
    } 
    if (this.editText != null && bool != this.counterOverflowed) {
      updateLabelState(false);
      updateTextInputBoxState();
      updateEditTextBackground();
    } 
  }
  
  boolean updateDummyDrawables() {
    // Byte code:
    //   0: aload_0
    //   1: getfield editText : Landroid/widget/EditText;
    //   4: ifnonnull -> 9
    //   7: iconst_0
    //   8: ireturn
    //   9: aload_0
    //   10: invokespecial shouldUpdateStartDummyDrawable : ()Z
    //   13: istore_3
    //   14: iconst_1
    //   15: istore #4
    //   17: iconst_1
    //   18: istore #5
    //   20: iload_3
    //   21: ifeq -> 136
    //   24: aload_0
    //   25: getfield startLayout : Lcom/google/android/material/textfield/StartCompoundLayout;
    //   28: invokevirtual getMeasuredWidth : ()I
    //   31: aload_0
    //   32: getfield editText : Landroid/widget/EditText;
    //   35: invokevirtual getPaddingLeft : ()I
    //   38: isub
    //   39: istore_1
    //   40: aload_0
    //   41: getfield startDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   44: ifnull -> 55
    //   47: aload_0
    //   48: getfield startDummyDrawableWidth : I
    //   51: iload_1
    //   52: if_icmpeq -> 84
    //   55: new android/graphics/drawable/ColorDrawable
    //   58: dup
    //   59: invokespecial <init> : ()V
    //   62: astore #6
    //   64: aload_0
    //   65: aload #6
    //   67: putfield startDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   70: aload_0
    //   71: iload_1
    //   72: putfield startDummyDrawableWidth : I
    //   75: aload #6
    //   77: iconst_0
    //   78: iconst_0
    //   79: iload_1
    //   80: iconst_1
    //   81: invokevirtual setBounds : (IIII)V
    //   84: aload_0
    //   85: getfield editText : Landroid/widget/EditText;
    //   88: invokevirtual getCompoundDrawablesRelative : ()[Landroid/graphics/drawable/Drawable;
    //   91: astore #8
    //   93: aload #8
    //   95: iconst_0
    //   96: aaload
    //   97: astore #6
    //   99: aload_0
    //   100: getfield startDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   103: astore #7
    //   105: aload #6
    //   107: aload #7
    //   109: if_acmpeq -> 182
    //   112: aload_0
    //   113: getfield editText : Landroid/widget/EditText;
    //   116: aload #7
    //   118: aload #8
    //   120: iconst_1
    //   121: aaload
    //   122: aload #8
    //   124: iconst_2
    //   125: aaload
    //   126: aload #8
    //   128: iconst_3
    //   129: aaload
    //   130: invokevirtual setCompoundDrawablesRelative : (Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    //   133: goto -> 177
    //   136: aload_0
    //   137: getfield startDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   140: ifnull -> 182
    //   143: aload_0
    //   144: getfield editText : Landroid/widget/EditText;
    //   147: invokevirtual getCompoundDrawablesRelative : ()[Landroid/graphics/drawable/Drawable;
    //   150: astore #6
    //   152: aload_0
    //   153: getfield editText : Landroid/widget/EditText;
    //   156: aconst_null
    //   157: aload #6
    //   159: iconst_1
    //   160: aaload
    //   161: aload #6
    //   163: iconst_2
    //   164: aaload
    //   165: aload #6
    //   167: iconst_3
    //   168: aaload
    //   169: invokevirtual setCompoundDrawablesRelative : (Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    //   172: aload_0
    //   173: aconst_null
    //   174: putfield startDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   177: iconst_1
    //   178: istore_3
    //   179: goto -> 184
    //   182: iconst_0
    //   183: istore_3
    //   184: aload_0
    //   185: invokespecial shouldUpdateEndDummyDrawable : ()Z
    //   188: ifeq -> 406
    //   191: aload_0
    //   192: getfield endLayout : Lcom/google/android/material/textfield/EndCompoundLayout;
    //   195: invokevirtual getSuffixTextView : ()Landroid/widget/TextView;
    //   198: invokevirtual getMeasuredWidth : ()I
    //   201: aload_0
    //   202: getfield editText : Landroid/widget/EditText;
    //   205: invokevirtual getPaddingRight : ()I
    //   208: isub
    //   209: istore_2
    //   210: aload_0
    //   211: getfield endLayout : Lcom/google/android/material/textfield/EndCompoundLayout;
    //   214: invokevirtual getCurrentEndIconView : ()Lcom/google/android/material/internal/CheckableImageButton;
    //   217: astore #6
    //   219: iload_2
    //   220: istore_1
    //   221: aload #6
    //   223: ifnull -> 246
    //   226: iload_2
    //   227: aload #6
    //   229: invokevirtual getMeasuredWidth : ()I
    //   232: iadd
    //   233: aload #6
    //   235: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   238: checkcast android/view/ViewGroup$MarginLayoutParams
    //   241: invokevirtual getMarginStart : ()I
    //   244: iadd
    //   245: istore_1
    //   246: aload_0
    //   247: getfield editText : Landroid/widget/EditText;
    //   250: invokevirtual getCompoundDrawablesRelative : ()[Landroid/graphics/drawable/Drawable;
    //   253: astore #6
    //   255: aload_0
    //   256: getfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   259: astore #7
    //   261: aload #7
    //   263: ifnull -> 317
    //   266: aload_0
    //   267: getfield endDummyDrawableWidth : I
    //   270: iload_1
    //   271: if_icmpeq -> 317
    //   274: aload_0
    //   275: iload_1
    //   276: putfield endDummyDrawableWidth : I
    //   279: aload #7
    //   281: iconst_0
    //   282: iconst_0
    //   283: iload_1
    //   284: iconst_1
    //   285: invokevirtual setBounds : (IIII)V
    //   288: aload_0
    //   289: getfield editText : Landroid/widget/EditText;
    //   292: aload #6
    //   294: iconst_0
    //   295: aaload
    //   296: aload #6
    //   298: iconst_1
    //   299: aaload
    //   300: aload_0
    //   301: getfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   304: aload #6
    //   306: iconst_3
    //   307: aaload
    //   308: invokevirtual setCompoundDrawablesRelative : (Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    //   311: iload #4
    //   313: istore_3
    //   314: goto -> 470
    //   317: aload #7
    //   319: ifnonnull -> 351
    //   322: new android/graphics/drawable/ColorDrawable
    //   325: dup
    //   326: invokespecial <init> : ()V
    //   329: astore #7
    //   331: aload_0
    //   332: aload #7
    //   334: putfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   337: aload_0
    //   338: iload_1
    //   339: putfield endDummyDrawableWidth : I
    //   342: aload #7
    //   344: iconst_0
    //   345: iconst_0
    //   346: iload_1
    //   347: iconst_1
    //   348: invokevirtual setBounds : (IIII)V
    //   351: aload #6
    //   353: iconst_2
    //   354: aaload
    //   355: astore #8
    //   357: aload_0
    //   358: getfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   361: astore #7
    //   363: aload #8
    //   365: aload #7
    //   367: if_acmpeq -> 403
    //   370: aload_0
    //   371: aload #8
    //   373: putfield originalEditTextEndDrawable : Landroid/graphics/drawable/Drawable;
    //   376: aload_0
    //   377: getfield editText : Landroid/widget/EditText;
    //   380: aload #6
    //   382: iconst_0
    //   383: aaload
    //   384: aload #6
    //   386: iconst_1
    //   387: aaload
    //   388: aload #7
    //   390: aload #6
    //   392: iconst_3
    //   393: aaload
    //   394: invokevirtual setCompoundDrawablesRelative : (Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    //   397: iload #4
    //   399: istore_3
    //   400: goto -> 470
    //   403: goto -> 470
    //   406: iload_3
    //   407: istore #4
    //   409: aload_0
    //   410: getfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   413: ifnull -> 473
    //   416: aload_0
    //   417: getfield editText : Landroid/widget/EditText;
    //   420: invokevirtual getCompoundDrawablesRelative : ()[Landroid/graphics/drawable/Drawable;
    //   423: astore #6
    //   425: aload #6
    //   427: iconst_2
    //   428: aaload
    //   429: aload_0
    //   430: getfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   433: if_acmpne -> 465
    //   436: aload_0
    //   437: getfield editText : Landroid/widget/EditText;
    //   440: aload #6
    //   442: iconst_0
    //   443: aaload
    //   444: aload #6
    //   446: iconst_1
    //   447: aaload
    //   448: aload_0
    //   449: getfield originalEditTextEndDrawable : Landroid/graphics/drawable/Drawable;
    //   452: aload #6
    //   454: iconst_3
    //   455: aaload
    //   456: invokevirtual setCompoundDrawablesRelative : (Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    //   459: iload #5
    //   461: istore_3
    //   462: goto -> 465
    //   465: aload_0
    //   466: aconst_null
    //   467: putfield endDummyDrawable : Landroid/graphics/drawable/Drawable;
    //   470: iload_3
    //   471: istore #4
    //   473: iload #4
    //   475: ireturn
  }
  
  void updateEditTextBackground() {
    EditText editText = this.editText;
    if (editText != null && this.boxBackgroundMode == 0) {
      Drawable drawable2 = editText.getBackground();
      if (drawable2 == null)
        return; 
      Drawable drawable1 = drawable2;
      if (DrawableUtils.canSafelyMutateDrawable(drawable2))
        drawable1 = drawable2.mutate(); 
      if (shouldShowError()) {
        drawable1.setColorFilter((ColorFilter)AppCompatDrawableManager.getPorterDuffColorFilter(getErrorCurrentTextColors(), PorterDuff.Mode.SRC_IN));
      } else {
        if (this.counterOverflowed) {
          TextView textView = this.counterView;
          if (textView != null) {
            drawable1.setColorFilter((ColorFilter)AppCompatDrawableManager.getPorterDuffColorFilter(textView.getCurrentTextColor(), PorterDuff.Mode.SRC_IN));
            return;
          } 
        } 
        DrawableCompat.clearColorFilter(drawable1);
        this.editText.refreshDrawableState();
      } 
    } 
  }
  
  void updateEditTextBoxBackgroundIfNeeded() {
    EditText editText = this.editText;
    if (editText != null && this.boxBackground != null && (this.boxBackgroundApplied || editText.getBackground() == null) && this.boxBackgroundMode != 0) {
      updateEditTextBoxBackground();
      this.boxBackgroundApplied = true;
    } 
  }
  
  void updateLabelState(boolean paramBoolean) {
    updateLabelState(paramBoolean, false);
  }
  
  void updateTextInputBoxState() {
    // Byte code:
    //   0: aload_0
    //   1: getfield boxBackground : Lcom/google/android/material/shape/MaterialShapeDrawable;
    //   4: ifnull -> 378
    //   7: aload_0
    //   8: getfield boxBackgroundMode : I
    //   11: ifne -> 17
    //   14: goto -> 378
    //   17: aload_0
    //   18: invokevirtual isFocused : ()Z
    //   21: istore_2
    //   22: iconst_0
    //   23: istore #4
    //   25: iload_2
    //   26: ifne -> 56
    //   29: aload_0
    //   30: getfield editText : Landroid/widget/EditText;
    //   33: astore #5
    //   35: aload #5
    //   37: ifnull -> 51
    //   40: aload #5
    //   42: invokevirtual hasFocus : ()Z
    //   45: ifeq -> 51
    //   48: goto -> 56
    //   51: iconst_0
    //   52: istore_2
    //   53: goto -> 58
    //   56: iconst_1
    //   57: istore_2
    //   58: aload_0
    //   59: invokevirtual isHovered : ()Z
    //   62: ifne -> 90
    //   65: aload_0
    //   66: getfield editText : Landroid/widget/EditText;
    //   69: astore #5
    //   71: iload #4
    //   73: istore_3
    //   74: aload #5
    //   76: ifnull -> 92
    //   79: iload #4
    //   81: istore_3
    //   82: aload #5
    //   84: invokevirtual isHovered : ()Z
    //   87: ifeq -> 92
    //   90: iconst_1
    //   91: istore_3
    //   92: aload_0
    //   93: invokevirtual isEnabled : ()Z
    //   96: ifne -> 110
    //   99: aload_0
    //   100: aload_0
    //   101: getfield disabledColor : I
    //   104: putfield boxStrokeColor : I
    //   107: goto -> 228
    //   110: aload_0
    //   111: invokevirtual shouldShowError : ()Z
    //   114: ifeq -> 144
    //   117: aload_0
    //   118: getfield strokeErrorColor : Landroid/content/res/ColorStateList;
    //   121: ifnull -> 133
    //   124: aload_0
    //   125: iload_2
    //   126: iload_3
    //   127: invokespecial updateStrokeErrorColor : (ZZ)V
    //   130: goto -> 228
    //   133: aload_0
    //   134: aload_0
    //   135: invokevirtual getErrorCurrentTextColors : ()I
    //   138: putfield boxStrokeColor : I
    //   141: goto -> 228
    //   144: aload_0
    //   145: getfield counterOverflowed : Z
    //   148: ifeq -> 190
    //   151: aload_0
    //   152: getfield counterView : Landroid/widget/TextView;
    //   155: astore #5
    //   157: aload #5
    //   159: ifnull -> 190
    //   162: aload_0
    //   163: getfield strokeErrorColor : Landroid/content/res/ColorStateList;
    //   166: ifnull -> 178
    //   169: aload_0
    //   170: iload_2
    //   171: iload_3
    //   172: invokespecial updateStrokeErrorColor : (ZZ)V
    //   175: goto -> 228
    //   178: aload_0
    //   179: aload #5
    //   181: invokevirtual getCurrentTextColor : ()I
    //   184: putfield boxStrokeColor : I
    //   187: goto -> 228
    //   190: iload_2
    //   191: ifeq -> 205
    //   194: aload_0
    //   195: aload_0
    //   196: getfield focusedStrokeColor : I
    //   199: putfield boxStrokeColor : I
    //   202: goto -> 228
    //   205: iload_3
    //   206: ifeq -> 220
    //   209: aload_0
    //   210: aload_0
    //   211: getfield hoveredStrokeColor : I
    //   214: putfield boxStrokeColor : I
    //   217: goto -> 228
    //   220: aload_0
    //   221: aload_0
    //   222: getfield defaultStrokeColor : I
    //   225: putfield boxStrokeColor : I
    //   228: getstatic android/os/Build$VERSION.SDK_INT : I
    //   231: bipush #29
    //   233: if_icmplt -> 240
    //   236: aload_0
    //   237: invokespecial updateCursorColor : ()V
    //   240: aload_0
    //   241: getfield endLayout : Lcom/google/android/material/textfield/EndCompoundLayout;
    //   244: invokevirtual onTextInputBoxStateUpdated : ()V
    //   247: aload_0
    //   248: invokevirtual refreshStartIconDrawableState : ()V
    //   251: aload_0
    //   252: getfield boxBackgroundMode : I
    //   255: iconst_2
    //   256: if_icmpne -> 306
    //   259: aload_0
    //   260: getfield boxStrokeWidthPx : I
    //   263: istore_1
    //   264: iload_2
    //   265: ifeq -> 286
    //   268: aload_0
    //   269: invokevirtual isEnabled : ()Z
    //   272: ifeq -> 286
    //   275: aload_0
    //   276: aload_0
    //   277: getfield boxStrokeWidthFocusedPx : I
    //   280: putfield boxStrokeWidthPx : I
    //   283: goto -> 294
    //   286: aload_0
    //   287: aload_0
    //   288: getfield boxStrokeWidthDefaultPx : I
    //   291: putfield boxStrokeWidthPx : I
    //   294: aload_0
    //   295: getfield boxStrokeWidthPx : I
    //   298: iload_1
    //   299: if_icmpeq -> 306
    //   302: aload_0
    //   303: invokespecial recalculateCutout : ()V
    //   306: aload_0
    //   307: getfield boxBackgroundMode : I
    //   310: iconst_1
    //   311: if_icmpne -> 374
    //   314: aload_0
    //   315: invokevirtual isEnabled : ()Z
    //   318: ifne -> 332
    //   321: aload_0
    //   322: aload_0
    //   323: getfield disabledFilledBackgroundColor : I
    //   326: putfield boxBackgroundColor : I
    //   329: goto -> 374
    //   332: iload_3
    //   333: ifeq -> 351
    //   336: iload_2
    //   337: ifne -> 351
    //   340: aload_0
    //   341: aload_0
    //   342: getfield hoveredFilledBackgroundColor : I
    //   345: putfield boxBackgroundColor : I
    //   348: goto -> 374
    //   351: iload_2
    //   352: ifeq -> 366
    //   355: aload_0
    //   356: aload_0
    //   357: getfield focusedFilledBackgroundColor : I
    //   360: putfield boxBackgroundColor : I
    //   363: goto -> 374
    //   366: aload_0
    //   367: aload_0
    //   368: getfield defaultFilledBackgroundColor : I
    //   371: putfield boxBackgroundColor : I
    //   374: aload_0
    //   375: invokespecial applyBoxAttributes : ()V
    //   378: return
  }
  
  public static class AccessibilityDelegate extends AccessibilityDelegateCompat {
    private final TextInputLayout layout;
    
    public AccessibilityDelegate(TextInputLayout param1TextInputLayout) {
      this.layout = param1TextInputLayout;
    }
    
    public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
      boolean bool;
      super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
      EditText editText = this.layout.getEditText();
      if (editText != null) {
        Editable editable = editText.getText();
      } else {
        editText = null;
      } 
      CharSequence charSequence1 = this.layout.getHint();
      CharSequence charSequence3 = this.layout.getError();
      CharSequence charSequence4 = this.layout.getPlaceholderText();
      int i = this.layout.getCounterMaxLength();
      CharSequence charSequence2 = this.layout.getCounterOverflowDescription();
      boolean bool1 = TextUtils.isEmpty((CharSequence)editText);
      boolean bool3 = TextUtils.isEmpty(charSequence1);
      boolean bool2 = this.layout.isHintExpanded();
      boolean bool4 = TextUtils.isEmpty(charSequence3);
      if (!bool4 || !TextUtils.isEmpty(charSequence2)) {
        bool = true;
      } else {
        bool = false;
      } 
      if (!bool3) {
        charSequence1 = charSequence1.toString();
      } else {
        charSequence1 = "";
      } 
      this.layout.startLayout.setupAccessibilityNodeInfo(param1AccessibilityNodeInfoCompat);
      if (!bool1) {
        param1AccessibilityNodeInfoCompat.setText((CharSequence)editText);
      } else if (!TextUtils.isEmpty(charSequence1)) {
        param1AccessibilityNodeInfoCompat.setText(charSequence1);
        if (!bool2 && charSequence4 != null)
          param1AccessibilityNodeInfoCompat.setText(charSequence1 + ", " + charSequence4); 
      } else if (charSequence4 != null) {
        param1AccessibilityNodeInfoCompat.setText(charSequence4);
      } 
      if (!TextUtils.isEmpty(charSequence1)) {
        param1AccessibilityNodeInfoCompat.setHintText(charSequence1);
        param1AccessibilityNodeInfoCompat.setShowingHintText(bool1);
      } 
      if (editText == null || editText.length() != i)
        i = -1; 
      param1AccessibilityNodeInfoCompat.setMaxTextLength(i);
      if (bool) {
        CharSequence charSequence;
        if (!bool4) {
          charSequence = charSequence3;
        } else {
          charSequence = charSequence2;
        } 
        param1AccessibilityNodeInfoCompat.setError(charSequence);
      } 
      View view = this.layout.indicatorViewController.getHelperTextView();
      if (view != null)
        param1AccessibilityNodeInfoCompat.setLabelFor(view); 
      this.layout.endLayout.getEndIconDelegate().onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
    }
    
    public void onPopulateAccessibilityEvent(View param1View, AccessibilityEvent param1AccessibilityEvent) {
      super.onPopulateAccessibilityEvent(param1View, param1AccessibilityEvent);
      this.layout.endLayout.getEndIconDelegate().onPopulateAccessibilityEvent(param1View, param1AccessibilityEvent);
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface BoxBackgroundMode {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface EndIconMode {}
  
  public static interface LengthCounter {
    int countLength(Editable param1Editable);
  }
  
  public static interface OnEditTextAttachedListener {
    void onEditTextAttached(TextInputLayout param1TextInputLayout);
  }
  
  public static interface OnEndIconChangedListener {
    void onEndIconChanged(TextInputLayout param1TextInputLayout, int param1Int);
  }
  
  static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public TextInputLayout.SavedState createFromParcel(Parcel param2Parcel) {
          return new TextInputLayout.SavedState(param2Parcel, null);
        }
        
        public TextInputLayout.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new TextInputLayout.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public TextInputLayout.SavedState[] newArray(int param2Int) {
          return new TextInputLayout.SavedState[param2Int];
        }
      };
    
    CharSequence error;
    
    boolean isEndIconChecked;
    
    SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      this.error = (CharSequence)TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(param1Parcel);
      int i = param1Parcel.readInt();
      boolean bool = true;
      if (i != 1)
        bool = false; 
      this.isEndIconChecked = bool;
    }
    
    SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public String toString() {
      return "TextInputLayout.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " error=" + this.error + "}";
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      TextUtils.writeToParcel(this.error, param1Parcel, param1Int);
      param1Parcel.writeInt(this.isEndIconChecked);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public TextInputLayout.SavedState createFromParcel(Parcel param1Parcel) {
      return new TextInputLayout.SavedState(param1Parcel, null);
    }
    
    public TextInputLayout.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new TextInputLayout.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public TextInputLayout.SavedState[] newArray(int param1Int) {
      return new TextInputLayout.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\TextInputLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */