package com.google.android.material.appbar;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.AnimationUtils;
import android.widget.FrameLayout;
import android.widget.Toolbar;
import androidx.appcompat.R;
import androidx.appcompat.widget.Toolbar;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.math.MathUtils;
import androidx.core.util.ObjectsCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.elevation.ElevationOverlayProvider;
import com.google.android.material.internal.CollapsingTextHelper;
import com.google.android.material.internal.DescendantOffsetUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class CollapsingToolbarLayout extends FrameLayout {
  private static final int COLLAPSED_TITLE_GRAVITY_AVAILABLE_SPACE = 1;
  
  private static final int COLLAPSED_TITLE_GRAVITY_ENTIRE_SPACE = 0;
  
  private static final int DEFAULT_SCRIM_ANIMATION_DURATION = 600;
  
  private static final int DEF_STYLE_RES = R.style.Widget_Design_CollapsingToolbar;
  
  public static final int TITLE_COLLAPSE_MODE_FADE = 1;
  
  public static final int TITLE_COLLAPSE_MODE_SCALE = 0;
  
  private final int collapsedTitleGravityMode;
  
  final CollapsingTextHelper collapsingSubtitleHelper;
  
  private boolean collapsingTitleEnabled;
  
  final CollapsingTextHelper collapsingTitleHelper;
  
  private Drawable contentScrim;
  
  int currentOffset;
  
  private boolean drawCollapsingTitle;
  
  private View dummyView;
  
  final ElevationOverlayProvider elevationOverlayProvider;
  
  private int expandedMarginBottom;
  
  private int expandedMarginEnd;
  
  private int expandedMarginStart;
  
  private int expandedMarginTop;
  
  private int expandedTitleSpacing;
  
  private int extraHeightForTitles = 0;
  
  private boolean extraMultilineHeightEnabled;
  
  private int extraMultilineSubtitleHeight = 0;
  
  private int extraMultilineTitleHeight = 0;
  
  private boolean forceApplySystemWindowInsetTop;
  
  WindowInsetsCompat lastInsets;
  
  private AppBarLayout.OnOffsetChangedListener onOffsetChangedListener;
  
  private boolean refreshToolbar = true;
  
  private int screenOrientation;
  
  private int scrimAlpha;
  
  private long scrimAnimationDuration;
  
  private final TimeInterpolator scrimAnimationFadeInInterpolator;
  
  private final TimeInterpolator scrimAnimationFadeOutInterpolator;
  
  private ValueAnimator scrimAnimator;
  
  private int scrimVisibleHeightTrigger = -1;
  
  private boolean scrimsAreShown;
  
  Drawable statusBarScrim;
  
  private int titleCollapseMode;
  
  private final Rect tmpRect = new Rect();
  
  private ViewGroup toolbar;
  
  private View toolbarDirectChild;
  
  private int toolbarId;
  
  private int topInsetApplied = 0;
  
  public CollapsingToolbarLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public CollapsingToolbarLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.collapsingToolbarLayoutStyle);
  }
  
  public CollapsingToolbarLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    this.screenOrientation = (getResources().getConfiguration()).orientation;
    CollapsingTextHelper collapsingTextHelper = new CollapsingTextHelper((View)this);
    this.collapsingTitleHelper = collapsingTextHelper;
    collapsingTextHelper.setTextSizeInterpolator(AnimationUtils.DECELERATE_INTERPOLATOR);
    collapsingTextHelper.setRtlTextDirectionHeuristicsEnabled(false);
    this.elevationOverlayProvider = new ElevationOverlayProvider(paramContext);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.CollapsingToolbarLayout, paramInt, i, new int[0]);
    int j = typedArray.getInt(R.styleable.CollapsingToolbarLayout_expandedTitleGravity, 8388691);
    paramInt = typedArray.getInt(R.styleable.CollapsingToolbarLayout_collapsedTitleGravity, 8388627);
    this.collapsedTitleGravityMode = typedArray.getInt(R.styleable.CollapsingToolbarLayout_collapsedTitleGravityMode, 1);
    collapsingTextHelper.setExpandedTextGravity(j);
    collapsingTextHelper.setCollapsedTextGravity(paramInt);
    i = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_expandedTitleMargin, 0);
    this.expandedMarginBottom = i;
    this.expandedMarginEnd = i;
    this.expandedMarginTop = i;
    this.expandedMarginStart = i;
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleMarginStart))
      this.expandedMarginStart = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_expandedTitleMarginStart, 0); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleMarginEnd))
      this.expandedMarginEnd = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_expandedTitleMarginEnd, 0); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleMarginTop))
      this.expandedMarginTop = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_expandedTitleMarginTop, 0); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleMarginBottom))
      this.expandedMarginBottom = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_expandedTitleMarginBottom, 0); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleSpacing))
      this.expandedTitleSpacing = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_expandedTitleSpacing, 0); 
    this.collapsingTitleEnabled = typedArray.getBoolean(R.styleable.CollapsingToolbarLayout_titleEnabled, true);
    setTitle(typedArray.getText(R.styleable.CollapsingToolbarLayout_title));
    collapsingTextHelper.setExpandedTextAppearance(R.style.TextAppearance_Design_CollapsingToolbar_Expanded);
    collapsingTextHelper.setCollapsedTextAppearance(R.style.TextAppearance_AppCompat_Widget_ActionBar_Title);
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleTextAppearance))
      collapsingTextHelper.setExpandedTextAppearance(typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_expandedTitleTextAppearance, 0)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_collapsedTitleTextAppearance))
      collapsingTextHelper.setCollapsedTextAppearance(typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_collapsedTitleTextAppearance, 0)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_titleTextEllipsize))
      setTitleEllipsize(convertEllipsizeToTruncateAt(typedArray.getInt(R.styleable.CollapsingToolbarLayout_titleTextEllipsize, -1))); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedTitleTextColor))
      collapsingTextHelper.setExpandedTextColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.CollapsingToolbarLayout_expandedTitleTextColor)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_collapsedTitleTextColor))
      collapsingTextHelper.setCollapsedTextColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.CollapsingToolbarLayout_collapsedTitleTextColor)); 
    this.scrimVisibleHeightTrigger = typedArray.getDimensionPixelSize(R.styleable.CollapsingToolbarLayout_scrimVisibleHeightTrigger, -1);
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_titleMaxLines)) {
      collapsingTextHelper.setExpandedMaxLines(typedArray.getInt(R.styleable.CollapsingToolbarLayout_titleMaxLines, 1));
    } else if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_maxLines)) {
      collapsingTextHelper.setExpandedMaxLines(typedArray.getInt(R.styleable.CollapsingToolbarLayout_maxLines, 1));
    } 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_titlePositionInterpolator))
      collapsingTextHelper.setPositionInterpolator((TimeInterpolator)AnimationUtils.loadInterpolator(paramContext, typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_titlePositionInterpolator, 0))); 
    collapsingTextHelper = new CollapsingTextHelper((View)this);
    this.collapsingSubtitleHelper = collapsingTextHelper;
    collapsingTextHelper.setTextSizeInterpolator(AnimationUtils.DECELERATE_INTERPOLATOR);
    collapsingTextHelper.setRtlTextDirectionHeuristicsEnabled(false);
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_subtitle))
      setSubtitle(typedArray.getText(R.styleable.CollapsingToolbarLayout_subtitle)); 
    collapsingTextHelper.setExpandedTextGravity(j);
    collapsingTextHelper.setCollapsedTextGravity(paramInt);
    collapsingTextHelper.setExpandedTextAppearance(R.style.TextAppearance_AppCompat_Headline);
    collapsingTextHelper.setCollapsedTextAppearance(R.style.TextAppearance_AppCompat_Widget_ActionBar_Subtitle);
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedSubtitleTextAppearance))
      collapsingTextHelper.setExpandedTextAppearance(typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_expandedSubtitleTextAppearance, 0)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_collapsedSubtitleTextAppearance))
      collapsingTextHelper.setCollapsedTextAppearance(typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_collapsedSubtitleTextAppearance, 0)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_expandedSubtitleTextColor))
      collapsingTextHelper.setExpandedTextColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.CollapsingToolbarLayout_expandedSubtitleTextColor)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_collapsedSubtitleTextColor))
      collapsingTextHelper.setCollapsedTextColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.CollapsingToolbarLayout_collapsedSubtitleTextColor)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_subtitleMaxLines))
      collapsingTextHelper.setExpandedMaxLines(typedArray.getInt(R.styleable.CollapsingToolbarLayout_subtitleMaxLines, 1)); 
    if (typedArray.hasValue(R.styleable.CollapsingToolbarLayout_titlePositionInterpolator))
      collapsingTextHelper.setPositionInterpolator((TimeInterpolator)AnimationUtils.loadInterpolator(paramContext, typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_titlePositionInterpolator, 0))); 
    this.scrimAnimationDuration = typedArray.getInt(R.styleable.CollapsingToolbarLayout_scrimAnimationDuration, 600);
    this.scrimAnimationFadeInInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingStandardInterpolator, AnimationUtils.FAST_OUT_LINEAR_IN_INTERPOLATOR);
    this.scrimAnimationFadeOutInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingStandardInterpolator, AnimationUtils.LINEAR_OUT_SLOW_IN_INTERPOLATOR);
    setContentScrim(typedArray.getDrawable(R.styleable.CollapsingToolbarLayout_contentScrim));
    setStatusBarScrim(typedArray.getDrawable(R.styleable.CollapsingToolbarLayout_statusBarScrim));
    setTitleCollapseMode(typedArray.getInt(R.styleable.CollapsingToolbarLayout_titleCollapseMode, 0));
    this.toolbarId = typedArray.getResourceId(R.styleable.CollapsingToolbarLayout_toolbarId, -1);
    this.forceApplySystemWindowInsetTop = typedArray.getBoolean(R.styleable.CollapsingToolbarLayout_forceApplySystemWindowInsetTop, false);
    this.extraMultilineHeightEnabled = typedArray.getBoolean(R.styleable.CollapsingToolbarLayout_extraMultilineHeightEnabled, false);
    typedArray.recycle();
    setWillNotDraw(false);
    ViewCompat.setOnApplyWindowInsetsListener((View)this, new OnApplyWindowInsetsListener() {
          final CollapsingToolbarLayout this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
            return CollapsingToolbarLayout.this.onWindowInsetChanged(param1WindowInsetsCompat);
          }
        });
  }
  
  private void animateScrim(int paramInt) {
    TimeInterpolator timeInterpolator;
    ensureToolbar();
    ValueAnimator valueAnimator = this.scrimAnimator;
    if (valueAnimator == null) {
      ValueAnimator valueAnimator1 = new ValueAnimator();
      this.scrimAnimator = valueAnimator1;
      if (paramInt > this.scrimAlpha) {
        timeInterpolator = this.scrimAnimationFadeInInterpolator;
      } else {
        timeInterpolator = this.scrimAnimationFadeOutInterpolator;
      } 
      valueAnimator1.setInterpolator(timeInterpolator);
      this.scrimAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final CollapsingToolbarLayout this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              CollapsingToolbarLayout.this.setScrimAlpha(((Integer)param1ValueAnimator.getAnimatedValue()).intValue());
            }
          });
    } else if (timeInterpolator.isRunning()) {
      this.scrimAnimator.cancel();
    } 
    this.scrimAnimator.setDuration(this.scrimAnimationDuration);
    this.scrimAnimator.setIntValues(new int[] { this.scrimAlpha, paramInt });
    this.scrimAnimator.start();
  }
  
  private TextUtils.TruncateAt convertEllipsizeToTruncateAt(int paramInt) {
    return (paramInt != 0) ? ((paramInt != 1) ? ((paramInt != 3) ? TextUtils.TruncateAt.END : TextUtils.TruncateAt.MARQUEE) : TextUtils.TruncateAt.MIDDLE) : TextUtils.TruncateAt.START;
  }
  
  private void disableLiftOnScrollIfNeeded(AppBarLayout paramAppBarLayout) {
    if (isTitleCollapseFadeMode())
      paramAppBarLayout.setLiftOnScroll(false); 
  }
  
  private void ensureToolbar() {
    if (!this.refreshToolbar)
      return; 
    View view = null;
    this.toolbar = null;
    this.toolbarDirectChild = null;
    int i = this.toolbarId;
    if (i != -1) {
      ViewGroup viewGroup = (ViewGroup)findViewById(i);
      this.toolbar = viewGroup;
      if (viewGroup != null)
        this.toolbarDirectChild = findDirectChild((View)viewGroup); 
    } 
    if (this.toolbar == null) {
      ViewGroup viewGroup;
      int j = getChildCount();
      i = 0;
      while (true) {
        View view1 = view;
        if (i < j) {
          view1 = getChildAt(i);
          if (isToolbar(view1)) {
            viewGroup = (ViewGroup)view1;
            break;
          } 
          i++;
          continue;
        } 
        break;
      } 
      this.toolbar = viewGroup;
    } 
    updateDummyView();
    this.refreshToolbar = false;
  }
  
  private View findDirectChild(View paramView) {
    ViewParent viewParent2 = paramView.getParent();
    View view = paramView;
    for (ViewParent viewParent1 = viewParent2; viewParent1 != this && viewParent1 != null; viewParent1 = viewParent1.getParent()) {
      if (viewParent1 instanceof View)
        view = (View)viewParent1; 
    } 
    return view;
  }
  
  private int getDefaultContentScrimColorForTitleCollapseFadeMode() {
    ColorStateList colorStateList = MaterialColors.getColorStateListOrNull(getContext(), R.attr.colorSurfaceContainer);
    if (colorStateList != null)
      return colorStateList.getDefaultColor(); 
    float f = getResources().getDimension(R.dimen.design_appbar_elevation);
    return this.elevationOverlayProvider.compositeOverlayWithThemeSurfaceColorIfNeeded(f);
  }
  
  private static int getHeightWithMargins(View paramView) {
    ViewGroup.LayoutParams layoutParams = paramView.getLayoutParams();
    if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
      return paramView.getMeasuredHeight() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
    } 
    return paramView.getMeasuredHeight();
  }
  
  private static CharSequence getToolbarSubtitle(View paramView) {
    return (paramView instanceof Toolbar) ? ((Toolbar)paramView).getSubtitle() : ((paramView instanceof Toolbar) ? ((Toolbar)paramView).getSubtitle() : null);
  }
  
  private static CharSequence getToolbarTitle(View paramView) {
    return (paramView instanceof Toolbar) ? ((Toolbar)paramView).getTitle() : ((paramView instanceof Toolbar) ? ((Toolbar)paramView).getTitle() : null);
  }
  
  static ViewOffsetHelper getViewOffsetHelper(View paramView) {
    ViewOffsetHelper viewOffsetHelper2 = (ViewOffsetHelper)paramView.getTag(R.id.view_offset_helper);
    ViewOffsetHelper viewOffsetHelper1 = viewOffsetHelper2;
    if (viewOffsetHelper2 == null) {
      viewOffsetHelper1 = new ViewOffsetHelper(paramView);
      paramView.setTag(R.id.view_offset_helper, viewOffsetHelper1);
    } 
    return viewOffsetHelper1;
  }
  
  private boolean isTitleCollapseFadeMode() {
    int i = this.titleCollapseMode;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  private static boolean isToolbar(View paramView) {
    return (paramView instanceof Toolbar || paramView instanceof Toolbar);
  }
  
  private boolean isToolbarChild(View paramView) {
    View view = this.toolbarDirectChild;
    boolean bool = true;
    if ((view == this) ? (paramView == this.toolbar) : (paramView == view))
      bool = false; 
    return bool;
  }
  
  private void updateCollapsedBounds(boolean paramBoolean) {
    int i;
    byte b;
    int j;
    View view = this.toolbarDirectChild;
    if (view == null)
      viewGroup = this.toolbar; 
    int n = getMaxOffsetForPinChild((View)viewGroup);
    DescendantOffsetUtils.getDescendantRect((ViewGroup)this, this.dummyView, this.tmpRect);
    ViewGroup viewGroup = this.toolbar;
    if (viewGroup instanceof Toolbar) {
      Toolbar toolbar = (Toolbar)viewGroup;
      i = toolbar.getTitleMarginStart();
      b = toolbar.getTitleMarginEnd();
      k = toolbar.getTitleMarginTop();
      j = toolbar.getTitleMarginBottom();
    } else {
      viewGroup = this.toolbar;
      if (viewGroup instanceof Toolbar) {
        Toolbar toolbar = (Toolbar)viewGroup;
        i = toolbar.getTitleMarginStart();
        b = toolbar.getTitleMarginEnd();
        k = toolbar.getTitleMarginTop();
        j = toolbar.getTitleMarginBottom();
      } else {
        i = 0;
        j = 0;
        b = 0;
        k = b;
      } 
    } 
    int i1 = this.tmpRect.left;
    if (paramBoolean) {
      m = b;
    } else {
      m = i;
    } 
    int i2 = i1 + m;
    i1 = this.tmpRect.right;
    if (paramBoolean) {
      m = i;
    } else {
      m = b;
    } 
    int i3 = i1 - m;
    int k = this.tmpRect.top + n + k;
    n = this.tmpRect.bottom + n - j;
    i1 = (int)(n - this.collapsingSubtitleHelper.getCollapsedFullSingleLineHeight());
    int m = (int)(k + this.collapsingTitleHelper.getCollapsedFullSingleLineHeight());
    if (TextUtils.isEmpty(this.collapsingSubtitleHelper.getText())) {
      this.collapsingTitleHelper.setCollapsedBounds(i2, k, i3, n);
    } else {
      this.collapsingTitleHelper.setCollapsedBounds(i2, k, i3, i1);
      this.collapsingSubtitleHelper.setCollapsedBounds(i2, m, i3, n);
    } 
    if (this.collapsedTitleGravityMode == 0) {
      DescendantOffsetUtils.getDescendantRect((ViewGroup)this, (View)this, this.tmpRect);
      i2 = this.tmpRect.left;
      if (paramBoolean) {
        j = b;
      } else {
        j = i;
      } 
      j = i2 + j;
      i2 = this.tmpRect.right;
      if (!paramBoolean)
        i = b; 
      i = i2 - i;
      if (TextUtils.isEmpty(this.collapsingSubtitleHelper.getText())) {
        this.collapsingTitleHelper.setCollapsedBoundsForOffsets(j, k, i, n);
      } else {
        this.collapsingTitleHelper.setCollapsedBoundsForOffsets(j, k, i, i1);
        this.collapsingSubtitleHelper.setCollapsedBoundsForOffsets(j, m, i, n);
      } 
    } 
  }
  
  private void updateContentDescriptionFromTitle() {
    setContentDescription(getTitle());
  }
  
  private void updateContentScrimBounds(Drawable paramDrawable, int paramInt1, int paramInt2) {
    updateContentScrimBounds(paramDrawable, (View)this.toolbar, paramInt1, paramInt2);
  }
  
  private void updateContentScrimBounds(Drawable paramDrawable, View paramView, int paramInt1, int paramInt2) {
    int i = paramInt2;
    if (isTitleCollapseFadeMode()) {
      i = paramInt2;
      if (paramView != null) {
        i = paramInt2;
        if (this.collapsingTitleEnabled)
          i = paramView.getBottom(); 
      } 
    } 
    paramDrawable.setBounds(0, 0, paramInt1, i);
  }
  
  private void updateDummyView() {
    if (!this.collapsingTitleEnabled) {
      View view = this.dummyView;
      if (view != null) {
        ViewParent viewParent = view.getParent();
        if (viewParent instanceof ViewGroup)
          ((ViewGroup)viewParent).removeView(this.dummyView); 
      } 
    } 
    if (this.collapsingTitleEnabled && this.toolbar != null) {
      if (this.dummyView == null)
        this.dummyView = new View(getContext()); 
      if (this.dummyView.getParent() == null)
        this.toolbar.addView(this.dummyView, -1, -1); 
    } 
  }
  
  private void updateTextBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4, boolean paramBoolean) {
    if (this.collapsingTitleEnabled) {
      View view = this.dummyView;
      if (view != null) {
        boolean bool = view.isAttachedToWindow();
        boolean bool1 = false;
        if (bool && this.dummyView.getVisibility() == 0) {
          bool = true;
        } else {
          bool = false;
        } 
        this.drawCollapsingTitle = bool;
        if (bool || paramBoolean) {
          int i;
          int j;
          bool = bool1;
          if (getLayoutDirection() == 1)
            bool = true; 
          updateCollapsedBounds(bool);
          if (bool) {
            i = this.expandedMarginEnd;
          } else {
            i = this.expandedMarginStart;
          } 
          int k = this.tmpRect.top + this.expandedMarginTop;
          if (bool) {
            j = this.expandedMarginStart;
          } else {
            j = this.expandedMarginEnd;
          } 
          paramInt1 = paramInt3 - paramInt1 - j;
          paramInt2 = paramInt4 - paramInt2 - this.expandedMarginBottom;
          if (TextUtils.isEmpty(this.collapsingSubtitleHelper.getText())) {
            this.collapsingTitleHelper.setExpandedBounds(i, k, paramInt1, paramInt2);
            this.collapsingTitleHelper.recalculate(paramBoolean);
          } else {
            this.collapsingTitleHelper.setExpandedBounds(i, k, paramInt1, (int)(paramInt2 - this.collapsingSubtitleHelper.getExpandedTextFullSingleLineHeight() + this.extraMultilineSubtitleHeight - this.expandedTitleSpacing), false);
            this.collapsingSubtitleHelper.setExpandedBounds(i, (int)(k + this.collapsingTitleHelper.getExpandedTextFullSingleLineHeight() + this.extraMultilineTitleHeight + this.expandedTitleSpacing), paramInt1, paramInt2, false);
            this.collapsingTitleHelper.recalculate(paramBoolean);
            this.collapsingSubtitleHelper.recalculate(paramBoolean);
          } 
        } 
      } 
    } 
  }
  
  private void updateTitleFromToolbarIfNeeded() {
    ViewGroup viewGroup = this.toolbar;
    if (viewGroup != null && this.collapsingTitleEnabled) {
      CharSequence charSequence = getToolbarTitle((View)viewGroup);
      if (TextUtils.isEmpty(this.collapsingTitleHelper.getText()) && !TextUtils.isEmpty(charSequence))
        setTitle(charSequence); 
      charSequence = getToolbarSubtitle((View)this.toolbar);
      if (TextUtils.isEmpty(this.collapsingSubtitleHelper.getText()) && !TextUtils.isEmpty(charSequence))
        setSubtitle(charSequence); 
    } 
  }
  
  protected boolean checkLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    return paramLayoutParams instanceof LayoutParams;
  }
  
  public void draw(Canvas paramCanvas) {
    super.draw(paramCanvas);
    ensureToolbar();
    if (this.toolbar == null) {
      Drawable drawable = this.contentScrim;
      if (drawable != null && this.scrimAlpha > 0) {
        drawable.mutate().setAlpha(this.scrimAlpha);
        this.contentScrim.draw(paramCanvas);
      } 
    } 
    if (this.collapsingTitleEnabled && this.drawCollapsingTitle)
      if (this.toolbar != null && this.contentScrim != null && this.scrimAlpha > 0 && isTitleCollapseFadeMode() && this.collapsingTitleHelper.getExpansionFraction() < this.collapsingTitleHelper.getFadeModeThresholdFraction()) {
        int i = paramCanvas.save();
        paramCanvas.clipRect(this.contentScrim.getBounds(), Region.Op.DIFFERENCE);
        this.collapsingTitleHelper.draw(paramCanvas);
        this.collapsingSubtitleHelper.draw(paramCanvas);
        paramCanvas.restoreToCount(i);
      } else {
        this.collapsingTitleHelper.draw(paramCanvas);
        this.collapsingSubtitleHelper.draw(paramCanvas);
      }  
    if (this.statusBarScrim != null && this.scrimAlpha > 0) {
      byte b;
      WindowInsetsCompat windowInsetsCompat = this.lastInsets;
      if (windowInsetsCompat != null) {
        b = windowInsetsCompat.getSystemWindowInsetTop();
      } else {
        b = 0;
      } 
      if (b) {
        this.statusBarScrim.setBounds(0, -this.currentOffset, getWidth(), b - this.currentOffset);
        this.statusBarScrim.mutate().setAlpha(this.scrimAlpha);
        this.statusBarScrim.draw(paramCanvas);
      } 
    } 
  }
  
  protected boolean drawChild(Canvas paramCanvas, View paramView, long paramLong) {
    boolean bool1;
    Drawable drawable = this.contentScrim;
    boolean bool3 = true;
    if (drawable != null && this.scrimAlpha > 0 && isToolbarChild(paramView)) {
      updateContentScrimBounds(this.contentScrim, paramView, getWidth(), getHeight());
      this.contentScrim.mutate().setAlpha(this.scrimAlpha);
      this.contentScrim.draw(paramCanvas);
      bool1 = true;
    } else {
      bool1 = false;
    } 
    boolean bool2 = bool3;
    if (!super.drawChild(paramCanvas, paramView, paramLong))
      if (bool1) {
        bool2 = bool3;
      } else {
        bool2 = false;
      }  
    return bool2;
  }
  
  protected void drawableStateChanged() {
    super.drawableStateChanged();
    int[] arrayOfInt = getDrawableState();
    Drawable drawable = this.statusBarScrim;
    if (drawable != null && drawable.isStateful()) {
      bool2 = drawable.setState(arrayOfInt);
    } else {
      bool2 = false;
    } 
    drawable = this.contentScrim;
    boolean bool1 = bool2;
    if (drawable != null) {
      bool1 = bool2;
      if (drawable.isStateful())
        bool1 = bool2 | drawable.setState(arrayOfInt); 
    } 
    CollapsingTextHelper collapsingTextHelper = this.collapsingTitleHelper;
    boolean bool2 = bool1;
    if (collapsingTextHelper != null)
      bool2 = bool1 | collapsingTextHelper.setState(arrayOfInt); 
    if (bool2)
      invalidate(); 
  }
  
  protected LayoutParams generateDefaultLayoutParams() {
    return new LayoutParams(-1, -1);
  }
  
  public FrameLayout.LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    return new LayoutParams(getContext(), paramAttributeSet);
  }
  
  protected FrameLayout.LayoutParams generateLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    return new LayoutParams(paramLayoutParams);
  }
  
  public float getCollapsedSubtitleTextSize() {
    return this.collapsingSubtitleHelper.getCollapsedTextSize();
  }
  
  public Typeface getCollapsedSubtitleTypeface() {
    return this.collapsingSubtitleHelper.getCollapsedTypeface();
  }
  
  public int getCollapsedTitleGravity() {
    return this.collapsingTitleHelper.getCollapsedTextGravity();
  }
  
  public float getCollapsedTitleTextSize() {
    return this.collapsingTitleHelper.getCollapsedTextSize();
  }
  
  public Typeface getCollapsedTitleTypeface() {
    return this.collapsingTitleHelper.getCollapsedTypeface();
  }
  
  public Drawable getContentScrim() {
    return this.contentScrim;
  }
  
  public float getExpandedSubtitleTextSize() {
    return this.collapsingSubtitleHelper.getExpandedTextSize();
  }
  
  public Typeface getExpandedSubtitleTypeface() {
    return this.collapsingSubtitleHelper.getExpandedTypeface();
  }
  
  public int getExpandedTitleGravity() {
    return this.collapsingTitleHelper.getExpandedTextGravity();
  }
  
  public int getExpandedTitleMarginBottom() {
    return this.expandedMarginBottom;
  }
  
  public int getExpandedTitleMarginEnd() {
    return this.expandedMarginEnd;
  }
  
  public int getExpandedTitleMarginStart() {
    return this.expandedMarginStart;
  }
  
  public int getExpandedTitleMarginTop() {
    return this.expandedMarginTop;
  }
  
  public int getExpandedTitleSpacing() {
    return this.expandedTitleSpacing;
  }
  
  public float getExpandedTitleTextSize() {
    return this.collapsingTitleHelper.getExpandedTextSize();
  }
  
  public Typeface getExpandedTitleTypeface() {
    return this.collapsingTitleHelper.getExpandedTypeface();
  }
  
  public int getHyphenationFrequency() {
    return this.collapsingTitleHelper.getHyphenationFrequency();
  }
  
  public int getLineCount() {
    return this.collapsingTitleHelper.getLineCount();
  }
  
  public float getLineSpacingAdd() {
    return this.collapsingTitleHelper.getLineSpacingAdd();
  }
  
  public float getLineSpacingMultiplier() {
    return this.collapsingTitleHelper.getLineSpacingMultiplier();
  }
  
  public int getMaxLines() {
    return this.collapsingTitleHelper.getExpandedMaxLines();
  }
  
  final int getMaxOffsetForPinChild(View paramView) {
    ViewOffsetHelper viewOffsetHelper = getViewOffsetHelper(paramView);
    LayoutParams layoutParams = (LayoutParams)paramView.getLayoutParams();
    return getHeight() - viewOffsetHelper.getLayoutTop() - paramView.getHeight() - layoutParams.bottomMargin;
  }
  
  int getScrimAlpha() {
    return this.scrimAlpha;
  }
  
  public long getScrimAnimationDuration() {
    return this.scrimAnimationDuration;
  }
  
  public int getScrimVisibleHeightTrigger() {
    int i = this.scrimVisibleHeightTrigger;
    if (i >= 0)
      return i + this.topInsetApplied + this.extraMultilineTitleHeight + this.extraMultilineSubtitleHeight + this.extraHeightForTitles; 
    WindowInsetsCompat windowInsetsCompat = this.lastInsets;
    if (windowInsetsCompat != null) {
      i = windowInsetsCompat.getSystemWindowInsetTop();
    } else {
      i = 0;
    } 
    int j = getMinimumHeight();
    return (j > 0) ? Math.min(j * 2 + i, getHeight()) : (getHeight() / 3);
  }
  
  public Drawable getStatusBarScrim() {
    return this.statusBarScrim;
  }
  
  public CharSequence getSubtitle() {
    CharSequence charSequence;
    if (this.collapsingTitleEnabled) {
      charSequence = this.collapsingSubtitleHelper.getText();
    } else {
      charSequence = null;
    } 
    return charSequence;
  }
  
  public CharSequence getTitle() {
    CharSequence charSequence;
    if (this.collapsingTitleEnabled) {
      charSequence = this.collapsingTitleHelper.getText();
    } else {
      charSequence = null;
    } 
    return charSequence;
  }
  
  public int getTitleCollapseMode() {
    return this.titleCollapseMode;
  }
  
  public TimeInterpolator getTitlePositionInterpolator() {
    return this.collapsingTitleHelper.getPositionInterpolator();
  }
  
  public TextUtils.TruncateAt getTitleTextEllipsize() {
    return this.collapsingTitleHelper.getTitleTextEllipsize();
  }
  
  public boolean isExtraMultilineHeightEnabled() {
    return this.extraMultilineHeightEnabled;
  }
  
  public boolean isForceApplySystemWindowInsetTop() {
    return this.forceApplySystemWindowInsetTop;
  }
  
  public boolean isRtlTextDirectionHeuristicsEnabled() {
    return this.collapsingTitleHelper.isRtlTextDirectionHeuristicsEnabled();
  }
  
  public boolean isTitleEnabled() {
    return this.collapsingTitleEnabled;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    ViewParent viewParent = getParent();
    if (viewParent instanceof AppBarLayout) {
      AppBarLayout appBarLayout = (AppBarLayout)viewParent;
      disableLiftOnScrollIfNeeded(appBarLayout);
      setFitsSystemWindows(appBarLayout.getFitsSystemWindows());
      if (this.onOffsetChangedListener == null)
        this.onOffsetChangedListener = new OffsetUpdateListener(); 
      appBarLayout.addOnOffsetChangedListener(this.onOffsetChangedListener);
      requestApplyInsets();
    } 
  }
  
  protected void onConfigurationChanged(Configuration paramConfiguration) {
    super.onConfigurationChanged(paramConfiguration);
    this.collapsingTitleHelper.maybeUpdateFontWeightAdjustment(paramConfiguration);
    if (this.screenOrientation != paramConfiguration.orientation && this.extraMultilineHeightEnabled && this.collapsingTitleHelper.getExpansionFraction() == 1.0F) {
      ViewParent viewParent = getParent();
      if (viewParent instanceof AppBarLayout) {
        AppBarLayout appBarLayout = (AppBarLayout)viewParent;
        if (appBarLayout.getPendingAction() == 0)
          appBarLayout.setPendingAction(2); 
      } 
    } 
    this.screenOrientation = paramConfiguration.orientation;
  }
  
  protected void onDetachedFromWindow() {
    ViewParent viewParent = getParent();
    AppBarLayout.OnOffsetChangedListener onOffsetChangedListener = this.onOffsetChangedListener;
    if (onOffsetChangedListener != null && viewParent instanceof AppBarLayout)
      ((AppBarLayout)viewParent).removeOnOffsetChangedListener(onOffsetChangedListener); 
    super.onDetachedFromWindow();
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    WindowInsetsCompat windowInsetsCompat = this.lastInsets;
    boolean bool = false;
    if (windowInsetsCompat != null) {
      int k = windowInsetsCompat.getSystemWindowInsetTop();
      int j = getChildCount();
      for (byte b1 = 0; b1 < j; b1++) {
        View view = getChildAt(b1);
        if (!view.getFitsSystemWindows() && view.getTop() < k)
          ViewCompat.offsetTopAndBottom(view, k); 
      } 
    } 
    int i = getChildCount();
    for (byte b = 0; b < i; b++)
      getViewOffsetHelper(getChildAt(b)).onViewLayout(); 
    updateTextBounds(paramInt1, paramInt2, paramInt3, paramInt4, false);
    updateTitleFromToolbarIfNeeded();
    updateScrimVisibility();
    paramInt2 = getChildCount();
    for (paramInt1 = bool; paramInt1 < paramInt2; paramInt1++)
      getViewOffsetHelper(getChildAt(paramInt1)).applyOffsets(); 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    ensureToolbar();
    super.onMeasure(paramInt1, paramInt2);
    int i = View.MeasureSpec.getMode(paramInt2);
    WindowInsetsCompat windowInsetsCompat = this.lastInsets;
    if (windowInsetsCompat != null) {
      paramInt2 = windowInsetsCompat.getSystemWindowInsetTop();
    } else {
      paramInt2 = 0;
    } 
    if ((i == 0 || this.forceApplySystemWindowInsetTop) && paramInt2 > 0) {
      this.topInsetApplied = paramInt2;
      super.onMeasure(paramInt1, View.MeasureSpec.makeMeasureSpec(getMeasuredHeight() + paramInt2, 1073741824));
    } 
    updateTitleFromToolbarIfNeeded();
    if (this.collapsingTitleEnabled && !TextUtils.isEmpty(this.collapsingTitleHelper.getText())) {
      float f1;
      paramInt2 = getMeasuredHeight();
      updateTextBounds(0, 0, getMeasuredWidth(), paramInt2, true);
      float f3 = (this.topInsetApplied + this.expandedMarginTop);
      float f2 = this.collapsingTitleHelper.getExpandedTextFullSingleLineHeight();
      if (TextUtils.isEmpty(this.collapsingSubtitleHelper.getText())) {
        f1 = 0.0F;
      } else {
        f1 = this.expandedTitleSpacing + this.collapsingSubtitleHelper.getExpandedTextFullSingleLineHeight();
      } 
      i = (int)(f3 + f2 + f1 + this.expandedMarginBottom);
      if (i > paramInt2) {
        this.extraHeightForTitles = i - paramInt2;
      } else {
        this.extraHeightForTitles = 0;
      } 
      if (this.extraMultilineHeightEnabled) {
        if (this.collapsingTitleHelper.getExpandedMaxLines() > 1) {
          i = this.collapsingTitleHelper.getExpandedLineCount();
          if (i > 1) {
            this.extraMultilineTitleHeight = Math.round(this.collapsingTitleHelper.getExpandedTextFullSingleLineHeight()) * (i - 1);
          } else {
            this.extraMultilineTitleHeight = 0;
          } 
        } 
        if (this.collapsingSubtitleHelper.getExpandedMaxLines() > 1) {
          i = this.collapsingSubtitleHelper.getExpandedLineCount();
          if (i > 1) {
            this.extraMultilineSubtitleHeight = Math.round(this.collapsingSubtitleHelper.getExpandedTextFullSingleLineHeight()) * (i - 1);
          } else {
            this.extraMultilineSubtitleHeight = 0;
          } 
        } 
      } 
      i = this.extraHeightForTitles;
      int j = this.extraMultilineTitleHeight;
      int k = this.extraMultilineSubtitleHeight;
      if (i + j + k > 0)
        super.onMeasure(paramInt1, View.MeasureSpec.makeMeasureSpec(paramInt2 + i + j + k, 1073741824)); 
    } 
    ViewGroup viewGroup = this.toolbar;
    if (viewGroup != null) {
      View view = this.toolbarDirectChild;
      if (view == null || view == this) {
        setMinimumHeight(getHeightWithMargins((View)viewGroup));
        return;
      } 
      setMinimumHeight(getHeightWithMargins(view));
    } 
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    Drawable drawable = this.contentScrim;
    if (drawable != null)
      updateContentScrimBounds(drawable, paramInt1, paramInt2); 
  }
  
  WindowInsetsCompat onWindowInsetChanged(WindowInsetsCompat paramWindowInsetsCompat) {
    WindowInsetsCompat windowInsetsCompat;
    if (getFitsSystemWindows()) {
      windowInsetsCompat = paramWindowInsetsCompat;
    } else {
      windowInsetsCompat = null;
    } 
    if (!ObjectsCompat.equals(this.lastInsets, windowInsetsCompat)) {
      this.lastInsets = windowInsetsCompat;
      requestLayout();
    } 
    return paramWindowInsetsCompat.consumeSystemWindowInsets();
  }
  
  public void setCollapsedSubtitleTextAppearance(int paramInt) {
    this.collapsingSubtitleHelper.setCollapsedTextAppearance(paramInt);
  }
  
  public void setCollapsedSubtitleTextColor(int paramInt) {
    setCollapsedSubtitleTextColor(ColorStateList.valueOf(paramInt));
  }
  
  public void setCollapsedSubtitleTextColor(ColorStateList paramColorStateList) {
    this.collapsingSubtitleHelper.setCollapsedTextColor(paramColorStateList);
  }
  
  public void setCollapsedSubtitleTextSize(float paramFloat) {
    this.collapsingSubtitleHelper.setCollapsedTextSize(paramFloat);
  }
  
  public void setCollapsedSubtitleTypeface(Typeface paramTypeface) {
    this.collapsingSubtitleHelper.setCollapsedTypeface(paramTypeface);
  }
  
  public void setCollapsedTitleGravity(int paramInt) {
    this.collapsingTitleHelper.setCollapsedTextGravity(paramInt);
    this.collapsingSubtitleHelper.setCollapsedTextGravity(paramInt);
  }
  
  public void setCollapsedTitleTextAppearance(int paramInt) {
    this.collapsingTitleHelper.setCollapsedTextAppearance(paramInt);
  }
  
  public void setCollapsedTitleTextColor(int paramInt) {
    setCollapsedTitleTextColor(ColorStateList.valueOf(paramInt));
  }
  
  public void setCollapsedTitleTextColor(ColorStateList paramColorStateList) {
    this.collapsingTitleHelper.setCollapsedTextColor(paramColorStateList);
  }
  
  public void setCollapsedTitleTextSize(float paramFloat) {
    this.collapsingTitleHelper.setCollapsedTextSize(paramFloat);
  }
  
  public void setCollapsedTitleTypeface(Typeface paramTypeface) {
    this.collapsingTitleHelper.setCollapsedTypeface(paramTypeface);
  }
  
  public void setContentScrim(Drawable paramDrawable) {
    Drawable drawable = this.contentScrim;
    if (drawable != paramDrawable) {
      Drawable drawable1 = null;
      if (drawable != null)
        drawable.setCallback(null); 
      if (paramDrawable != null)
        drawable1 = paramDrawable.mutate(); 
      this.contentScrim = drawable1;
      if (drawable1 != null) {
        updateContentScrimBounds(drawable1, getWidth(), getHeight());
        this.contentScrim.setCallback((Drawable.Callback)this);
        this.contentScrim.setAlpha(this.scrimAlpha);
      } 
      postInvalidateOnAnimation();
    } 
  }
  
  public void setContentScrimColor(int paramInt) {
    setContentScrim((Drawable)new ColorDrawable(paramInt));
  }
  
  public void setContentScrimResource(int paramInt) {
    setContentScrim(getContext().getDrawable(paramInt));
  }
  
  public void setExpandedSubtitleColor(int paramInt) {
    setExpandedSubtitleTextColor(ColorStateList.valueOf(paramInt));
  }
  
  public void setExpandedSubtitleTextAppearance(int paramInt) {
    this.collapsingSubtitleHelper.setExpandedTextAppearance(paramInt);
  }
  
  public void setExpandedSubtitleTextColor(ColorStateList paramColorStateList) {
    this.collapsingSubtitleHelper.setExpandedTextColor(paramColorStateList);
  }
  
  public void setExpandedSubtitleTextSize(float paramFloat) {
    this.collapsingSubtitleHelper.setExpandedTextSize(paramFloat);
  }
  
  public void setExpandedSubtitleTypeface(Typeface paramTypeface) {
    this.collapsingSubtitleHelper.setExpandedTypeface(paramTypeface);
  }
  
  public void setExpandedTitleColor(int paramInt) {
    setExpandedTitleTextColor(ColorStateList.valueOf(paramInt));
  }
  
  public void setExpandedTitleGravity(int paramInt) {
    this.collapsingTitleHelper.setExpandedTextGravity(paramInt);
    this.collapsingSubtitleHelper.setExpandedTextGravity(paramInt);
  }
  
  public void setExpandedTitleMargin(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.expandedMarginStart = paramInt1;
    this.expandedMarginTop = paramInt2;
    this.expandedMarginEnd = paramInt3;
    this.expandedMarginBottom = paramInt4;
    requestLayout();
  }
  
  public void setExpandedTitleMarginBottom(int paramInt) {
    this.expandedMarginBottom = paramInt;
    requestLayout();
  }
  
  public void setExpandedTitleMarginEnd(int paramInt) {
    this.expandedMarginEnd = paramInt;
    requestLayout();
  }
  
  public void setExpandedTitleMarginStart(int paramInt) {
    this.expandedMarginStart = paramInt;
    requestLayout();
  }
  
  public void setExpandedTitleMarginTop(int paramInt) {
    this.expandedMarginTop = paramInt;
    requestLayout();
  }
  
  public void setExpandedTitleSpacing(int paramInt) {
    this.expandedTitleSpacing = paramInt;
    requestLayout();
  }
  
  public void setExpandedTitleTextAppearance(int paramInt) {
    this.collapsingTitleHelper.setExpandedTextAppearance(paramInt);
  }
  
  public void setExpandedTitleTextColor(ColorStateList paramColorStateList) {
    this.collapsingTitleHelper.setExpandedTextColor(paramColorStateList);
  }
  
  public void setExpandedTitleTextSize(float paramFloat) {
    this.collapsingTitleHelper.setExpandedTextSize(paramFloat);
  }
  
  public void setExpandedTitleTypeface(Typeface paramTypeface) {
    this.collapsingTitleHelper.setExpandedTypeface(paramTypeface);
  }
  
  public void setExtraMultilineHeightEnabled(boolean paramBoolean) {
    this.extraMultilineHeightEnabled = paramBoolean;
  }
  
  public void setForceApplySystemWindowInsetTop(boolean paramBoolean) {
    this.forceApplySystemWindowInsetTop = paramBoolean;
  }
  
  public void setHyphenationFrequency(int paramInt) {
    this.collapsingTitleHelper.setHyphenationFrequency(paramInt);
  }
  
  public void setLineSpacingAdd(float paramFloat) {
    this.collapsingTitleHelper.setLineSpacingAdd(paramFloat);
  }
  
  public void setLineSpacingMultiplier(float paramFloat) {
    this.collapsingTitleHelper.setLineSpacingMultiplier(paramFloat);
  }
  
  public void setMaxLines(int paramInt) {
    this.collapsingTitleHelper.setExpandedMaxLines(paramInt);
    this.collapsingSubtitleHelper.setExpandedMaxLines(paramInt);
  }
  
  public void setRtlTextDirectionHeuristicsEnabled(boolean paramBoolean) {
    this.collapsingTitleHelper.setRtlTextDirectionHeuristicsEnabled(paramBoolean);
  }
  
  void setScrimAlpha(int paramInt) {
    if (paramInt != this.scrimAlpha) {
      if (this.contentScrim != null) {
        ViewGroup viewGroup = this.toolbar;
        if (viewGroup != null)
          viewGroup.postInvalidateOnAnimation(); 
      } 
      this.scrimAlpha = paramInt;
      postInvalidateOnAnimation();
    } 
  }
  
  public void setScrimAnimationDuration(long paramLong) {
    this.scrimAnimationDuration = paramLong;
  }
  
  public void setScrimVisibleHeightTrigger(int paramInt) {
    if (this.scrimVisibleHeightTrigger != paramInt) {
      this.scrimVisibleHeightTrigger = paramInt;
      updateScrimVisibility();
    } 
  }
  
  public void setScrimsShown(boolean paramBoolean) {
    boolean bool;
    if (isLaidOut() && !isInEditMode()) {
      bool = true;
    } else {
      bool = false;
    } 
    setScrimsShown(paramBoolean, bool);
  }
  
  public void setScrimsShown(boolean paramBoolean1, boolean paramBoolean2) {
    if (this.scrimsAreShown != paramBoolean1) {
      char c = 'ÿ';
      if (paramBoolean2) {
        if (!paramBoolean1)
          c = Character.MIN_VALUE; 
        animateScrim(c);
      } else {
        if (!paramBoolean1)
          c = Character.MIN_VALUE; 
        setScrimAlpha(c);
      } 
      this.scrimsAreShown = paramBoolean1;
    } 
  }
  
  public void setStaticLayoutBuilderConfigurer(StaticLayoutBuilderConfigurer paramStaticLayoutBuilderConfigurer) {
    this.collapsingTitleHelper.setStaticLayoutBuilderConfigurer(paramStaticLayoutBuilderConfigurer);
  }
  
  public void setStatusBarScrim(Drawable paramDrawable) {
    Drawable drawable = this.statusBarScrim;
    if (drawable != paramDrawable) {
      Drawable drawable1 = null;
      if (drawable != null)
        drawable.setCallback(null); 
      if (paramDrawable != null)
        drawable1 = paramDrawable.mutate(); 
      this.statusBarScrim = drawable1;
      if (drawable1 != null) {
        boolean bool;
        if (drawable1.isStateful())
          this.statusBarScrim.setState(getDrawableState()); 
        DrawableCompat.setLayoutDirection(this.statusBarScrim, getLayoutDirection());
        paramDrawable = this.statusBarScrim;
        if (getVisibility() == 0) {
          bool = true;
        } else {
          bool = false;
        } 
        paramDrawable.setVisible(bool, false);
        this.statusBarScrim.setCallback((Drawable.Callback)this);
        this.statusBarScrim.setAlpha(this.scrimAlpha);
      } 
      postInvalidateOnAnimation();
    } 
  }
  
  public void setStatusBarScrimColor(int paramInt) {
    setStatusBarScrim((Drawable)new ColorDrawable(paramInt));
  }
  
  public void setStatusBarScrimResource(int paramInt) {
    setStatusBarScrim(getContext().getDrawable(paramInt));
  }
  
  public void setSubtitle(CharSequence paramCharSequence) {
    this.collapsingSubtitleHelper.setText(paramCharSequence);
  }
  
  public void setTitle(CharSequence paramCharSequence) {
    this.collapsingTitleHelper.setText(paramCharSequence);
    updateContentDescriptionFromTitle();
  }
  
  public void setTitleCollapseMode(int paramInt) {
    this.titleCollapseMode = paramInt;
    boolean bool = isTitleCollapseFadeMode();
    this.collapsingTitleHelper.setFadeModeEnabled(bool);
    this.collapsingSubtitleHelper.setFadeModeEnabled(bool);
    ViewParent viewParent = getParent();
    if (viewParent instanceof AppBarLayout)
      disableLiftOnScrollIfNeeded((AppBarLayout)viewParent); 
    if (bool && this.contentScrim == null)
      setContentScrimColor(getDefaultContentScrimColorForTitleCollapseFadeMode()); 
  }
  
  public void setTitleEllipsize(TextUtils.TruncateAt paramTruncateAt) {
    this.collapsingTitleHelper.setTitleTextEllipsize(paramTruncateAt);
  }
  
  public void setTitleEnabled(boolean paramBoolean) {
    if (paramBoolean != this.collapsingTitleEnabled) {
      this.collapsingTitleEnabled = paramBoolean;
      updateContentDescriptionFromTitle();
      updateDummyView();
      requestLayout();
    } 
  }
  
  public void setTitlePositionInterpolator(TimeInterpolator paramTimeInterpolator) {
    this.collapsingTitleHelper.setPositionInterpolator(paramTimeInterpolator);
  }
  
  public void setVisibility(int paramInt) {
    boolean bool;
    super.setVisibility(paramInt);
    if (paramInt == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    Drawable drawable = this.statusBarScrim;
    if (drawable != null && drawable.isVisible() != bool)
      this.statusBarScrim.setVisible(bool, false); 
    drawable = this.contentScrim;
    if (drawable != null && drawable.isVisible() != bool)
      this.contentScrim.setVisible(bool, false); 
  }
  
  final void updateScrimVisibility() {
    if (this.contentScrim != null || this.statusBarScrim != null) {
      boolean bool;
      if (getHeight() + this.currentOffset < getScrimVisibleHeightTrigger()) {
        bool = true;
      } else {
        bool = false;
      } 
      setScrimsShown(bool);
    } 
  }
  
  protected boolean verifyDrawable(Drawable paramDrawable) {
    return (super.verifyDrawable(paramDrawable) || paramDrawable == this.contentScrim || paramDrawable == this.statusBarScrim);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface CollapsedTitleGravityMode {}
  
  public static class LayoutParams extends FrameLayout.LayoutParams {
    public static final int COLLAPSE_MODE_OFF = 0;
    
    public static final int COLLAPSE_MODE_PARALLAX = 2;
    
    public static final int COLLAPSE_MODE_PIN = 1;
    
    private static final float DEFAULT_PARALLAX_MULTIPLIER = 0.5F;
    
    int collapseMode = 0;
    
    float parallaxMult = 0.5F;
    
    public LayoutParams(int param1Int1, int param1Int2) {
      super(param1Int1, param1Int2);
    }
    
    public LayoutParams(int param1Int1, int param1Int2, int param1Int3) {
      super(param1Int1, param1Int2, param1Int3);
    }
    
    public LayoutParams(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
      TypedArray typedArray = param1Context.obtainStyledAttributes(param1AttributeSet, R.styleable.CollapsingToolbarLayout_Layout);
      this.collapseMode = typedArray.getInt(R.styleable.CollapsingToolbarLayout_Layout_layout_collapseMode, 0);
      setParallaxMultiplier(typedArray.getFloat(R.styleable.CollapsingToolbarLayout_Layout_layout_collapseParallaxMultiplier, 0.5F));
      typedArray.recycle();
    }
    
    public LayoutParams(ViewGroup.LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
    }
    
    public LayoutParams(ViewGroup.MarginLayoutParams param1MarginLayoutParams) {
      super(param1MarginLayoutParams);
    }
    
    public LayoutParams(FrameLayout.LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
    }
    
    public LayoutParams(LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
      this.collapseMode = param1LayoutParams.collapseMode;
      this.parallaxMult = param1LayoutParams.parallaxMult;
    }
    
    public int getCollapseMode() {
      return this.collapseMode;
    }
    
    public float getParallaxMultiplier() {
      return this.parallaxMult;
    }
    
    public void setCollapseMode(int param1Int) {
      this.collapseMode = param1Int;
    }
    
    public void setParallaxMultiplier(float param1Float) {
      this.parallaxMult = param1Float;
    }
  }
  
  private class OffsetUpdateListener implements AppBarLayout.OnOffsetChangedListener {
    final CollapsingToolbarLayout this$0;
    
    public void onOffsetChanged(AppBarLayout param1AppBarLayout, int param1Int) {
      CollapsingToolbarLayout.this.currentOffset = param1Int;
      if (CollapsingToolbarLayout.this.lastInsets != null) {
        i = CollapsingToolbarLayout.this.lastInsets.getSystemWindowInsetTop();
      } else {
        i = 0;
      } 
      int k = CollapsingToolbarLayout.this.getChildCount();
      int j;
      for (j = 0; j < k; j++) {
        View view = CollapsingToolbarLayout.this.getChildAt(j);
        CollapsingToolbarLayout.LayoutParams layoutParams = (CollapsingToolbarLayout.LayoutParams)view.getLayoutParams();
        ViewOffsetHelper viewOffsetHelper = CollapsingToolbarLayout.getViewOffsetHelper(view);
        int n = layoutParams.collapseMode;
        if (n != 1) {
          if (n == 2)
            viewOffsetHelper.setTopAndBottomOffset(Math.round(-param1Int * layoutParams.parallaxMult)); 
        } else {
          viewOffsetHelper.setTopAndBottomOffset(MathUtils.clamp(-param1Int, 0, CollapsingToolbarLayout.this.getMaxOffsetForPinChild(view)));
        } 
      } 
      CollapsingToolbarLayout.this.updateScrimVisibility();
      if (CollapsingToolbarLayout.this.statusBarScrim != null && i)
        CollapsingToolbarLayout.this.postInvalidateOnAnimation(); 
      j = CollapsingToolbarLayout.this.getHeight();
      int i = j - CollapsingToolbarLayout.this.getMinimumHeight() - i;
      int m = CollapsingToolbarLayout.this.getScrimVisibleHeightTrigger();
      k = CollapsingToolbarLayout.this.currentOffset + i;
      float f2 = Math.abs(param1Int);
      float f1 = i;
      f2 /= f1;
      CollapsingTextHelper collapsingTextHelper = CollapsingToolbarLayout.this.collapsingTitleHelper;
      f1 = (j - m) / f1;
      collapsingTextHelper.setFadeModeStartFraction(Math.min(1.0F, f1));
      CollapsingToolbarLayout.this.collapsingTitleHelper.setCurrentOffsetY(k);
      CollapsingToolbarLayout.this.collapsingTitleHelper.setExpansionFraction(f2);
      CollapsingToolbarLayout.this.collapsingSubtitleHelper.setFadeModeStartFraction(Math.min(1.0F, f1));
      CollapsingToolbarLayout.this.collapsingSubtitleHelper.setCurrentOffsetY(k);
      CollapsingToolbarLayout.this.collapsingSubtitleHelper.setExpansionFraction(f2);
    }
  }
  
  public static interface StaticLayoutBuilderConfigurer extends com.google.android.material.internal.StaticLayoutBuilderConfigurer {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface TitleCollapseMode {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\appbar\CollapsingToolbarLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */