package com.angcyo.tablayout;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.OverScroller;
import android.widget.TextView;
import androidx.core.view.GestureDetectorCompat;
import androidx.core.view.ViewCompat;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.IntRange;

@Metadata(d1 = {"\000\002\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\005\n\002\030\002\n\002\b\021\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\006\n\002\030\002\n\002\b\f\n\002\030\002\n\002\b\003\n\002\020\013\n\002\b\021\n\002\030\002\n\002\b\021\n\002\030\002\n\002\b\037\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\020\n\002\020%\n\002\b\002\n\002\030\002\n\002\b\006\n\002\030\002\n\002\b\007\n\002\030\002\n\002\b\b\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\006\n\002\020\t\n\002\b\004\n\002\030\002\n\002\b\006\n\002\020\002\n\002\b\006\n\002\020\007\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\022\n\002\030\002\n\002\b\n\n\002\030\002\n\002\b\n\n\002\030\002\n\002\b\036\n\002\020\016\n\002\b\006\n\002\030\002\n\002\b\002\b\026\030\0002\0020\001:\002·\002B\031\022\006\020\002\032\0020\003\022\n\b\002\020\004\032\004\030\0010\005¢\006\002\020\006J\032\020Ñ\001\032\0030Ò\0012\007\020Ó\001\032\0020\b2\007\020Ô\001\032\0020\bJ\007\020Õ\001\032\0020\bJ\007\020Ö\001\032\0020\bJ\b\020×\001\032\0030Ò\001J\022\020Ø\001\032\0030Ò\0012\b\020\001\032\0030Ù\001J\032\020Ú\001\032\0030Ò\0012\007\020\001\032\0020\b2\007\020Û\001\032\0020BJ\n\020Ü\001\032\0030Ò\001H\026J(\020Ý\001\032\0030Ò\0012\036\b\002\020Þ\001\032\027\022\005\022\0030Ë\001\022\005\022\0030Ò\0010ß\001¢\006\003\bà\001J\024\020á\001\032\0030Ò\0012\b\020â\001\032\0030ã\001H\026J&\020ä\001\032\0020B2\b\020â\001\032\0030ã\0012\007\020\001\032\0020>2\b\020å\001\032\0030Æ\001H\024J\n\020æ\001\032\0030ç\001H\024J\025\020è\001\032\0030ç\0012\t\020é\001\032\004\030\0010\005H\026J\026\020è\001\032\0030ç\0012\n\020ê\001\032\005\030\0010ç\001H\024J\021\020ë\001\032\0030\0012\007\020\001\032\0020\bJ\007\020ì\001\032\0020BJ5\020í\001\032\0030Ò\0012\007\020î\001\032\0020B2\007\020ï\001\032\0020\b2\007\020ð\001\032\0020\b2\007\020ñ\001\032\0020\b2\007\020ò\001\032\0020\bJ5\020ó\001\032\0030Ò\0012\007\020î\001\032\0020B2\007\020ï\001\032\0020\b2\007\020ð\001\032\0020\b2\007\020ñ\001\032\0020\b2\007\020ò\001\032\0020\bJ\032\020ô\001\032\0030Ò\0012\007\020õ\001\032\0020\b2\007\020ö\001\032\0020\bJ\032\020÷\001\032\0030Ò\0012\007\020õ\001\032\0020\b2\007\020ö\001\032\0020\bJ\001\020ø\001\032\0030Ò\0012\036\b\002\020Þ\001\032\027\022\005\022\0030Ë\001\022\005\022\0030Ò\0010ß\001¢\006\003\bà\0012o\020ù\001\032j\022\026\022\0240\b¢\006\017\b\001\022\n\b\001\022\005\b\b(Ó\001\022\026\022\0240\b¢\006\017\b\001\022\n\b\001\022\005\b\b(Ô\001\022\026\022\0240B¢\006\017\b\001\022\n\b\001\022\005\b\b(û\001\022\026\022\0240B¢\006\017\b\001\022\n\b\001\022\005\b\b(ü\001\022\005\022\0030Ò\0010ú\001J\n\020ý\001\032\0030Ò\001H\024J\n\020þ\001\032\0030Ò\001H\024J\024\020ÿ\001\032\0030Ò\0012\b\020â\001\032\0030ã\001H\024J\n\020\002\032\0030Ò\001H\024J\024\020\002\032\0030Ò\0012\b\020\002\032\0030Ù\001H\026J\023\020\002\032\0020B2\b\020\002\032\0030\002H\026J7\020\002\032\0030Ò\0012\007\020î\001\032\0020B2\007\020ï\001\032\0020\b2\007\020ð\001\032\0020\b2\007\020ñ\001\032\0020\b2\007\020ò\001\032\0020\bH\024J\034\020\002\032\0030Ò\0012\007\020õ\001\032\0020\b2\007\020ö\001\032\0020\bH\024J\021\020\002\032\0030Ò\0012\007\020\002\032\0020\bJ$\020\002\032\0030Ò\0012\007\020\002\032\0020\b2\b\020\002\032\0030Ù\0012\007\020\002\032\0020\bJ\021\020\002\032\0030Ò\0012\007\020\002\032\0020\bJ\026\020\002\032\0030Ò\0012\n\020\002\032\005\030\0010\002H\024J\023\020\002\032\0030Ò\0012\007\020\002\032\0020\bH\026J\f\020\002\032\005\030\0010\002H\024J\023\020\002\032\0020B2\b\020\002\032\0030Ù\001H\026J.\020\002\032\0030Ò\0012\007\020\002\032\0020\b2\007\020\002\032\0020\b2\007\020\002\032\0020\b2\007\020\002\032\0020\bH\024J\023\020\002\032\0020B2\b\020\002\032\0030\002H\026J\025\020\002\032\0030Ò\0012\t\020\001\032\004\030\0010>H\026J\025\020\002\032\0030Ò\0012\t\020\001\032\004\030\0010>H\026J\b\020\002\032\0030Ò\001J\034\020 \002\032\0030Ò\0012\007\020¡\002\032\0020\b2\007\020¢\002\032\0020\bH\026J'\020£\002\032\0030Ò\0012\007\020\001\032\0020\b2\t\b\002\020¤\002\032\0020B2\t\b\002\020ü\001\032\0020BJ4\020Ï\001\032\0030Ò\0012\n\b\002\020Þ\001\032\0030Ë\0012\036\b\002\020¥\002\032\027\022\005\022\0030Ë\001\022\005\022\0030Ò\0010ß\001¢\006\003\bà\001J\021\020¦\002\032\0030Ò\0012\007\020§\002\032\00201J#\020¨\002\032\0030Ò\0012\007\020\002\032\0020\b2\007\020©\002\032\0020\b2\007\020ª\002\032\0020\bJ\021\020«\002\032\0030Ò\0012\007\020¬\002\032\0020\bJ\024\020­\002\032\0030Ò\0012\n\020®\002\032\005\030\0010¯\002J/\020°\002\032\0030Ò\0012\007\020\001\032\0020\b2\034\020Þ\001\032\027\022\005\022\0030\001\022\005\022\0030Ò\0010ß\001¢\006\003\bà\001J\035\020°\002\032\0030Ò\0012\007\020\001\032\0020\b2\n\020±\002\032\005\030\0010¯\002J\n\020²\002\032\0030Ò\001H\026J\023\020³\002\032\0020B2\b\020´\002\032\0030¨\001H\024J\036\020µ\002\032\0030Ò\001*\0030ã\0012\017\020ù\001\032\n\022\005\022\0030Ò\0010¶\002R\032\020\007\032\0020\bX\016¢\006\016\n\000\032\004\b\t\020\n\"\004\b\013\020\fR\033\020\r\032\0020\0168FX\002¢\006\f\n\004\b\021\020\022\032\004\b\017\020\020R\032\020\023\032\0020\bX\016¢\006\016\n\000\032\004\b\024\020\n\"\004\b\025\020\fR\032\020\026\032\0020\bX\016¢\006\016\n\000\032\004\b\027\020\n\"\004\b\030\020\fR\032\020\031\032\0020\bX\016¢\006\016\n\000\032\004\b\032\020\n\"\004\b\033\020\fR\032\020\034\032\0020\bX\016¢\006\016\n\000\032\004\b\035\020\n\"\004\b\036\020\fR\033\020\037\032\0020 8FX\002¢\006\f\n\004\b#\020\022\032\004\b!\020\"R\033\020$\032\0020%8FX\002¢\006\f\n\004\b(\020\022\032\004\b&\020'R\021\020)\032\0020*¢\006\b\n\000\032\004\b+\020,R\032\020-\032\0020\bX\016¢\006\016\n\000\032\004\b.\020\n\"\004\b/\020\fR\034\0200\032\004\030\00101X\016¢\006\016\n\000\032\004\b2\0203\"\004\b4\0205R\032\0206\032\0020\bX\016¢\006\016\n\000\032\004\b7\020\n\"\004\b8\020\fR\023\020\004\032\004\030\0010\005¢\006\b\n\000\032\004\b9\020:R\021\020;\032\0020\b8F¢\006\006\032\004\b<\020\nR\023\020=\032\004\030\0010>8F¢\006\006\032\004\b?\020@R\032\020A\032\0020BX\016¢\006\016\n\000\032\004\bC\020D\"\004\bE\020FR\032\020G\032\0020BX\016¢\006\016\n\000\032\004\bH\020D\"\004\bI\020FR\032\020J\032\0020BX\016¢\006\016\n\000\032\004\bK\020D\"\004\bL\020FR\032\020M\032\0020BX\016¢\006\016\n\000\032\004\bN\020D\"\004\bO\020FR\032\020P\032\0020BX\016¢\006\016\n\000\032\004\bQ\020D\"\004\bR\020FR\033\020S\032\0020T8FX\002¢\006\f\n\004\bW\020\022\032\004\bU\020VR\021\020X\032\0020B8F¢\006\006\032\004\bX\020DR\032\020Y\032\0020BX\016¢\006\016\n\000\032\004\bY\020D\"\004\bZ\020FR\021\020[\032\0020B8F¢\006\006\032\004\b[\020DR\032\020\\\032\0020BX\016¢\006\016\n\000\032\004\b]\020D\"\004\b^\020FR\032\020_\032\0020\bX\016¢\006\016\n\000\032\004\b`\020\n\"\004\ba\020\fR\032\020b\032\0020BX\016¢\006\016\n\000\032\004\bc\020D\"\004\bd\020FR\034\020e\032\004\030\0010fX\016¢\006\016\n\000\032\004\bg\020h\"\004\bi\020jR\032\020k\032\0020BX\016¢\006\016\n\000\032\004\bl\020D\"\004\bm\020FR\032\020n\032\0020\bX\016¢\006\016\n\000\032\004\bo\020\n\"\004\bp\020\fR\032\020q\032\0020BX\016¢\006\016\n\000\032\004\br\020D\"\004\bs\020FR\032\020t\032\0020BX\016¢\006\016\n\000\032\004\bu\020D\"\004\bv\020FR\021\020w\032\0020\b8F¢\006\006\032\004\bx\020\nR\021\020y\032\0020\b8F¢\006\006\032\004\bz\020\nR\021\020{\032\0020\b8F¢\006\006\032\004\b|\020\nR\021\020}\032\0020\b8F¢\006\006\032\004\b~\020\nR\022\020\032\0020\b8F¢\006\007\032\005\b\001\020\nR\023\020\001\032\0020\b8F¢\006\007\032\005\b\001\020\nR\023\020\001\032\0020B8F¢\006\007\032\005\b\001\020DRr\020\001\032U\022\026\022\0240>¢\006\017\b\001\022\n\b\001\022\005\b\b(\001\022\027\022\0250\001¢\006\017\b\001\022\n\b\001\022\005\b\b(\001\022\026\022\0240\b¢\006\017\b\001\022\n\b\001\022\005\b\b(\001\022\007\022\005\030\0010\0010\001X\016¢\006\022\n\000\032\006\b\001\020\001\"\006\b\001\020\001R\035\020\001\032\0020\bX\016¢\006\020\n\000\032\005\b\001\020\n\"\005\b\001\020\fR\035\020\001\032\0020\bX\016¢\006\020\n\000\032\005\b\001\020\n\"\005\b\001\020\fR0\020\001\032\005\030\0010\0012\n\020\001\032\005\030\0010\001@FX\016¢\006\022\n\000\032\006\b\001\020\001\"\006\b\001\020\001R\"\020\001\032\020\022\004\022\0020\b\022\005\022\0030\0010\001¢\006\n\n\000\032\006\b\001\020 \001R0\020¢\001\032\005\030\0010¡\0012\n\020\001\032\005\030\0010¡\001@FX\016¢\006\022\n\000\032\006\b£\001\020¤\001\"\006\b¥\001\020¦\001R\"\020§\001\032\005\030\0010¨\001X\016¢\006\022\n\000\032\006\b©\001\020ª\001\"\006\b«\001\020¬\001R\035\020­\001\032\0020\bX\016¢\006\020\n\000\032\005\b®\001\020\n\"\005\b¯\001\020\fR0\020±\001\032\005\030\0010°\0012\n\020\001\032\005\030\0010°\001@FX\016¢\006\022\n\000\032\006\b²\001\020³\001\"\006\b´\001\020µ\001R\035\020¶\001\032\0020BX\016¢\006\020\n\000\032\005\b·\001\020D\"\005\b¸\001\020FR0\020º\001\032\005\030\0010¹\0012\n\020\001\032\005\030\0010¹\001@FX\016¢\006\022\n\000\032\006\b»\001\020¼\001\"\006\b½\001\020¾\001R,\020À\001\032\0030¿\0012\b\020\001\032\0030¿\001@FX\016¢\006\022\n\000\032\006\bÁ\001\020Â\001\"\006\bÃ\001\020Ä\001R \020Å\001\032\0030Æ\001X\016¢\006\022\n\000\032\006\bÇ\001\020È\001\"\006\bÉ\001\020Ê\001R0\020Ì\001\032\005\030\0010Ë\0012\n\020\001\032\005\030\0010Ë\001@FX\016¢\006\022\n\000\032\006\bÍ\001\020Î\001\"\006\bÏ\001\020Ð\001¨\006¸\002"}, d2 = {"Lcom/angcyo/tablayout/DslTabLayout;", "Landroid/view/ViewGroup;", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "_childAllWidthSum", "", "get_childAllWidthSum", "()I", "set_childAllWidthSum", "(I)V", "_gestureDetector", "Landroidx/core/view/GestureDetectorCompat;", "get_gestureDetector", "()Landroidx/core/view/GestureDetectorCompat;", "_gestureDetector$delegate", "Lkotlin/Lazy;", "_layoutDirection", "get_layoutDirection", "set_layoutDirection", "_maxConvexHeight", "get_maxConvexHeight", "set_maxConvexHeight", "_maxFlingVelocity", "get_maxFlingVelocity", "set_maxFlingVelocity", "_minFlingVelocity", "get_minFlingVelocity", "set_minFlingVelocity", "_overScroller", "Landroid/widget/OverScroller;", "get_overScroller", "()Landroid/widget/OverScroller;", "_overScroller$delegate", "_scrollAnimator", "Landroid/animation/ValueAnimator;", "get_scrollAnimator", "()Landroid/animation/ValueAnimator;", "_scrollAnimator$delegate", "_tempRect", "Landroid/graphics/Rect;", "get_tempRect", "()Landroid/graphics/Rect;", "_touchSlop", "get_touchSlop", "set_touchSlop", "_viewPagerDelegate", "Lcom/angcyo/tablayout/ViewPagerDelegate;", "get_viewPagerDelegate", "()Lcom/angcyo/tablayout/ViewPagerDelegate;", "set_viewPagerDelegate", "(Lcom/angcyo/tablayout/ViewPagerDelegate;)V", "_viewPagerScrollState", "get_viewPagerScrollState", "set_viewPagerScrollState", "getAttributeSet", "()Landroid/util/AttributeSet;", "currentItemIndex", "getCurrentItemIndex", "currentItemView", "Landroid/view/View;", "getCurrentItemView", "()Landroid/view/View;", "drawBadge", "", "getDrawBadge", "()Z", "setDrawBadge", "(Z)V", "drawBorder", "getDrawBorder", "setDrawBorder", "drawDivider", "getDrawDivider", "setDrawDivider", "drawHighlight", "getDrawHighlight", "setDrawHighlight", "drawIndicator", "getDrawIndicator", "setDrawIndicator", "dslSelector", "Lcom/angcyo/tablayout/DslSelector;", "getDslSelector", "()Lcom/angcyo/tablayout/DslSelector;", "dslSelector$delegate", "isAnimatorStart", "isFirstLayout", "setFirstLayout", "isLayoutRtl", "itemAutoEquWidth", "getItemAutoEquWidth", "setItemAutoEquWidth", "itemDefaultHeight", "getItemDefaultHeight", "setItemDefaultHeight", "itemEnableSelector", "getItemEnableSelector", "setItemEnableSelector", "itemEquWidthCountRange", "Lkotlin/ranges/IntRange;", "getItemEquWidthCountRange", "()Lkotlin/ranges/IntRange;", "setItemEquWidthCountRange", "(Lkotlin/ranges/IntRange;)V", "itemIsEquWidth", "getItemIsEquWidth", "setItemIsEquWidth", "itemWidth", "getItemWidth", "setItemWidth", "layoutScrollAnim", "getLayoutScrollAnim", "setLayoutScrollAnim", "layoutScrollToTarget", "getLayoutScrollToTarget", "setLayoutScrollToTarget", "maxHeight", "getMaxHeight", "maxScrollX", "getMaxScrollX", "maxScrollY", "getMaxScrollY", "maxWidth", "getMaxWidth", "minScrollX", "getMinScrollX", "minScrollY", "getMinScrollY", "needScroll", "getNeedScroll", "onTabBadgeConfig", "Lkotlin/Function3;", "Lkotlin/ParameterName;", "name", "child", "Lcom/angcyo/tablayout/DslTabBadge;", "tabBadge", "index", "Lcom/angcyo/tablayout/TabBadgeConfig;", "getOnTabBadgeConfig", "()Lkotlin/jvm/functions/Function3;", "setOnTabBadgeConfig", "(Lkotlin/jvm/functions/Function3;)V", "orientation", "getOrientation", "setOrientation", "scrollAnimDuration", "getScrollAnimDuration", "setScrollAnimDuration", "value", "getTabBadge", "()Lcom/angcyo/tablayout/DslTabBadge;", "setTabBadge", "(Lcom/angcyo/tablayout/DslTabBadge;)V", "tabBadgeConfigMap", "", "getTabBadgeConfigMap", "()Ljava/util/Map;", "Lcom/angcyo/tablayout/DslTabBorder;", "tabBorder", "getTabBorder", "()Lcom/angcyo/tablayout/DslTabBorder;", "setTabBorder", "(Lcom/angcyo/tablayout/DslTabBorder;)V", "tabConvexBackgroundDrawable", "Landroid/graphics/drawable/Drawable;", "getTabConvexBackgroundDrawable", "()Landroid/graphics/drawable/Drawable;", "setTabConvexBackgroundDrawable", "(Landroid/graphics/drawable/Drawable;)V", "tabDefaultIndex", "getTabDefaultIndex", "setTabDefaultIndex", "Lcom/angcyo/tablayout/DslTabDivider;", "tabDivider", "getTabDivider", "()Lcom/angcyo/tablayout/DslTabDivider;", "setTabDivider", "(Lcom/angcyo/tablayout/DslTabDivider;)V", "tabEnableSelectorMode", "getTabEnableSelectorMode", "setTabEnableSelectorMode", "Lcom/angcyo/tablayout/DslTabHighlight;", "tabHighlight", "getTabHighlight", "()Lcom/angcyo/tablayout/DslTabHighlight;", "setTabHighlight", "(Lcom/angcyo/tablayout/DslTabHighlight;)V", "Lcom/angcyo/tablayout/DslTabIndicator;", "tabIndicator", "getTabIndicator", "()Lcom/angcyo/tablayout/DslTabIndicator;", "setTabIndicator", "(Lcom/angcyo/tablayout/DslTabIndicator;)V", "tabIndicatorAnimationDuration", "", "getTabIndicatorAnimationDuration", "()J", "setTabIndicatorAnimationDuration", "(J)V", "Lcom/angcyo/tablayout/DslTabLayoutConfig;", "tabLayoutConfig", "getTabLayoutConfig", "()Lcom/angcyo/tablayout/DslTabLayoutConfig;", "setTabLayoutConfig", "(Lcom/angcyo/tablayout/DslTabLayoutConfig;)V", "_animateToItem", "", "fromIndex", "toIndex", "_getViewTargetX", "_getViewTargetY", "_onAnimateEnd", "_onAnimateValue", "", "_scrollToTarget", "scrollAnim", "computeScroll", "configTabLayoutConfig", "config", "Lkotlin/Function1;", "Lkotlin/ExtensionFunctionType;", "draw", "canvas", "Landroid/graphics/Canvas;", "drawChild", "drawingTime", "generateDefaultLayoutParams", "Landroid/view/ViewGroup$LayoutParams;", "generateLayoutParams", "attrs", "p", "getBadgeConfig", "isHorizontal", "layoutHorizontal", "changed", "l", "t", "r", "b", "layoutVertical", "measureHorizontal", "widthMeasureSpec", "heightMeasureSpec", "measureVertical", "observeIndexChange", "action", "Lkotlin/Function4;", "reselect", "fromUser", "onAttachedToWindow", "onDetachedFromWindow", "onDraw", "onFinishInflate", "onFlingChange", "velocity", "onInterceptTouchEvent", "ev", "Landroid/view/MotionEvent;", "onLayout", "onMeasure", "onPageScrollStateChanged", "state", "onPageScrolled", "position", "positionOffset", "positionOffsetPixels", "onPageSelected", "onRestoreInstanceState", "Landroid/os/Parcelable;", "onRtlPropertiesChanged", "layoutDirection", "onSaveInstanceState", "onScrollChange", "distance", "onSizeChanged", "w", "h", "oldw", "oldh", "onTouchEvent", "event", "onViewAdded", "onViewRemoved", "restoreScroll", "scrollTo", "x", "y", "setCurrentItem", "notify", "doIt", "setupViewPager", "viewPagerDelegate", "startFling", "min", "max", "startScroll", "dv", "updateItemEquWidthCountRange", "range", "", "updateTabBadge", "badgeText", "updateTabLayout", "verifyDrawable", "who", "holdLocation", "Lkotlin/Function0;", "LayoutParams", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabLayout extends ViewGroup {
  private int _childAllWidthSum;
  
  private final Lazy _gestureDetector$delegate;
  
  private int _layoutDirection;
  
  private int _maxConvexHeight;
  
  private int _maxFlingVelocity;
  
  private int _minFlingVelocity;
  
  private final Lazy _overScroller$delegate;
  
  private final Lazy _scrollAnimator$delegate;
  
  private final Rect _tempRect;
  
  private int _touchSlop;
  
  private ViewPagerDelegate _viewPagerDelegate;
  
  private int _viewPagerScrollState;
  
  private final AttributeSet attributeSet;
  
  private boolean drawBadge;
  
  private boolean drawBorder;
  
  private boolean drawDivider;
  
  private boolean drawHighlight;
  
  private boolean drawIndicator;
  
  private final Lazy dslSelector$delegate;
  
  private boolean isFirstLayout;
  
  private boolean itemAutoEquWidth;
  
  private int itemDefaultHeight;
  
  private boolean itemEnableSelector;
  
  private IntRange itemEquWidthCountRange;
  
  private boolean itemIsEquWidth;
  
  private int itemWidth;
  
  private boolean layoutScrollAnim;
  
  private boolean layoutScrollToTarget;
  
  private Function3<? super View, ? super DslTabBadge, ? super Integer, TabBadgeConfig> onTabBadgeConfig;
  
  private int orientation;
  
  private int scrollAnimDuration;
  
  private DslTabBadge tabBadge;
  
  private final Map<Integer, TabBadgeConfig> tabBadgeConfigMap;
  
  private DslTabBorder tabBorder;
  
  private Drawable tabConvexBackgroundDrawable;
  
  private int tabDefaultIndex;
  
  private DslTabDivider tabDivider;
  
  private boolean tabEnableSelectorMode;
  
  private DslTabHighlight tabHighlight;
  
  private DslTabIndicator tabIndicator;
  
  private long tabIndicatorAnimationDuration;
  
  private DslTabLayoutConfig tabLayoutConfig;
  
  public DslTabLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    this.attributeSet = paramAttributeSet;
    this.itemDefaultHeight = LibExKt.getDpi((View)this) * 40;
    this.itemEnableSelector = true;
    this.itemWidth = -3;
    this.drawIndicator = true;
    this.tabIndicator = new DslTabIndicator(this);
    this.tabIndicatorAnimationDuration = 240L;
    this.tabBadgeConfigMap = new LinkedHashMap<>();
    this.onTabBadgeConfig = new DslTabLayout$onTabBadgeConfig$1();
    this.scrollAnimDuration = 250;
    this.isFirstLayout = true;
    this._tempRect = new Rect();
    this.dslSelector$delegate = LazyKt.lazy(new DslTabLayout$dslSelector$2());
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    this.itemIsEquWidth = typedArray.getBoolean(R.styleable.DslTabLayout_tab_item_is_equ_width, this.itemIsEquWidth);
    int i = typedArray.getInt(R.styleable.DslTabLayout_tab_item_equ_width_count, -1);
    if (i >= 0)
      this.itemEquWidthCountRange = new IntRange(i, 2147483647); 
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_item_equ_width_count_range))
      updateItemEquWidthCountRange(typedArray.getString(R.styleable.DslTabLayout_tab_item_equ_width_count_range)); 
    this.itemAutoEquWidth = typedArray.getBoolean(R.styleable.DslTabLayout_tab_item_auto_equ_width, this.itemAutoEquWidth);
    this.itemWidth = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_item_width, this.itemWidth);
    this.itemDefaultHeight = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_item_default_height, this.itemDefaultHeight);
    this.tabDefaultIndex = typedArray.getInt(R.styleable.DslTabLayout_tab_default_index, this.tabDefaultIndex);
    this.drawIndicator = typedArray.getBoolean(R.styleable.DslTabLayout_tab_draw_indicator, this.drawIndicator);
    this.drawDivider = typedArray.getBoolean(R.styleable.DslTabLayout_tab_draw_divider, this.drawDivider);
    this.drawBorder = typedArray.getBoolean(R.styleable.DslTabLayout_tab_draw_border, this.drawBorder);
    this.drawBadge = typedArray.getBoolean(R.styleable.DslTabLayout_tab_draw_badge, this.drawBadge);
    this.drawHighlight = typedArray.getBoolean(R.styleable.DslTabLayout_tab_draw_highlight, this.drawHighlight);
    this.tabEnableSelectorMode = typedArray.getBoolean(R.styleable.DslTabLayout_tab_enable_selector_mode, this.tabEnableSelectorMode);
    this.tabConvexBackgroundDrawable = typedArray.getDrawable(R.styleable.DslTabLayout_tab_convex_background);
    this.orientation = typedArray.getInt(R.styleable.DslTabLayout_tab_orientation, this.orientation);
    this.layoutScrollAnim = typedArray.getBoolean(R.styleable.DslTabLayout_tab_layout_scroll_anim, this.layoutScrollAnim);
    this.scrollAnimDuration = typedArray.getInt(R.styleable.DslTabLayout_tab_scroll_anim_duration, this.scrollAnimDuration);
    if (isInEditMode()) {
      int k = typedArray.getResourceId(R.styleable.DslTabLayout_tab_preview_item_layout_id, -1);
      int j = typedArray.getInt(R.styleable.DslTabLayout_tab_preview_item_count, 3);
      if (k != -1)
        for (i = 0; i < j; i++) {
          View view = LibExKt.inflate(this, k, true);
          if (view instanceof TextView) {
            TextView textView = (TextView)view;
            CharSequence charSequence = textView.getText();
            if (charSequence == null || charSequence.length() == 0) {
              textView.setText("Item " + i);
            } else {
              textView.setText(textView.getText() + '/' + i);
            } 
          } 
        }  
    } 
    typedArray.recycle();
    ViewConfiguration viewConfiguration = ViewConfiguration.get(paramContext);
    this._minFlingVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
    this._maxFlingVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
    if (this.drawIndicator)
      this.tabIndicator.initAttribute(paramContext, this.attributeSet); 
    if (this.drawBorder)
      setTabBorder(new DslTabBorder()); 
    if (this.drawDivider)
      setTabDivider(new DslTabDivider()); 
    if (this.drawBadge)
      setTabBadge(new DslTabBadge()); 
    if (this.drawHighlight)
      setTabHighlight(new DslTabHighlight(this)); 
    setTabLayoutConfig(new DslTabLayoutConfig(this));
    setWillNotDraw(false);
    this._layoutDirection = -1;
    this._overScroller$delegate = LazyKt.lazy(new DslTabLayout$_overScroller$2(paramContext));
    this._gestureDetector$delegate = LazyKt.lazy(new DslTabLayout$_gestureDetector$2(this));
    this._scrollAnimator$delegate = LazyKt.lazy(new DslTabLayout$_scrollAnimator$2());
  }
  
  private static final void measureHorizontal$measureChild(DslTabLayout paramDslTabLayout, Ref.IntRef paramIntRef1, Ref.IntRef paramIntRef2, int paramInt1, int paramInt2, Ref.IntRef paramIntRef3, Ref.IntRef paramIntRef4, View paramView, Integer paramInteger) {
    ViewGroup.LayoutParams layoutParams1 = paramView.getLayoutParams();
    Intrinsics.checkNotNull(layoutParams1, "null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams");
    LayoutParams layoutParams = (LayoutParams)layoutParams1;
    int[] arrayOfInt = LibExKt.calcLayoutWidthHeight((View)paramDslTabLayout, layoutParams.getLayoutWidth(), layoutParams.getLayoutHeight(), paramIntRef1.element, paramIntRef2.element, 0, 0);
    if (paramInt1 == 1073741824) {
      paramInt1 = LibExKt.exactlyMeasure(paramIntRef2.element - paramDslTabLayout.getPaddingTop() - paramDslTabLayout.getPaddingBottom() - layoutParams.topMargin - layoutParams.bottomMargin);
    } else {
      paramInt1 = arrayOfInt[1];
      if (paramInt1 > 0) {
        paramIntRef2.element = paramInt1;
        paramInt1 = LibExKt.exactlyMeasure(paramIntRef2.element);
        paramIntRef2.element += paramDslTabLayout.getPaddingTop() + paramDslTabLayout.getPaddingBottom();
      } else if (layoutParams.height == -1) {
        paramInt1 = LibExKt.exactlyMeasure(paramInt2);
      } else {
        paramInt1 = LibExKt.atmostMeasure(2147483647);
      } 
    } 
    paramInt2 = layoutParams.getLayoutConvexHeight();
    int i = paramIntRef3.element;
    if (paramInteger != null) {
      paramView.measure(paramIntRef3.element, paramInteger.intValue());
    } else {
      paramView.measure(paramIntRef3.element, paramInt1);
    } 
    if (paramInt2 > 0) {
      paramDslTabLayout._maxConvexHeight = Math.max(paramDslTabLayout._maxConvexHeight, paramInt2);
      paramInt1 = LibExKt.exactlyMeasure(paramView.getMeasuredHeight() + paramInt2);
      paramView.measure(paramIntRef3.element, paramInt1);
    } 
    paramIntRef4.element = Math.max(paramIntRef4.element, paramView.getMeasuredHeight());
  }
  
  private static final void measureVertical$measureChild$22(DslTabLayout paramDslTabLayout, Ref.IntRef paramIntRef1, Ref.IntRef paramIntRef2, Ref.BooleanRef paramBooleanRef, Ref.IntRef paramIntRef3, Ref.IntRef paramIntRef4, View paramView) {
    ViewGroup.LayoutParams layoutParams1 = paramView.getLayoutParams();
    Intrinsics.checkNotNull(layoutParams1, "null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams");
    LayoutParams layoutParams = (LayoutParams)layoutParams1;
    layoutParams.setMarginStart(0);
    layoutParams.setMarginEnd(0);
    int j = layoutParams.getLayoutConvexHeight();
    paramDslTabLayout._maxConvexHeight = Math.max(paramDslTabLayout._maxConvexHeight, j);
    int[] arrayOfInt = LibExKt.calcLayoutWidthHeight((View)paramDslTabLayout, layoutParams.getLayoutWidth(), layoutParams.getLayoutHeight(), paramIntRef1.element, paramIntRef2.element, 0, 0);
    paramBooleanRef.element = false;
    if (paramIntRef3.element == -1) {
      int k = arrayOfInt[0];
      if (k > 0) {
        paramIntRef1.element = k;
        paramIntRef3.element = LibExKt.exactlyMeasure(paramIntRef1.element);
        paramIntRef1.element += paramDslTabLayout.getPaddingStart() + paramDslTabLayout.getPaddingEnd();
      } 
    } 
    if (paramIntRef3.element == -1)
      if (layoutParams.width == -1) {
        int k;
        if (paramDslTabLayout.getSuggestedMinimumWidth() > 0) {
          k = paramDslTabLayout.getSuggestedMinimumWidth();
        } else {
          k = paramDslTabLayout.itemDefaultHeight;
        } 
        paramIntRef1.element = k;
        paramIntRef3.element = LibExKt.exactlyMeasure(paramIntRef1.element);
        paramIntRef1.element += paramDslTabLayout.getPaddingStart() + paramDslTabLayout.getPaddingEnd();
      } else {
        paramIntRef3.element = LibExKt.atmostMeasure(paramIntRef1.element);
        paramBooleanRef.element = true;
      }  
    int i = paramIntRef4.element;
    if (j > 0) {
      paramView.measure(View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(paramIntRef3.element) + j, View.MeasureSpec.getMode(paramIntRef3.element)), paramIntRef4.element);
    } else {
      paramView.measure(paramIntRef3.element, paramIntRef4.element);
    } 
    if (paramBooleanRef.element) {
      paramIntRef1.element = paramView.getMeasuredWidth();
      paramIntRef3.element = LibExKt.exactlyMeasure(paramIntRef1.element);
      paramIntRef1.element += paramDslTabLayout.getPaddingStart() + paramDslTabLayout.getPaddingEnd();
    } 
  }
  
  private static final int startFling$velocity(DslTabLayout paramDslTabLayout, int paramInt) {
    if (paramInt > 0) {
      paramInt = LibExKt.clamp(paramInt, paramDslTabLayout._minFlingVelocity, paramDslTabLayout._maxFlingVelocity);
    } else {
      paramInt = LibExKt.clamp(paramInt, -paramDslTabLayout._maxFlingVelocity, -paramDslTabLayout._minFlingVelocity);
    } 
    return paramInt;
  }
  
  public final void _animateToItem(int paramInt1, int paramInt2) {
    if (paramInt2 == paramInt1)
      return; 
    get_scrollAnimator().cancel();
    if (!this.tabIndicator.getIndicatorAnim()) {
      _onAnimateEnd();
      return;
    } 
    if (paramInt1 < 0) {
      this.tabIndicator.setCurrentIndex(paramInt2);
    } else {
      this.tabIndicator.setCurrentIndex(paramInt1);
    } 
    this.tabIndicator.set_targetIndex(paramInt2);
    if (isInEditMode()) {
      this.tabIndicator.setCurrentIndex(paramInt2);
      return;
    } 
    if (this.tabIndicator.getCurrentIndex() == this.tabIndicator.get_targetIndex())
      return; 
    get_scrollAnimator().setFloatValues(new float[] { this.tabIndicator.getPositionOffset(), 1.0F });
    get_scrollAnimator().start();
  }
  
  public final int _getViewTargetX() {
    int i = this.tabIndicator.getIndicatorGravity();
    if (i != 1) {
      if (i != 2) {
        i = getPaddingStart() + LibExKt.getViewDrawWidth((View)this) / 2;
      } else {
        i = getMeasuredWidth() - getPaddingEnd();
      } 
    } else {
      i = getPaddingStart();
    } 
    return i;
  }
  
  public final int _getViewTargetY() {
    int i = this.tabIndicator.getIndicatorGravity();
    if (i != 1) {
      if (i != 2) {
        i = getPaddingTop() + LibExKt.getViewDrawHeight((View)this) / 2;
      } else {
        i = getMeasuredHeight() - getPaddingBottom();
      } 
    } else {
      i = getPaddingTop();
    } 
    return i;
  }
  
  public final void _onAnimateEnd() {
    this.tabIndicator.setCurrentIndex(getDslSelector().getDslSelectIndex());
    DslTabIndicator dslTabIndicator = this.tabIndicator;
    dslTabIndicator.set_targetIndex(dslTabIndicator.getCurrentIndex());
    this.tabIndicator.setPositionOffset(0.0F);
  }
  
  public final void _onAnimateValue(float paramFloat) {
    this.tabIndicator.setPositionOffset(paramFloat);
    DslTabLayoutConfig dslTabLayoutConfig1 = this.tabLayoutConfig;
    if (dslTabLayoutConfig1 != null)
      dslTabLayoutConfig1.onPageIndexScrolled(this.tabIndicator.getCurrentIndex(), this.tabIndicator.get_targetIndex(), paramFloat); 
    DslTabLayoutConfig dslTabLayoutConfig2 = this.tabLayoutConfig;
    if (dslTabLayoutConfig2 != null) {
      List<View> list = getDslSelector().getVisibleViewList();
      View view = (View)CollectionsKt.getOrNull(list, this.tabIndicator.get_targetIndex());
      if (view != null)
        dslTabLayoutConfig2.onPageViewScrolled((View)CollectionsKt.getOrNull(list, this.tabIndicator.getCurrentIndex()), view, paramFloat); 
    } 
  }
  
  public final void _scrollToTarget(int paramInt, boolean paramBoolean) {
    int i;
    if (!getNeedScroll())
      return; 
    View view = (View)CollectionsKt.getOrNull(getDslSelector().getVisibleViewList(), paramInt);
    if (view != null && !ViewCompat.isLaidOut(view))
      return; 
    if (isHorizontal()) {
      i = DslTabIndicator.getChildTargetX$default(this.tabIndicator, paramInt, 0, 2, (Object)null);
      paramInt = _getViewTargetX();
      if (this.tabEnableSelectorMode) {
        i -= getMeasuredWidth() / 2;
        paramInt = getScrollX();
      } else if (isLayoutRtl()) {
        if (i < paramInt) {
          i -= paramInt;
          paramInt = getScrollX();
        } else {
          paramInt = getScrollX();
          paramInt = -paramInt;
        } 
      } else if (i > paramInt) {
        i -= paramInt;
        paramInt = getScrollX();
      } else {
        paramInt = getScrollX();
        paramInt = -paramInt;
      } 
    } else {
      paramInt = DslTabIndicator.getChildTargetY$default(this.tabIndicator, paramInt, 0, 2, (Object)null);
      i = _getViewTargetY();
      if (this.tabEnableSelectorMode) {
        i = paramInt - getMeasuredHeight() / 2;
        paramInt = getScrollY();
      } else if (paramInt > i) {
        i = paramInt - i;
        paramInt = getScrollY();
      } else if (this.tabIndicator.getIndicatorGravity() == 2 && paramInt < i) {
        i = paramInt - i;
        paramInt = getScrollY();
      } else {
        paramInt = getScrollY();
        paramInt = -paramInt;
      } 
    } 
    paramInt = i - paramInt;
    if (isHorizontal()) {
      if (isInEditMode() || !paramBoolean) {
        get_overScroller().abortAnimation();
        scrollBy(paramInt, 0);
        return;
      } 
      startScroll(paramInt);
    } else {
      if (isInEditMode() || !paramBoolean) {
        get_overScroller().abortAnimation();
        scrollBy(0, paramInt);
        return;
      } 
      startScroll(paramInt);
    } 
  }
  
  public void computeScroll() {
    if (get_overScroller().computeScrollOffset()) {
      scrollTo(get_overScroller().getCurrX(), get_overScroller().getCurrY());
      invalidate();
      if (get_overScroller().getCurrX() < getMinScrollX() || get_overScroller().getCurrX() > getMaxScrollX())
        get_overScroller().abortAnimation(); 
    } 
  }
  
  public final void configTabLayoutConfig(Function1<? super DslTabLayoutConfig, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramFunction1, "config");
    if (this.tabLayoutConfig == null)
      setTabLayoutConfig(new DslTabLayoutConfig(this)); 
    DslTabLayoutConfig dslTabLayoutConfig = this.tabLayoutConfig;
    if (dslTabLayoutConfig != null)
      paramFunction1.invoke(dslTabLayoutConfig); 
    getDslSelector().updateStyle();
  }
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    boolean bool = this.drawIndicator;
    byte b = 0;
    if (bool)
      this.tabIndicator.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight()); 
    drawable = this.tabConvexBackgroundDrawable;
    if (drawable != null) {
      if (isHorizontal()) {
        drawable.setBounds(0, this._maxConvexHeight, getRight() - getLeft(), getBottom() - getTop());
      } else {
        drawable.setBounds(0, 0, getMeasuredWidth() - this._maxConvexHeight, getBottom() - getTop());
      } 
      if ((getScrollX() | getScrollY()) == 0) {
        drawable.draw(paramCanvas);
      } else {
        holdLocation(paramCanvas, new DslTabLayout$draw$1$1(drawable, paramCanvas));
      } 
    } 
    super.draw(paramCanvas);
    if (this.drawHighlight) {
      drawable = this.tabHighlight;
      if (drawable != null)
        drawable.draw(paramCanvas); 
    } 
    int i = getDslSelector().getVisibleViewList().size();
    if (this.drawDivider)
      if (isHorizontal()) {
        if (isLayoutRtl()) {
          DslTabDivider dslTabDivider = this.tabDivider;
          if (dslTabDivider != null) {
            int k = dslTabDivider.getPaddingTop() + dslTabDivider.getDividerMarginTop();
            int j = getMeasuredHeight() - dslTabDivider.getPaddingBottom() - dslTabDivider.getDividerMarginBottom();
            Iterator<View> iterator = getDslSelector().getVisibleViewList().iterator();
            for (byte b1 = 0; iterator.hasNext(); b1++) {
              View view = (View)iterator.next();
              if (b1)
                CollectionsKt.throwIndexOverflow(); 
              view = view;
              if (dslTabDivider.haveBeforeDivider(b1, i)) {
                int m = view.getRight() + dslTabDivider.getDividerMarginLeft() + dslTabDivider.getDividerWidth();
                dslTabDivider.setBounds(m - dslTabDivider.getDividerWidth(), k, m, j);
                dslTabDivider.draw(paramCanvas);
              } 
              if (dslTabDivider.haveAfterDivider(b1, i)) {
                int m = view.getRight() - view.getMeasuredWidth() - dslTabDivider.getDividerMarginRight();
                dslTabDivider.setBounds(m - dslTabDivider.getDividerWidth(), k, m, j);
                dslTabDivider.draw(paramCanvas);
              } 
            } 
          } 
        } else {
          drawable = this.tabDivider;
          if (drawable != null) {
            int k = drawable.getPaddingTop() + drawable.getDividerMarginTop();
            int j = getMeasuredHeight() - drawable.getPaddingBottom() - drawable.getDividerMarginBottom();
            Iterator<View> iterator = getDslSelector().getVisibleViewList().iterator();
            for (byte b1 = 0; iterator.hasNext(); b1++) {
              View view = (View)iterator.next();
              if (b1)
                CollectionsKt.throwIndexOverflow(); 
              view = view;
              if (drawable.haveBeforeDivider(b1, i)) {
                int m = view.getLeft() - drawable.getDividerMarginRight() - drawable.getDividerWidth();
                drawable.setBounds(m, k, drawable.getDividerWidth() + m, j);
                drawable.draw(paramCanvas);
              } 
              if (drawable.haveAfterDivider(b1, i)) {
                int m = view.getRight() + drawable.getDividerMarginLeft();
                drawable.setBounds(m, k, drawable.getDividerWidth() + m, j);
                drawable.draw(paramCanvas);
              } 
            } 
          } 
        } 
      } else {
        drawable = this.tabDivider;
        if (drawable != null) {
          int j = getPaddingStart() + drawable.getDividerMarginLeft();
          int k = getMeasuredWidth() - getPaddingEnd() - drawable.getDividerMarginRight();
          Iterator<View> iterator = getDslSelector().getVisibleViewList().iterator();
          for (byte b1 = 0; iterator.hasNext(); b1++) {
            View view = (View)iterator.next();
            if (b1)
              CollectionsKt.throwIndexOverflow(); 
            view = view;
            if (drawable.haveBeforeDivider(b1, i)) {
              int m = view.getTop() - drawable.getDividerMarginBottom() - drawable.getDividerHeight();
              drawable.setBounds(j, m, k, drawable.getDividerHeight() + m);
              drawable.draw(paramCanvas);
            } 
            if (drawable.haveAfterDivider(b1, i)) {
              int m = view.getBottom() + drawable.getDividerMarginTop();
              drawable.setBounds(j, m, k, drawable.getDividerHeight() + m);
              drawable.draw(paramCanvas);
            } 
          } 
        } 
      }  
    if (this.drawBorder)
      holdLocation(paramCanvas, new DslTabLayout$draw$5(paramCanvas)); 
    if (this.drawIndicator && LibExKt.have(this.tabIndicator.getIndicatorStyle(), 4096))
      this.tabIndicator.draw(paramCanvas); 
    if (this.drawBadge) {
      DslTabBadge dslTabBadge = this.tabBadge;
      if (dslTabBadge != null)
        for (Drawable drawable : getDslSelector().getVisibleViewList()) {
          int j;
          int k;
          int m;
          int n;
          if (b)
            CollectionsKt.throwIndexOverflow(); 
          View view = (View)drawable;
          TabBadgeConfig tabBadgeConfig = (TabBadgeConfig)this.onTabBadgeConfig.invoke(view, dslTabBadge, Integer.valueOf(b));
          if (tabBadgeConfig != null && tabBadgeConfig.getBadgeAnchorChildIndex() >= 0) {
            View view1 = LibExKt.getChildOrNull(view, tabBadgeConfig.getBadgeAnchorChildIndex());
            if (view1 != null)
              view = view1; 
            LibExKt.getLocationInParent(view, (View)this, this._tempRect);
            n = this._tempRect.left;
            m = this._tempRect.top;
            k = this._tempRect.right;
            j = this._tempRect.bottom;
          } else {
            n = view.getLeft();
            m = view.getTop();
            k = view.getRight();
            j = view.getBottom();
          } 
          int i4 = n;
          int i3 = m;
          int i2 = k;
          int i1 = j;
          if (tabBadgeConfig != null) {
            i4 = n;
            i3 = m;
            i2 = k;
            i1 = j;
            if (tabBadgeConfig.getBadgeIgnoreChildPadding()) {
              i4 = n + view.getPaddingStart();
              i3 = m + view.getPaddingTop();
              i2 = k - view.getPaddingEnd();
              i1 = j - view.getPaddingBottom();
            } 
          } 
          dslTabBadge.setBounds(i4, i3, i2, i1);
          dslTabBadge.updateOriginDrawable();
          if (dslTabBadge.isInEditMode()) {
            String str;
            if (b == i - 1) {
              str = "";
            } else {
              str = dslTabBadge.getXmlBadgeText();
            } 
            dslTabBadge.setBadgeText(str);
          } 
          dslTabBadge.draw(paramCanvas);
          b++;
        }  
    } 
  }
  
  protected boolean drawChild(Canvas paramCanvas, View paramView, long paramLong) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    Intrinsics.checkNotNullParameter(paramView, "child");
    return super.drawChild(paramCanvas, paramView, paramLong);
  }
  
  protected ViewGroup.LayoutParams generateDefaultLayoutParams() {
    return (ViewGroup.LayoutParams)new LayoutParams(-2, -2, 17);
  }
  
  public ViewGroup.LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    Context context = getContext();
    Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
    return (ViewGroup.LayoutParams)new LayoutParams(context, paramAttributeSet);
  }
  
  protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    if (paramLayoutParams != null) {
      paramLayoutParams = (ViewGroup.LayoutParams)new LayoutParams(paramLayoutParams);
    } else {
      paramLayoutParams = generateDefaultLayoutParams();
    } 
    return paramLayoutParams;
  }
  
  public final AttributeSet getAttributeSet() {
    return this.attributeSet;
  }
  
  public final TabBadgeConfig getBadgeConfig(int paramInt) {
    DslTabBadge dslTabBadge2 = (DslTabBadge)this.tabBadgeConfigMap.get(Integer.valueOf(paramInt));
    DslTabBadge dslTabBadge1 = dslTabBadge2;
    if (dslTabBadge2 == null) {
      dslTabBadge1 = this.tabBadge;
      if (dslTabBadge1 != null) {
        TabBadgeConfig tabBadgeConfig = dslTabBadge1.getDefaultBadgeConfig();
        if (tabBadgeConfig != null) {
          TabBadgeConfig tabBadgeConfig1 = TabBadgeConfig.copy$default(tabBadgeConfig, null, 0, 0, 0, 0, 0, 0.0F, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 0, 0, 2097151, null);
          tabBadgeConfig = tabBadgeConfig1;
          return (tabBadgeConfig1 == null) ? new TabBadgeConfig(null, 0, 0, 0, 0, 0, 0.0F, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 0, 0, 2097151, null) : tabBadgeConfig;
        } 
      } 
    } else {
      return (TabBadgeConfig)dslTabBadge1;
    } 
    return new TabBadgeConfig(null, 0, 0, 0, 0, 0, 0.0F, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 0, 0, 2097151, null);
  }
  
  public final int getCurrentItemIndex() {
    return getDslSelector().getDslSelectIndex();
  }
  
  public final View getCurrentItemView() {
    return (View)CollectionsKt.getOrNull(getDslSelector().getVisibleViewList(), getCurrentItemIndex());
  }
  
  public final boolean getDrawBadge() {
    return this.drawBadge;
  }
  
  public final boolean getDrawBorder() {
    return this.drawBorder;
  }
  
  public final boolean getDrawDivider() {
    return this.drawDivider;
  }
  
  public final boolean getDrawHighlight() {
    return this.drawHighlight;
  }
  
  public final boolean getDrawIndicator() {
    return this.drawIndicator;
  }
  
  public final DslSelector getDslSelector() {
    return (DslSelector)this.dslSelector$delegate.getValue();
  }
  
  public final boolean getItemAutoEquWidth() {
    return this.itemAutoEquWidth;
  }
  
  public final int getItemDefaultHeight() {
    return this.itemDefaultHeight;
  }
  
  public final boolean getItemEnableSelector() {
    return this.itemEnableSelector;
  }
  
  public final IntRange getItemEquWidthCountRange() {
    return this.itemEquWidthCountRange;
  }
  
  public final boolean getItemIsEquWidth() {
    return this.itemIsEquWidth;
  }
  
  public final int getItemWidth() {
    return this.itemWidth;
  }
  
  public final boolean getLayoutScrollAnim() {
    return this.layoutScrollAnim;
  }
  
  public final boolean getLayoutScrollToTarget() {
    return this.layoutScrollToTarget;
  }
  
  public final int getMaxHeight() {
    return this._childAllWidthSum + getPaddingTop() + getPaddingBottom();
  }
  
  public final int getMaxScrollX() {
    boolean bool = isLayoutRtl();
    int i = 0;
    if (bool && isHorizontal()) {
      if (this.tabEnableSelectorMode)
        i = LibExKt.getViewDrawWidth((View)this) / 2; 
    } else {
      int j = getMaxWidth();
      int k = getMeasuredWidth();
      if (this.tabEnableSelectorMode) {
        i = LibExKt.getViewDrawWidth((View)this) / 2;
      } else {
        i = 0;
      } 
      i = Math.max(j - k + i, 0);
    } 
    return i;
  }
  
  public final int getMaxScrollY() {
    byte b;
    int i = getMaxHeight();
    int j = getMeasuredHeight();
    if (this.tabEnableSelectorMode) {
      b = LibExKt.getViewDrawHeight((View)this) / 2;
    } else {
      b = 0;
    } 
    return Math.max(i - j + b, 0);
  }
  
  public final int getMaxWidth() {
    return this._childAllWidthSum + getPaddingStart() + getPaddingEnd();
  }
  
  public final int getMinScrollX() {
    boolean bool = isLayoutRtl();
    int i = 0;
    if (bool && isHorizontal()) {
      int j = getMaxWidth();
      int k = getMeasuredWidth();
      if (this.tabEnableSelectorMode) {
        i = LibExKt.getViewDrawWidth((View)this) / 2;
      } else {
        i = 0;
      } 
      i = Math.min(-(j - k + i), 0);
    } else if (this.tabEnableSelectorMode) {
      i = -LibExKt.getViewDrawWidth((View)this) / 2;
    } 
    return i;
  }
  
  public final int getMinScrollY() {
    boolean bool;
    if (this.tabEnableSelectorMode) {
      bool = -LibExKt.getViewDrawHeight((View)this) / 2;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final boolean getNeedScroll() {
    boolean bool1 = this.tabEnableSelectorMode;
    boolean bool = true;
    if (!bool1 && (isHorizontal() ? (isLayoutRtl() ? (getMinScrollX() < 0) : (getMaxScrollX() > 0)) : (getMaxScrollY() > 0)))
      bool = false; 
    return bool;
  }
  
  public final Function3<View, DslTabBadge, Integer, TabBadgeConfig> getOnTabBadgeConfig() {
    return (Function3)this.onTabBadgeConfig;
  }
  
  public final int getOrientation() {
    return this.orientation;
  }
  
  public final int getScrollAnimDuration() {
    return this.scrollAnimDuration;
  }
  
  public final DslTabBadge getTabBadge() {
    return this.tabBadge;
  }
  
  public final Map<Integer, TabBadgeConfig> getTabBadgeConfigMap() {
    return this.tabBadgeConfigMap;
  }
  
  public final DslTabBorder getTabBorder() {
    return this.tabBorder;
  }
  
  public final Drawable getTabConvexBackgroundDrawable() {
    return this.tabConvexBackgroundDrawable;
  }
  
  public final int getTabDefaultIndex() {
    return this.tabDefaultIndex;
  }
  
  public final DslTabDivider getTabDivider() {
    return this.tabDivider;
  }
  
  public final boolean getTabEnableSelectorMode() {
    return this.tabEnableSelectorMode;
  }
  
  public final DslTabHighlight getTabHighlight() {
    return this.tabHighlight;
  }
  
  public final DslTabIndicator getTabIndicator() {
    return this.tabIndicator;
  }
  
  public final long getTabIndicatorAnimationDuration() {
    return this.tabIndicatorAnimationDuration;
  }
  
  public final DslTabLayoutConfig getTabLayoutConfig() {
    return this.tabLayoutConfig;
  }
  
  public final int get_childAllWidthSum() {
    return this._childAllWidthSum;
  }
  
  public final GestureDetectorCompat get_gestureDetector() {
    return (GestureDetectorCompat)this._gestureDetector$delegate.getValue();
  }
  
  public final int get_layoutDirection() {
    return this._layoutDirection;
  }
  
  public final int get_maxConvexHeight() {
    return this._maxConvexHeight;
  }
  
  public final int get_maxFlingVelocity() {
    return this._maxFlingVelocity;
  }
  
  public final int get_minFlingVelocity() {
    return this._minFlingVelocity;
  }
  
  public final OverScroller get_overScroller() {
    return (OverScroller)this._overScroller$delegate.getValue();
  }
  
  public final ValueAnimator get_scrollAnimator() {
    return (ValueAnimator)this._scrollAnimator$delegate.getValue();
  }
  
  public final Rect get_tempRect() {
    return this._tempRect;
  }
  
  public final int get_touchSlop() {
    return this._touchSlop;
  }
  
  public final ViewPagerDelegate get_viewPagerDelegate() {
    return this._viewPagerDelegate;
  }
  
  public final int get_viewPagerScrollState() {
    return this._viewPagerScrollState;
  }
  
  public final void holdLocation(Canvas paramCanvas, Function0<Unit> paramFunction0) {
    Intrinsics.checkNotNullParameter(paramCanvas, "<this>");
    Intrinsics.checkNotNullParameter(paramFunction0, "action");
    paramCanvas.translate(getScrollX(), getScrollY());
    paramFunction0.invoke();
    paramCanvas.translate(-(getScrollX()), -(getScrollY()));
  }
  
  public final boolean isAnimatorStart() {
    return get_scrollAnimator().isStarted();
  }
  
  public final boolean isFirstLayout() {
    return this.isFirstLayout;
  }
  
  public final boolean isHorizontal() {
    return LibExKt.isHorizontal(this.orientation);
  }
  
  public final boolean isLayoutRtl() {
    int i = ViewCompat.getLayoutDirection((View)this);
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public final void layoutHorizontal(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual isLayoutRtl : ()Z
    //   4: istore_1
    //   5: aload_0
    //   6: invokevirtual getPaddingStart : ()I
    //   9: istore #4
    //   11: aload_0
    //   12: invokevirtual getMeasuredWidth : ()I
    //   15: aload_0
    //   16: invokevirtual getPaddingEnd : ()I
    //   19: isub
    //   20: istore #5
    //   22: aload_0
    //   23: invokevirtual getMeasuredHeight : ()I
    //   26: pop
    //   27: aload_0
    //   28: invokevirtual getPaddingBottom : ()I
    //   31: pop
    //   32: aload_0
    //   33: getfield drawDivider : Z
    //   36: istore #9
    //   38: iconst_0
    //   39: istore #7
    //   41: iload #9
    //   43: ifeq -> 79
    //   46: aload_0
    //   47: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   50: astore #10
    //   52: aload #10
    //   54: ifnull -> 79
    //   57: aload #10
    //   59: invokevirtual getDividerWidth : ()I
    //   62: aload #10
    //   64: invokevirtual getDividerMarginLeft : ()I
    //   67: iadd
    //   68: aload #10
    //   70: invokevirtual getDividerMarginRight : ()I
    //   73: iadd
    //   74: istore #6
    //   76: goto -> 82
    //   79: iconst_0
    //   80: istore #6
    //   82: aload_0
    //   83: invokevirtual getDslSelector : ()Lcom/angcyo/tablayout/DslSelector;
    //   86: invokevirtual getVisibleViewList : ()Ljava/util/List;
    //   89: astore #10
    //   91: aload #10
    //   93: checkcast java/lang/Iterable
    //   96: invokeinterface iterator : ()Ljava/util/Iterator;
    //   101: astore #11
    //   103: aload #11
    //   105: invokeinterface hasNext : ()Z
    //   110: ifeq -> 467
    //   113: aload #11
    //   115: invokeinterface next : ()Ljava/lang/Object;
    //   120: astore #12
    //   122: iload #7
    //   124: ifge -> 130
    //   127: invokestatic throwIndexOverflow : ()V
    //   130: aload #12
    //   132: checkcast android/view/View
    //   135: astore #12
    //   137: aload #12
    //   139: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   142: astore #13
    //   144: aload #13
    //   146: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   149: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   152: aload #13
    //   154: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   157: astore #13
    //   159: aload #13
    //   161: getfield gravity : I
    //   164: bipush #112
    //   166: iand
    //   167: istore #8
    //   169: iload_1
    //   170: ifeq -> 186
    //   173: iload #5
    //   175: aload #13
    //   177: invokevirtual getMarginEnd : ()I
    //   180: isub
    //   181: istore #5
    //   183: goto -> 196
    //   186: iload #4
    //   188: aload #13
    //   190: invokevirtual getMarginStart : ()I
    //   193: iadd
    //   194: istore #4
    //   196: iload #4
    //   198: istore_3
    //   199: iload #5
    //   201: istore_2
    //   202: aload_0
    //   203: getfield drawDivider : Z
    //   206: ifeq -> 275
    //   209: aload_0
    //   210: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   213: astore #14
    //   215: iload #4
    //   217: istore_3
    //   218: iload #5
    //   220: istore_2
    //   221: aload #14
    //   223: ifnull -> 275
    //   226: iload #4
    //   228: istore_3
    //   229: iload #5
    //   231: istore_2
    //   232: aload #14
    //   234: iload #7
    //   236: aload #10
    //   238: invokeinterface size : ()I
    //   243: invokevirtual haveBeforeDivider : (II)Z
    //   246: iconst_1
    //   247: if_icmpne -> 275
    //   250: iload_1
    //   251: ifeq -> 266
    //   254: iload #5
    //   256: iload #6
    //   258: isub
    //   259: istore_2
    //   260: iload #4
    //   262: istore_3
    //   263: goto -> 275
    //   266: iload #4
    //   268: iload #6
    //   270: iadd
    //   271: istore_3
    //   272: iload #5
    //   274: istore_2
    //   275: iload #8
    //   277: bipush #16
    //   279: if_icmpeq -> 325
    //   282: iload #8
    //   284: bipush #80
    //   286: if_icmpeq -> 310
    //   289: aload_0
    //   290: invokevirtual getPaddingTop : ()I
    //   293: aload #13
    //   295: getfield topMargin : I
    //   298: iadd
    //   299: aload #12
    //   301: invokevirtual getMeasuredHeight : ()I
    //   304: iadd
    //   305: istore #4
    //   307: goto -> 374
    //   310: aload_0
    //   311: invokevirtual getMeasuredHeight : ()I
    //   314: istore #5
    //   316: aload_0
    //   317: invokevirtual getPaddingBottom : ()I
    //   320: istore #4
    //   322: goto -> 367
    //   325: aload_0
    //   326: invokevirtual getMeasuredHeight : ()I
    //   329: aload_0
    //   330: invokevirtual getPaddingBottom : ()I
    //   333: isub
    //   334: istore #5
    //   336: aload_0
    //   337: invokevirtual getMeasuredHeight : ()I
    //   340: aload_0
    //   341: invokevirtual getPaddingTop : ()I
    //   344: isub
    //   345: aload_0
    //   346: invokevirtual getPaddingBottom : ()I
    //   349: isub
    //   350: aload_0
    //   351: getfield _maxConvexHeight : I
    //   354: isub
    //   355: iconst_2
    //   356: idiv
    //   357: aload #12
    //   359: invokevirtual getMeasuredHeight : ()I
    //   362: iconst_2
    //   363: idiv
    //   364: isub
    //   365: istore #4
    //   367: iload #5
    //   369: iload #4
    //   371: isub
    //   372: istore #4
    //   374: iload_1
    //   375: ifeq -> 418
    //   378: aload #12
    //   380: iload_2
    //   381: aload #12
    //   383: invokevirtual getMeasuredWidth : ()I
    //   386: isub
    //   387: iload #4
    //   389: aload #12
    //   391: invokevirtual getMeasuredHeight : ()I
    //   394: isub
    //   395: iload_2
    //   396: iload #4
    //   398: invokevirtual layout : (IIII)V
    //   401: iload_2
    //   402: aload #12
    //   404: invokevirtual getMeasuredWidth : ()I
    //   407: aload #13
    //   409: invokevirtual getMarginStart : ()I
    //   412: iadd
    //   413: isub
    //   414: istore_2
    //   415: goto -> 455
    //   418: aload #12
    //   420: iload_3
    //   421: iload #4
    //   423: aload #12
    //   425: invokevirtual getMeasuredHeight : ()I
    //   428: isub
    //   429: aload #12
    //   431: invokevirtual getMeasuredWidth : ()I
    //   434: iload_3
    //   435: iadd
    //   436: iload #4
    //   438: invokevirtual layout : (IIII)V
    //   441: iload_3
    //   442: aload #12
    //   444: invokevirtual getMeasuredWidth : ()I
    //   447: aload #13
    //   449: invokevirtual getMarginEnd : ()I
    //   452: iadd
    //   453: iadd
    //   454: istore_3
    //   455: iinc #7, 1
    //   458: iload_3
    //   459: istore #4
    //   461: iload_2
    //   462: istore #5
    //   464: goto -> 103
    //   467: return
  }
  
  public final void layoutVertical(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getPaddingTop : ()I
    //   4: istore #4
    //   6: aload_0
    //   7: invokevirtual getPaddingStart : ()I
    //   10: pop
    //   11: aload_0
    //   12: getfield drawDivider : Z
    //   15: ifeq -> 50
    //   18: aload_0
    //   19: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   22: astore #7
    //   24: aload #7
    //   26: ifnull -> 50
    //   29: aload #7
    //   31: invokevirtual getDividerHeight : ()I
    //   34: aload #7
    //   36: invokevirtual getDividerMarginTop : ()I
    //   39: iadd
    //   40: aload #7
    //   42: invokevirtual getDividerMarginBottom : ()I
    //   45: iadd
    //   46: istore_2
    //   47: goto -> 52
    //   50: iconst_0
    //   51: istore_2
    //   52: aload_0
    //   53: invokevirtual getDslSelector : ()Lcom/angcyo/tablayout/DslSelector;
    //   56: invokevirtual getVisibleViewList : ()Ljava/util/List;
    //   59: astore #7
    //   61: aload #7
    //   63: checkcast java/lang/Iterable
    //   66: invokeinterface iterator : ()Ljava/util/Iterator;
    //   71: astore #8
    //   73: iconst_0
    //   74: istore_3
    //   75: aload #8
    //   77: invokeinterface hasNext : ()Z
    //   82: ifeq -> 352
    //   85: aload #8
    //   87: invokeinterface next : ()Ljava/lang/Object;
    //   92: astore #9
    //   94: iload_3
    //   95: ifge -> 101
    //   98: invokestatic throwIndexOverflow : ()V
    //   101: aload #9
    //   103: checkcast android/view/View
    //   106: astore #9
    //   108: aload #9
    //   110: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   113: astore #10
    //   115: aload #10
    //   117: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   120: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   123: aload #10
    //   125: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   128: astore #10
    //   130: aload #10
    //   132: getfield gravity : I
    //   135: iconst_0
    //   136: invokestatic getAbsoluteGravity : (II)I
    //   139: bipush #7
    //   141: iand
    //   142: istore #6
    //   144: iload #4
    //   146: aload #10
    //   148: getfield topMargin : I
    //   151: iadd
    //   152: istore #5
    //   154: iload #5
    //   156: istore #4
    //   158: aload_0
    //   159: getfield drawDivider : Z
    //   162: ifeq -> 207
    //   165: aload_0
    //   166: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   169: astore #11
    //   171: iload #5
    //   173: istore #4
    //   175: aload #11
    //   177: ifnull -> 207
    //   180: iload #5
    //   182: istore #4
    //   184: aload #11
    //   186: iload_3
    //   187: aload #7
    //   189: invokeinterface size : ()I
    //   194: invokevirtual haveBeforeDivider : (II)Z
    //   197: iconst_1
    //   198: if_icmpne -> 207
    //   201: iload #5
    //   203: iload_2
    //   204: iadd
    //   205: istore #4
    //   207: iload #6
    //   209: iconst_1
    //   210: if_icmpeq -> 261
    //   213: iload #6
    //   215: iconst_5
    //   216: if_icmpeq -> 235
    //   219: aload_0
    //   220: invokevirtual getPaddingLeft : ()I
    //   223: istore #6
    //   225: aload #10
    //   227: getfield leftMargin : I
    //   230: istore #5
    //   232: goto -> 298
    //   235: aload_0
    //   236: invokevirtual getMeasuredWidth : ()I
    //   239: aload_0
    //   240: invokevirtual getPaddingRight : ()I
    //   243: isub
    //   244: aload #9
    //   246: invokevirtual getMeasuredWidth : ()I
    //   249: isub
    //   250: aload #10
    //   252: getfield rightMargin : I
    //   255: isub
    //   256: istore #5
    //   258: goto -> 305
    //   261: aload_0
    //   262: invokevirtual getPaddingStart : ()I
    //   265: istore #6
    //   267: aload_0
    //   268: invokevirtual getMeasuredWidth : ()I
    //   271: aload_0
    //   272: invokevirtual getPaddingStart : ()I
    //   275: isub
    //   276: aload_0
    //   277: invokevirtual getPaddingEnd : ()I
    //   280: isub
    //   281: aload_0
    //   282: getfield _maxConvexHeight : I
    //   285: isub
    //   286: iconst_2
    //   287: idiv
    //   288: aload #9
    //   290: invokevirtual getMeasuredWidth : ()I
    //   293: iconst_2
    //   294: idiv
    //   295: isub
    //   296: istore #5
    //   298: iload #6
    //   300: iload #5
    //   302: iadd
    //   303: istore #5
    //   305: aload #9
    //   307: iload #5
    //   309: iload #4
    //   311: aload #9
    //   313: invokevirtual getMeasuredWidth : ()I
    //   316: iload #5
    //   318: iadd
    //   319: aload #9
    //   321: invokevirtual getMeasuredHeight : ()I
    //   324: iload #4
    //   326: iadd
    //   327: invokevirtual layout : (IIII)V
    //   330: iload #4
    //   332: aload #9
    //   334: invokevirtual getMeasuredHeight : ()I
    //   337: aload #10
    //   339: getfield bottomMargin : I
    //   342: iadd
    //   343: iadd
    //   344: istore #4
    //   346: iinc #3, 1
    //   349: goto -> 75
    //   352: return
  }
  
  public final void measureHorizontal(int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getDslSelector : ()Lcom/angcyo/tablayout/DslSelector;
    //   4: invokevirtual updateVisibleList : ()Ljava/util/List;
    //   7: pop
    //   8: aload_0
    //   9: invokevirtual getDslSelector : ()Lcom/angcyo/tablayout/DslSelector;
    //   12: invokevirtual getVisibleViewList : ()Ljava/util/List;
    //   15: astore #18
    //   17: aload #18
    //   19: invokeinterface size : ()I
    //   24: istore #11
    //   26: aload_0
    //   27: invokevirtual getSuggestedMinimumHeight : ()I
    //   30: ifle -> 42
    //   33: aload_0
    //   34: invokevirtual getSuggestedMinimumHeight : ()I
    //   37: istore #5
    //   39: goto -> 48
    //   42: aload_0
    //   43: getfield itemDefaultHeight : I
    //   46: istore #5
    //   48: iload #11
    //   50: ifne -> 72
    //   53: aload_0
    //   54: aload_0
    //   55: invokevirtual getSuggestedMinimumWidth : ()I
    //   58: iload_1
    //   59: invokestatic getDefaultSize : (II)I
    //   62: iload #5
    //   64: iload_2
    //   65: invokestatic getDefaultSize : (II)I
    //   68: invokevirtual setMeasuredDimension : (II)V
    //   71: return
    //   72: new kotlin/jvm/internal/Ref$IntRef
    //   75: dup
    //   76: invokespecial <init> : ()V
    //   79: astore #19
    //   81: aload #19
    //   83: iload_1
    //   84: invokestatic getSize : (I)I
    //   87: putfield element : I
    //   90: iload_1
    //   91: invokestatic getMode : (I)I
    //   94: istore #10
    //   96: new kotlin/jvm/internal/Ref$IntRef
    //   99: dup
    //   100: invokespecial <init> : ()V
    //   103: astore #16
    //   105: aload #16
    //   107: iload_2
    //   108: invokestatic getSize : (I)I
    //   111: putfield element : I
    //   114: iload_2
    //   115: invokestatic getMode : (I)I
    //   118: istore #9
    //   120: iconst_0
    //   121: istore_3
    //   122: aload_0
    //   123: iconst_0
    //   124: putfield _maxConvexHeight : I
    //   127: new kotlin/jvm/internal/Ref$IntRef
    //   130: dup
    //   131: invokespecial <init> : ()V
    //   134: astore #17
    //   136: aload #17
    //   138: iconst_m1
    //   139: putfield element : I
    //   142: new kotlin/jvm/internal/Ref$IntRef
    //   145: dup
    //   146: invokespecial <init> : ()V
    //   149: astore #13
    //   151: aload #13
    //   153: iload #5
    //   155: putfield element : I
    //   158: iload #9
    //   160: ifne -> 179
    //   163: aload #16
    //   165: getfield element : I
    //   168: ifne -> 179
    //   171: aload #16
    //   173: ldc_w 2147483647
    //   176: putfield element : I
    //   179: iload #10
    //   181: ifne -> 200
    //   184: aload #19
    //   186: getfield element : I
    //   189: ifne -> 200
    //   192: aload #19
    //   194: ldc_w 2147483647
    //   197: putfield element : I
    //   200: aload_0
    //   201: getfield drawDivider : Z
    //   204: ifeq -> 240
    //   207: aload_0
    //   208: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   211: astore #14
    //   213: aload #14
    //   215: ifnull -> 240
    //   218: aload #14
    //   220: invokevirtual getDividerWidth : ()I
    //   223: aload #14
    //   225: invokevirtual getDividerMarginLeft : ()I
    //   228: iadd
    //   229: aload #14
    //   231: invokevirtual getDividerMarginRight : ()I
    //   234: iadd
    //   235: istore #6
    //   237: goto -> 243
    //   240: iconst_0
    //   241: istore #6
    //   243: aload_0
    //   244: getfield itemAutoEquWidth : Z
    //   247: istore #12
    //   249: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   252: astore #15
    //   254: iload #12
    //   256: ifeq -> 494
    //   259: aload #18
    //   261: checkcast java/lang/Iterable
    //   264: invokeinterface iterator : ()Ljava/util/Iterator;
    //   269: astore #14
    //   271: iconst_0
    //   272: istore #7
    //   274: aload #14
    //   276: invokeinterface hasNext : ()Z
    //   281: ifeq -> 463
    //   284: aload #14
    //   286: invokeinterface next : ()Ljava/lang/Object;
    //   291: astore #20
    //   293: iload #7
    //   295: ifge -> 301
    //   298: invokestatic throwIndexOverflow : ()V
    //   301: aload #20
    //   303: checkcast android/view/View
    //   306: astore #20
    //   308: aload #20
    //   310: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   313: astore #21
    //   315: aload #21
    //   317: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   320: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   323: aload #21
    //   325: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   328: astore #21
    //   330: aload_0
    //   331: aload #20
    //   333: iload_1
    //   334: iload_2
    //   335: invokevirtual measureChild : (Landroid/view/View;II)V
    //   338: iload_3
    //   339: aload #21
    //   341: invokevirtual getMarginStart : ()I
    //   344: aload #21
    //   346: invokevirtual getMarginEnd : ()I
    //   349: iadd
    //   350: aload #20
    //   352: invokevirtual getMeasuredWidth : ()I
    //   355: iadd
    //   356: iadd
    //   357: istore #8
    //   359: iload #8
    //   361: istore_3
    //   362: aload_0
    //   363: getfield drawDivider : Z
    //   366: ifeq -> 457
    //   369: aload_0
    //   370: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   373: astore #20
    //   375: aload #20
    //   377: ifnull -> 412
    //   380: iload #8
    //   382: istore #4
    //   384: aload #20
    //   386: iload #7
    //   388: aload #18
    //   390: invokeinterface size : ()I
    //   395: invokevirtual haveBeforeDivider : (II)Z
    //   398: iconst_1
    //   399: if_icmpne -> 416
    //   402: iload #8
    //   404: iload #6
    //   406: iadd
    //   407: istore #4
    //   409: goto -> 416
    //   412: iload #8
    //   414: istore #4
    //   416: aload_0
    //   417: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   420: astore #20
    //   422: iload #4
    //   424: istore_3
    //   425: aload #20
    //   427: ifnull -> 457
    //   430: iload #4
    //   432: istore_3
    //   433: aload #20
    //   435: iload #7
    //   437: aload #18
    //   439: invokeinterface size : ()I
    //   444: invokevirtual haveAfterDivider : (II)Z
    //   447: iconst_1
    //   448: if_icmpne -> 457
    //   451: iload #4
    //   453: iload #6
    //   455: iadd
    //   456: istore_3
    //   457: iinc #7, 1
    //   460: goto -> 274
    //   463: iload_3
    //   464: aload #19
    //   466: getfield element : I
    //   469: if_icmpgt -> 478
    //   472: iconst_1
    //   473: istore #12
    //   475: goto -> 481
    //   478: iconst_0
    //   479: istore #12
    //   481: aload_0
    //   482: iload #12
    //   484: putfield itemIsEquWidth : Z
    //   487: aload #13
    //   489: astore #14
    //   491: goto -> 498
    //   494: aload #13
    //   496: astore #14
    //   498: aload_0
    //   499: getfield itemEquWidthCountRange : Lkotlin/ranges/IntRange;
    //   502: astore #13
    //   504: aload #13
    //   506: ifnull -> 520
    //   509: aload_0
    //   510: aload #13
    //   512: iload #11
    //   514: invokevirtual contains : (I)Z
    //   517: putfield itemIsEquWidth : Z
    //   520: aload_0
    //   521: getfield itemIsEquWidth : Z
    //   524: ifeq -> 749
    //   527: aload_0
    //   528: getfield itemWidth : I
    //   531: istore_1
    //   532: iload_1
    //   533: ifle -> 539
    //   536: goto -> 741
    //   539: aload_0
    //   540: invokevirtual getPaddingStart : ()I
    //   543: aload_0
    //   544: invokevirtual getPaddingEnd : ()I
    //   547: iadd
    //   548: istore_1
    //   549: aload #18
    //   551: checkcast java/lang/Iterable
    //   554: invokeinterface iterator : ()Ljava/util/Iterator;
    //   559: astore #13
    //   561: iconst_0
    //   562: istore_3
    //   563: aload #13
    //   565: invokeinterface hasNext : ()Z
    //   570: ifeq -> 730
    //   573: aload #13
    //   575: invokeinterface next : ()Ljava/lang/Object;
    //   580: astore #20
    //   582: iload_3
    //   583: iconst_1
    //   584: iadd
    //   585: istore #4
    //   587: iload_3
    //   588: ifge -> 594
    //   591: invokestatic throwIndexOverflow : ()V
    //   594: aload #20
    //   596: checkcast android/view/View
    //   599: astore #20
    //   601: aload_0
    //   602: getfield drawDivider : Z
    //   605: ifeq -> 688
    //   608: aload_0
    //   609: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   612: astore #21
    //   614: aload #21
    //   616: ifnull -> 646
    //   619: iload_1
    //   620: istore_2
    //   621: aload #21
    //   623: iload_3
    //   624: aload #18
    //   626: invokeinterface size : ()I
    //   631: invokevirtual haveBeforeDivider : (II)Z
    //   634: iconst_1
    //   635: if_icmpne -> 648
    //   638: iload_1
    //   639: iload #6
    //   641: iadd
    //   642: istore_2
    //   643: goto -> 648
    //   646: iload_1
    //   647: istore_2
    //   648: aload_0
    //   649: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   652: astore #21
    //   654: iload_2
    //   655: istore_1
    //   656: aload #21
    //   658: ifnull -> 688
    //   661: iload_2
    //   662: istore_1
    //   663: aload #21
    //   665: iload_3
    //   666: aload #18
    //   668: invokeinterface size : ()I
    //   673: invokevirtual haveAfterDivider : (II)Z
    //   676: iconst_1
    //   677: if_icmpne -> 688
    //   680: iload_2
    //   681: iload #6
    //   683: iadd
    //   684: istore_1
    //   685: goto -> 688
    //   688: aload #20
    //   690: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   693: astore #20
    //   695: aload #20
    //   697: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   700: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   703: aload #20
    //   705: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   708: astore #20
    //   710: iload_1
    //   711: aload #20
    //   713: invokevirtual getMarginStart : ()I
    //   716: aload #20
    //   718: invokevirtual getMarginEnd : ()I
    //   721: iadd
    //   722: iadd
    //   723: istore_1
    //   724: iload #4
    //   726: istore_3
    //   727: goto -> 563
    //   730: aload #19
    //   732: getfield element : I
    //   735: iload_1
    //   736: isub
    //   737: iload #11
    //   739: idiv
    //   740: istore_1
    //   741: iload_1
    //   742: invokestatic exactlyMeasure : (I)I
    //   745: istore_2
    //   746: goto -> 751
    //   749: iconst_m1
    //   750: istore_2
    //   751: aload_0
    //   752: iconst_0
    //   753: putfield _childAllWidthSum : I
    //   756: aload #18
    //   758: checkcast java/lang/Iterable
    //   761: astore #20
    //   763: aload #20
    //   765: invokeinterface iterator : ()Ljava/util/Iterator;
    //   770: astore #21
    //   772: iconst_0
    //   773: istore_1
    //   774: iconst_0
    //   775: istore #8
    //   777: iload #10
    //   779: istore #4
    //   781: iload #9
    //   783: istore #7
    //   785: aload #17
    //   787: astore #13
    //   789: iload_1
    //   790: istore #9
    //   792: aload #21
    //   794: invokeinterface hasNext : ()Z
    //   799: ifeq -> 1182
    //   802: aload #21
    //   804: invokeinterface next : ()Ljava/lang/Object;
    //   809: astore #17
    //   811: iload #9
    //   813: ifge -> 819
    //   816: invokestatic throwIndexOverflow : ()V
    //   819: aload #17
    //   821: checkcast android/view/View
    //   824: astore #17
    //   826: aload #17
    //   828: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   831: astore #22
    //   833: aload #22
    //   835: aload #15
    //   837: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   840: aload #22
    //   842: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   845: astore #23
    //   847: aload #23
    //   849: invokevirtual getWeight : ()F
    //   852: fconst_0
    //   853: fcmpg
    //   854: ifge -> 1037
    //   857: aload_0
    //   858: checkcast android/view/View
    //   861: aload #23
    //   863: invokevirtual getLayoutWidth : ()Ljava/lang/String;
    //   866: aload #23
    //   868: invokevirtual getLayoutHeight : ()Ljava/lang/String;
    //   871: aload #19
    //   873: getfield element : I
    //   876: aload #16
    //   878: getfield element : I
    //   881: iconst_0
    //   882: iconst_0
    //   883: invokestatic calcLayoutWidthHeight : (Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IIII)[I
    //   886: astore #22
    //   888: aload_0
    //   889: getfield itemIsEquWidth : Z
    //   892: ifeq -> 900
    //   895: iload_2
    //   896: istore_1
    //   897: goto -> 987
    //   900: aload #22
    //   902: iconst_0
    //   903: iaload
    //   904: istore_1
    //   905: iload_1
    //   906: ifle -> 917
    //   909: iload_1
    //   910: invokestatic exactlyMeasure : (I)I
    //   913: istore_1
    //   914: goto -> 987
    //   917: aload #23
    //   919: getfield width : I
    //   922: iconst_m1
    //   923: if_icmpne -> 948
    //   926: aload #19
    //   928: getfield element : I
    //   931: aload_0
    //   932: invokevirtual getPaddingStart : ()I
    //   935: isub
    //   936: aload_0
    //   937: invokevirtual getPaddingEnd : ()I
    //   940: isub
    //   941: invokestatic exactlyMeasure : (I)I
    //   944: istore_1
    //   945: goto -> 987
    //   948: aload #23
    //   950: getfield width : I
    //   953: ifle -> 968
    //   956: aload #23
    //   958: getfield width : I
    //   961: invokestatic exactlyMeasure : (I)I
    //   964: istore_1
    //   965: goto -> 987
    //   968: aload #19
    //   970: getfield element : I
    //   973: aload_0
    //   974: invokevirtual getPaddingStart : ()I
    //   977: isub
    //   978: aload_0
    //   979: invokevirtual getPaddingEnd : ()I
    //   982: isub
    //   983: invokestatic atmostMeasure : (I)I
    //   986: istore_1
    //   987: aload #13
    //   989: iload_1
    //   990: putfield element : I
    //   993: aload_0
    //   994: aload #19
    //   996: aload #16
    //   998: iload #7
    //   1000: iload #5
    //   1002: aload #13
    //   1004: aload #14
    //   1006: aload #17
    //   1008: aconst_null
    //   1009: sipush #256
    //   1012: aconst_null
    //   1013: invokestatic measureHorizontal$measureChild$default : (Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;IILkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Ljava/lang/Integer;ILjava/lang/Object;)V
    //   1016: aload #17
    //   1018: invokevirtual getMeasuredWidth : ()I
    //   1021: aload #23
    //   1023: invokevirtual getMarginStart : ()I
    //   1026: iadd
    //   1027: istore_3
    //   1028: aload #23
    //   1030: invokevirtual getMarginEnd : ()I
    //   1033: istore_1
    //   1034: goto -> 1049
    //   1037: aload #23
    //   1039: invokevirtual getMarginStart : ()I
    //   1042: istore_3
    //   1043: aload #23
    //   1045: invokevirtual getMarginEnd : ()I
    //   1048: istore_1
    //   1049: iload_3
    //   1050: iload_1
    //   1051: iadd
    //   1052: istore_3
    //   1053: aload_0
    //   1054: getfield drawDivider : Z
    //   1057: ifeq -> 1142
    //   1060: aload_0
    //   1061: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   1064: astore #22
    //   1066: aload #22
    //   1068: ifnull -> 1099
    //   1071: iload_3
    //   1072: istore_1
    //   1073: aload #22
    //   1075: iload #9
    //   1077: aload #18
    //   1079: invokeinterface size : ()I
    //   1084: invokevirtual haveBeforeDivider : (II)Z
    //   1087: iconst_1
    //   1088: if_icmpne -> 1101
    //   1091: iload_3
    //   1092: iload #6
    //   1094: iadd
    //   1095: istore_1
    //   1096: goto -> 1101
    //   1099: iload_3
    //   1100: istore_1
    //   1101: aload_0
    //   1102: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   1105: astore #22
    //   1107: iload_1
    //   1108: istore_3
    //   1109: aload #22
    //   1111: ifnull -> 1142
    //   1114: iload_1
    //   1115: istore_3
    //   1116: aload #22
    //   1118: iload #9
    //   1120: aload #18
    //   1122: invokeinterface size : ()I
    //   1127: invokevirtual haveAfterDivider : (II)Z
    //   1130: iconst_1
    //   1131: if_icmpne -> 1142
    //   1134: iload_1
    //   1135: iload #6
    //   1137: iadd
    //   1138: istore_3
    //   1139: goto -> 1142
    //   1142: aload #14
    //   1144: aload #14
    //   1146: getfield element : I
    //   1149: aload #17
    //   1151: invokevirtual getMeasuredHeight : ()I
    //   1154: invokestatic max : (II)I
    //   1157: putfield element : I
    //   1160: iload #8
    //   1162: iload_3
    //   1163: iadd
    //   1164: istore #8
    //   1166: aload_0
    //   1167: aload_0
    //   1168: getfield _childAllWidthSum : I
    //   1171: iload_3
    //   1172: iadd
    //   1173: putfield _childAllWidthSum : I
    //   1176: iinc #9, 1
    //   1179: goto -> 792
    //   1182: aload #14
    //   1184: astore #17
    //   1186: aload #19
    //   1188: getfield element : I
    //   1191: iload #8
    //   1193: isub
    //   1194: istore_3
    //   1195: aload #20
    //   1197: invokeinterface iterator : ()Ljava/util/Iterator;
    //   1202: astore #21
    //   1204: aload #15
    //   1206: astore #14
    //   1208: aload #18
    //   1210: astore #15
    //   1212: aload #21
    //   1214: invokeinterface hasNext : ()Z
    //   1219: ifeq -> 1491
    //   1222: aload #21
    //   1224: invokeinterface next : ()Ljava/lang/Object;
    //   1229: checkcast android/view/View
    //   1232: astore #22
    //   1234: aload #22
    //   1236: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   1239: astore #18
    //   1241: aload #18
    //   1243: aload #14
    //   1245: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   1248: aload #18
    //   1250: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   1253: astore #18
    //   1255: aload #18
    //   1257: invokevirtual getWeight : ()F
    //   1260: fconst_0
    //   1261: fcmpl
    //   1262: ifle -> 1484
    //   1265: aload_0
    //   1266: checkcast android/view/View
    //   1269: aload #18
    //   1271: invokevirtual getLayoutWidth : ()Ljava/lang/String;
    //   1274: aload #18
    //   1276: invokevirtual getLayoutHeight : ()Ljava/lang/String;
    //   1279: aload #19
    //   1281: getfield element : I
    //   1284: aload #16
    //   1286: getfield element : I
    //   1289: iconst_0
    //   1290: iconst_0
    //   1291: invokestatic calcLayoutWidthHeight : (Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IIII)[I
    //   1294: astore #23
    //   1296: aload_0
    //   1297: getfield itemIsEquWidth : Z
    //   1300: ifeq -> 1308
    //   1303: iload_2
    //   1304: istore_1
    //   1305: goto -> 1416
    //   1308: iload_3
    //   1309: ifle -> 1327
    //   1312: iload_3
    //   1313: i2f
    //   1314: aload #18
    //   1316: invokevirtual getWeight : ()F
    //   1319: fmul
    //   1320: invokestatic exactlyMeasure : (F)I
    //   1323: istore_1
    //   1324: goto -> 1305
    //   1327: aload #23
    //   1329: iconst_0
    //   1330: iaload
    //   1331: ifle -> 1343
    //   1334: iload #8
    //   1336: invokestatic exactlyMeasure : (I)I
    //   1339: istore_1
    //   1340: goto -> 1305
    //   1343: aload #18
    //   1345: getfield width : I
    //   1348: iconst_m1
    //   1349: if_icmpne -> 1374
    //   1352: aload #19
    //   1354: getfield element : I
    //   1357: aload_0
    //   1358: invokevirtual getPaddingStart : ()I
    //   1361: isub
    //   1362: aload_0
    //   1363: invokevirtual getPaddingEnd : ()I
    //   1366: isub
    //   1367: invokestatic exactlyMeasure : (I)I
    //   1370: istore_1
    //   1371: goto -> 1416
    //   1374: aload #18
    //   1376: getfield width : I
    //   1379: ifle -> 1394
    //   1382: aload #18
    //   1384: getfield width : I
    //   1387: invokestatic exactlyMeasure : (I)I
    //   1390: istore_1
    //   1391: goto -> 1371
    //   1394: aload #19
    //   1396: getfield element : I
    //   1399: aload_0
    //   1400: invokevirtual getPaddingStart : ()I
    //   1403: isub
    //   1404: aload_0
    //   1405: invokevirtual getPaddingEnd : ()I
    //   1408: isub
    //   1409: invokestatic atmostMeasure : (I)I
    //   1412: istore_1
    //   1413: goto -> 1371
    //   1416: aload #13
    //   1418: iload_1
    //   1419: putfield element : I
    //   1422: aload #13
    //   1424: astore #18
    //   1426: aload_0
    //   1427: aload #19
    //   1429: aload #16
    //   1431: iload #7
    //   1433: iload #5
    //   1435: aload #13
    //   1437: aload #17
    //   1439: aload #22
    //   1441: aconst_null
    //   1442: sipush #256
    //   1445: aconst_null
    //   1446: invokestatic measureHorizontal$measureChild$default : (Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;IILkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Ljava/lang/Integer;ILjava/lang/Object;)V
    //   1449: aload #17
    //   1451: aload #17
    //   1453: getfield element : I
    //   1456: aload #22
    //   1458: invokevirtual getMeasuredHeight : ()I
    //   1461: invokestatic max : (II)I
    //   1464: putfield element : I
    //   1467: aload_0
    //   1468: aload_0
    //   1469: getfield _childAllWidthSum : I
    //   1472: aload #22
    //   1474: invokevirtual getMeasuredWidth : ()I
    //   1477: iadd
    //   1478: putfield _childAllWidthSum : I
    //   1481: goto -> 1488
    //   1484: aload #13
    //   1486: astore #18
    //   1488: goto -> 1212
    //   1491: iload #7
    //   1493: ldc_w -2147483648
    //   1496: if_icmpne -> 1582
    //   1499: aload #17
    //   1501: getfield element : I
    //   1504: aload_0
    //   1505: getfield _maxConvexHeight : I
    //   1508: isub
    //   1509: aload_0
    //   1510: invokevirtual getSuggestedMinimumHeight : ()I
    //   1513: aload_0
    //   1514: invokevirtual getPaddingTop : ()I
    //   1517: isub
    //   1518: aload_0
    //   1519: invokevirtual getPaddingBottom : ()I
    //   1522: isub
    //   1523: invokestatic max : (II)I
    //   1526: invokestatic exactlyMeasure : (I)I
    //   1529: istore_1
    //   1530: aload #20
    //   1532: invokeinterface iterator : ()Ljava/util/Iterator;
    //   1537: astore #14
    //   1539: aload #14
    //   1541: invokeinterface hasNext : ()Z
    //   1546: ifeq -> 1582
    //   1549: aload_0
    //   1550: aload #19
    //   1552: aload #16
    //   1554: iload #7
    //   1556: iload #5
    //   1558: aload #13
    //   1560: aload #17
    //   1562: aload #14
    //   1564: invokeinterface next : ()Ljava/lang/Object;
    //   1569: checkcast android/view/View
    //   1572: iload_1
    //   1573: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   1576: invokestatic measureHorizontal$measureChild : (Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;IILkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Ljava/lang/Integer;)V
    //   1579: goto -> 1539
    //   1582: iload #4
    //   1584: ldc_w 1073741824
    //   1587: if_icmpeq -> 1617
    //   1590: aload #19
    //   1592: aload_0
    //   1593: getfield _childAllWidthSum : I
    //   1596: aload_0
    //   1597: invokevirtual getPaddingStart : ()I
    //   1600: iadd
    //   1601: aload_0
    //   1602: invokevirtual getPaddingEnd : ()I
    //   1605: iadd
    //   1606: aload #19
    //   1608: getfield element : I
    //   1611: invokestatic min : (II)I
    //   1614: putfield element : I
    //   1617: aload #15
    //   1619: invokeinterface isEmpty : ()Z
    //   1624: ifeq -> 1656
    //   1627: aload_0
    //   1628: invokevirtual getSuggestedMinimumHeight : ()I
    //   1631: ifle -> 1642
    //   1634: aload_0
    //   1635: invokevirtual getSuggestedMinimumHeight : ()I
    //   1638: istore_1
    //   1639: goto -> 1647
    //   1642: aload_0
    //   1643: getfield itemDefaultHeight : I
    //   1646: istore_1
    //   1647: aload #16
    //   1649: iload_1
    //   1650: putfield element : I
    //   1653: goto -> 1696
    //   1656: iload #7
    //   1658: ldc_w 1073741824
    //   1661: if_icmpeq -> 1696
    //   1664: aload #16
    //   1666: aload #17
    //   1668: getfield element : I
    //   1671: aload_0
    //   1672: getfield _maxConvexHeight : I
    //   1675: isub
    //   1676: aload_0
    //   1677: invokevirtual getPaddingTop : ()I
    //   1680: iadd
    //   1681: aload_0
    //   1682: invokevirtual getPaddingBottom : ()I
    //   1685: iadd
    //   1686: aload_0
    //   1687: invokevirtual getSuggestedMinimumHeight : ()I
    //   1690: invokestatic max : (II)I
    //   1693: putfield element : I
    //   1696: aload_0
    //   1697: aload #19
    //   1699: getfield element : I
    //   1702: aload #16
    //   1704: getfield element : I
    //   1707: aload_0
    //   1708: getfield _maxConvexHeight : I
    //   1711: iadd
    //   1712: invokevirtual setMeasuredDimension : (II)V
    //   1715: return
  }
  
  public final void measureVertical(int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getDslSelector : ()Lcom/angcyo/tablayout/DslSelector;
    //   4: invokevirtual updateVisibleList : ()Ljava/util/List;
    //   7: pop
    //   8: aload_0
    //   9: invokevirtual getDslSelector : ()Lcom/angcyo/tablayout/DslSelector;
    //   12: invokevirtual getVisibleViewList : ()Ljava/util/List;
    //   15: astore #14
    //   17: aload #14
    //   19: invokeinterface size : ()I
    //   24: istore #9
    //   26: iload #9
    //   28: ifne -> 69
    //   31: aload_0
    //   32: invokevirtual getSuggestedMinimumHeight : ()I
    //   35: ifle -> 46
    //   38: aload_0
    //   39: invokevirtual getSuggestedMinimumHeight : ()I
    //   42: istore_3
    //   43: goto -> 51
    //   46: aload_0
    //   47: getfield itemDefaultHeight : I
    //   50: istore_3
    //   51: aload_0
    //   52: iload_3
    //   53: iload_1
    //   54: invokestatic getDefaultSize : (II)I
    //   57: aload_0
    //   58: invokevirtual getSuggestedMinimumHeight : ()I
    //   61: iload_2
    //   62: invokestatic getDefaultSize : (II)I
    //   65: invokevirtual setMeasuredDimension : (II)V
    //   68: return
    //   69: new kotlin/jvm/internal/Ref$IntRef
    //   72: dup
    //   73: invokespecial <init> : ()V
    //   76: astore #15
    //   78: aload #15
    //   80: iload_1
    //   81: invokestatic getSize : (I)I
    //   84: putfield element : I
    //   87: iload_1
    //   88: invokestatic getMode : (I)I
    //   91: istore_3
    //   92: new kotlin/jvm/internal/Ref$IntRef
    //   95: dup
    //   96: invokespecial <init> : ()V
    //   99: astore #16
    //   101: aload #16
    //   103: iload_2
    //   104: invokestatic getSize : (I)I
    //   107: putfield element : I
    //   110: iload_2
    //   111: invokestatic getMode : (I)I
    //   114: istore #8
    //   116: aload_0
    //   117: iconst_0
    //   118: putfield _maxConvexHeight : I
    //   121: new kotlin/jvm/internal/Ref$IntRef
    //   124: dup
    //   125: invokespecial <init> : ()V
    //   128: astore #17
    //   130: aload #17
    //   132: iconst_m1
    //   133: putfield element : I
    //   136: new kotlin/jvm/internal/Ref$IntRef
    //   139: dup
    //   140: invokespecial <init> : ()V
    //   143: astore #12
    //   145: aload #12
    //   147: iconst_m1
    //   148: putfield element : I
    //   151: iload #8
    //   153: ifne -> 172
    //   156: aload #16
    //   158: getfield element : I
    //   161: ifne -> 172
    //   164: aload #16
    //   166: ldc_w 2147483647
    //   169: putfield element : I
    //   172: iload_3
    //   173: ifeq -> 212
    //   176: iload_3
    //   177: ldc_w 1073741824
    //   180: if_icmpeq -> 186
    //   183: goto -> 228
    //   186: aload #12
    //   188: aload #15
    //   190: getfield element : I
    //   193: aload_0
    //   194: invokevirtual getPaddingStart : ()I
    //   197: isub
    //   198: aload_0
    //   199: invokevirtual getPaddingEnd : ()I
    //   202: isub
    //   203: invokestatic exactlyMeasure : (I)I
    //   206: putfield element : I
    //   209: goto -> 228
    //   212: aload #15
    //   214: getfield element : I
    //   217: ifne -> 228
    //   220: aload #15
    //   222: ldc_w 2147483647
    //   225: putfield element : I
    //   228: aload_0
    //   229: getfield drawDivider : Z
    //   232: ifeq -> 268
    //   235: aload_0
    //   236: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   239: astore #11
    //   241: aload #11
    //   243: ifnull -> 268
    //   246: aload #11
    //   248: invokevirtual getDividerHeight : ()I
    //   251: aload #11
    //   253: invokevirtual getDividerMarginTop : ()I
    //   256: iadd
    //   257: aload #11
    //   259: invokevirtual getDividerMarginBottom : ()I
    //   262: iadd
    //   263: istore #5
    //   265: goto -> 271
    //   268: iconst_0
    //   269: istore #5
    //   271: aload_0
    //   272: getfield itemAutoEquWidth : Z
    //   275: istore #10
    //   277: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   280: astore #13
    //   282: iload #10
    //   284: ifeq -> 517
    //   287: aload #14
    //   289: checkcast java/lang/Iterable
    //   292: invokeinterface iterator : ()Ljava/util/Iterator;
    //   297: astore #11
    //   299: iconst_0
    //   300: istore #6
    //   302: iconst_0
    //   303: istore_3
    //   304: aload #11
    //   306: invokeinterface hasNext : ()Z
    //   311: ifeq -> 493
    //   314: aload #11
    //   316: invokeinterface next : ()Ljava/lang/Object;
    //   321: astore #18
    //   323: iload #6
    //   325: ifge -> 331
    //   328: invokestatic throwIndexOverflow : ()V
    //   331: aload #18
    //   333: checkcast android/view/View
    //   336: astore #18
    //   338: aload #18
    //   340: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   343: astore #19
    //   345: aload #19
    //   347: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   350: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   353: aload #19
    //   355: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   358: astore #19
    //   360: aload_0
    //   361: aload #18
    //   363: iload_1
    //   364: iload_2
    //   365: invokevirtual measureChild : (Landroid/view/View;II)V
    //   368: iload_3
    //   369: aload #19
    //   371: getfield topMargin : I
    //   374: aload #19
    //   376: getfield bottomMargin : I
    //   379: iadd
    //   380: aload #18
    //   382: invokevirtual getMeasuredHeight : ()I
    //   385: iadd
    //   386: iadd
    //   387: istore #7
    //   389: iload #7
    //   391: istore_3
    //   392: aload_0
    //   393: getfield drawDivider : Z
    //   396: ifeq -> 487
    //   399: aload_0
    //   400: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   403: astore #18
    //   405: aload #18
    //   407: ifnull -> 442
    //   410: iload #7
    //   412: istore #4
    //   414: aload #18
    //   416: iload #6
    //   418: aload #14
    //   420: invokeinterface size : ()I
    //   425: invokevirtual haveBeforeDivider : (II)Z
    //   428: iconst_1
    //   429: if_icmpne -> 446
    //   432: iload #7
    //   434: iload #5
    //   436: iadd
    //   437: istore #4
    //   439: goto -> 446
    //   442: iload #7
    //   444: istore #4
    //   446: aload_0
    //   447: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   450: astore #18
    //   452: iload #4
    //   454: istore_3
    //   455: aload #18
    //   457: ifnull -> 487
    //   460: iload #4
    //   462: istore_3
    //   463: aload #18
    //   465: iload #6
    //   467: aload #14
    //   469: invokeinterface size : ()I
    //   474: invokevirtual haveAfterDivider : (II)Z
    //   477: iconst_1
    //   478: if_icmpne -> 487
    //   481: iload #4
    //   483: iload #5
    //   485: iadd
    //   486: istore_3
    //   487: iinc #6, 1
    //   490: goto -> 304
    //   493: iload_3
    //   494: aload #16
    //   496: getfield element : I
    //   499: if_icmpgt -> 508
    //   502: iconst_1
    //   503: istore #10
    //   505: goto -> 511
    //   508: iconst_0
    //   509: istore #10
    //   511: aload_0
    //   512: iload #10
    //   514: putfield itemIsEquWidth : Z
    //   517: aload_0
    //   518: getfield itemEquWidthCountRange : Lkotlin/ranges/IntRange;
    //   521: astore #11
    //   523: aload #11
    //   525: ifnull -> 539
    //   528: aload_0
    //   529: aload #11
    //   531: iload #9
    //   533: invokevirtual contains : (I)Z
    //   536: putfield itemIsEquWidth : Z
    //   539: aload_0
    //   540: getfield itemIsEquWidth : Z
    //   543: ifeq -> 769
    //   546: aload_0
    //   547: getfield itemWidth : I
    //   550: istore_1
    //   551: iload_1
    //   552: ifle -> 558
    //   555: goto -> 761
    //   558: aload_0
    //   559: invokevirtual getPaddingTop : ()I
    //   562: aload_0
    //   563: invokevirtual getPaddingBottom : ()I
    //   566: iadd
    //   567: istore_2
    //   568: aload #14
    //   570: checkcast java/lang/Iterable
    //   573: invokeinterface iterator : ()Ljava/util/Iterator;
    //   578: astore #11
    //   580: iconst_0
    //   581: istore #4
    //   583: aload #11
    //   585: invokeinterface hasNext : ()Z
    //   590: ifeq -> 750
    //   593: aload #11
    //   595: invokeinterface next : ()Ljava/lang/Object;
    //   600: astore #18
    //   602: iload #4
    //   604: ifge -> 610
    //   607: invokestatic throwIndexOverflow : ()V
    //   610: aload #18
    //   612: checkcast android/view/View
    //   615: astore #18
    //   617: iload_2
    //   618: istore_3
    //   619: aload_0
    //   620: getfield drawDivider : Z
    //   623: ifeq -> 708
    //   626: aload_0
    //   627: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   630: astore #19
    //   632: aload #19
    //   634: ifnull -> 665
    //   637: iload_2
    //   638: istore_1
    //   639: aload #19
    //   641: iload #4
    //   643: aload #14
    //   645: invokeinterface size : ()I
    //   650: invokevirtual haveBeforeDivider : (II)Z
    //   653: iconst_1
    //   654: if_icmpne -> 667
    //   657: iload_2
    //   658: iload #5
    //   660: iadd
    //   661: istore_1
    //   662: goto -> 667
    //   665: iload_2
    //   666: istore_1
    //   667: aload_0
    //   668: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   671: astore #19
    //   673: iload_1
    //   674: istore_3
    //   675: aload #19
    //   677: ifnull -> 708
    //   680: iload_1
    //   681: istore_3
    //   682: aload #19
    //   684: iload #4
    //   686: aload #14
    //   688: invokeinterface size : ()I
    //   693: invokevirtual haveAfterDivider : (II)Z
    //   696: iconst_1
    //   697: if_icmpne -> 708
    //   700: iload_1
    //   701: iload #5
    //   703: iadd
    //   704: istore_3
    //   705: goto -> 708
    //   708: aload #18
    //   710: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   713: astore #18
    //   715: aload #18
    //   717: ldc_w 'null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams'
    //   720: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   723: aload #18
    //   725: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   728: astore #18
    //   730: iload_3
    //   731: aload #18
    //   733: getfield topMargin : I
    //   736: aload #18
    //   738: getfield bottomMargin : I
    //   741: iadd
    //   742: iadd
    //   743: istore_2
    //   744: iinc #4, 1
    //   747: goto -> 583
    //   750: aload #16
    //   752: getfield element : I
    //   755: iload_2
    //   756: isub
    //   757: iload #9
    //   759: idiv
    //   760: istore_1
    //   761: iload_1
    //   762: invokestatic exactlyMeasure : (I)I
    //   765: istore_2
    //   766: goto -> 771
    //   769: iconst_m1
    //   770: istore_2
    //   771: aload_0
    //   772: iconst_0
    //   773: putfield _childAllWidthSum : I
    //   776: new kotlin/jvm/internal/Ref$BooleanRef
    //   779: dup
    //   780: invokespecial <init> : ()V
    //   783: astore #18
    //   785: aload #14
    //   787: checkcast java/lang/Iterable
    //   790: astore #19
    //   792: aload #19
    //   794: invokeinterface iterator : ()Ljava/util/Iterator;
    //   799: astore #20
    //   801: iconst_0
    //   802: istore #7
    //   804: iconst_0
    //   805: istore #6
    //   807: iload #8
    //   809: istore #4
    //   811: aload #13
    //   813: astore #11
    //   815: aload #20
    //   817: invokeinterface hasNext : ()Z
    //   822: ifeq -> 1181
    //   825: aload #20
    //   827: invokeinterface next : ()Ljava/lang/Object;
    //   832: astore #13
    //   834: iload #7
    //   836: ifge -> 842
    //   839: invokestatic throwIndexOverflow : ()V
    //   842: aload #13
    //   844: checkcast android/view/View
    //   847: astore #13
    //   849: aload #13
    //   851: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   854: astore #21
    //   856: aload #21
    //   858: aload #11
    //   860: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   863: aload #21
    //   865: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   868: astore #22
    //   870: aload #22
    //   872: invokevirtual getWeight : ()F
    //   875: fconst_0
    //   876: fcmpg
    //   877: ifge -> 1053
    //   880: aload_0
    //   881: checkcast android/view/View
    //   884: aload #22
    //   886: invokevirtual getLayoutWidth : ()Ljava/lang/String;
    //   889: aload #22
    //   891: invokevirtual getLayoutHeight : ()Ljava/lang/String;
    //   894: aload #15
    //   896: getfield element : I
    //   899: aload #16
    //   901: getfield element : I
    //   904: iconst_0
    //   905: iconst_0
    //   906: invokestatic calcLayoutWidthHeight : (Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IIII)[I
    //   909: astore #21
    //   911: aload_0
    //   912: getfield itemIsEquWidth : Z
    //   915: ifeq -> 923
    //   918: iload_2
    //   919: istore_1
    //   920: goto -> 1010
    //   923: aload #21
    //   925: iconst_1
    //   926: iaload
    //   927: istore_1
    //   928: iload_1
    //   929: ifle -> 940
    //   932: iload_1
    //   933: invokestatic exactlyMeasure : (I)I
    //   936: istore_1
    //   937: goto -> 1010
    //   940: aload #22
    //   942: getfield height : I
    //   945: iconst_m1
    //   946: if_icmpne -> 971
    //   949: aload #16
    //   951: getfield element : I
    //   954: aload_0
    //   955: invokevirtual getPaddingTop : ()I
    //   958: isub
    //   959: aload_0
    //   960: invokevirtual getPaddingBottom : ()I
    //   963: isub
    //   964: invokestatic exactlyMeasure : (I)I
    //   967: istore_1
    //   968: goto -> 1010
    //   971: aload #22
    //   973: getfield height : I
    //   976: ifle -> 991
    //   979: aload #22
    //   981: getfield height : I
    //   984: invokestatic exactlyMeasure : (I)I
    //   987: istore_1
    //   988: goto -> 1010
    //   991: aload #16
    //   993: getfield element : I
    //   996: aload_0
    //   997: invokevirtual getPaddingTop : ()I
    //   1000: isub
    //   1001: aload_0
    //   1002: invokevirtual getPaddingBottom : ()I
    //   1005: isub
    //   1006: invokestatic atmostMeasure : (I)I
    //   1009: istore_1
    //   1010: aload #17
    //   1012: iload_1
    //   1013: putfield element : I
    //   1016: aload_0
    //   1017: aload #15
    //   1019: aload #16
    //   1021: aload #18
    //   1023: aload #12
    //   1025: aload #17
    //   1027: aload #13
    //   1029: invokestatic measureVertical$measureChild$22 : (Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V
    //   1032: aload #13
    //   1034: invokevirtual getMeasuredHeight : ()I
    //   1037: aload #22
    //   1039: getfield topMargin : I
    //   1042: iadd
    //   1043: istore_3
    //   1044: aload #22
    //   1046: getfield bottomMargin : I
    //   1049: istore_1
    //   1050: goto -> 1065
    //   1053: aload #22
    //   1055: getfield topMargin : I
    //   1058: istore_3
    //   1059: aload #22
    //   1061: getfield bottomMargin : I
    //   1064: istore_1
    //   1065: iload_3
    //   1066: iload_1
    //   1067: iadd
    //   1068: istore #8
    //   1070: iload #8
    //   1072: istore_1
    //   1073: aload_0
    //   1074: getfield drawDivider : Z
    //   1077: ifeq -> 1159
    //   1080: aload_0
    //   1081: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   1084: astore #13
    //   1086: iload #8
    //   1088: istore_3
    //   1089: aload #13
    //   1091: ifnull -> 1121
    //   1094: iload #8
    //   1096: istore_3
    //   1097: aload #13
    //   1099: iload #7
    //   1101: aload #14
    //   1103: invokeinterface size : ()I
    //   1108: invokevirtual haveBeforeDivider : (II)Z
    //   1111: iconst_1
    //   1112: if_icmpne -> 1121
    //   1115: iload #8
    //   1117: iload #5
    //   1119: iadd
    //   1120: istore_3
    //   1121: aload_0
    //   1122: getfield tabDivider : Lcom/angcyo/tablayout/DslTabDivider;
    //   1125: astore #13
    //   1127: iload_3
    //   1128: istore_1
    //   1129: aload #13
    //   1131: ifnull -> 1159
    //   1134: iload_3
    //   1135: istore_1
    //   1136: aload #13
    //   1138: iload #7
    //   1140: aload #14
    //   1142: invokeinterface size : ()I
    //   1147: invokevirtual haveAfterDivider : (II)Z
    //   1150: iconst_1
    //   1151: if_icmpne -> 1159
    //   1154: iload_3
    //   1155: iload #5
    //   1157: iadd
    //   1158: istore_1
    //   1159: iload #6
    //   1161: iload_1
    //   1162: iadd
    //   1163: istore #6
    //   1165: aload_0
    //   1166: aload_0
    //   1167: getfield _childAllWidthSum : I
    //   1170: iload_1
    //   1171: iadd
    //   1172: putfield _childAllWidthSum : I
    //   1175: iinc #7, 1
    //   1178: goto -> 815
    //   1181: aload #16
    //   1183: getfield element : I
    //   1186: iload #6
    //   1188: isub
    //   1189: istore_3
    //   1190: aload #19
    //   1192: invokeinterface iterator : ()Ljava/util/Iterator;
    //   1197: astore #13
    //   1199: aload #13
    //   1201: invokeinterface hasNext : ()Z
    //   1206: ifeq -> 1442
    //   1209: aload #13
    //   1211: invokeinterface next : ()Ljava/lang/Object;
    //   1216: checkcast android/view/View
    //   1219: astore #19
    //   1221: aload #19
    //   1223: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   1226: astore #20
    //   1228: aload #20
    //   1230: aload #11
    //   1232: invokestatic checkNotNull : (Ljava/lang/Object;Ljava/lang/String;)V
    //   1235: aload #20
    //   1237: checkcast com/angcyo/tablayout/DslTabLayout$LayoutParams
    //   1240: astore #20
    //   1242: aload #20
    //   1244: invokevirtual getWeight : ()F
    //   1247: fconst_0
    //   1248: fcmpl
    //   1249: ifle -> 1439
    //   1252: aload_0
    //   1253: checkcast android/view/View
    //   1256: aload #20
    //   1258: invokevirtual getLayoutWidth : ()Ljava/lang/String;
    //   1261: aload #20
    //   1263: invokevirtual getLayoutHeight : ()Ljava/lang/String;
    //   1266: aload #15
    //   1268: getfield element : I
    //   1271: aload #16
    //   1273: getfield element : I
    //   1276: iconst_0
    //   1277: iconst_0
    //   1278: invokestatic calcLayoutWidthHeight : (Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IIII)[I
    //   1281: astore #21
    //   1283: aload_0
    //   1284: getfield itemIsEquWidth : Z
    //   1287: ifeq -> 1295
    //   1290: iload_2
    //   1291: istore_1
    //   1292: goto -> 1400
    //   1295: iload_3
    //   1296: ifle -> 1314
    //   1299: iload_3
    //   1300: i2f
    //   1301: aload #20
    //   1303: invokevirtual getWeight : ()F
    //   1306: fmul
    //   1307: invokestatic exactlyMeasure : (F)I
    //   1310: istore_1
    //   1311: goto -> 1292
    //   1314: aload #21
    //   1316: iconst_1
    //   1317: iaload
    //   1318: ifle -> 1330
    //   1321: iload #6
    //   1323: invokestatic exactlyMeasure : (I)I
    //   1326: istore_1
    //   1327: goto -> 1292
    //   1330: aload #20
    //   1332: getfield height : I
    //   1335: iconst_m1
    //   1336: if_icmpne -> 1361
    //   1339: aload #16
    //   1341: getfield element : I
    //   1344: aload_0
    //   1345: invokevirtual getPaddingTop : ()I
    //   1348: isub
    //   1349: aload_0
    //   1350: invokevirtual getPaddingBottom : ()I
    //   1353: isub
    //   1354: invokestatic exactlyMeasure : (I)I
    //   1357: istore_1
    //   1358: goto -> 1400
    //   1361: aload #20
    //   1363: getfield height : I
    //   1366: ifle -> 1381
    //   1369: aload #20
    //   1371: getfield height : I
    //   1374: invokestatic exactlyMeasure : (I)I
    //   1377: istore_1
    //   1378: goto -> 1400
    //   1381: aload #16
    //   1383: getfield element : I
    //   1386: aload_0
    //   1387: invokevirtual getPaddingTop : ()I
    //   1390: isub
    //   1391: aload_0
    //   1392: invokevirtual getPaddingBottom : ()I
    //   1395: isub
    //   1396: invokestatic atmostMeasure : (I)I
    //   1399: istore_1
    //   1400: aload #17
    //   1402: iload_1
    //   1403: putfield element : I
    //   1406: aload_0
    //   1407: aload #15
    //   1409: aload #16
    //   1411: aload #18
    //   1413: aload #12
    //   1415: aload #17
    //   1417: aload #19
    //   1419: invokestatic measureVertical$measureChild$22 : (Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V
    //   1422: aload_0
    //   1423: aload_0
    //   1424: getfield _childAllWidthSum : I
    //   1427: aload #19
    //   1429: invokevirtual getMeasuredHeight : ()I
    //   1432: iadd
    //   1433: putfield _childAllWidthSum : I
    //   1436: goto -> 1439
    //   1439: goto -> 1199
    //   1442: iload #4
    //   1444: ldc_w 1073741824
    //   1447: if_icmpeq -> 1477
    //   1450: aload #16
    //   1452: aload_0
    //   1453: getfield _childAllWidthSum : I
    //   1456: aload_0
    //   1457: invokevirtual getPaddingTop : ()I
    //   1460: iadd
    //   1461: aload_0
    //   1462: invokevirtual getPaddingBottom : ()I
    //   1465: iadd
    //   1466: aload #16
    //   1468: getfield element : I
    //   1471: invokestatic min : (II)I
    //   1474: putfield element : I
    //   1477: aload #14
    //   1479: invokeinterface isEmpty : ()Z
    //   1484: ifeq -> 1513
    //   1487: aload_0
    //   1488: invokevirtual getSuggestedMinimumWidth : ()I
    //   1491: ifle -> 1502
    //   1494: aload_0
    //   1495: invokevirtual getSuggestedMinimumWidth : ()I
    //   1498: istore_1
    //   1499: goto -> 1507
    //   1502: aload_0
    //   1503: getfield itemDefaultHeight : I
    //   1506: istore_1
    //   1507: aload #15
    //   1509: iload_1
    //   1510: putfield element : I
    //   1513: aload_0
    //   1514: aload #15
    //   1516: getfield element : I
    //   1519: aload_0
    //   1520: getfield _maxConvexHeight : I
    //   1523: iadd
    //   1524: aload #16
    //   1526: getfield element : I
    //   1529: invokevirtual setMeasuredDimension : (II)V
    //   1532: return
  }
  
  public final void observeIndexChange(Function1<? super DslTabLayoutConfig, Unit> paramFunction1, Function4<? super Integer, ? super Integer, ? super Boolean, ? super Boolean, Unit> paramFunction4) {
    Intrinsics.checkNotNullParameter(paramFunction1, "config");
    Intrinsics.checkNotNullParameter(paramFunction4, "action");
    configTabLayoutConfig(new DslTabLayout$observeIndexChange$2(paramFunction1, paramFunction4));
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    super.onDraw(paramCanvas);
    if (this.drawBorder)
      holdLocation(paramCanvas, new DslTabLayout$onDraw$1(paramCanvas)); 
    if (this.drawIndicator && !LibExKt.have(this.tabIndicator.getIndicatorStyle(), 4096))
      this.tabIndicator.draw(paramCanvas); 
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
  }
  
  public void onFlingChange(float paramFloat) {
    if (getNeedScroll())
      if (this.tabEnableSelectorMode) {
        if (isHorizontal() && isLayoutRtl()) {
          if (paramFloat < 0.0F) {
            setCurrentItem$default(this, getDslSelector().getDslSelectIndex() - 1, false, true, 2, (Object)null);
          } else if (paramFloat > 0.0F) {
            setCurrentItem$default(this, getDslSelector().getDslSelectIndex() + 1, false, true, 2, (Object)null);
          } 
        } else if (paramFloat < 0.0F) {
          setCurrentItem$default(this, getDslSelector().getDslSelectIndex() + 1, false, true, 2, (Object)null);
        } else if (paramFloat > 0.0F) {
          setCurrentItem$default(this, getDslSelector().getDslSelectIndex() - 1, false, true, 2, (Object)null);
        } 
      } else if (isHorizontal()) {
        if (isLayoutRtl()) {
          startFling(-((int)paramFloat), getMinScrollX(), 0);
        } else {
          startFling(-((int)paramFloat), 0, getMaxScrollX());
        } 
      } else {
        startFling(-((int)paramFloat), 0, getMaxHeight());
      }  
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    // Byte code:
    //   0: aload_1
    //   1: ldc_w 'ev'
    //   4: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
    //   7: aload_0
    //   8: invokevirtual getNeedScroll : ()Z
    //   11: istore_2
    //   12: iconst_1
    //   13: istore_3
    //   14: iload_2
    //   15: ifeq -> 70
    //   18: aload_1
    //   19: invokevirtual getActionMasked : ()I
    //   22: ifne -> 39
    //   25: aload_0
    //   26: invokevirtual get_overScroller : ()Landroid/widget/OverScroller;
    //   29: invokevirtual abortAnimation : ()V
    //   32: aload_0
    //   33: invokevirtual get_scrollAnimator : ()Landroid/animation/ValueAnimator;
    //   36: invokevirtual cancel : ()V
    //   39: aload_0
    //   40: invokevirtual isEnabled : ()Z
    //   43: ifeq -> 86
    //   46: aload_0
    //   47: aload_1
    //   48: invokespecial onInterceptTouchEvent : (Landroid/view/MotionEvent;)Z
    //   51: ifne -> 65
    //   54: aload_0
    //   55: invokevirtual get_gestureDetector : ()Landroidx/core/view/GestureDetectorCompat;
    //   58: aload_1
    //   59: invokevirtual onTouchEvent : (Landroid/view/MotionEvent;)Z
    //   62: ifeq -> 86
    //   65: iconst_1
    //   66: istore_2
    //   67: goto -> 88
    //   70: aload_0
    //   71: invokevirtual isEnabled : ()Z
    //   74: ifeq -> 86
    //   77: aload_0
    //   78: aload_1
    //   79: invokespecial onInterceptTouchEvent : (Landroid/view/MotionEvent;)Z
    //   82: istore_2
    //   83: goto -> 88
    //   86: iconst_0
    //   87: istore_2
    //   88: aload_0
    //   89: invokevirtual isEnabled : ()Z
    //   92: ifeq -> 107
    //   95: aload_0
    //   96: getfield itemEnableSelector : Z
    //   99: ifeq -> 109
    //   102: iload_2
    //   103: istore_3
    //   104: goto -> 109
    //   107: iconst_0
    //   108: istore_3
    //   109: iload_3
    //   110: ireturn
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (isHorizontal()) {
      layoutHorizontal(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    } else {
      layoutVertical(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    if (getDslSelector().getDslSelectIndex() < 0)
      setCurrentItem$default(this, this.tabDefaultIndex, false, false, 6, (Object)null); 
    if (isHorizontal()) {
      measureHorizontal(paramInt1, paramInt2);
    } else {
      measureVertical(paramInt1, paramInt2);
    } 
  }
  
  public final void onPageScrollStateChanged(int paramInt) {
    this._viewPagerScrollState = paramInt;
    if (paramInt == 0) {
      _onAnimateEnd();
      getDslSelector().updateStyle();
    } 
  }
  
  public final void onPageScrolled(int paramInt1, float paramFloat, int paramInt2) {
    if (isAnimatorStart())
      return; 
    ViewPagerDelegate viewPagerDelegate = this._viewPagerDelegate;
    if (viewPagerDelegate != null) {
      paramInt2 = viewPagerDelegate.onGetCurrentItem();
    } else {
      paramInt2 = 0;
    } 
    if (paramInt1 < paramInt2) {
      if (this._viewPagerScrollState == 1) {
        this.tabIndicator.setCurrentIndex(paramInt1 + 1);
        this.tabIndicator.set_targetIndex(paramInt1);
      } 
      _onAnimateValue(true - paramFloat);
    } else {
      if (this._viewPagerScrollState == 1) {
        this.tabIndicator.setCurrentIndex(paramInt1);
        this.tabIndicator.set_targetIndex(paramInt1 + 1);
      } 
      _onAnimateValue(paramFloat);
    } 
  }
  
  public final void onPageSelected(int paramInt) {
    setCurrentItem(paramInt, true, false);
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    Bundle bundle;
    if (paramParcelable instanceof Bundle) {
      bundle = (Bundle)paramParcelable;
      super.onRestoreInstanceState(bundle.getParcelable("old"));
      this.tabDefaultIndex = bundle.getInt("defaultIndex", this.tabDefaultIndex);
      int i = bundle.getInt("currentIndex", -1);
      getDslSelector().setDslSelectIndex(-1);
      if (i > 0)
        setCurrentItem(i, true, false); 
    } else {
      super.onRestoreInstanceState((Parcelable)bundle);
    } 
  }
  
  public void onRtlPropertiesChanged(int paramInt) {
    super.onRtlPropertiesChanged(paramInt);
    if (paramInt != this._layoutDirection) {
      this._layoutDirection = paramInt;
      if (this.orientation == 0) {
        updateTabLayout();
        requestLayout();
      } 
    } 
  }
  
  protected Parcelable onSaveInstanceState() {
    Parcelable parcelable = super.onSaveInstanceState();
    Bundle bundle = new Bundle();
    bundle.putParcelable("old", parcelable);
    bundle.putInt("defaultIndex", this.tabDefaultIndex);
    bundle.putInt("currentIndex", getCurrentItemIndex());
    return (Parcelable)bundle;
  }
  
  public boolean onScrollChange(float paramFloat) {
    if (getNeedScroll()) {
      getParent().requestDisallowInterceptTouchEvent(true);
      if (!this.tabEnableSelectorMode)
        if (isHorizontal()) {
          scrollBy((int)paramFloat, 0);
        } else {
          scrollBy(0, (int)paramFloat);
        }  
      return true;
    } 
    return false;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    restoreScroll();
    if (getDslSelector().getDslSelectIndex() < 0) {
      setCurrentItem$default(this, this.tabDefaultIndex, false, false, 6, (Object)null);
    } else if (this.layoutScrollToTarget || this.isFirstLayout) {
      _scrollToTarget(getDslSelector().getDslSelectIndex(), this.layoutScrollAnim);
      this.isFirstLayout = false;
    } 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    Intrinsics.checkNotNullParameter(paramMotionEvent, "event");
    boolean bool = isEnabled();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (bool) {
      if (getNeedScroll()) {
        get_gestureDetector().onTouchEvent(paramMotionEvent);
        if (paramMotionEvent.getActionMasked() == 3 || paramMotionEvent.getActionMasked() == 1) {
          getParent().requestDisallowInterceptTouchEvent(false);
          return true;
        } 
        if (paramMotionEvent.getActionMasked() == 0)
          get_overScroller().abortAnimation(); 
        return true;
      } 
      bool1 = bool2;
      if (isEnabled()) {
        bool1 = bool2;
        if (super.onTouchEvent(paramMotionEvent))
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public void onViewAdded(View paramView) {
    super.onViewAdded(paramView);
    updateTabLayout();
  }
  
  public void onViewRemoved(View paramView) {
    super.onViewRemoved(paramView);
    updateTabLayout();
  }
  
  public final void restoreScroll() {
    if ((this.itemIsEquWidth || !getNeedScroll()) && (getScrollX() != 0 || getScrollY() != 0))
      scrollTo(0, 0); 
  }
  
  public void scrollTo(int paramInt1, int paramInt2) {
    if (isHorizontal()) {
      if (paramInt1 > getMaxScrollX()) {
        super.scrollTo(getMaxScrollX(), 0);
      } else if (paramInt1 < getMinScrollX()) {
        super.scrollTo(getMinScrollX(), 0);
      } else {
        super.scrollTo(paramInt1, 0);
      } 
    } else if (paramInt2 > getMaxScrollY()) {
      super.scrollTo(0, getMaxScrollY());
    } else if (paramInt2 < getMinScrollY()) {
      super.scrollTo(0, getMinScrollY());
    } else {
      super.scrollTo(0, paramInt2);
    } 
  }
  
  public final void setCurrentItem(int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    if (getCurrentItemIndex() == paramInt) {
      _scrollToTarget(paramInt, this.tabIndicator.getIndicatorAnim());
      return;
    } 
    DslSelector.selector$default(getDslSelector(), paramInt, true, paramBoolean1, paramBoolean2, false, 16, null);
  }
  
  public final void setDrawBadge(boolean paramBoolean) {
    this.drawBadge = paramBoolean;
  }
  
  public final void setDrawBorder(boolean paramBoolean) {
    this.drawBorder = paramBoolean;
  }
  
  public final void setDrawDivider(boolean paramBoolean) {
    this.drawDivider = paramBoolean;
  }
  
  public final void setDrawHighlight(boolean paramBoolean) {
    this.drawHighlight = paramBoolean;
  }
  
  public final void setDrawIndicator(boolean paramBoolean) {
    this.drawIndicator = paramBoolean;
  }
  
  public final void setFirstLayout(boolean paramBoolean) {
    this.isFirstLayout = paramBoolean;
  }
  
  public final void setItemAutoEquWidth(boolean paramBoolean) {
    this.itemAutoEquWidth = paramBoolean;
  }
  
  public final void setItemDefaultHeight(int paramInt) {
    this.itemDefaultHeight = paramInt;
  }
  
  public final void setItemEnableSelector(boolean paramBoolean) {
    this.itemEnableSelector = paramBoolean;
  }
  
  public final void setItemEquWidthCountRange(IntRange paramIntRange) {
    this.itemEquWidthCountRange = paramIntRange;
  }
  
  public final void setItemIsEquWidth(boolean paramBoolean) {
    this.itemIsEquWidth = paramBoolean;
  }
  
  public final void setItemWidth(int paramInt) {
    this.itemWidth = paramInt;
  }
  
  public final void setLayoutScrollAnim(boolean paramBoolean) {
    this.layoutScrollAnim = paramBoolean;
  }
  
  public final void setLayoutScrollToTarget(boolean paramBoolean) {
    this.layoutScrollToTarget = paramBoolean;
  }
  
  public final void setOnTabBadgeConfig(Function3<? super View, ? super DslTabBadge, ? super Integer, TabBadgeConfig> paramFunction3) {
    Intrinsics.checkNotNullParameter(paramFunction3, "<set-?>");
    this.onTabBadgeConfig = paramFunction3;
  }
  
  public final void setOrientation(int paramInt) {
    this.orientation = paramInt;
  }
  
  public final void setScrollAnimDuration(int paramInt) {
    this.scrollAnimDuration = paramInt;
  }
  
  public final void setTabBadge(DslTabBadge paramDslTabBadge) {
    this.tabBadge = paramDslTabBadge;
    if (paramDslTabBadge != null)
      paramDslTabBadge.setCallback((Drawable.Callback)this); 
    DslTabBadge dslTabBadge = this.tabBadge;
    if (dslTabBadge != null) {
      Context context = getContext();
      Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
      dslTabBadge.initAttribute(context, this.attributeSet);
    } 
  }
  
  public final void setTabBorder(DslTabBorder paramDslTabBorder) {
    this.tabBorder = paramDslTabBorder;
    if (paramDslTabBorder != null)
      paramDslTabBorder.setCallback((Drawable.Callback)this); 
    paramDslTabBorder = this.tabBorder;
    if (paramDslTabBorder != null) {
      Context context = getContext();
      Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
      paramDslTabBorder.initAttribute(context, this.attributeSet);
    } 
  }
  
  public final void setTabConvexBackgroundDrawable(Drawable paramDrawable) {
    this.tabConvexBackgroundDrawable = paramDrawable;
  }
  
  public final void setTabDefaultIndex(int paramInt) {
    this.tabDefaultIndex = paramInt;
  }
  
  public final void setTabDivider(DslTabDivider paramDslTabDivider) {
    this.tabDivider = paramDslTabDivider;
    if (paramDslTabDivider != null)
      paramDslTabDivider.setCallback((Drawable.Callback)this); 
    DslTabDivider dslTabDivider = this.tabDivider;
    if (dslTabDivider != null) {
      Context context = getContext();
      Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
      dslTabDivider.initAttribute(context, this.attributeSet);
    } 
  }
  
  public final void setTabEnableSelectorMode(boolean paramBoolean) {
    this.tabEnableSelectorMode = paramBoolean;
  }
  
  public final void setTabHighlight(DslTabHighlight paramDslTabHighlight) {
    this.tabHighlight = paramDslTabHighlight;
    if (paramDslTabHighlight != null)
      paramDslTabHighlight.setCallback((Drawable.Callback)this); 
    DslTabHighlight dslTabHighlight = this.tabHighlight;
    if (dslTabHighlight != null) {
      Context context = getContext();
      Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
      dslTabHighlight.initAttribute(context, this.attributeSet);
    } 
  }
  
  public final void setTabIndicator(DslTabIndicator paramDslTabIndicator) {
    Intrinsics.checkNotNullParameter(paramDslTabIndicator, "value");
    this.tabIndicator = paramDslTabIndicator;
    Context context = getContext();
    Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
    paramDslTabIndicator.initAttribute(context, this.attributeSet);
  }
  
  public final void setTabIndicatorAnimationDuration(long paramLong) {
    this.tabIndicatorAnimationDuration = paramLong;
  }
  
  public final void setTabLayoutConfig(DslTabLayoutConfig paramDslTabLayoutConfig) {
    this.tabLayoutConfig = paramDslTabLayoutConfig;
    if (paramDslTabLayoutConfig != null) {
      Context context = getContext();
      Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
      paramDslTabLayoutConfig.initAttribute(context, this.attributeSet);
    } 
  }
  
  public final void setTabLayoutConfig(DslTabLayoutConfig paramDslTabLayoutConfig, Function1<? super DslTabLayoutConfig, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramDslTabLayoutConfig, "config");
    Intrinsics.checkNotNullParameter(paramFunction1, "doIt");
    setTabLayoutConfig(paramDslTabLayoutConfig);
    configTabLayoutConfig(paramFunction1);
  }
  
  public final void set_childAllWidthSum(int paramInt) {
    this._childAllWidthSum = paramInt;
  }
  
  public final void set_layoutDirection(int paramInt) {
    this._layoutDirection = paramInt;
  }
  
  public final void set_maxConvexHeight(int paramInt) {
    this._maxConvexHeight = paramInt;
  }
  
  public final void set_maxFlingVelocity(int paramInt) {
    this._maxFlingVelocity = paramInt;
  }
  
  public final void set_minFlingVelocity(int paramInt) {
    this._minFlingVelocity = paramInt;
  }
  
  public final void set_touchSlop(int paramInt) {
    this._touchSlop = paramInt;
  }
  
  public final void set_viewPagerDelegate(ViewPagerDelegate paramViewPagerDelegate) {
    this._viewPagerDelegate = paramViewPagerDelegate;
  }
  
  public final void set_viewPagerScrollState(int paramInt) {
    this._viewPagerScrollState = paramInt;
  }
  
  public final void setupViewPager(ViewPagerDelegate paramViewPagerDelegate) {
    Intrinsics.checkNotNullParameter(paramViewPagerDelegate, "viewPagerDelegate");
    this._viewPagerDelegate = paramViewPagerDelegate;
  }
  
  public final void startFling(int paramInt1, int paramInt2, int paramInt3) {
    paramInt1 = startFling$velocity(this, paramInt1);
    get_overScroller().abortAnimation();
    if (isHorizontal()) {
      get_overScroller().fling(getScrollX(), getScrollY(), paramInt1, 0, paramInt2, paramInt3, 0, 0, getMeasuredWidth(), 0);
    } else {
      get_overScroller().fling(getScrollX(), getScrollY(), 0, paramInt1, 0, 0, paramInt2, paramInt3, 0, getMeasuredHeight());
    } 
    postInvalidate();
  }
  
  public final void startScroll(int paramInt) {
    get_overScroller().abortAnimation();
    if (isHorizontal()) {
      get_overScroller().startScroll(getScrollX(), getScrollY(), paramInt, 0, this.scrollAnimDuration);
    } else {
      get_overScroller().startScroll(getScrollX(), getScrollY(), 0, paramInt, this.scrollAnimDuration);
    } 
    ViewCompat.postInvalidateOnAnimation((View)this);
  }
  
  public final void updateItemEquWidthCountRange(String paramString) {
    // Byte code:
    //   0: aload_1
    //   1: checkcast java/lang/CharSequence
    //   4: astore_1
    //   5: aload_1
    //   6: ifnull -> 197
    //   9: aload_1
    //   10: invokestatic isBlank : (Ljava/lang/CharSequence;)Z
    //   13: ifeq -> 19
    //   16: goto -> 197
    //   19: iconst_0
    //   20: istore_3
    //   21: aload_1
    //   22: iconst_1
    //   23: anewarray java/lang/String
    //   26: dup
    //   27: iconst_0
    //   28: ldc_w '~'
    //   31: aastore
    //   32: iconst_0
    //   33: iconst_0
    //   34: bipush #6
    //   36: aconst_null
    //   37: invokestatic split$default : (Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;
    //   40: astore_1
    //   41: aload_1
    //   42: checkcast java/util/Collection
    //   45: invokestatic size : (Ljava/util/Collection;)I
    //   48: istore_2
    //   49: ldc_w 2147483647
    //   52: istore #4
    //   54: iload_2
    //   55: iconst_2
    //   56: if_icmplt -> 145
    //   59: aload_1
    //   60: iconst_0
    //   61: invokestatic getOrNull : (Ljava/util/List;I)Ljava/lang/Object;
    //   64: checkcast java/lang/String
    //   67: astore #5
    //   69: iload_3
    //   70: istore_2
    //   71: aload #5
    //   73: ifnull -> 96
    //   76: aload #5
    //   78: invokestatic toIntOrNull : (Ljava/lang/String;)Ljava/lang/Integer;
    //   81: astore #5
    //   83: iload_3
    //   84: istore_2
    //   85: aload #5
    //   87: ifnull -> 96
    //   90: aload #5
    //   92: invokevirtual intValue : ()I
    //   95: istore_2
    //   96: aload_1
    //   97: iconst_1
    //   98: invokestatic getOrNull : (Ljava/util/List;I)Ljava/lang/Object;
    //   101: checkcast java/lang/String
    //   104: astore_1
    //   105: iload #4
    //   107: istore_3
    //   108: aload_1
    //   109: ifnull -> 129
    //   112: aload_1
    //   113: invokestatic toIntOrNull : (Ljava/lang/String;)Ljava/lang/Integer;
    //   116: astore_1
    //   117: iload #4
    //   119: istore_3
    //   120: aload_1
    //   121: ifnull -> 129
    //   124: aload_1
    //   125: invokevirtual intValue : ()I
    //   128: istore_3
    //   129: aload_0
    //   130: new kotlin/ranges/IntRange
    //   133: dup
    //   134: iload_2
    //   135: iload_3
    //   136: invokespecial <init> : (II)V
    //   139: putfield itemEquWidthCountRange : Lkotlin/ranges/IntRange;
    //   142: goto -> 202
    //   145: aload_1
    //   146: iconst_0
    //   147: invokestatic getOrNull : (Ljava/util/List;I)Ljava/lang/Object;
    //   150: checkcast java/lang/String
    //   153: astore_1
    //   154: aload_1
    //   155: ifnull -> 175
    //   158: aload_1
    //   159: invokestatic toIntOrNull : (Ljava/lang/String;)Ljava/lang/Integer;
    //   162: astore_1
    //   163: aload_1
    //   164: ifnull -> 175
    //   167: aload_1
    //   168: invokevirtual intValue : ()I
    //   171: istore_2
    //   172: goto -> 179
    //   175: ldc_w 2147483647
    //   178: istore_2
    //   179: aload_0
    //   180: new kotlin/ranges/IntRange
    //   183: dup
    //   184: iload_2
    //   185: ldc_w 2147483647
    //   188: invokespecial <init> : (II)V
    //   191: putfield itemEquWidthCountRange : Lkotlin/ranges/IntRange;
    //   194: goto -> 202
    //   197: aload_0
    //   198: aconst_null
    //   199: putfield itemEquWidthCountRange : Lkotlin/ranges/IntRange;
    //   202: aload_0
    //   203: invokevirtual requestLayout : ()V
    //   206: return
  }
  
  public final void updateTabBadge(int paramInt, String paramString) {
    updateTabBadge(paramInt, new DslTabLayout$updateTabBadge$1(paramString));
  }
  
  public final void updateTabBadge(int paramInt, Function1<? super TabBadgeConfig, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramFunction1, "config");
    TabBadgeConfig tabBadgeConfig = getBadgeConfig(paramInt);
    this.tabBadgeConfigMap.put(Integer.valueOf(paramInt), tabBadgeConfig);
    paramFunction1.invoke(tabBadgeConfig);
    postInvalidate();
  }
  
  public void updateTabLayout() {
    getDslSelector().updateVisibleList();
    getDslSelector().updateStyle();
    getDslSelector().updateClickListener();
  }
  
  protected boolean verifyDrawable(Drawable paramDrawable) {
    Intrinsics.checkNotNullParameter(paramDrawable, "who");
    return (super.verifyDrawable(paramDrawable) || Intrinsics.areEqual(paramDrawable, this.tabIndicator));
  }
  
  @Metadata(d1 = {"\000@\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\023\n\002\030\002\n\002\b\016\n\002\020\016\n\002\b\b\n\002\020\007\n\002\b\005\030\0002\0020\001B\031\b\026\022\006\020\002\032\0020\003\022\b\020\004\032\004\030\0010\005¢\006\002\020\006B\017\b\026\022\006\020\007\032\0020\b¢\006\002\020\tB\027\b\026\022\006\020\n\032\0020\013\022\006\020\f\032\0020\013¢\006\002\020\rB\037\b\026\022\006\020\n\032\0020\013\022\006\020\f\032\0020\013\022\006\020\016\032\0020\013¢\006\002\020\017R\032\020\020\032\0020\013X\016¢\006\016\n\000\032\004\b\021\020\022\"\004\b\023\020\024R\032\020\025\032\0020\013X\016¢\006\016\n\000\032\004\b\026\020\022\"\004\b\027\020\024R\032\020\030\032\0020\013X\016¢\006\016\n\000\032\004\b\031\020\022\"\004\b\032\020\024R\032\020\033\032\0020\013X\016¢\006\016\n\000\032\004\b\034\020\022\"\004\b\035\020\024R\034\020\036\032\004\030\0010\037X\016¢\006\016\n\000\032\004\b \020!\"\004\b\"\020#R\032\020$\032\0020\013X\016¢\006\016\n\000\032\004\b%\020\022\"\004\b&\020\024R\032\020'\032\0020\013X\016¢\006\016\n\000\032\004\b(\020\022\"\004\b)\020\024R\032\020*\032\0020\013X\016¢\006\016\n\000\032\004\b+\020\022\"\004\b,\020\024R\034\020-\032\004\030\0010.X\016¢\006\016\n\000\032\004\b/\0200\"\004\b1\0202R\034\0203\032\004\030\0010.X\016¢\006\016\n\000\032\004\b4\0200\"\004\b5\0202R\032\0206\032\00207X\016¢\006\016\n\000\032\004\b8\0209\"\004\b:\020;¨\006<"}, d2 = {"Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;", "Landroid/widget/FrameLayout$LayoutParams;", "c", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "source", "Landroid/view/ViewGroup$LayoutParams;", "(Landroid/view/ViewGroup$LayoutParams;)V", "width", "", "height", "(II)V", "gravity", "(III)V", "contentIconViewId", "getContentIconViewId", "()I", "setContentIconViewId", "(I)V", "contentIconViewIndex", "getContentIconViewIndex", "setContentIconViewIndex", "contentTextViewId", "getContentTextViewId", "setContentTextViewId", "contentTextViewIndex", "getContentTextViewIndex", "setContentTextViewIndex", "highlightDrawable", "Landroid/graphics/drawable/Drawable;", "getHighlightDrawable", "()Landroid/graphics/drawable/Drawable;", "setHighlightDrawable", "(Landroid/graphics/drawable/Drawable;)V", "indicatorContentId", "getIndicatorContentId", "setIndicatorContentId", "indicatorContentIndex", "getIndicatorContentIndex", "setIndicatorContentIndex", "layoutConvexHeight", "getLayoutConvexHeight", "setLayoutConvexHeight", "layoutHeight", "", "getLayoutHeight", "()Ljava/lang/String;", "setLayoutHeight", "(Ljava/lang/String;)V", "layoutWidth", "getLayoutWidth", "setLayoutWidth", "weight", "", "getWeight", "()F", "setWeight", "(F)V", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class LayoutParams extends FrameLayout.LayoutParams {
    private int contentIconViewId = -1;
    
    private int contentIconViewIndex = -1;
    
    private int contentTextViewId = -1;
    
    private int contentTextViewIndex = -1;
    
    private Drawable highlightDrawable;
    
    private int indicatorContentId = -1;
    
    private int indicatorContentIndex = -1;
    
    private int layoutConvexHeight;
    
    private String layoutHeight;
    
    private String layoutWidth;
    
    private float weight = -1.0F;
    
    public LayoutParams(int param1Int1, int param1Int2) {
      super(param1Int1, param1Int2);
    }
    
    public LayoutParams(int param1Int1, int param1Int2, int param1Int3) {
      super(param1Int1, param1Int2, param1Int3);
    }
    
    public LayoutParams(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
      TypedArray typedArray = param1Context.obtainStyledAttributes(param1AttributeSet, R.styleable.DslTabLayout_Layout);
      Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
      this.layoutWidth = typedArray.getString(R.styleable.DslTabLayout_Layout_layout_tab_width);
      this.layoutHeight = typedArray.getString(R.styleable.DslTabLayout_Layout_layout_tab_height);
      this.layoutConvexHeight = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_Layout_layout_tab_convex_height, this.layoutConvexHeight);
      this.indicatorContentIndex = typedArray.getInt(R.styleable.DslTabLayout_Layout_layout_tab_indicator_content_index, this.indicatorContentIndex);
      this.indicatorContentId = typedArray.getResourceId(R.styleable.DslTabLayout_Layout_layout_tab_indicator_content_id, this.indicatorContentId);
      this.weight = typedArray.getFloat(R.styleable.DslTabLayout_Layout_layout_tab_weight, this.weight);
      this.highlightDrawable = typedArray.getDrawable(R.styleable.DslTabLayout_Layout_layout_highlight_drawable);
      this.contentTextViewIndex = typedArray.getInt(R.styleable.DslTabLayout_Layout_layout_tab_text_view_index, this.contentTextViewIndex);
      this.contentIconViewIndex = typedArray.getInt(R.styleable.DslTabLayout_Layout_layout_tab_text_view_index, this.contentIconViewIndex);
      this.contentTextViewId = typedArray.getResourceId(R.styleable.DslTabLayout_Layout_layout_tab_text_view_id, this.contentTextViewId);
      this.contentIconViewId = typedArray.getResourceId(R.styleable.DslTabLayout_Layout_layout_tab_icon_view_id, this.contentIconViewIndex);
      typedArray.recycle();
      if (this.gravity == -1) {
        byte b;
        if (this.layoutConvexHeight > 0) {
          b = 80;
        } else {
          b = 17;
        } 
        this.gravity = b;
      } 
    }
    
    public LayoutParams(ViewGroup.LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
      if (param1LayoutParams instanceof LayoutParams) {
        LayoutParams layoutParams = (LayoutParams)param1LayoutParams;
        this.layoutWidth = layoutParams.layoutWidth;
        this.layoutHeight = layoutParams.layoutHeight;
        this.layoutConvexHeight = layoutParams.layoutConvexHeight;
        this.weight = layoutParams.weight;
        this.highlightDrawable = layoutParams.highlightDrawable;
      } 
    }
    
    public final int getContentIconViewId() {
      return this.contentIconViewId;
    }
    
    public final int getContentIconViewIndex() {
      return this.contentIconViewIndex;
    }
    
    public final int getContentTextViewId() {
      return this.contentTextViewId;
    }
    
    public final int getContentTextViewIndex() {
      return this.contentTextViewIndex;
    }
    
    public final Drawable getHighlightDrawable() {
      return this.highlightDrawable;
    }
    
    public final int getIndicatorContentId() {
      return this.indicatorContentId;
    }
    
    public final int getIndicatorContentIndex() {
      return this.indicatorContentIndex;
    }
    
    public final int getLayoutConvexHeight() {
      return this.layoutConvexHeight;
    }
    
    public final String getLayoutHeight() {
      return this.layoutHeight;
    }
    
    public final String getLayoutWidth() {
      return this.layoutWidth;
    }
    
    public final float getWeight() {
      return this.weight;
    }
    
    public final void setContentIconViewId(int param1Int) {
      this.contentIconViewId = param1Int;
    }
    
    public final void setContentIconViewIndex(int param1Int) {
      this.contentIconViewIndex = param1Int;
    }
    
    public final void setContentTextViewId(int param1Int) {
      this.contentTextViewId = param1Int;
    }
    
    public final void setContentTextViewIndex(int param1Int) {
      this.contentTextViewIndex = param1Int;
    }
    
    public final void setHighlightDrawable(Drawable param1Drawable) {
      this.highlightDrawable = param1Drawable;
    }
    
    public final void setIndicatorContentId(int param1Int) {
      this.indicatorContentId = param1Int;
    }
    
    public final void setIndicatorContentIndex(int param1Int) {
      this.indicatorContentIndex = param1Int;
    }
    
    public final void setLayoutConvexHeight(int param1Int) {
      this.layoutConvexHeight = param1Int;
    }
    
    public final void setLayoutHeight(String param1String) {
      this.layoutHeight = param1String;
    }
    
    public final void setLayoutWidth(String param1String) {
      this.layoutWidth = param1String;
    }
    
    public final void setWeight(float param1Float) {
      this.weight = param1Float;
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\030\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "Landroidx/core/view/GestureDetectorCompat;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$_gestureDetector$2 extends Lambda implements Function0<GestureDetectorCompat> {
    final Context $context;
    
    final DslTabLayout this$0;
    
    DslTabLayout$_gestureDetector$2(DslTabLayout param1DslTabLayout) {
      super(0);
    }
    
    public final GestureDetectorCompat invoke() {
      return new GestureDetectorCompat(this.$context, (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
            final DslTabLayout this$0;
            
            public boolean onFling(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
              Intrinsics.checkNotNullParameter(param1MotionEvent2, "e2");
              if (DslTabLayout.this.isHorizontal()) {
                if (Math.abs(param1Float1) > DslTabLayout.this.get_minFlingVelocity())
                  DslTabLayout.this.onFlingChange(param1Float1); 
              } else if (Math.abs(param1Float2) > DslTabLayout.this.get_minFlingVelocity()) {
                DslTabLayout.this.onFlingChange(param1Float2);
              } 
              return true;
            }
            
            public boolean onScroll(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
              Intrinsics.checkNotNullParameter(param1MotionEvent2, "e2");
              if (DslTabLayout.this.isHorizontal()) {
                if (Math.abs(param1Float1) > DslTabLayout.this.get_touchSlop())
                  return DslTabLayout.this.onScrollChange(param1Float1); 
              } else if (Math.abs(param1Float2) > DslTabLayout.this.get_touchSlop()) {
                return DslTabLayout.this.onScrollChange(param1Float2);
              } 
              return false;
            }
          });
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\007\n\002\b\005*\001\000\b\n\030\0002\0020\001J*\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\0052\006\020\007\032\0020\b2\006\020\t\032\0020\bH\026J*\020\n\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\0052\006\020\013\032\0020\b2\006\020\f\032\0020\bH\026¨\006\r"}, d2 = {"com/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1", "Landroid/view/GestureDetector$SimpleOnGestureListener;", "onFling", "", "e1", "Landroid/view/MotionEvent;", "e2", "velocityX", "", "velocityY", "onScroll", "distanceX", "distanceY", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class null extends GestureDetector.SimpleOnGestureListener {
    final DslTabLayout this$0;
    
    public boolean onFling(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
      Intrinsics.checkNotNullParameter(param1MotionEvent2, "e2");
      if (DslTabLayout.this.isHorizontal()) {
        if (Math.abs(param1Float1) > DslTabLayout.this.get_minFlingVelocity())
          DslTabLayout.this.onFlingChange(param1Float1); 
      } else if (Math.abs(param1Float2) > DslTabLayout.this.get_minFlingVelocity()) {
        DslTabLayout.this.onFlingChange(param1Float2);
      } 
      return true;
    }
    
    public boolean onScroll(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
      Intrinsics.checkNotNullParameter(param1MotionEvent2, "e2");
      if (DslTabLayout.this.isHorizontal()) {
        if (Math.abs(param1Float1) > DslTabLayout.this.get_touchSlop())
          return DslTabLayout.this.onScrollChange(param1Float1); 
      } else if (Math.abs(param1Float2) > DslTabLayout.this.get_touchSlop()) {
        return DslTabLayout.this.onScrollChange(param1Float2);
      } 
      return false;
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\030\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "Landroid/widget/OverScroller;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$_overScroller$2 extends Lambda implements Function0<OverScroller> {
    final Context $context;
    
    DslTabLayout$_overScroller$2(Context param1Context) {
      super(0);
    }
    
    public final OverScroller invoke() {
      return new OverScroller(this.$context);
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\030\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "Landroid/animation/ValueAnimator;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$_scrollAnimator$2 extends Lambda implements Function0<ValueAnimator> {
    final DslTabLayout this$0;
    
    DslTabLayout$_scrollAnimator$2() {
      super(0);
    }
    
    private static final void invoke$lambda$1$lambda$0(DslTabLayout param1DslTabLayout, ValueAnimator param1ValueAnimator) {
      Intrinsics.checkNotNullParameter(param1DslTabLayout, "this$0");
      Intrinsics.checkNotNullParameter(param1ValueAnimator, "it");
      Object object = param1ValueAnimator.getAnimatedValue();
      Intrinsics.checkNotNull(object, "null cannot be cast to non-null type kotlin.Float");
      param1DslTabLayout._onAnimateValue(((Float)object).floatValue());
    }
    
    public final ValueAnimator invoke() {
      ValueAnimator valueAnimator = new ValueAnimator();
      DslTabLayout dslTabLayout = DslTabLayout.this;
      valueAnimator.setInterpolator((TimeInterpolator)new LinearInterpolator());
      valueAnimator.setDuration(dslTabLayout.getTabIndicatorAnimationDuration());
      valueAnimator.addUpdateListener(new DslTabLayout$_scrollAnimator$2$$ExternalSyntheticLambda0(dslTabLayout));
      valueAnimator.addListener((Animator.AnimatorListener)new DslTabLayout$_scrollAnimator$2$1$2());
      return valueAnimator;
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\020\020\006\032\0020\0032\006\020\004\032\0020\005H\026¨\006\007"}, d2 = {"com/angcyo/tablayout/DslTabLayout$_scrollAnimator$2$1$2", "Landroid/animation/AnimatorListenerAdapter;", "onAnimationCancel", "", "animation", "Landroid/animation/Animator;", "onAnimationEnd", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class DslTabLayout$_scrollAnimator$2$1$2 extends AnimatorListenerAdapter {
    final DslTabLayout this$0;
    
    public void onAnimationCancel(Animator param1Animator) {
      Intrinsics.checkNotNullParameter(param1Animator, "animation");
      DslTabLayout.this._onAnimateValue(1.0F);
      onAnimationEnd(param1Animator);
    }
    
    public void onAnimationEnd(Animator param1Animator) {
      Intrinsics.checkNotNullParameter(param1Animator, "animation");
      DslTabLayout.this._onAnimateEnd();
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslTabLayoutConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$configTabLayoutConfig$1 extends Lambda implements Function1<DslTabLayoutConfig, Unit> {
    public static final DslTabLayout$configTabLayoutConfig$1 INSTANCE = new DslTabLayout$configTabLayoutConfig$1();
    
    DslTabLayout$configTabLayoutConfig$1() {
      super(1);
    }
    
    public final void invoke(DslTabLayoutConfig param1DslTabLayoutConfig) {
      Intrinsics.checkNotNullParameter(param1DslTabLayoutConfig, "$this$null");
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\020\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$draw$1$1 extends Lambda implements Function0<Unit> {
    final Canvas $canvas;
    
    final Drawable $this_apply;
    
    DslTabLayout$draw$1$1(Drawable param1Drawable, Canvas param1Canvas) {
      super(0);
    }
    
    public final void invoke() {
      this.$this_apply.draw(this.$canvas);
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\020\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$draw$5 extends Lambda implements Function0<Unit> {
    final Canvas $canvas;
    
    final DslTabLayout this$0;
    
    DslTabLayout$draw$5(Canvas param1Canvas) {
      super(0);
    }
    
    public final void invoke() {
      DslTabBorder dslTabBorder = DslTabLayout.this.getTabBorder();
      if (dslTabBorder != null)
        dslTabBorder.draw(this.$canvas); 
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\030\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "Lcom/angcyo/tablayout/DslSelector;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$dslSelector$2 extends Lambda implements Function0<DslSelector> {
    final DslTabLayout this$0;
    
    DslTabLayout$dslSelector$2() {
      super(0);
    }
    
    public final DslSelector invoke() {
      return (new DslSelector()).install(DslTabLayout.this, new Function1<DslSelectorConfig, Unit>() {
            final DslTabLayout this$0;
            
            public final void invoke(DslSelectorConfig param1DslSelectorConfig) {
              Intrinsics.checkNotNullParameter(param1DslSelectorConfig, "$this$install");
              param1DslSelectorConfig.setOnStyleItemView(new Function3<View, Integer, Boolean, Unit>() {
                    final DslTabLayout this$0;
                    
                    public final void invoke(View param2View, int param2Int, boolean param2Boolean) {
                      Intrinsics.checkNotNullParameter(param2View, "itemView");
                      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
                      if (dslTabLayoutConfig != null) {
                        Function3<View, Integer, Boolean, Unit> function3 = dslTabLayoutConfig.getOnStyleItemView();
                        if (function3 != null)
                          function3.invoke(param2View, Integer.valueOf(param2Int), Boolean.valueOf(param2Boolean)); 
                      } 
                    }
                  });
              param1DslSelectorConfig.setOnSelectItemView(new Function4<View, Integer, Boolean, Boolean, Boolean>() {
                    final DslTabLayout this$0;
                    
                    public final Boolean invoke(View param2View, int param2Int, boolean param2Boolean1, boolean param2Boolean2) {
                      Intrinsics.checkNotNullParameter(param2View, "itemView");
                      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
                      if (dslTabLayoutConfig != null) {
                        Function4<View, Integer, Boolean, Boolean, Boolean> function4 = dslTabLayoutConfig.getOnSelectItemView();
                        if (function4 != null) {
                          param2Boolean1 = ((Boolean)function4.invoke(param2View, Integer.valueOf(param2Int), Boolean.valueOf(param2Boolean1), Boolean.valueOf(param2Boolean2))).booleanValue();
                          return Boolean.valueOf(param2Boolean1);
                        } 
                      } 
                      param2Boolean1 = false;
                      return Boolean.valueOf(param2Boolean1);
                    }
                  });
              param1DslSelectorConfig.setOnSelectViewChange(new Function4<View, List<? extends View>, Boolean, Boolean, Unit>() {
                    final DslTabLayout this$0;
                    
                    public final void invoke(View param2View, List<? extends View> param2List, boolean param2Boolean1, boolean param2Boolean2) {
                      Intrinsics.checkNotNullParameter(param2List, "selectViewList");
                      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
                      if (dslTabLayoutConfig != null) {
                        Function4<View, List<? extends View>, Boolean, Boolean, Unit> function4 = dslTabLayoutConfig.getOnSelectViewChange();
                        if (function4 != null)
                          function4.invoke(param2View, param2List, Boolean.valueOf(param2Boolean1), Boolean.valueOf(param2Boolean2)); 
                      } 
                    }
                  });
              param1DslSelectorConfig.setOnSelectIndexChange((Function4)new Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit>() {
                    final DslTabLayout this$0;
                    
                    public final void invoke(int param2Int, List<Integer> param2List, boolean param2Boolean1, boolean param2Boolean2) {
                      byte b;
                      Intrinsics.checkNotNullParameter(param2List, "selectList");
                      if (DslTabLayout.this.getTabLayoutConfig() == null)
                        LibExKt.logi("选择:[" + param2Int + "]->" + param2List + " reselect:" + param2Boolean1 + " fromUser:" + param2Boolean2); 
                      Integer integer = (Integer)CollectionsKt.lastOrNull(param2List);
                      if (integer != null) {
                        b = integer.intValue();
                      } else {
                        b = -1;
                      } 
                      DslTabLayout.this._animateToItem(param2Int, b);
                      DslTabLayout dslTabLayout = DslTabLayout.this;
                      dslTabLayout._scrollToTarget(b, dslTabLayout.getTabIndicator().getIndicatorAnim());
                      DslTabLayout.this.postInvalidate();
                      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
                      if (dslTabLayoutConfig != null) {
                        Function4<Integer, List<Integer>, Boolean, Boolean, Unit> function4 = dslTabLayoutConfig.getOnSelectIndexChange();
                        if (function4 != null) {
                          function4.invoke(Integer.valueOf(param2Int), param2List, Boolean.valueOf(param2Boolean1), Boolean.valueOf(param2Boolean2));
                          return;
                        } 
                      } 
                      ViewPagerDelegate viewPagerDelegate = DslTabLayout.this.get_viewPagerDelegate();
                      if (viewPagerDelegate != null)
                        viewPagerDelegate.onSetCurrentItem(param2Int, b, param2Boolean1, param2Boolean2); 
                    }
                  });
            }
          });
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslSelectorConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class null extends Lambda implements Function1<DslSelectorConfig, Unit> {
    final DslTabLayout this$0;
    
    null() {
      super(1);
    }
    
    public final void invoke(DslSelectorConfig param1DslSelectorConfig) {
      Intrinsics.checkNotNullParameter(param1DslSelectorConfig, "$this$install");
      param1DslSelectorConfig.setOnStyleItemView(new Function3<View, Integer, Boolean, Unit>() {
            final DslTabLayout this$0;
            
            public final void invoke(View param2View, int param2Int, boolean param2Boolean) {
              Intrinsics.checkNotNullParameter(param2View, "itemView");
              DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
              if (dslTabLayoutConfig != null) {
                Function3<View, Integer, Boolean, Unit> function3 = dslTabLayoutConfig.getOnStyleItemView();
                if (function3 != null)
                  function3.invoke(param2View, Integer.valueOf(param2Int), Boolean.valueOf(param2Boolean)); 
              } 
            }
          });
      param1DslSelectorConfig.setOnSelectItemView(new Function4<View, Integer, Boolean, Boolean, Boolean>() {
            final DslTabLayout this$0;
            
            public final Boolean invoke(View param2View, int param2Int, boolean param2Boolean1, boolean param2Boolean2) {
              Intrinsics.checkNotNullParameter(param2View, "itemView");
              DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
              if (dslTabLayoutConfig != null) {
                Function4<View, Integer, Boolean, Boolean, Boolean> function4 = dslTabLayoutConfig.getOnSelectItemView();
                if (function4 != null) {
                  param2Boolean1 = ((Boolean)function4.invoke(param2View, Integer.valueOf(param2Int), Boolean.valueOf(param2Boolean1), Boolean.valueOf(param2Boolean2))).booleanValue();
                  return Boolean.valueOf(param2Boolean1);
                } 
              } 
              param2Boolean1 = false;
              return Boolean.valueOf(param2Boolean1);
            }
          });
      param1DslSelectorConfig.setOnSelectViewChange(new Function4<View, List<? extends View>, Boolean, Boolean, Unit>() {
            final DslTabLayout this$0;
            
            public final void invoke(View param2View, List<? extends View> param2List, boolean param2Boolean1, boolean param2Boolean2) {
              Intrinsics.checkNotNullParameter(param2List, "selectViewList");
              DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
              if (dslTabLayoutConfig != null) {
                Function4<View, List<? extends View>, Boolean, Boolean, Unit> function4 = dslTabLayoutConfig.getOnSelectViewChange();
                if (function4 != null)
                  function4.invoke(param2View, param2List, Boolean.valueOf(param2Boolean1), Boolean.valueOf(param2Boolean2)); 
              } 
            }
          });
      param1DslSelectorConfig.setOnSelectIndexChange((Function4)new Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit>() {
            final DslTabLayout this$0;
            
            public final void invoke(int param2Int, List<Integer> param2List, boolean param2Boolean1, boolean param2Boolean2) {
              byte b;
              Intrinsics.checkNotNullParameter(param2List, "selectList");
              if (DslTabLayout.this.getTabLayoutConfig() == null)
                LibExKt.logi("选择:[" + param2Int + "]->" + param2List + " reselect:" + param2Boolean1 + " fromUser:" + param2Boolean2); 
              Integer integer = (Integer)CollectionsKt.lastOrNull(param2List);
              if (integer != null) {
                b = integer.intValue();
              } else {
                b = -1;
              } 
              DslTabLayout.this._animateToItem(param2Int, b);
              DslTabLayout dslTabLayout = DslTabLayout.this;
              dslTabLayout._scrollToTarget(b, dslTabLayout.getTabIndicator().getIndicatorAnim());
              DslTabLayout.this.postInvalidate();
              DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
              if (dslTabLayoutConfig != null) {
                Function4<Integer, List<Integer>, Boolean, Boolean, Unit> function4 = dslTabLayoutConfig.getOnSelectIndexChange();
                if (function4 != null) {
                  function4.invoke(Integer.valueOf(param2Int), param2List, Boolean.valueOf(param2Boolean1), Boolean.valueOf(param2Boolean2));
                  return;
                } 
              } 
              ViewPagerDelegate viewPagerDelegate = DslTabLayout.this.get_viewPagerDelegate();
              if (viewPagerDelegate != null)
                viewPagerDelegate.onSetCurrentItem(param2Int, b, param2Boolean1, param2Boolean2); 
            }
          });
    }
  }
  
  @Metadata(d1 = {"\000\032\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\013\n\000\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\007H\n¢\006\002\b\b"}, d2 = {"<anonymous>", "", "itemView", "Landroid/view/View;", "index", "", "select", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class null extends Lambda implements Function3<View, Integer, Boolean, Unit> {
    final DslTabLayout this$0;
    
    null() {
      super(3);
    }
    
    public final void invoke(View param1View, int param1Int, boolean param1Boolean) {
      Intrinsics.checkNotNullParameter(param1View, "itemView");
      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
      if (dslTabLayoutConfig != null) {
        Function3<View, Integer, Boolean, Unit> function3 = dslTabLayoutConfig.getOnStyleItemView();
        if (function3 != null)
          function3.invoke(param1View, Integer.valueOf(param1Int), Boolean.valueOf(param1Boolean)); 
      } 
    }
  }
  
  @Metadata(d1 = {"\000\026\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\004\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0012\006\020\007\032\0020\001H\n¢\006\004\b\b\020\t"}, d2 = {"<anonymous>", "", "itemView", "Landroid/view/View;", "index", "", "select", "fromUser", "invoke", "(Landroid/view/View;IZZ)Ljava/lang/Boolean;"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class null extends Lambda implements Function4<View, Integer, Boolean, Boolean, Boolean> {
    final DslTabLayout this$0;
    
    null() {
      super(4);
    }
    
    public final Boolean invoke(View param1View, int param1Int, boolean param1Boolean1, boolean param1Boolean2) {
      Intrinsics.checkNotNullParameter(param1View, "itemView");
      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
      if (dslTabLayoutConfig != null) {
        Function4<View, Integer, Boolean, Boolean, Boolean> function4 = dslTabLayoutConfig.getOnSelectItemView();
        if (function4 != null) {
          param1Boolean1 = ((Boolean)function4.invoke(param1View, Integer.valueOf(param1Int), Boolean.valueOf(param1Boolean1), Boolean.valueOf(param1Boolean2))).booleanValue();
          return Boolean.valueOf(param1Boolean1);
        } 
      } 
      param1Boolean1 = false;
      return Boolean.valueOf(param1Boolean1);
    }
  }
  
  @Metadata(d1 = {"\000\034\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020 \n\000\n\002\020\013\n\002\b\002\020\000\032\0020\0012\b\020\002\032\004\030\0010\0032\f\020\004\032\b\022\004\022\0020\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\007H\n¢\006\002\b\t"}, d2 = {"<anonymous>", "", "fromView", "Landroid/view/View;", "selectViewList", "", "reselect", "", "fromUser", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class null extends Lambda implements Function4<View, List<? extends View>, Boolean, Boolean, Unit> {
    final DslTabLayout this$0;
    
    null() {
      super(4);
    }
    
    public final void invoke(View param1View, List<? extends View> param1List, boolean param1Boolean1, boolean param1Boolean2) {
      Intrinsics.checkNotNullParameter(param1List, "selectViewList");
      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
      if (dslTabLayoutConfig != null) {
        Function4<View, List<? extends View>, Boolean, Boolean, Unit> function4 = dslTabLayoutConfig.getOnSelectViewChange();
        if (function4 != null)
          function4.invoke(param1View, param1List, Boolean.valueOf(param1Boolean1), Boolean.valueOf(param1Boolean2)); 
      } 
    }
  }
  
  @Metadata(d1 = {"\000\034\n\000\n\002\020\002\n\000\n\002\020\b\n\000\n\002\020 \n\000\n\002\020\013\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\f\020\004\032\b\022\004\022\0020\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\007H\n¢\006\002\b\t"}, d2 = {"<anonymous>", "", "fromIndex", "", "selectList", "", "reselect", "", "fromUser", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class null extends Lambda implements Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit> {
    final DslTabLayout this$0;
    
    null() {
      super(4);
    }
    
    public final void invoke(int param1Int, List<Integer> param1List, boolean param1Boolean1, boolean param1Boolean2) {
      byte b;
      Intrinsics.checkNotNullParameter(param1List, "selectList");
      if (DslTabLayout.this.getTabLayoutConfig() == null)
        LibExKt.logi("选择:[" + param1Int + "]->" + param1List + " reselect:" + param1Boolean1 + " fromUser:" + param1Boolean2); 
      Integer integer = (Integer)CollectionsKt.lastOrNull(param1List);
      if (integer != null) {
        b = integer.intValue();
      } else {
        b = -1;
      } 
      DslTabLayout.this._animateToItem(param1Int, b);
      DslTabLayout dslTabLayout = DslTabLayout.this;
      dslTabLayout._scrollToTarget(b, dslTabLayout.getTabIndicator().getIndicatorAnim());
      DslTabLayout.this.postInvalidate();
      DslTabLayoutConfig dslTabLayoutConfig = DslTabLayout.this.getTabLayoutConfig();
      if (dslTabLayoutConfig != null) {
        Function4<Integer, List<Integer>, Boolean, Boolean, Unit> function4 = dslTabLayoutConfig.getOnSelectIndexChange();
        if (function4 != null) {
          function4.invoke(Integer.valueOf(param1Int), param1List, Boolean.valueOf(param1Boolean1), Boolean.valueOf(param1Boolean2));
          return;
        } 
      } 
      ViewPagerDelegate viewPagerDelegate = DslTabLayout.this.get_viewPagerDelegate();
      if (viewPagerDelegate != null)
        viewPagerDelegate.onSetCurrentItem(param1Int, b, param1Boolean1, param1Boolean2); 
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslTabLayoutConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$observeIndexChange$1 extends Lambda implements Function1<DslTabLayoutConfig, Unit> {
    public static final DslTabLayout$observeIndexChange$1 INSTANCE = new DslTabLayout$observeIndexChange$1();
    
    DslTabLayout$observeIndexChange$1() {
      super(1);
    }
    
    public final void invoke(DslTabLayoutConfig param1DslTabLayoutConfig) {
      Intrinsics.checkNotNullParameter(param1DslTabLayoutConfig, "$this$null");
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslTabLayoutConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$observeIndexChange$2 extends Lambda implements Function1<DslTabLayoutConfig, Unit> {
    final Function4<Integer, Integer, Boolean, Boolean, Unit> $action;
    
    final Function1<DslTabLayoutConfig, Unit> $config;
    
    DslTabLayout$observeIndexChange$2(Function1<? super DslTabLayoutConfig, Unit> param1Function1, Function4<? super Integer, ? super Integer, ? super Boolean, ? super Boolean, Unit> param1Function4) {
      super(1);
    }
    
    public final void invoke(DslTabLayoutConfig param1DslTabLayoutConfig) {
      Intrinsics.checkNotNullParameter(param1DslTabLayoutConfig, "$this$configTabLayoutConfig");
      this.$config.invoke(param1DslTabLayoutConfig);
      param1DslTabLayoutConfig.setOnSelectIndexChange((Function4)new Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit>(this.$action) {
            final Function4<Integer, Integer, Boolean, Boolean, Unit> $action;
            
            public final void invoke(int param1Int, List<Integer> param1List, boolean param1Boolean1, boolean param1Boolean2) {
              byte b;
              Intrinsics.checkNotNullParameter(param1List, "selectIndexList");
              Function4<Integer, Integer, Boolean, Boolean, Unit> function4 = this.$action;
              Integer integer = (Integer)CollectionsKt.firstOrNull(param1List);
              if (integer != null) {
                b = integer.intValue();
              } else {
                b = -1;
              } 
              function4.invoke(Integer.valueOf(param1Int), Integer.valueOf(b), Boolean.valueOf(param1Boolean1), Boolean.valueOf(param1Boolean2));
            }
          });
    }
  }
  
  @Metadata(d1 = {"\000\034\n\000\n\002\020\002\n\000\n\002\020\b\n\000\n\002\020 \n\000\n\002\020\013\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\f\020\004\032\b\022\004\022\0020\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\007H\n¢\006\002\b\t"}, d2 = {"<anonymous>", "", "fromIndex", "", "selectIndexList", "", "reselect", "", "fromUser", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class null extends Lambda implements Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit> {
    final Function4<Integer, Integer, Boolean, Boolean, Unit> $action;
    
    null(Function4<? super Integer, ? super Integer, ? super Boolean, ? super Boolean, Unit> param1Function4) {
      super(4);
    }
    
    public final void invoke(int param1Int, List<Integer> param1List, boolean param1Boolean1, boolean param1Boolean2) {
      byte b;
      Intrinsics.checkNotNullParameter(param1List, "selectIndexList");
      Function4<Integer, Integer, Boolean, Boolean, Unit> function4 = this.$action;
      Integer integer = (Integer)CollectionsKt.firstOrNull(param1List);
      if (integer != null) {
        b = integer.intValue();
      } else {
        b = -1;
      } 
      function4.invoke(Integer.valueOf(param1Int), Integer.valueOf(b), Boolean.valueOf(param1Boolean1), Boolean.valueOf(param1Boolean2));
    }
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\020\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$onDraw$1 extends Lambda implements Function0<Unit> {
    final Canvas $canvas;
    
    final DslTabLayout this$0;
    
    DslTabLayout$onDraw$1(Canvas param1Canvas) {
      super(0);
    }
    
    public final void invoke() {
      DslTabBorder dslTabBorder = DslTabLayout.this.getTabBorder();
      if (dslTabBorder != null)
        dslTabBorder.drawBorderBackground(this.$canvas); 
    }
  }
  
  @Metadata(d1 = {"\000\032\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\007H\n¢\006\002\b\b"}, d2 = {"<anonymous>", "Lcom/angcyo/tablayout/TabBadgeConfig;", "<anonymous parameter 0>", "Landroid/view/View;", "tabBadge", "Lcom/angcyo/tablayout/DslTabBadge;", "index", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$onTabBadgeConfig$1 extends Lambda implements Function3<View, DslTabBadge, Integer, TabBadgeConfig> {
    final DslTabLayout this$0;
    
    DslTabLayout$onTabBadgeConfig$1() {
      super(3);
    }
    
    public final TabBadgeConfig invoke(View param1View, DslTabBadge param1DslTabBadge, int param1Int) {
      Intrinsics.checkNotNullParameter(param1View, "<anonymous parameter 0>");
      Intrinsics.checkNotNullParameter(param1DslTabBadge, "tabBadge");
      TabBadgeConfig tabBadgeConfig = DslTabLayout.this.getBadgeConfig(param1Int);
      if (!DslTabLayout.this.isInEditMode())
        param1DslTabBadge.updateBadgeConfig(tabBadgeConfig); 
      return tabBadgeConfig;
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslTabLayoutConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$setTabLayoutConfig$1 extends Lambda implements Function1<DslTabLayoutConfig, Unit> {
    public static final DslTabLayout$setTabLayoutConfig$1 INSTANCE = new DslTabLayout$setTabLayoutConfig$1();
    
    DslTabLayout$setTabLayoutConfig$1() {
      super(1);
    }
    
    public final void invoke(DslTabLayoutConfig param1DslTabLayoutConfig) {
      Intrinsics.checkNotNullParameter(param1DslTabLayoutConfig, "$this$null");
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/TabBadgeConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabLayout$updateTabBadge$1 extends Lambda implements Function1<TabBadgeConfig, Unit> {
    final String $badgeText;
    
    DslTabLayout$updateTabBadge$1(String param1String) {
      super(1);
    }
    
    public final void invoke(TabBadgeConfig param1TabBadgeConfig) {
      Intrinsics.checkNotNullParameter(param1TabBadgeConfig, "$this$updateTabBadge");
      param1TabBadgeConfig.setBadgeText(this.$badgeText);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */