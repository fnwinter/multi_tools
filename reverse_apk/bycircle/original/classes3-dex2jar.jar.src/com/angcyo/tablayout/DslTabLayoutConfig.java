package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000l\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\020\b\n\002\030\002\n\002\b\003\n\002\020\007\n\002\b\006\n\002\030\002\n\002\030\002\n\002\b\007\n\002\020 \n\002\b\003\n\002\030\002\n\002\b\013\n\002\020\013\n\002\b\033\n\002\030\002\n\002\b'\n\002\020\002\n\002\b\022\n\002\030\002\n\000\n\002\030\002\n\002\b\006\b\026\030\0002\0020\001B\r\022\006\020\002\032\0020\003¢\006\002\020\004J*\020o\032\0020p2\b\020q\032\004\030\0010\0242\006\020r\032\0020\0072\006\020s\032\0020\0072\006\020t\032\0020\fH\026J*\020u\032\0020p2\b\020q\032\004\030\0010\0242\006\020r\032\0020\0072\006\020s\032\0020\0072\006\020t\032\0020\fH\026J*\020v\032\0020p2\b\020q\032\004\030\0010\0242\006\020w\032\0020\f2\006\020x\032\0020\f2\006\020t\032\0020\fH\026J*\020y\032\0020p2\b\020q\032\004\030\0010 2\006\020z\032\0020\f2\006\020{\032\0020\f2\006\020t\032\0020\fH\026J\032\020|\032\0020p2\b\020q\032\004\030\0010\0242\006\020}\032\0020\007H\026J\031\020~\032\0020p2\006\020\032\0020 2\007\020\001\032\0020,H\026J!\020\001\032\0020p2\b\020\001\032\0030\0012\f\b\002\020\001\032\005\030\0010\001H\026J!\020\001\032\0020p2\006\020\n\032\0020\0072\006\020\013\032\0020\0072\006\020\r\032\0020\fH\026J%\020\001\032\0020p2\t\020\001\032\004\030\0010\0242\007\020\001\032\0020\0242\006\020\r\032\0020\fH\026J\"\020\001\032\0020p2\006\020\025\032\0020\0242\006\020\026\032\0020\0072\007\020\001\032\0020,H\026R_\020\005\032G\022\023\022\0210\007¢\006\f\b\b\022\b\b\t\022\004\b\b(\n\022\023\022\0210\007¢\006\f\b\b\022\b\b\t\022\004\b\b(\013\022\023\022\0210\f¢\006\f\b\b\022\b\b\t\022\004\b\b(\r\022\004\022\0020\0070\006X\016¢\006\016\n\000\032\004\b\016\020\017\"\004\b\020\020\021RL\020\022\0324\022\023\022\0210\024¢\006\f\b\b\022\b\b\t\022\004\b\b(\025\022\023\022\0210\007¢\006\f\b\b\022\b\b\t\022\004\b\b(\026\022\006\022\004\030\0010\0240\023X\016¢\006\016\n\000\032\004\b\027\020\030\"\004\b\031\020\032RT\020\033\032<\022\023\022\0210\024¢\006\f\b\b\022\b\b\t\022\004\b\b(\025\022\023\022\0210\007¢\006\f\b\b\022\b\b\t\022\004\b\b(\026\022\016\022\f\022\006\022\004\030\0010\024\030\0010\0340\023X\016¢\006\016\n\000\032\004\b\035\020\030\"\004\b\036\020\032RL\020\037\0324\022\023\022\0210\024¢\006\f\b\b\022\b\b\t\022\004\b\b(\025\022\023\022\0210\007¢\006\f\b\b\022\b\b\t\022\004\b\b(\026\022\006\022\004\030\0010 0\023X\016¢\006\016\n\000\032\004\b!\020\030\"\004\b\"\020\032RT\020#\032<\022\023\022\0210\024¢\006\f\b\b\022\b\b\t\022\004\b\b(\025\022\023\022\0210\007¢\006\f\b\b\022\b\b\t\022\004\b\b(\026\022\016\022\f\022\006\022\004\030\0010 \030\0010\0340\023X\016¢\006\016\n\000\032\004\b$\020\030\"\004\b%\020\032R\032\020&\032\0020\007X\016¢\006\016\n\000\032\004\b'\020(\"\004\b)\020*R$\020-\032\0020,2\006\020+\032\0020,@FX\016¢\006\016\n\000\032\004\b.\020/\"\004\b0\0201R\032\0202\032\0020,X\016¢\006\016\n\000\032\004\b3\020/\"\004\b4\0201R\032\0205\032\0020,X\016¢\006\016\n\000\032\004\b6\020/\"\004\b7\0201R\032\0208\032\0020,X\016¢\006\016\n\000\032\004\b9\020/\"\004\b:\0201R\032\020;\032\0020,X\016¢\006\016\n\000\032\004\b<\020/\"\004\b=\0201R\032\020>\032\0020,X\016¢\006\016\n\000\032\004\b?\020/\"\004\b@\0201R\032\020A\032\0020,X\016¢\006\016\n\000\032\004\bB\020/\"\004\bC\0201R$\020D\032\0020,2\006\020+\032\0020,@FX\016¢\006\016\n\000\032\004\bE\020/\"\004\bF\0201R\032\020G\032\0020HX\016¢\006\016\n\000\032\004\bI\020J\"\004\bK\020LR\034\020M\032\0020\0078FX\016¢\006\016\n\000\032\004\bN\020(\"\004\bO\020*R\034\020P\032\0020\0078FX\016¢\006\016\n\000\032\004\bQ\020(\"\004\bR\020*R\036\020S\032\0020\0078\006@\006X\016¢\006\016\n\000\032\004\bT\020(\"\004\bU\020*R\021\020\002\032\0020\003¢\006\b\n\000\032\004\bV\020WR\032\020X\032\0020\fX\016¢\006\016\n\000\032\004\bY\020Z\"\004\b[\020\\R\032\020]\032\0020\fX\016¢\006\016\n\000\032\004\b^\020Z\"\004\b_\020\\R\032\020`\032\0020\007X\016¢\006\016\n\000\032\004\ba\020(\"\004\bb\020*R\032\020c\032\0020\fX\016¢\006\016\n\000\032\004\bd\020Z\"\004\be\020\\R\032\020f\032\0020\fX\016¢\006\016\n\000\032\004\bg\020Z\"\004\bh\020\\R\036\020i\032\0020\0078\006@\006X\016¢\006\016\n\000\032\004\bj\020(\"\004\bk\020*R\032\020l\032\0020,X\016¢\006\016\n\000\032\004\bm\020/\"\004\bn\0201¨\006\001"}, d2 = {"Lcom/angcyo/tablayout/DslTabLayoutConfig;", "Lcom/angcyo/tablayout/DslSelectorConfig;", "tabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "(Lcom/angcyo/tablayout/DslTabLayout;)V", "onGetGradientIndicatorColor", "Lkotlin/Function3;", "", "Lkotlin/ParameterName;", "name", "fromIndex", "toIndex", "", "positionOffset", "getOnGetGradientIndicatorColor", "()Lkotlin/jvm/functions/Function3;", "setOnGetGradientIndicatorColor", "(Lkotlin/jvm/functions/Function3;)V", "onGetIcoStyleView", "Lkotlin/Function2;", "Landroid/view/View;", "itemView", "index", "getOnGetIcoStyleView", "()Lkotlin/jvm/functions/Function2;", "setOnGetIcoStyleView", "(Lkotlin/jvm/functions/Function2;)V", "onGetIcoStyleViewList", "", "getOnGetIcoStyleViewList", "setOnGetIcoStyleViewList", "onGetTextStyleView", "Landroid/widget/TextView;", "getOnGetTextStyleView", "setOnGetTextStyleView", "onGetTextStyleViewList", "getOnGetTextStyleViewList", "setOnGetTextStyleViewList", "tabDeselectColor", "getTabDeselectColor", "()I", "setTabDeselectColor", "(I)V", "value", "", "tabEnableGradientColor", "getTabEnableGradientColor", "()Z", "setTabEnableGradientColor", "(Z)V", "tabEnableGradientScale", "getTabEnableGradientScale", "setTabEnableGradientScale", "tabEnableGradientTextSize", "getTabEnableGradientTextSize", "setTabEnableGradientTextSize", "tabEnableIcoColor", "getTabEnableIcoColor", "setTabEnableIcoColor", "tabEnableIcoGradientColor", "getTabEnableIcoGradientColor", "setTabEnableIcoGradientColor", "tabEnableIndicatorGradientColor", "getTabEnableIndicatorGradientColor", "setTabEnableIndicatorGradientColor", "tabEnableTextBold", "getTabEnableTextBold", "setTabEnableTextBold", "tabEnableTextColor", "getTabEnableTextColor", "setTabEnableTextColor", "tabGradientCallback", "Lcom/angcyo/tablayout/TabGradientCallback;", "getTabGradientCallback", "()Lcom/angcyo/tablayout/TabGradientCallback;", "setTabGradientCallback", "(Lcom/angcyo/tablayout/TabGradientCallback;)V", "tabIcoDeselectColor", "getTabIcoDeselectColor", "setTabIcoDeselectColor", "tabIcoSelectColor", "getTabIcoSelectColor", "setTabIcoSelectColor", "tabIconViewId", "getTabIconViewId", "setTabIconViewId", "getTabLayout", "()Lcom/angcyo/tablayout/DslTabLayout;", "tabMaxScale", "getTabMaxScale", "()F", "setTabMaxScale", "(F)V", "tabMinScale", "getTabMinScale", "setTabMinScale", "tabSelectColor", "getTabSelectColor", "setTabSelectColor", "tabTextMaxSize", "getTabTextMaxSize", "setTabTextMaxSize", "tabTextMinSize", "getTabTextMinSize", "setTabTextMinSize", "tabTextViewId", "getTabTextViewId", "setTabTextViewId", "tabUseTypefaceBold", "getTabUseTypefaceBold", "setTabUseTypefaceBold", "_gradientColor", "", "view", "startColor", "endColor", "percent", "_gradientIcoColor", "_gradientScale", "startScale", "endScale", "_gradientTextSize", "startTextSize", "endTextSize", "_updateIcoColor", "color", "_updateTextStyle", "textView", "select", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "onPageIndexScrolled", "onPageViewScrolled", "fromView", "toView", "onUpdateItemStyle", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabLayoutConfig extends DslSelectorConfig {
  private Function3<? super Integer, ? super Integer, ? super Float, Integer> onGetGradientIndicatorColor;
  
  private Function2<? super View, ? super Integer, ? extends View> onGetIcoStyleView;
  
  private Function2<? super View, ? super Integer, ? extends List<? extends View>> onGetIcoStyleViewList;
  
  private Function2<? super View, ? super Integer, ? extends TextView> onGetTextStyleView;
  
  private Function2<? super View, ? super Integer, ? extends List<? extends TextView>> onGetTextStyleViewList;
  
  private int tabDeselectColor;
  
  private boolean tabEnableGradientColor;
  
  private boolean tabEnableGradientScale;
  
  private boolean tabEnableGradientTextSize;
  
  private boolean tabEnableIcoColor;
  
  private boolean tabEnableIcoGradientColor;
  
  private boolean tabEnableIndicatorGradientColor;
  
  private boolean tabEnableTextBold;
  
  private boolean tabEnableTextColor;
  
  private TabGradientCallback tabGradientCallback;
  
  private int tabIcoDeselectColor;
  
  private int tabIcoSelectColor;
  
  private int tabIconViewId;
  
  private final DslTabLayout tabLayout;
  
  private float tabMaxScale;
  
  private float tabMinScale;
  
  private int tabSelectColor;
  
  private float tabTextMaxSize;
  
  private float tabTextMinSize;
  
  private int tabTextViewId;
  
  private boolean tabUseTypefaceBold;
  
  public DslTabLayoutConfig(DslTabLayout paramDslTabLayout) {
    this.tabLayout = paramDslTabLayout;
    this.tabEnableTextColor = true;
    this.tabSelectColor = -1;
    this.tabDeselectColor = Color.parseColor("#999999");
    this.tabEnableIcoColor = true;
    this.tabIcoSelectColor = -2;
    this.tabIcoDeselectColor = -2;
    this.tabMinScale = 0.8F;
    this.tabMaxScale = 1.2F;
    this.tabEnableGradientTextSize = true;
    this.tabTextMinSize = -1.0F;
    this.tabTextMaxSize = -1.0F;
    this.tabGradientCallback = new TabGradientCallback();
    this.tabTextViewId = -1;
    this.tabIconViewId = -1;
    this.onGetTextStyleView = new DslTabLayoutConfig$onGetTextStyleView$1();
    this.onGetTextStyleViewList = DslTabLayoutConfig$onGetTextStyleViewList$1.INSTANCE;
    this.onGetIcoStyleView = new DslTabLayoutConfig$onGetIcoStyleView$1();
    this.onGetIcoStyleViewList = DslTabLayoutConfig$onGetIcoStyleViewList$1.INSTANCE;
    this.onGetGradientIndicatorColor = new DslTabLayoutConfig$onGetGradientIndicatorColor$1();
    setOnStyleItemView(new Function3<View, Integer, Boolean, Unit>() {
          final DslTabLayoutConfig this$0;
          
          public final void invoke(View param1View, int param1Int, boolean param1Boolean) {
            Intrinsics.checkNotNullParameter(param1View, "itemView");
            DslTabLayoutConfig.this.onUpdateItemStyle(param1View, param1Int, param1Boolean);
          }
        });
    setOnSelectIndexChange((Function4)new Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit>() {
          final DslTabLayoutConfig this$0;
          
          public final void invoke(int param1Int, List<Integer> param1List, boolean param1Boolean1, boolean param1Boolean2) {
            Intrinsics.checkNotNullParameter(param1List, "selectIndexList");
            int i = ((Number)CollectionsKt.last(param1List)).intValue();
            ViewPagerDelegate viewPagerDelegate = DslTabLayoutConfig.this.getTabLayout().get_viewPagerDelegate();
            if (viewPagerDelegate != null)
              viewPagerDelegate.onSetCurrentItem(param1Int, i, param1Boolean1, param1Boolean2); 
          }
        });
  }
  
  public void _gradientColor(View paramView, int paramInt1, int paramInt2, float paramFloat) {
    this.tabGradientCallback.onGradientColor(paramView, paramInt1, paramInt2, paramFloat);
  }
  
  public void _gradientIcoColor(View paramView, int paramInt1, int paramInt2, float paramFloat) {
    this.tabGradientCallback.onGradientIcoColor(paramView, paramInt1, paramInt2, paramFloat);
  }
  
  public void _gradientScale(View paramView, float paramFloat1, float paramFloat2, float paramFloat3) {
    this.tabGradientCallback.onGradientScale(paramView, paramFloat1, paramFloat2, paramFloat3);
  }
  
  public void _gradientTextSize(TextView paramTextView, float paramFloat1, float paramFloat2, float paramFloat3) {
    this.tabGradientCallback.onGradientTextSize(paramTextView, paramFloat1, paramFloat2, paramFloat3);
  }
  
  public void _updateIcoColor(View paramView, int paramInt) {
    this.tabGradientCallback.onUpdateIcoColor(paramView, paramInt);
  }
  
  public void _updateTextStyle(TextView paramTextView, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramTextView, "textView");
    TextPaint textPaint = paramTextView.getPaint();
    if (textPaint != null)
      if (this.tabEnableTextBold && paramBoolean) {
        if (this.tabUseTypefaceBold) {
          textPaint.setTypeface(Typeface.defaultFromStyle(1));
        } else {
          textPaint.setFlags(textPaint.getFlags() | 0x20);
          textPaint.setFakeBoldText(true);
        } 
      } else if (this.tabUseTypefaceBold) {
        textPaint.setTypeface(Typeface.defaultFromStyle(0));
      } else {
        textPaint.setFlags(textPaint.getFlags() & 0xFFFFFFDF);
        textPaint.setFakeBoldText(false);
      }  
    if (this.tabEnableTextColor) {
      int i;
      if (paramBoolean) {
        i = this.tabSelectColor;
      } else {
        i = this.tabDeselectColor;
      } 
      paramTextView.setTextColor(i);
    } 
    float f = this.tabTextMaxSize;
    if (f > 0.0F || this.tabTextMinSize > 0.0F) {
      f = Math.min(this.tabTextMinSize, f);
      float f1 = Math.max(this.tabTextMinSize, this.tabTextMaxSize);
      if (paramBoolean)
        f = f1; 
      paramTextView.setTextSize(0, f);
    } 
  }
  
  public final Function3<Integer, Integer, Float, Integer> getOnGetGradientIndicatorColor() {
    return (Function3)this.onGetGradientIndicatorColor;
  }
  
  public final Function2<View, Integer, View> getOnGetIcoStyleView() {
    return (Function2)this.onGetIcoStyleView;
  }
  
  public final Function2<View, Integer, List<View>> getOnGetIcoStyleViewList() {
    return (Function2)this.onGetIcoStyleViewList;
  }
  
  public final Function2<View, Integer, TextView> getOnGetTextStyleView() {
    return (Function2)this.onGetTextStyleView;
  }
  
  public final Function2<View, Integer, List<TextView>> getOnGetTextStyleViewList() {
    return (Function2)this.onGetTextStyleViewList;
  }
  
  public final int getTabDeselectColor() {
    return this.tabDeselectColor;
  }
  
  public final boolean getTabEnableGradientColor() {
    return this.tabEnableGradientColor;
  }
  
  public final boolean getTabEnableGradientScale() {
    return this.tabEnableGradientScale;
  }
  
  public final boolean getTabEnableGradientTextSize() {
    return this.tabEnableGradientTextSize;
  }
  
  public final boolean getTabEnableIcoColor() {
    return this.tabEnableIcoColor;
  }
  
  public final boolean getTabEnableIcoGradientColor() {
    return this.tabEnableIcoGradientColor;
  }
  
  public final boolean getTabEnableIndicatorGradientColor() {
    return this.tabEnableIndicatorGradientColor;
  }
  
  public final boolean getTabEnableTextBold() {
    return this.tabEnableTextBold;
  }
  
  public final boolean getTabEnableTextColor() {
    return this.tabEnableTextColor;
  }
  
  public final TabGradientCallback getTabGradientCallback() {
    return this.tabGradientCallback;
  }
  
  public final int getTabIcoDeselectColor() {
    int j = this.tabIcoDeselectColor;
    int i = j;
    if (j == -2)
      i = this.tabDeselectColor; 
    return i;
  }
  
  public final int getTabIcoSelectColor() {
    int j = this.tabIcoSelectColor;
    int i = j;
    if (j == -2)
      i = this.tabSelectColor; 
    return i;
  }
  
  public final int getTabIconViewId() {
    return this.tabIconViewId;
  }
  
  public final DslTabLayout getTabLayout() {
    return this.tabLayout;
  }
  
  public final float getTabMaxScale() {
    return this.tabMaxScale;
  }
  
  public final float getTabMinScale() {
    return this.tabMinScale;
  }
  
  public final int getTabSelectColor() {
    return this.tabSelectColor;
  }
  
  public final float getTabTextMaxSize() {
    return this.tabTextMaxSize;
  }
  
  public final float getTabTextMinSize() {
    return this.tabTextMinSize;
  }
  
  public final int getTabTextViewId() {
    return this.tabTextViewId;
  }
  
  public final boolean getTabUseTypefaceBold() {
    return this.tabUseTypefaceBold;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    this.tabSelectColor = typedArray.getColor(R.styleable.DslTabLayout_tab_select_color, this.tabSelectColor);
    this.tabDeselectColor = typedArray.getColor(R.styleable.DslTabLayout_tab_deselect_color, this.tabDeselectColor);
    this.tabIcoSelectColor = typedArray.getColor(R.styleable.DslTabLayout_tab_ico_select_color, -2);
    this.tabIcoDeselectColor = typedArray.getColor(R.styleable.DslTabLayout_tab_ico_deselect_color, -2);
    setTabEnableTextColor(typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_text_color, this.tabEnableTextColor));
    this.tabEnableIndicatorGradientColor = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_indicator_gradient_color, this.tabEnableIndicatorGradientColor);
    setTabEnableGradientColor(typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_gradient_color, this.tabEnableGradientColor));
    this.tabEnableIcoColor = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_ico_color, this.tabEnableIcoColor);
    this.tabEnableIcoGradientColor = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_ico_gradient_color, this.tabEnableIcoGradientColor);
    this.tabEnableTextBold = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_text_bold, this.tabEnableTextBold);
    this.tabUseTypefaceBold = typedArray.getBoolean(R.styleable.DslTabLayout_tab_use_typeface_bold, this.tabUseTypefaceBold);
    this.tabEnableGradientScale = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_gradient_scale, this.tabEnableGradientScale);
    this.tabMinScale = typedArray.getFloat(R.styleable.DslTabLayout_tab_min_scale, this.tabMinScale);
    this.tabMaxScale = typedArray.getFloat(R.styleable.DslTabLayout_tab_max_scale, this.tabMaxScale);
    this.tabEnableGradientTextSize = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_gradient_text_size, this.tabEnableGradientTextSize);
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_text_min_size))
      this.tabTextMinSize = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_text_min_size, (int)this.tabTextMinSize); 
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_text_max_size))
      this.tabTextMaxSize = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_text_max_size, (int)this.tabTextMaxSize); 
    this.tabTextViewId = typedArray.getResourceId(R.styleable.DslTabLayout_tab_text_view_id, this.tabTextViewId);
    this.tabIconViewId = typedArray.getResourceId(R.styleable.DslTabLayout_tab_icon_view_id, this.tabIconViewId);
    typedArray.recycle();
  }
  
  public void onPageIndexScrolled(int paramInt1, int paramInt2, float paramFloat) {}
  
  public void onPageViewScrolled(View paramView1, View paramView2, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramView2, "toView");
    if (!Intrinsics.areEqual(paramView1, paramView2)) {
      int j = this.tabLayout.getTabIndicator().getCurrentIndex();
      int i = this.tabLayout.getTabIndicator().get_targetIndex();
      if (this.tabEnableIndicatorGradientColor) {
        int m = ((Number)this.onGetGradientIndicatorColor.invoke(Integer.valueOf(j), Integer.valueOf(j), Float.valueOf(0.0F))).intValue();
        int k = ((Number)this.onGetGradientIndicatorColor.invoke(Integer.valueOf(j), Integer.valueOf(i), Float.valueOf(paramFloat))).intValue();
        this.tabLayout.getTabIndicator().setIndicatorColor(LibExKt.evaluateColor(paramFloat, m, k));
      } 
      if (this.tabEnableGradientColor) {
        if (paramView1 != null)
          _gradientColor((View)this.onGetTextStyleView.invoke(paramView1, Integer.valueOf(j)), this.tabSelectColor, this.tabDeselectColor, paramFloat); 
        _gradientColor((View)this.onGetTextStyleView.invoke(paramView2, Integer.valueOf(i)), this.tabDeselectColor, this.tabSelectColor, paramFloat);
      } 
      if (this.tabEnableIcoGradientColor) {
        if (paramView1 != null)
          _gradientIcoColor((View)this.onGetIcoStyleView.invoke(paramView1, Integer.valueOf(j)), getTabIcoSelectColor(), getTabIcoDeselectColor(), paramFloat); 
        _gradientIcoColor((View)this.onGetIcoStyleView.invoke(paramView2, Integer.valueOf(i)), getTabIcoDeselectColor(), getTabIcoSelectColor(), paramFloat);
      } 
      if (this.tabEnableGradientScale) {
        _gradientScale(paramView1, this.tabMaxScale, this.tabMinScale, paramFloat);
        _gradientScale(paramView2, this.tabMinScale, this.tabMaxScale, paramFloat);
      } 
      if (this.tabEnableGradientTextSize) {
        float f = this.tabTextMaxSize;
        if (f > 0.0F) {
          float f1 = this.tabTextMinSize;
          if (f1 > 0.0F && f1 != f) {
            if (paramView1 != null) {
              TextView textView = (TextView)this.onGetTextStyleView.invoke(paramView1, Integer.valueOf(j));
            } else {
              paramView1 = null;
            } 
            _gradientTextSize((TextView)paramView1, this.tabTextMaxSize, this.tabTextMinSize, paramFloat);
            _gradientTextSize((TextView)this.onGetTextStyleView.invoke(paramView2, Integer.valueOf(i)), this.tabTextMinSize, this.tabTextMaxSize, paramFloat);
            if (i == CollectionsKt.getLastIndex(this.tabLayout.getDslSelector().getVisibleViewList()) || i == 0)
              this.tabLayout._scrollToTarget(i, false); 
          } 
        } 
      } 
    } 
  }
  
  public void onUpdateItemStyle(View paramView, int paramInt, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramView, "itemView");
    TextView textView = (TextView)this.onGetTextStyleView.invoke(paramView, Integer.valueOf(paramInt));
    if (textView != null)
      _updateTextStyle(textView, paramBoolean); 
    List list = (List)this.onGetTextStyleViewList.invoke(paramView, Integer.valueOf(paramInt));
    if (list != null)
      for (TextView textView1 : list) {
        if (textView1 != null)
          _updateTextStyle(textView1, paramBoolean); 
      }  
    if (this.tabEnableIcoColor) {
      View view = (View)this.onGetIcoStyleView.invoke(paramView, Integer.valueOf(paramInt));
      if (view != null) {
        int i;
        if (paramBoolean) {
          i = getTabIcoSelectColor();
        } else {
          i = getTabIcoDeselectColor();
        } 
        _updateIcoColor(view, i);
      } 
      List list1 = (List)this.onGetIcoStyleViewList.invoke(paramView, Integer.valueOf(paramInt));
      if (list1 != null)
        for (View view1 : list1) {
          if (view1 != null) {
            int i;
            if (paramBoolean) {
              i = getTabIcoSelectColor();
            } else {
              i = getTabIcoDeselectColor();
            } 
            _updateIcoColor(view1, i);
          } 
        }  
    } 
    if (this.tabEnableGradientScale) {
      float f;
      if (paramBoolean) {
        f = this.tabMaxScale;
      } else {
        f = this.tabMinScale;
      } 
      paramView.setScaleX(f);
      if (paramBoolean) {
        f = this.tabMaxScale;
      } else {
        f = this.tabMinScale;
      } 
      paramView.setScaleY(f);
    } 
    if (this.tabLayout.getDrawBorder()) {
      DslTabBorder dslTabBorder = this.tabLayout.getTabBorder();
      if (dslTabBorder != null)
        dslTabBorder.updateItemBackground(this.tabLayout, paramView, paramInt, paramBoolean); 
    } 
  }
  
  public final void setOnGetGradientIndicatorColor(Function3<? super Integer, ? super Integer, ? super Float, Integer> paramFunction3) {
    Intrinsics.checkNotNullParameter(paramFunction3, "<set-?>");
    this.onGetGradientIndicatorColor = paramFunction3;
  }
  
  public final void setOnGetIcoStyleView(Function2<? super View, ? super Integer, ? extends View> paramFunction2) {
    Intrinsics.checkNotNullParameter(paramFunction2, "<set-?>");
    this.onGetIcoStyleView = paramFunction2;
  }
  
  public final void setOnGetIcoStyleViewList(Function2<? super View, ? super Integer, ? extends List<? extends View>> paramFunction2) {
    Intrinsics.checkNotNullParameter(paramFunction2, "<set-?>");
    this.onGetIcoStyleViewList = paramFunction2;
  }
  
  public final void setOnGetTextStyleView(Function2<? super View, ? super Integer, ? extends TextView> paramFunction2) {
    Intrinsics.checkNotNullParameter(paramFunction2, "<set-?>");
    this.onGetTextStyleView = paramFunction2;
  }
  
  public final void setOnGetTextStyleViewList(Function2<? super View, ? super Integer, ? extends List<? extends TextView>> paramFunction2) {
    Intrinsics.checkNotNullParameter(paramFunction2, "<set-?>");
    this.onGetTextStyleViewList = paramFunction2;
  }
  
  public final void setTabDeselectColor(int paramInt) {
    this.tabDeselectColor = paramInt;
  }
  
  public final void setTabEnableGradientColor(boolean paramBoolean) {
    this.tabEnableGradientColor = paramBoolean;
    if (paramBoolean)
      this.tabEnableIcoGradientColor = true; 
  }
  
  public final void setTabEnableGradientScale(boolean paramBoolean) {
    this.tabEnableGradientScale = paramBoolean;
  }
  
  public final void setTabEnableGradientTextSize(boolean paramBoolean) {
    this.tabEnableGradientTextSize = paramBoolean;
  }
  
  public final void setTabEnableIcoColor(boolean paramBoolean) {
    this.tabEnableIcoColor = paramBoolean;
  }
  
  public final void setTabEnableIcoGradientColor(boolean paramBoolean) {
    this.tabEnableIcoGradientColor = paramBoolean;
  }
  
  public final void setTabEnableIndicatorGradientColor(boolean paramBoolean) {
    this.tabEnableIndicatorGradientColor = paramBoolean;
  }
  
  public final void setTabEnableTextBold(boolean paramBoolean) {
    this.tabEnableTextBold = paramBoolean;
  }
  
  public final void setTabEnableTextColor(boolean paramBoolean) {
    this.tabEnableTextColor = paramBoolean;
    if (paramBoolean)
      this.tabEnableIcoColor = true; 
  }
  
  public final void setTabGradientCallback(TabGradientCallback paramTabGradientCallback) {
    Intrinsics.checkNotNullParameter(paramTabGradientCallback, "<set-?>");
    this.tabGradientCallback = paramTabGradientCallback;
  }
  
  public final void setTabIcoDeselectColor(int paramInt) {
    this.tabIcoDeselectColor = paramInt;
  }
  
  public final void setTabIcoSelectColor(int paramInt) {
    this.tabIcoSelectColor = paramInt;
  }
  
  public final void setTabIconViewId(int paramInt) {
    this.tabIconViewId = paramInt;
  }
  
  public final void setTabMaxScale(float paramFloat) {
    this.tabMaxScale = paramFloat;
  }
  
  public final void setTabMinScale(float paramFloat) {
    this.tabMinScale = paramFloat;
  }
  
  public final void setTabSelectColor(int paramInt) {
    this.tabSelectColor = paramInt;
  }
  
  public final void setTabTextMaxSize(float paramFloat) {
    this.tabTextMaxSize = paramFloat;
  }
  
  public final void setTabTextMinSize(float paramFloat) {
    this.tabTextMinSize = paramFloat;
  }
  
  public final void setTabTextViewId(int paramInt) {
    this.tabTextViewId = paramInt;
  }
  
  public final void setTabUseTypefaceBold(boolean paramBoolean) {
    this.tabUseTypefaceBold = paramBoolean;
  }
  
  @Metadata(d1 = {"\000\022\n\000\n\002\020\b\n\002\b\003\n\002\020\007\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0012\006\020\003\032\0020\0012\006\020\004\032\0020\005H\n¢\006\004\b\006\020\007"}, d2 = {"<anonymous>", "", "fromIndex", "toIndex", "positionOffset", "", "invoke", "(IIF)Ljava/lang/Integer;"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayoutConfig$onGetGradientIndicatorColor$1 extends Lambda implements Function3<Integer, Integer, Float, Integer> {
    final DslTabLayoutConfig this$0;
    
    DslTabLayoutConfig$onGetGradientIndicatorColor$1() {
      super(3);
    }
    
    public final Integer invoke(int param1Int1, int param1Int2, float param1Float) {
      return Integer.valueOf(DslTabLayoutConfig.this.getTabLayout().getTabIndicator().getIndicatorColor());
    }
  }
  
  @Metadata(d1 = {"\000\020\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\020\000\032\004\030\0010\0012\006\020\002\032\0020\0012\006\020\003\032\0020\004H\n¢\006\002\b\005"}, d2 = {"<anonymous>", "Landroid/view/View;", "itemView", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayoutConfig$onGetIcoStyleView$1 extends Lambda implements Function2<View, Integer, View> {
    final DslTabLayoutConfig this$0;
    
    DslTabLayoutConfig$onGetIcoStyleView$1() {
      super(2);
    }
    
    public final View invoke(View param1View, int param1Int) {
      // Byte code:
      //   0: aload_1
      //   1: ldc 'itemView'
      //   3: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
      //   6: aload_0
      //   7: getfield this$0 : Lcom/angcyo/tablayout/DslTabLayoutConfig;
      //   10: invokevirtual getTabIconViewId : ()I
      //   13: iconst_m1
      //   14: if_icmpne -> 275
      //   17: aload_0
      //   18: getfield this$0 : Lcom/angcyo/tablayout/DslTabLayoutConfig;
      //   21: invokevirtual getTabLayout : ()Lcom/angcyo/tablayout/DslTabLayout;
      //   24: invokevirtual getTabIndicator : ()Lcom/angcyo/tablayout/DslTabIndicator;
      //   27: invokevirtual getIndicatorContentIndex : ()I
      //   30: iconst_m1
      //   31: if_icmpeq -> 61
      //   34: aload_1
      //   35: aload_0
      //   36: getfield this$0 : Lcom/angcyo/tablayout/DslTabLayoutConfig;
      //   39: invokevirtual getTabLayout : ()Lcom/angcyo/tablayout/DslTabLayout;
      //   42: invokevirtual getTabIndicator : ()Lcom/angcyo/tablayout/DslTabIndicator;
      //   45: invokevirtual getIndicatorContentIndex : ()I
      //   48: invokestatic getChildOrNull : (Landroid/view/View;I)Landroid/view/View;
      //   51: astore #4
      //   53: aload #4
      //   55: ifnull -> 61
      //   58: goto -> 64
      //   61: aload_1
      //   62: astore #4
      //   64: aload #4
      //   66: astore_3
      //   67: aload_0
      //   68: getfield this$0 : Lcom/angcyo/tablayout/DslTabLayoutConfig;
      //   71: invokevirtual getTabLayout : ()Lcom/angcyo/tablayout/DslTabLayout;
      //   74: invokevirtual getTabIndicator : ()Lcom/angcyo/tablayout/DslTabIndicator;
      //   77: invokevirtual getIndicatorContentId : ()I
      //   80: iconst_m1
      //   81: if_icmpeq -> 114
      //   84: aload_1
      //   85: aload_0
      //   86: getfield this$0 : Lcom/angcyo/tablayout/DslTabLayoutConfig;
      //   89: invokevirtual getTabLayout : ()Lcom/angcyo/tablayout/DslTabLayout;
      //   92: invokevirtual getTabIndicator : ()Lcom/angcyo/tablayout/DslTabIndicator;
      //   95: invokevirtual getIndicatorContentId : ()I
      //   98: invokevirtual findViewById : (I)Landroid/view/View;
      //   101: astore #5
      //   103: aload #4
      //   105: astore_3
      //   106: aload #5
      //   108: ifnull -> 114
      //   111: aload #5
      //   113: astore_3
      //   114: aload_1
      //   115: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   118: astore #5
      //   120: aload_3
      //   121: astore #4
      //   123: aload #5
      //   125: instanceof com/angcyo/tablayout/DslTabLayout$LayoutParams
      //   128: ifeq -> 288
      //   131: aload #5
      //   133: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
      //   136: astore #6
      //   138: aload_3
      //   139: astore #4
      //   141: aload #6
      //   143: invokevirtual getIndicatorContentIndex : ()I
      //   146: iconst_m1
      //   147: if_icmpeq -> 171
      //   150: aload_3
      //   151: astore #4
      //   153: aload_1
      //   154: instanceof android/view/ViewGroup
      //   157: ifeq -> 171
      //   160: aload_1
      //   161: aload #6
      //   163: invokevirtual getIndicatorContentIndex : ()I
      //   166: invokestatic getChildOrNull : (Landroid/view/View;I)Landroid/view/View;
      //   169: astore #4
      //   171: aload #4
      //   173: astore_3
      //   174: aload #6
      //   176: invokevirtual getIndicatorContentId : ()I
      //   179: iconst_m1
      //   180: if_icmpeq -> 205
      //   183: aload_1
      //   184: aload #6
      //   186: invokevirtual getIndicatorContentId : ()I
      //   189: invokevirtual findViewById : (I)Landroid/view/View;
      //   192: astore #5
      //   194: aload #4
      //   196: astore_3
      //   197: aload #5
      //   199: ifnull -> 205
      //   202: aload #5
      //   204: astore_3
      //   205: aload_3
      //   206: astore #5
      //   208: aload #6
      //   210: invokevirtual getContentIconViewIndex : ()I
      //   213: iconst_m1
      //   214: if_icmpeq -> 238
      //   217: aload_3
      //   218: astore #5
      //   220: aload_1
      //   221: instanceof android/view/ViewGroup
      //   224: ifeq -> 238
      //   227: aload_1
      //   228: aload #6
      //   230: invokevirtual getContentIconViewIndex : ()I
      //   233: invokestatic getChildOrNull : (Landroid/view/View;I)Landroid/view/View;
      //   236: astore #5
      //   238: aload #5
      //   240: astore #4
      //   242: aload #6
      //   244: invokevirtual getContentIconViewId : ()I
      //   247: iconst_m1
      //   248: if_icmpeq -> 288
      //   251: aload_1
      //   252: aload #6
      //   254: invokevirtual getContentIconViewId : ()I
      //   257: invokevirtual findViewById : (I)Landroid/view/View;
      //   260: astore_1
      //   261: aload #5
      //   263: astore #4
      //   265: aload_1
      //   266: ifnull -> 288
      //   269: aload_1
      //   270: astore #4
      //   272: goto -> 288
      //   275: aload_1
      //   276: aload_0
      //   277: getfield this$0 : Lcom/angcyo/tablayout/DslTabLayoutConfig;
      //   280: invokevirtual getTabIconViewId : ()I
      //   283: invokevirtual findViewById : (I)Landroid/view/View;
      //   286: astore #4
      //   288: aload #4
      //   290: areturn
    }
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\020\001\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\004\030\0010\0012\006\020\002\032\0020\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroid/view/View;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayoutConfig$onGetIcoStyleViewList$1 extends Lambda implements Function2 {
    public static final DslTabLayoutConfig$onGetIcoStyleViewList$1 INSTANCE = new DslTabLayoutConfig$onGetIcoStyleViewList$1();
    
    DslTabLayoutConfig$onGetIcoStyleViewList$1() {
      super(2);
    }
    
    public final Void invoke(View param1View, int param1Int) {
      Intrinsics.checkNotNullParameter(param1View, "<anonymous parameter 0>");
      return null;
    }
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\004\030\0010\0012\006\020\002\032\0020\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "Landroid/widget/TextView;", "itemView", "Landroid/view/View;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayoutConfig$onGetTextStyleView$1 extends Lambda implements Function2<View, Integer, TextView> {
    final DslTabLayoutConfig this$0;
    
    DslTabLayoutConfig$onGetTextStyleView$1() {
      super(2);
    }
    
    public final TextView invoke(View param1View, int param1Int) {
      TextView textView;
      Intrinsics.checkNotNullParameter(param1View, "itemView");
      if (DslTabLayoutConfig.this.getTabTextViewId() == -1) {
        if (param1View instanceof TextView) {
          view1 = param1View;
        } else {
          view1 = null;
        } 
        View view2 = view1;
        if (DslTabLayoutConfig.this.getTabLayout().getTabIndicator().getIndicatorContentIndex() != -1) {
          View view = LibExKt.getChildOrNull(param1View, DslTabLayoutConfig.this.getTabLayout().getTabIndicator().getIndicatorContentIndex());
          view2 = view1;
          if (view != null) {
            view2 = view1;
            if (view instanceof TextView)
              view2 = view; 
          } 
        } 
        View view1 = view2;
        if (DslTabLayoutConfig.this.getTabLayout().getTabIndicator().getIndicatorContentId() != -1) {
          View view = param1View.findViewById(DslTabLayoutConfig.this.getTabLayout().getTabIndicator().getIndicatorContentId());
          view1 = view2;
          if (view != null) {
            view1 = view2;
            if (view instanceof TextView)
              view1 = view; 
          } 
        } 
        ViewGroup.LayoutParams layoutParams = param1View.getLayoutParams();
        view2 = view1;
        if (layoutParams instanceof DslTabLayout.LayoutParams) {
          DslTabLayout.LayoutParams layoutParams1 = (DslTabLayout.LayoutParams)layoutParams;
          view2 = view1;
          if (layoutParams1.getIndicatorContentIndex() != -1) {
            view2 = view1;
            if (param1View instanceof ViewGroup) {
              View view3 = LibExKt.getChildOrNull(param1View, layoutParams1.getIndicatorContentIndex());
              view2 = view1;
              if (view3 != null) {
                view2 = view1;
                if (view3 instanceof TextView)
                  view2 = view3; 
              } 
            } 
          } 
          view1 = view2;
          if (layoutParams1.getIndicatorContentId() != -1) {
            View view3 = param1View.findViewById(layoutParams1.getIndicatorContentId());
            view1 = view2;
            if (view3 != null) {
              view1 = view2;
              if (view3 instanceof TextView)
                view1 = view3; 
            } 
          } 
          View view = view1;
          if (layoutParams1.getContentTextViewIndex() != -1) {
            view = view1;
            if (param1View instanceof ViewGroup) {
              view2 = LibExKt.getChildOrNull(param1View, layoutParams1.getContentTextViewIndex());
              view = view1;
              if (view2 != null) {
                view = view1;
                if (view2 instanceof TextView)
                  view = view2; 
              } 
            } 
          } 
          view2 = view;
          if (layoutParams1.getContentTextViewId() != -1) {
            param1View = param1View.findViewById(layoutParams1.getContentTextViewId());
            view2 = view;
            if (param1View != null) {
              view2 = view;
              if (param1View instanceof TextView)
                view2 = param1View; 
            } 
          } 
        } 
        textView = (TextView)view2;
      } else {
        textView = (TextView)textView.findViewById(DslTabLayoutConfig.this.getTabTextViewId());
      } 
      return textView;
    }
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\020\001\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\004\030\0010\0012\006\020\002\032\0020\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroid/view/View;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayoutConfig$onGetTextStyleViewList$1 extends Lambda implements Function2 {
    public static final DslTabLayoutConfig$onGetTextStyleViewList$1 INSTANCE = new DslTabLayoutConfig$onGetTextStyleViewList$1();
    
    DslTabLayoutConfig$onGetTextStyleViewList$1() {
      super(2);
    }
    
    public final Void invoke(View param1View, int param1Int) {
      Intrinsics.checkNotNullParameter(param1View, "<anonymous parameter 0>");
      return null;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabLayoutConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */