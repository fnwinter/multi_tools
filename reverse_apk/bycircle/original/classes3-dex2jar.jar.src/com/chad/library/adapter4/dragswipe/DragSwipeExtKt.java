package com.chad.library.adapter4.dragswipe;

import android.graphics.Canvas;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.dragswipe.listener.OnItemDragListener;
import com.chad.library.adapter4.dragswipe.listener.OnItemSwipeListener;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.functions.Function5;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000N\n\000\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\t\n\002\030\002\n\002\030\002\n\000\n\002\020\007\n\002\b\002\n\002\020\013\n\002\b\002\n\002\030\002\n\002\b\003\032ê\001\020\000\032\0020\001*\0020\0012:\b\006\020\002\0324\022\025\022\023\030\0010\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\007\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\t\022\004\022\0020\n0\0032b\b\006\020\013\032\\\022\023\022\0210\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\r\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\016\022\023\022\0210\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\017\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\020\022\004\022\0020\n0\f28\b\006\020\021\0322\022\023\022\0210\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\007\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\t\022\004\022\0020\n0\003H\bø\001\000\032Î\002\020\022\032\0020\001*\0020\0012:\b\006\020\023\0324\022\025\022\023\030\0010\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\007\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\024\022\004\022\0020\n0\0032w\b\006\020\025\032q\022\023\022\0210\027¢\006\f\b\005\022\b\b\006\022\004\b\b(\030\022\023\022\0210\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\007\022\023\022\0210\031¢\006\f\b\005\022\b\b\006\022\004\b\b(\032\022\023\022\0210\031¢\006\f\b\005\022\b\b\006\022\004\b\b(\033\022\023\022\0210\034¢\006\f\b\005\022\b\b\006\022\004\b\b(\035\022\004\022\0020\n0\0262M\b\006\020\036\032G\022\023\022\0210\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\007\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b( \022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\024\022\004\022\0020\n0\03728\b\006\020!\0322\022\023\022\0210\004¢\006\f\b\005\022\b\b\006\022\004\b\b(\007\022\023\022\0210\b¢\006\f\b\005\022\b\b\006\022\004\b\b(\024\022\004\022\0020\n0\003H\bø\001\000\002\007\n\005\b20\001¨\006\""}, d2 = {"setItemDragListener", "Lcom/chad/library/adapter4/dragswipe/QuickDragAndSwipe;", "onItemDragStart", "Lkotlin/Function2;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lkotlin/ParameterName;", "name", "viewHolder", "", "pos", "", "onItemDragMoving", "Lkotlin/Function4;", "source", "from", "target", "to", "onItemDragEnd", "setItemSwipeListener", "onItemSwipeStart", "bindingAdapterPosition", "onItemSwipeMoving", "Lkotlin/Function5;", "Landroid/graphics/Canvas;", "canvas", "", "dX", "dY", "", "isCurrentlyActive", "onItemSwiped", "Lkotlin/Function3;", "direction", "onItemSwipeEnd", "com.github.CymChad.brvah"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class DragSwipeExtKt {
  public static final QuickDragAndSwipe setItemDragListener(QuickDragAndSwipe paramQuickDragAndSwipe, Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> paramFunction21, Function4<? super RecyclerView.ViewHolder, ? super Integer, ? super RecyclerView.ViewHolder, ? super Integer, Unit> paramFunction4, Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> paramFunction22) {
    Intrinsics.checkNotNullParameter(paramQuickDragAndSwipe, "<this>");
    Intrinsics.checkNotNullParameter(paramFunction21, "onItemDragStart");
    Intrinsics.checkNotNullParameter(paramFunction4, "onItemDragMoving");
    Intrinsics.checkNotNullParameter(paramFunction22, "onItemDragEnd");
    paramQuickDragAndSwipe.setItemDragListener(new DragSwipeExtKt$setItemDragListener$4$listener$1(paramFunction21, paramFunction4, paramFunction22));
    return paramQuickDragAndSwipe;
  }
  
  public static final QuickDragAndSwipe setItemSwipeListener(QuickDragAndSwipe paramQuickDragAndSwipe, Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> paramFunction21, Function5<? super Canvas, ? super RecyclerView.ViewHolder, ? super Float, ? super Float, ? super Boolean, Unit> paramFunction5, Function3<? super RecyclerView.ViewHolder, ? super Integer, ? super Integer, Unit> paramFunction3, Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> paramFunction22) {
    Intrinsics.checkNotNullParameter(paramQuickDragAndSwipe, "<this>");
    Intrinsics.checkNotNullParameter(paramFunction21, "onItemSwipeStart");
    Intrinsics.checkNotNullParameter(paramFunction5, "onItemSwipeMoving");
    Intrinsics.checkNotNullParameter(paramFunction3, "onItemSwiped");
    Intrinsics.checkNotNullParameter(paramFunction22, "onItemSwipeEnd");
    paramQuickDragAndSwipe.setItemSwipeListener(new DragSwipeExtKt$setItemSwipeListener$5$listener$1(paramFunction21, paramFunction5, paramFunction3, paramFunction22));
    return paramQuickDragAndSwipe;
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\0020\0012\b\020\002\032\004\030\0010\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemDragListener$1 extends Lambda implements Function2<RecyclerView.ViewHolder, Integer, Unit> {
    public static final DragSwipeExtKt$setItemDragListener$1 INSTANCE = new DragSwipeExtKt$setItemDragListener$1();
    
    public DragSwipeExtKt$setItemDragListener$1() {
      super(2);
    }
    
    public final void invoke(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {}
  }
  
  @Metadata(d1 = {"\000\026\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\003\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0032\006\020\007\032\0020\005H\n¢\006\002\b\b"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 1>", "", "<anonymous parameter 2>", "<anonymous parameter 3>", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemDragListener$2 extends Lambda implements Function4<RecyclerView.ViewHolder, Integer, RecyclerView.ViewHolder, Integer, Unit> {
    public static final DragSwipeExtKt$setItemDragListener$2 INSTANCE = new DragSwipeExtKt$setItemDragListener$2();
    
    public DragSwipeExtKt$setItemDragListener$2() {
      super(4);
    }
    
    public final void invoke(RecyclerView.ViewHolder param1ViewHolder1, int param1Int1, RecyclerView.ViewHolder param1ViewHolder2, int param1Int2) {
      Intrinsics.checkNotNullParameter(param1ViewHolder1, "<anonymous parameter 0>");
      Intrinsics.checkNotNullParameter(param1ViewHolder2, "<anonymous parameter 2>");
    }
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemDragListener$3 extends Lambda implements Function2<RecyclerView.ViewHolder, Integer, Unit> {
    public static final DragSwipeExtKt$setItemDragListener$3 INSTANCE = new DragSwipeExtKt$setItemDragListener$3();
    
    public DragSwipeExtKt$setItemDragListener$3() {
      super(2);
    }
    
    public final void invoke(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "<anonymous parameter 0>");
    }
  }
  
  @Metadata(d1 = {"\000\037\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\007*\001\000\b\n\030\0002\0020\001J\030\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\007H\026J(\020\b\032\0020\0032\006\020\t\032\0020\0052\006\020\n\032\0020\0072\006\020\013\032\0020\0052\006\020\f\032\0020\007H\026J\032\020\r\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H\026¨\006\016"}, d2 = {"com/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemDragListener$4$listener$1", "Lcom/chad/library/adapter4/dragswipe/listener/OnItemDragListener;", "onItemDragEnd", "", "viewHolder", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "pos", "", "onItemDragMoving", "source", "from", "target", "to", "onItemDragStart", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemDragListener$4$listener$1 implements OnItemDragListener {
    final Function2<RecyclerView.ViewHolder, Integer, Unit> $onItemDragEnd;
    
    final Function4<RecyclerView.ViewHolder, Integer, RecyclerView.ViewHolder, Integer, Unit> $onItemDragMoving;
    
    final Function2<RecyclerView.ViewHolder, Integer, Unit> $onItemDragStart;
    
    public DragSwipeExtKt$setItemDragListener$4$listener$1(Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> param1Function21, Function4<? super RecyclerView.ViewHolder, ? super Integer, ? super RecyclerView.ViewHolder, ? super Integer, Unit> param1Function4, Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> param1Function22) {}
    
    public void onItemDragEnd(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "viewHolder");
      this.$onItemDragEnd.invoke(param1ViewHolder, Integer.valueOf(param1Int));
    }
    
    public void onItemDragMoving(RecyclerView.ViewHolder param1ViewHolder1, int param1Int1, RecyclerView.ViewHolder param1ViewHolder2, int param1Int2) {
      Intrinsics.checkNotNullParameter(param1ViewHolder1, "source");
      Intrinsics.checkNotNullParameter(param1ViewHolder2, "target");
      this.$onItemDragMoving.invoke(param1ViewHolder1, Integer.valueOf(param1Int1), param1ViewHolder2, Integer.valueOf(param1Int2));
    }
    
    public void onItemDragStart(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      this.$onItemDragStart.invoke(param1ViewHolder, Integer.valueOf(param1Int));
    }
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\0020\0012\b\020\002\032\004\030\0010\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemSwipeListener$1 extends Lambda implements Function2<RecyclerView.ViewHolder, Integer, Unit> {
    public static final DragSwipeExtKt$setItemSwipeListener$1 INSTANCE = new DragSwipeExtKt$setItemSwipeListener$1();
    
    public DragSwipeExtKt$setItemSwipeListener$1() {
      super(2);
    }
    
    public final void invoke(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {}
  }
  
  @Metadata(d1 = {"\000\"\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\007\n\002\b\002\n\002\020\013\n\000\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\0072\006\020\t\032\0020\nH\n¢\006\002\b\013"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroid/graphics/Canvas;", "<anonymous parameter 1>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 2>", "", "<anonymous parameter 3>", "<anonymous parameter 4>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemSwipeListener$2 extends Lambda implements Function5<Canvas, RecyclerView.ViewHolder, Float, Float, Boolean, Unit> {
    public static final DragSwipeExtKt$setItemSwipeListener$2 INSTANCE = new DragSwipeExtKt$setItemSwipeListener$2();
    
    public DragSwipeExtKt$setItemSwipeListener$2() {
      super(5);
    }
    
    public final void invoke(Canvas param1Canvas, RecyclerView.ViewHolder param1ViewHolder, float param1Float1, float param1Float2, boolean param1Boolean) {
      Intrinsics.checkNotNullParameter(param1Canvas, "<anonymous parameter 0>");
      Intrinsics.checkNotNullParameter(param1ViewHolder, "<anonymous parameter 1>");
    }
  }
  
  @Metadata(d1 = {"\000\026\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\005H\n¢\006\002\b\007"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 1>", "", "<anonymous parameter 2>", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemSwipeListener$3 extends Lambda implements Function3<RecyclerView.ViewHolder, Integer, Integer, Unit> {
    public static final DragSwipeExtKt$setItemSwipeListener$3 INSTANCE = new DragSwipeExtKt$setItemSwipeListener$3();
    
    public DragSwipeExtKt$setItemSwipeListener$3() {
      super(3);
    }
    
    public final void invoke(RecyclerView.ViewHolder param1ViewHolder, int param1Int1, int param1Int2) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "<anonymous parameter 0>");
    }
  }
  
  @Metadata(d1 = {"\000\024\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\005H\n¢\006\002\b\006"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "<anonymous parameter 1>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemSwipeListener$4 extends Lambda implements Function2<RecyclerView.ViewHolder, Integer, Unit> {
    public static final DragSwipeExtKt$setItemSwipeListener$4 INSTANCE = new DragSwipeExtKt$setItemSwipeListener$4();
    
    public DragSwipeExtKt$setItemSwipeListener$4() {
      super(2);
    }
    
    public final void invoke(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "<anonymous parameter 0>");
    }
  }
  
  @Metadata(d1 = {"\0005\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\000\n\002\020\007\n\002\b\002\n\002\020\013\n\002\b\005*\001\000\b\n\030\0002\0020\001J\030\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\007H\026J0\020\b\032\0020\0032\006\020\t\032\0020\n2\006\020\004\032\0020\0052\006\020\013\032\0020\f2\006\020\r\032\0020\f2\006\020\016\032\0020\017H\026J\032\020\020\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H\026J \020\021\032\0020\0032\006\020\004\032\0020\0052\006\020\022\032\0020\0072\006\020\023\032\0020\007H\026¨\006\024"}, d2 = {"com/chad/library/adapter4/dragswipe/DragSwipeExtKt$setItemSwipeListener$5$listener$1", "Lcom/chad/library/adapter4/dragswipe/listener/OnItemSwipeListener;", "onItemSwipeEnd", "", "viewHolder", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "pos", "", "onItemSwipeMoving", "canvas", "Landroid/graphics/Canvas;", "dX", "", "dY", "isCurrentlyActive", "", "onItemSwipeStart", "onItemSwiped", "direction", "bindingAdapterPosition", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 176)
  public static final class DragSwipeExtKt$setItemSwipeListener$5$listener$1 implements OnItemSwipeListener {
    final Function2<RecyclerView.ViewHolder, Integer, Unit> $onItemSwipeEnd;
    
    final Function5<Canvas, RecyclerView.ViewHolder, Float, Float, Boolean, Unit> $onItemSwipeMoving;
    
    final Function2<RecyclerView.ViewHolder, Integer, Unit> $onItemSwipeStart;
    
    final Function3<RecyclerView.ViewHolder, Integer, Integer, Unit> $onItemSwiped;
    
    public DragSwipeExtKt$setItemSwipeListener$5$listener$1(Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> param1Function21, Function5<? super Canvas, ? super RecyclerView.ViewHolder, ? super Float, ? super Float, ? super Boolean, Unit> param1Function5, Function3<? super RecyclerView.ViewHolder, ? super Integer, ? super Integer, Unit> param1Function3, Function2<? super RecyclerView.ViewHolder, ? super Integer, Unit> param1Function22) {}
    
    public void onItemSwipeEnd(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "viewHolder");
      this.$onItemSwipeEnd.invoke(param1ViewHolder, Integer.valueOf(param1Int));
    }
    
    public void onItemSwipeMoving(Canvas param1Canvas, RecyclerView.ViewHolder param1ViewHolder, float param1Float1, float param1Float2, boolean param1Boolean) {
      Intrinsics.checkNotNullParameter(param1Canvas, "canvas");
      Intrinsics.checkNotNullParameter(param1ViewHolder, "viewHolder");
      this.$onItemSwipeMoving.invoke(param1Canvas, param1ViewHolder, Float.valueOf(param1Float1), Float.valueOf(param1Float2), Boolean.valueOf(param1Boolean));
    }
    
    public void onItemSwipeStart(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
      this.$onItemSwipeStart.invoke(param1ViewHolder, Integer.valueOf(param1Int));
    }
    
    public void onItemSwiped(RecyclerView.ViewHolder param1ViewHolder, int param1Int1, int param1Int2) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "viewHolder");
      this.$onItemSwiped.invoke(param1ViewHolder, Integer.valueOf(param1Int1), Integer.valueOf(param1Int2));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\dragswipe\DragSwipeExtKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */