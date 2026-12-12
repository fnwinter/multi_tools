package com.google.android.material.search;

import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.TextView;
import androidx.appcompat.R;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.widget.TextViewCompat;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.R;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ToolbarUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class SearchBar extends Toolbar {
  private static final int DEFAULT_SCROLL_FLAGS = 53;
  
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_SearchBar;
  
  private static final String NAMESPACE_APP = "http://schemas.android.com/apk/res-auto";
  
  private final int backgroundColor;
  
  private MaterialShapeDrawable backgroundShape;
  
  private View centerView;
  
  private final boolean defaultMarginsEnabled;
  
  private final Drawable defaultNavigationIcon;
  
  private boolean defaultScrollFlagsEnabled;
  
  private final boolean forceDefaultNavigationOnClickListener;
  
  private final boolean layoutInflated;
  
  private final AppBarLayout.LiftOnScrollProgressListener liftColorListener = new AppBarLayout.LiftOnScrollProgressListener() {
      final SearchBar this$0;
      
      public void onUpdate(float param1Float1, int param1Int, float param1Float2) {
        if (SearchBar.this.liftOnScrollColor != null) {
          param1Int = MaterialColors.layer(SearchBar.this.backgroundColor, SearchBar.this.liftOnScrollColor.getDefaultColor(), param1Float2);
          SearchBar.this.backgroundShape.setFillColor(ColorStateList.valueOf(param1Int));
        } 
      }
    };
  
  private boolean liftOnScroll;
  
  private final ColorStateList liftOnScrollColor;
  
  private int maxWidth;
  
  private int menuResId = -1;
  
  private ActionMenuView menuView;
  
  private ImageButton navIconButton;
  
  private Integer navigationIconTint;
  
  private Drawable originalNavigationIconBackground;
  
  private final TextView placeholderTextView;
  
  private final SearchBarAnimationHelper searchBarAnimationHelper;
  
  private boolean textCentered;
  
  private final TextView textView;
  
  private final FrameLayout textViewContainer;
  
  private final boolean tintNavigationIcon;
  
  public SearchBar(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public SearchBar(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialSearchBarStyle);
  }
  
  public SearchBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    validateAttributes(paramAttributeSet);
    this.defaultNavigationIcon = AppCompatResources.getDrawable(paramContext, getDefaultNavigationIconResource());
    this.searchBarAnimationHelper = new SearchBarAnimationHelper();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.SearchBar, paramInt, i, new int[0]);
    ShapeAppearanceModel shapeAppearanceModel = ShapeAppearanceModel.builder(paramContext, paramAttributeSet, paramInt, i).build();
    paramInt = typedArray.getColor(R.styleable.SearchBar_backgroundTint, 0);
    this.backgroundColor = paramInt;
    this.liftOnScrollColor = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.SearchBar_liftOnScrollColor);
    float f1 = typedArray.getDimension(R.styleable.SearchBar_elevation, 0.0F);
    this.defaultMarginsEnabled = typedArray.getBoolean(R.styleable.SearchBar_defaultMarginsEnabled, true);
    this.defaultScrollFlagsEnabled = typedArray.getBoolean(R.styleable.SearchBar_defaultScrollFlagsEnabled, true);
    boolean bool = typedArray.getBoolean(R.styleable.SearchBar_hideNavigationIcon, false);
    this.forceDefaultNavigationOnClickListener = typedArray.getBoolean(R.styleable.SearchBar_forceDefaultNavigationOnClickListener, false);
    this.tintNavigationIcon = typedArray.getBoolean(R.styleable.SearchBar_tintNavigationIcon, true);
    if (typedArray.hasValue(R.styleable.SearchBar_navigationIconTint))
      this.navigationIconTint = Integer.valueOf(typedArray.getColor(R.styleable.SearchBar_navigationIconTint, -1)); 
    int j = typedArray.getResourceId(R.styleable.SearchBar_android_textAppearance, -1);
    String str1 = typedArray.getString(R.styleable.SearchBar_android_text);
    String str2 = typedArray.getString(R.styleable.SearchBar_android_hint);
    float f2 = typedArray.getDimension(R.styleable.SearchBar_strokeWidth, -1.0F);
    i = typedArray.getColor(R.styleable.SearchBar_strokeColor, 0);
    this.textCentered = typedArray.getBoolean(R.styleable.SearchBar_textCentered, false);
    this.liftOnScroll = typedArray.getBoolean(R.styleable.SearchBar_liftOnScroll, false);
    this.maxWidth = typedArray.getDimensionPixelSize(R.styleable.SearchBar_android_maxWidth, -1);
    typedArray.recycle();
    if (!bool)
      initNavigationIcon(); 
    setClickable(true);
    setFocusable(true);
    LayoutInflater.from(paramContext).inflate(R.layout.mtrl_search_bar, (ViewGroup)this);
    this.layoutInflated = true;
    this.textView = (TextView)findViewById(R.id.open_search_bar_text_view);
    this.placeholderTextView = (TextView)findViewById(R.id.open_search_bar_placeholder_text_view);
    this.textViewContainer = (FrameLayout)findViewById(R.id.open_search_bar_text_view_container);
    setElevation(f1);
    initTextView(j, str1, str2);
    initBackground(shapeAppearanceModel, paramInt, f1, f2, i);
  }
  
  private void addLiftOnScrollProgressListener() {
    AppBarLayout appBarLayout = getAppBarLayoutParentIfExists();
    if (appBarLayout != null && this.liftOnScrollColor != null)
      appBarLayout.addLiftOnScrollProgressListener(this.liftColorListener); 
  }
  
  private int defaultIfZero(int paramInt1, int paramInt2) {
    int i = paramInt1;
    if (paramInt1 == 0)
      i = paramInt2; 
    return i;
  }
  
  private ActionMenuView findOrGetMenuView() {
    if (this.menuView == null)
      this.menuView = ToolbarUtils.getActionMenuView(this); 
    return this.menuView;
  }
  
  private ImageButton findOrGetNavView() {
    if (this.navIconButton == null)
      this.navIconButton = ToolbarUtils.getNavigationIconButton(this); 
    return this.navIconButton;
  }
  
  private AppBarLayout getAppBarLayoutParentIfExists() {
    for (ViewParent viewParent = getParent(); viewParent != null; viewParent = viewParent.getParent()) {
      if (viewParent instanceof AppBarLayout)
        return (AppBarLayout)viewParent; 
    } 
    return null;
  }
  
  private void initBackground(ShapeAppearanceModel paramShapeAppearanceModel, int paramInt1, float paramFloat1, float paramFloat2, int paramInt2) {
    MaterialShapeDrawable materialShapeDrawable1 = new MaterialShapeDrawable(paramShapeAppearanceModel);
    this.backgroundShape = materialShapeDrawable1;
    materialShapeDrawable1.initializeElevationOverlay(getContext());
    this.backgroundShape.setElevation(paramFloat1);
    if (paramFloat2 >= 0.0F)
      this.backgroundShape.setStroke(paramFloat2, paramInt2); 
    paramInt2 = MaterialColors.getColor((View)this, R.attr.colorControlHighlight);
    this.backgroundShape.setFillColor(ColorStateList.valueOf(paramInt1));
    ColorStateList colorStateList = ColorStateList.valueOf(paramInt2);
    MaterialShapeDrawable materialShapeDrawable2 = this.backgroundShape;
    setBackground((Drawable)new RippleDrawable(colorStateList, (Drawable)materialShapeDrawable2, (Drawable)materialShapeDrawable2));
  }
  
  private void initNavigationIcon() {
    Drawable drawable;
    if (getNavigationIcon() == null) {
      drawable = this.defaultNavigationIcon;
    } else {
      drawable = getNavigationIcon();
    } 
    setNavigationIcon(drawable);
    setNavigationIconDecorative(true);
  }
  
  private void initTextView(int paramInt, String paramString1, String paramString2) {
    if (paramInt != -1) {
      TextViewCompat.setTextAppearance(this.textView, paramInt);
      TextViewCompat.setTextAppearance(this.placeholderTextView, paramInt);
    } 
    setText(paramString1);
    setHint(paramString2);
    setTextCentered(this.textCentered);
  }
  
  private void layoutChild(View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (getLayoutDirection() == 1) {
      paramView.layout(getMeasuredWidth() - paramInt3, paramInt2, getMeasuredWidth() - paramInt1, paramInt4);
    } else {
      paramView.layout(paramInt1, paramInt2, paramInt3, paramInt4);
    } 
  }
  
  private void layoutTextViewCenterAvoidToolbarViewsAndPadding() {
    ImageButton imageButton2;
    ImageButton imageButton3;
    int i1 = getMeasuredWidth() / 2 - this.textViewContainer.getMeasuredWidth() / 2;
    int n = this.textViewContainer.getMeasuredWidth();
    int k = getMeasuredHeight() / 2 - this.textViewContainer.getMeasuredHeight() / 2;
    int m = this.textViewContainer.getMeasuredHeight();
    int j = getLayoutDirection();
    int i = 1;
    if (j != 1)
      i = 0; 
    ActionMenuView actionMenuView = findOrGetMenuView();
    ImageButton imageButton1 = findOrGetNavView();
    j = this.textViewContainer.getMeasuredWidth() / 2 - this.textView.getMeasuredWidth() / 2;
    int i3 = this.textView.getMeasuredWidth();
    int i2 = j + i1;
    if (i) {
      ActionMenuView actionMenuView1 = actionMenuView;
    } else {
      imageButton2 = imageButton1;
    } 
    if (i)
      imageButton3 = imageButton1; 
    if (imageButton2 != null) {
      i = Math.max(imageButton2.getRight() - i2, 0);
    } else {
      i = 0;
    } 
    i3 = i3 + j + i1 + i;
    if (imageButton3 != null) {
      j = Math.max(i3 - imageButton3.getLeft(), 0);
    } else {
      j = 0;
    } 
    int i4 = i2 + i - j;
    i2 = i3 - j;
    i3 = Math.max(getPaddingLeft() - i4, getContentInsetLeft() - i4);
    i2 = Math.max(i2 - getMeasuredWidth() - getPaddingRight(), i2 - getMeasuredWidth() - getContentInsetRight());
    i = i - j + Math.max(i3, 0) - Math.max(i2, 0);
    this.textViewContainer.layout(i1 + i, k, n + i1 + i, m + k);
  }
  
  private void layoutViewInCenter(View paramView) {
    if (paramView == null)
      return; 
    int m = paramView.getMeasuredWidth();
    int i = getMeasuredWidth() / 2 - m / 2;
    int k = paramView.getMeasuredHeight();
    int j = getMeasuredHeight() / 2 - k / 2;
    layoutChild(paramView, i, j, i + m, j + k);
  }
  
  private Drawable maybeTintNavigationIcon(Drawable paramDrawable) {
    Drawable drawable = paramDrawable;
    if (this.tintNavigationIcon)
      if (paramDrawable == null) {
        drawable = paramDrawable;
      } else {
        int i;
        Integer integer = this.navigationIconTint;
        if (integer != null) {
          i = integer.intValue();
        } else {
          if (paramDrawable == this.defaultNavigationIcon) {
            i = R.attr.colorOnSurfaceVariant;
          } else {
            i = R.attr.colorOnSurface;
          } 
          i = MaterialColors.getColor((View)this, i);
        } 
        drawable = DrawableCompat.wrap(paramDrawable.mutate());
        drawable.setTint(i);
      }  
    return drawable;
  }
  
  private void measureCenterView(int paramInt1, int paramInt2) {
    View view = this.centerView;
    if (view != null)
      view.measure(paramInt1, paramInt2); 
  }
  
  private void removeLiftOnScrollProgressListener() {
    AppBarLayout appBarLayout = getAppBarLayoutParentIfExists();
    if (appBarLayout != null)
      appBarLayout.removeLiftOnScrollProgressListener(this.liftColorListener); 
  }
  
  private void setDefaultMargins() {
    if (this.defaultMarginsEnabled && getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
      Resources resources = getResources();
      int j = resources.getDimensionPixelSize(R.dimen.m3_searchbar_margin_horizontal);
      int i = resources.getDimensionPixelSize(getDefaultMarginVerticalResource());
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)getLayoutParams();
      marginLayoutParams.leftMargin = defaultIfZero(marginLayoutParams.leftMargin, j);
      marginLayoutParams.topMargin = defaultIfZero(marginLayoutParams.topMargin, i);
      marginLayoutParams.rightMargin = defaultIfZero(marginLayoutParams.rightMargin, j);
      marginLayoutParams.bottomMargin = defaultIfZero(marginLayoutParams.bottomMargin, i);
    } 
  }
  
  private void setHandwritingBoundsInsets() {
    int k;
    if (Build.VERSION.SDK_INT < 34)
      return; 
    int i = getLayoutDirection();
    boolean bool = true;
    int j = 0;
    if (i != 1)
      bool = false; 
    ImageButton imageButton = ToolbarUtils.getNavigationIconButton(this);
    if (imageButton != null && imageButton.isClickable()) {
      if (bool) {
        i = getWidth() - imageButton.getLeft();
      } else {
        i = imageButton.getRight();
      } 
    } else {
      i = 0;
    } 
    ActionMenuView actionMenuView = ToolbarUtils.getActionMenuView(this);
    if (actionMenuView != null)
      if (bool) {
        j = actionMenuView.getRight();
      } else {
        j = getWidth() - actionMenuView.getLeft();
      }  
    if (bool) {
      k = j;
    } else {
      k = i;
    } 
    float f = -k;
    if (!bool)
      i = j; 
    setHandwritingBoundsOffsets(f, 0.0F, -i, 0.0F);
  }
  
  private void setNavigationIconDecorative(boolean paramBoolean) {
    ImageButton imageButton = ToolbarUtils.getNavigationIconButton(this);
    if (imageButton == null)
      return; 
    imageButton.setClickable(paramBoolean ^ true);
    imageButton.setFocusable(paramBoolean ^ true);
    Drawable drawable = imageButton.getBackground();
    if (drawable != null)
      this.originalNavigationIconBackground = drawable; 
    if (paramBoolean) {
      drawable = null;
    } else {
      drawable = this.originalNavigationIconBackground;
    } 
    imageButton.setBackgroundDrawable(drawable);
    setHandwritingBoundsInsets();
  }
  
  private void setOrClearDefaultScrollFlags() {
    if (getLayoutParams() instanceof AppBarLayout.LayoutParams) {
      AppBarLayout.LayoutParams layoutParams = (AppBarLayout.LayoutParams)getLayoutParams();
      if (this.defaultScrollFlagsEnabled) {
        if (layoutParams.getScrollFlags() == 0)
          layoutParams.setScrollFlags(53); 
      } else if (layoutParams.getScrollFlags() == 53) {
        layoutParams.setScrollFlags(0);
      } 
    } 
  }
  
  private void validateAttributes(AttributeSet paramAttributeSet) {
    if (paramAttributeSet == null)
      return; 
    if (paramAttributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "title") == null) {
      if (paramAttributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "subtitle") == null)
        return; 
      throw new UnsupportedOperationException("SearchBar does not support subtitle. Use hint or text instead.");
    } 
    throw new UnsupportedOperationException("SearchBar does not support title. Use hint or text instead.");
  }
  
  public void addCollapseAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    this.searchBarAnimationHelper.addCollapseAnimationListener(paramAnimatorListenerAdapter);
  }
  
  public void addExpandAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    this.searchBarAnimationHelper.addExpandAnimationListener(paramAnimatorListenerAdapter);
  }
  
  public void addOnLoadAnimationCallback(OnLoadAnimationCallback paramOnLoadAnimationCallback) {
    this.searchBarAnimationHelper.addOnLoadAnimationCallback(paramOnLoadAnimationCallback);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    if (this.layoutInflated && this.centerView == null && !(paramView instanceof ActionMenuView)) {
      this.centerView = paramView;
      paramView.setAlpha(0.0F);
    } 
    super.addView(paramView, paramInt, paramLayoutParams);
  }
  
  public void clearText() {
    this.textView.setText("");
    this.placeholderTextView.setText("");
  }
  
  public boolean collapse(View paramView) {
    return collapse(paramView, (AppBarLayout)null);
  }
  
  public boolean collapse(View paramView, AppBarLayout paramAppBarLayout) {
    return collapse(paramView, paramAppBarLayout, false);
  }
  
  public boolean collapse(View paramView, AppBarLayout paramAppBarLayout, boolean paramBoolean) {
    if ((paramView.getVisibility() == 0 && !isCollapsing()) || isExpanding()) {
      this.searchBarAnimationHelper.startCollapseAnimation(this, paramView, paramAppBarLayout, paramBoolean);
      return true;
    } 
    return false;
  }
  
  public boolean expand(View paramView) {
    return expand(paramView, (AppBarLayout)null);
  }
  
  public boolean expand(View paramView, AppBarLayout paramAppBarLayout) {
    return expand(paramView, paramAppBarLayout, false);
  }
  
  public boolean expand(View paramView, AppBarLayout paramAppBarLayout, boolean paramBoolean) {
    if ((paramView.getVisibility() != 0 && !isExpanding()) || isCollapsing()) {
      this.searchBarAnimationHelper.startExpandAnimation(this, paramView, paramAppBarLayout, paramBoolean);
      return true;
    } 
    return false;
  }
  
  public View getCenterView() {
    return this.centerView;
  }
  
  float getCompatElevation() {
    float f;
    MaterialShapeDrawable materialShapeDrawable = this.backgroundShape;
    if (materialShapeDrawable != null) {
      f = materialShapeDrawable.getElevation();
    } else {
      f = getElevation();
    } 
    return f;
  }
  
  public float getCornerSize() {
    return this.backgroundShape.getTopLeftCornerResolvedSize();
  }
  
  protected int getDefaultMarginVerticalResource() {
    return R.dimen.m3_searchbar_margin_vertical;
  }
  
  protected int getDefaultNavigationIconResource() {
    return R.drawable.ic_search_black_24;
  }
  
  public CharSequence getHint() {
    return this.textView.getHint();
  }
  
  public int getMaxWidth() {
    return this.maxWidth;
  }
  
  int getMenuResId() {
    return this.menuResId;
  }
  
  TextView getPlaceholderTextView() {
    return this.placeholderTextView;
  }
  
  public int getStrokeColor() {
    return this.backgroundShape.getStrokeColor().getDefaultColor();
  }
  
  public float getStrokeWidth() {
    return this.backgroundShape.getStrokeWidth();
  }
  
  public CharSequence getText() {
    return this.textView.getText();
  }
  
  public boolean getTextCentered() {
    return this.textCentered;
  }
  
  public TextView getTextView() {
    return this.textView;
  }
  
  public void inflateMenu(int paramInt) {
    super.inflateMenu(paramInt);
    this.menuResId = paramInt;
  }
  
  public boolean isCollapsing() {
    return this.searchBarAnimationHelper.isCollapsing();
  }
  
  public boolean isDefaultScrollFlagsEnabled() {
    return this.defaultScrollFlagsEnabled;
  }
  
  public boolean isExpanding() {
    return this.searchBarAnimationHelper.isExpanding();
  }
  
  public boolean isLiftOnScroll() {
    return this.liftOnScroll;
  }
  
  public boolean isOnLoadAnimationFadeInEnabled() {
    return this.searchBarAnimationHelper.isOnLoadAnimationFadeInEnabled();
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this, this.backgroundShape);
    setDefaultMargins();
    setOrClearDefaultScrollFlags();
    if (this.liftOnScroll)
      addLiftOnScrollProgressListener(); 
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    removeLiftOnScrollProgressListener();
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    paramAccessibilityNodeInfo.setClassName(EditText.class.getCanonicalName());
    paramAccessibilityNodeInfo.setEditable(isEnabled());
    CharSequence charSequence = getText();
    boolean bool = TextUtils.isEmpty(charSequence);
    paramAccessibilityNodeInfo.setHintText(getHint());
    paramAccessibilityNodeInfo.setShowingHintText(bool);
    if (bool)
      charSequence = getHint(); 
    paramAccessibilityNodeInfo.setText(charSequence);
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    View view = this.centerView;
    if (view != null)
      layoutViewInCenter(view); 
    setHandwritingBoundsInsets();
    if (this.textView != null && this.textCentered)
      layoutTextViewCenterAvoidToolbarViewsAndPadding(); 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int j = this.maxWidth;
    int i = paramInt1;
    if (j >= 0) {
      i = paramInt1;
      if (j < View.MeasureSpec.getSize(paramInt1)) {
        paramInt1 = View.MeasureSpec.getMode(paramInt1);
        i = View.MeasureSpec.makeMeasureSpec(this.maxWidth, paramInt1);
      } 
    } 
    super.onMeasure(i, paramInt2);
    measureCenterView(i, paramInt2);
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    setText(savedState.text);
  }
  
  protected Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    CharSequence charSequence = getText();
    if (charSequence == null) {
      charSequence = null;
    } else {
      charSequence = charSequence.toString();
    } 
    savedState.text = (String)charSequence;
    return (Parcelable)savedState;
  }
  
  public boolean removeCollapseAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    return this.searchBarAnimationHelper.removeCollapseAnimationListener(paramAnimatorListenerAdapter);
  }
  
  public boolean removeExpandAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    return this.searchBarAnimationHelper.removeExpandAnimationListener(paramAnimatorListenerAdapter);
  }
  
  public boolean removeOnLoadAnimationCallback(OnLoadAnimationCallback paramOnLoadAnimationCallback) {
    return this.searchBarAnimationHelper.removeOnLoadAnimationCallback(paramOnLoadAnimationCallback);
  }
  
  public void setCenterView(View paramView) {
    View view = this.centerView;
    if (view != null) {
      removeView(view);
      this.centerView = null;
    } 
    if (paramView != null)
      addView(paramView); 
  }
  
  public void setDefaultScrollFlagsEnabled(boolean paramBoolean) {
    this.defaultScrollFlagsEnabled = paramBoolean;
    setOrClearDefaultScrollFlags();
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    MaterialShapeDrawable materialShapeDrawable = this.backgroundShape;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setElevation(paramFloat); 
  }
  
  public void setHint(int paramInt) {
    this.textView.setHint(paramInt);
  }
  
  public void setHint(CharSequence paramCharSequence) {
    this.textView.setHint(paramCharSequence);
  }
  
  public void setLiftOnScroll(boolean paramBoolean) {
    this.liftOnScroll = paramBoolean;
    if (paramBoolean) {
      addLiftOnScrollProgressListener();
    } else {
      removeLiftOnScrollProgressListener();
    } 
  }
  
  public void setMaxWidth(int paramInt) {
    if (this.maxWidth != paramInt) {
      this.maxWidth = paramInt;
      requestLayout();
    } 
  }
  
  public void setNavigationIcon(Drawable paramDrawable) {
    super.setNavigationIcon(maybeTintNavigationIcon(paramDrawable));
  }
  
  public void setNavigationOnClickListener(View.OnClickListener paramOnClickListener) {
    boolean bool;
    if (this.forceDefaultNavigationOnClickListener)
      return; 
    super.setNavigationOnClickListener(paramOnClickListener);
    if (paramOnClickListener == null) {
      bool = true;
    } else {
      bool = false;
    } 
    setNavigationIconDecorative(bool);
  }
  
  public void setOnLoadAnimationFadeInEnabled(boolean paramBoolean) {
    this.searchBarAnimationHelper.setOnLoadAnimationFadeInEnabled(paramBoolean);
  }
  
  void setPlaceholderText(String paramString) {
    this.placeholderTextView.setText(paramString);
  }
  
  public void setStrokeColor(int paramInt) {
    if (getStrokeColor() != paramInt)
      this.backgroundShape.setStrokeColor(ColorStateList.valueOf(paramInt)); 
  }
  
  public void setStrokeWidth(float paramFloat) {
    if (getStrokeWidth() != paramFloat)
      this.backgroundShape.setStrokeWidth(paramFloat); 
  }
  
  public void setSubtitle(CharSequence paramCharSequence) {}
  
  public void setText(int paramInt) {
    this.textView.setText(paramInt);
    this.placeholderTextView.setText(paramInt);
  }
  
  public void setText(CharSequence paramCharSequence) {
    this.textView.setText(paramCharSequence);
    this.placeholderTextView.setText(paramCharSequence);
  }
  
  public void setTextCentered(boolean paramBoolean) {
    this.textCentered = paramBoolean;
    TextView textView = this.textView;
    if (textView == null)
      return; 
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)textView.getLayoutParams();
    if (paramBoolean) {
      layoutParams.gravity = 1;
      this.textView.setGravity(1);
    } else {
      layoutParams.gravity = 0;
      this.textView.setGravity(0);
    } 
    this.textView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    this.placeholderTextView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
  }
  
  public void setTitle(CharSequence paramCharSequence) {}
  
  public void startOnLoadAnimation() {
    post(new SearchBar$$ExternalSyntheticLambda0(this));
  }
  
  public void stopOnLoadAnimation() {
    this.searchBarAnimationHelper.stopOnLoadAnimation(this);
  }
  
  public static abstract class OnLoadAnimationCallback {
    public void onAnimationEnd() {}
    
    public void onAnimationStart() {}
  }
  
  static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public SearchBar.SavedState createFromParcel(Parcel param2Parcel) {
          return new SearchBar.SavedState(param2Parcel);
        }
        
        public SearchBar.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new SearchBar.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public SearchBar.SavedState[] newArray(int param2Int) {
          return new SearchBar.SavedState[param2Int];
        }
      };
    
    String text;
    
    public SavedState(Parcel param1Parcel) {
      this(param1Parcel, null);
    }
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      this.text = param1Parcel.readString();
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeString(this.text);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public SearchBar.SavedState createFromParcel(Parcel param1Parcel) {
      return new SearchBar.SavedState(param1Parcel);
    }
    
    public SearchBar.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new SearchBar.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public SearchBar.SavedState[] newArray(int param1Int) {
      return new SearchBar.SavedState[param1Int];
    }
  }
  
  public static class ScrollingViewBehavior extends AppBarLayout.ScrollingViewBehavior {
    private boolean initialized = false;
    
    public ScrollingViewBehavior() {}
    
    public ScrollingViewBehavior(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    private void setAppBarLayoutTransparent(AppBarLayout param1AppBarLayout) {
      param1AppBarLayout.setBackgroundColor(0);
      param1AppBarLayout.setTargetElevation(0.0F);
    }
    
    public boolean onDependentViewChanged(CoordinatorLayout param1CoordinatorLayout, View param1View1, View param1View2) {
      boolean bool = super.onDependentViewChanged(param1CoordinatorLayout, param1View1, param1View2);
      if (!this.initialized && param1View2 instanceof AppBarLayout) {
        this.initialized = true;
        setAppBarLayoutTransparent((AppBarLayout)param1View2);
      } 
      return bool;
    }
    
    protected boolean shouldHeaderOverlapScrollingChild() {
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\search\SearchBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */