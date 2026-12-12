package com.ltwoo.estep.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.cardview.widget.CardView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.ltwoo.estep.R;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000H\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\b\n\002\b\003\n\002\030\002\n\002\b\005\n\002\020\007\n\002\b\002\n\002\020\013\n\002\b\005\n\002\020\002\n\002\b\030\n\002\030\002\n\002\b\002\030\0002\0020\001:\0016B\021\b\026\022\006\020\002\032\0020\003¢\006\004\b\004\020\005B/\b\027\022\006\020\002\032\0020\003\022\b\020\006\032\004\030\0010\007\022\b\b\002\020\b\032\0020\t\022\b\b\002\020\n\032\0020\t¢\006\004\b\004\020\013J\006\020\033\032\0020\034J\032\020\035\032\0020\0342\006\020\002\032\0020\0032\b\020\006\032\004\030\0010\007H\002J\016\020\036\032\0020\0342\006\020\037\032\0020\tJ\006\020 \032\0020\tJ\016\020!\032\0020\0342\006\020\037\032\0020\tJ\016\020\"\032\0020\0342\006\020#\032\0020\tJ\016\020$\032\0020\0342\006\020%\032\0020\023J\016\020&\032\0020\0342\006\020%\032\0020\023J\016\020'\032\0020\0342\006\020(\032\0020\023J\016\020)\032\0020\0342\006\020(\032\0020\023J\016\020*\032\0020\0342\006\020+\032\0020\023J\016\020,\032\0020\0342\006\020+\032\0020\023J\016\020-\032\0020\0342\006\020.\032\0020\tJ\016\020/\032\0020\0342\006\0200\032\0020\tJ\020\0201\032\0020\0232\006\0202\032\0020\023H\002J\024\0203\032\004\030\0010\r2\b\0204\032\004\030\00105H\002R\020\020\f\032\004\030\0010\rX\016¢\006\002\n\000R\016\020\016\032\0020\tX\016¢\006\002\n\000R\016\020\017\032\0020\tX\016¢\006\002\n\000R\016\020\020\032\0020\tX\016¢\006\002\n\000R\020\020\021\032\004\030\0010\rX\016¢\006\002\n\000R\016\020\022\032\0020\023X\016¢\006\002\n\000R\016\020\024\032\0020\023X\016¢\006\002\n\000R\016\020\025\032\0020\026X\016¢\006\002\n\000R\016\020\027\032\0020\023X\016¢\006\002\n\000R\016\020\030\032\0020\023X\016¢\006\002\n\000R\016\020\031\032\0020\023X\016¢\006\002\n\000R\016\020\032\032\0020\023X\016¢\006\002\n\000¨\0067"}, d2 = {"Lcom/ltwoo/estep/view/GearView;", "Landroid/widget/LinearLayout;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "attrs", "Landroid/util/AttributeSet;", "defStyleAttr", "", "defStyleRes", "(Landroid/content/Context;Landroid/util/AttributeSet;II)V", "selectImg", "Landroid/graphics/Bitmap;", "maxNum", "minNum", "selectIndex", "baseDrawable", "baseViewWith", "", "selectViewWith", "isReversal", "", "horizontalSpace", "verticalSpace", "firstViewHeight", "minimumHeight", "createGearView", "", "initView", "setSelectImg", "resId", "getSelectGear", "setBaseImg", "setSelectGear", "gear", "setHorizontalSpace", "spaceDp", "setVerticalSpace", "setFirstViewHeight", "heightDp", "setMinimumHeight", "setBaseViewWith", "widthDp", "setSelectViewWith", "setMinNum", "min", "setMaxNum", "max", "dip2px", "dipValue", "drawableToBitmap", "drawable", "Landroid/graphics/drawable/Drawable;", "GearAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class GearView extends LinearLayout {
  private Bitmap baseDrawable;
  
  private float baseViewWith = dip2px(5.0F);
  
  private float firstViewHeight = dip2px(120.0F);
  
  private float horizontalSpace = dip2px(4.5F);
  
  private boolean isReversal;
  
  private int maxNum = 12;
  
  private int minNum = 2;
  
  private float minimumHeight = dip2px(20.0F);
  
  private Bitmap selectImg;
  
  private int selectIndex;
  
  private float selectViewWith = dip2px(5.0F);
  
  private float verticalSpace = dip2px(8.0F);
  
  public GearView(Context paramContext) {
    super(paramContext);
    this.selectImg = drawableToBitmap(AppCompatResources.getDrawable(paramContext, R.drawable.gear_view_select_bg));
    this.baseDrawable = drawableToBitmap(AppCompatResources.getDrawable(paramContext, R.drawable.gear_view_base_bg));
  }
  
  public GearView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0, 0, 12, (DefaultConstructorMarker)null);
  }
  
  public GearView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, 0, 8, (DefaultConstructorMarker)null);
  }
  
  public GearView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    initView(paramContext, paramAttributeSet);
  }
  
  private final float dip2px(float paramFloat) {
    return (int)(paramFloat * (getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  private final Bitmap drawableToBitmap(Drawable paramDrawable) {
    GradientDrawable gradientDrawable;
    if (paramDrawable instanceof BitmapDrawable) {
      BitmapDrawable bitmapDrawable = (BitmapDrawable)paramDrawable;
      if (bitmapDrawable.getBitmap() != null)
        return bitmapDrawable.getBitmap(); 
    } else if (paramDrawable instanceof GradientDrawable) {
      Bitmap bitmap1 = Bitmap.createBitmap(140, 140, Bitmap.Config.ARGB_8888);
      Canvas canvas1 = new Canvas(bitmap1);
      gradientDrawable = (GradientDrawable)paramDrawable;
      gradientDrawable.setBounds(0, 0, canvas1.getWidth(), canvas1.getHeight());
      gradientDrawable.draw(canvas1);
      return bitmap1;
    } 
    Intrinsics.checkNotNull(gradientDrawable);
    if (gradientDrawable.getIntrinsicWidth() <= 0 || gradientDrawable.getIntrinsicHeight() <= 0) {
      Bitmap bitmap1 = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
      Intrinsics.checkNotNull(bitmap1);
      Canvas canvas1 = new Canvas(bitmap1);
      gradientDrawable.setBounds(0, 0, canvas1.getWidth(), canvas1.getHeight());
      gradientDrawable.draw(canvas1);
      return bitmap1;
    } 
    Bitmap bitmap = Bitmap.createBitmap(gradientDrawable.getIntrinsicWidth(), gradientDrawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
    Intrinsics.checkNotNull(bitmap);
    Canvas canvas = new Canvas(bitmap);
    gradientDrawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
    gradientDrawable.draw(canvas);
    return bitmap;
  }
  
  private final void initView(Context paramContext, AttributeSet paramAttributeSet) {
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.GearView);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    int i = typedArray.getIndexCount();
    for (byte b = 0; b < i; b++) {
      int j = typedArray.getIndex(b);
      if (j == R.styleable.GearView_selectDrawable) {
        Drawable drawable2 = typedArray.getDrawable(j);
        Drawable drawable1 = drawable2;
        if (drawable2 == null)
          drawable1 = AppCompatResources.getDrawable(paramContext, R.drawable.gear_view_select_bg); 
        this.selectImg = drawableToBitmap(drawable1);
      } else if (j == R.styleable.GearView_maxGear) {
        this.maxNum = typedArray.getInteger(j, 12);
      } else if (j == R.styleable.GearView_minGear) {
        this.minNum = typedArray.getInteger(j, 2);
      } else if (j == R.styleable.GearView_selectIndex) {
        this.selectIndex = typedArray.getInteger(j, 0);
      } else if (j == R.styleable.GearView_horizontalSpace) {
        this.horizontalSpace = typedArray.getDimension(j, this.horizontalSpace);
      } else if (j == R.styleable.GearView_verticalSpace) {
        this.verticalSpace = typedArray.getDimension(j, this.verticalSpace);
      } else if (j == R.styleable.GearView_baseViewWith) {
        this.baseViewWith = typedArray.getDimension(j, this.baseViewWith);
      } else if (j == R.styleable.GearView_selectViewWith) {
        this.selectViewWith = typedArray.getDimension(j, this.selectViewWith);
      } else if (j == R.styleable.GearView_baseDrawable) {
        Drawable drawable2 = typedArray.getDrawable(j);
        Drawable drawable1 = drawable2;
        if (drawable2 == null)
          drawable1 = AppCompatResources.getDrawable(paramContext, R.drawable.gear_view_base_bg); 
        this.baseDrawable = drawableToBitmap(drawable1);
      } else if (j == R.styleable.GearView_isReversal) {
        this.isReversal = typedArray.getBoolean(j, false);
      } else if (j == R.styleable.GearView_minimumHeight) {
        this.minimumHeight = typedArray.getDimension(j, this.minimumHeight);
      } 
    } 
    typedArray.recycle();
    createGearView();
  }
  
  public final void createGearView() {
    float f;
    removeAllViews();
    setOrientation(0);
    setGravity(17);
    RecyclerView recyclerView = new RecyclerView(getContext());
    if (!this.isReversal) {
      f = this.minimumHeight + this.verticalSpace * this.maxNum;
    } else {
      f = this.minimumHeight;
    } 
    this.firstViewHeight = f;
    recyclerView.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(getContext(), 0, false));
    recyclerView.setAdapter(new GearAdapter());
    addView((View)recyclerView);
  }
  
  public final int getSelectGear() {
    return this.selectIndex + 1;
  }
  
  public final void setBaseImg(int paramInt) {
    this.baseDrawable = drawableToBitmap(AppCompatResources.getDrawable(getContext(), paramInt));
    createGearView();
  }
  
  public final void setBaseViewWith(float paramFloat) {
    this.baseViewWith = dip2px(paramFloat);
  }
  
  public final void setFirstViewHeight(float paramFloat) {
    this.firstViewHeight = dip2px(paramFloat);
  }
  
  public final void setHorizontalSpace(float paramFloat) {
    this.horizontalSpace = dip2px(paramFloat);
  }
  
  public final void setMaxNum(int paramInt) {
    this.maxNum = paramInt;
    createGearView();
  }
  
  public final void setMinNum(int paramInt) {
    this.minNum = paramInt;
  }
  
  public final void setMinimumHeight(float paramFloat) {
    this.minimumHeight = dip2px(paramFloat);
  }
  
  public final void setSelectGear(int paramInt) {
    this.selectIndex = paramInt - 1;
    createGearView();
  }
  
  public final void setSelectImg(int paramInt) {
    this.selectImg = drawableToBitmap(AppCompatResources.getDrawable(getContext(), paramInt));
    createGearView();
  }
  
  public final void setSelectViewWith(float paramFloat) {
    this.selectViewWith = dip2px(paramFloat);
  }
  
  public final void setVerticalSpace(float paramFloat) {
    this.verticalSpace = dip2px(paramFloat);
  }
  
  @Metadata(d1 = {"\000*\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\002\n\002\b\004\b\004\030\0002\020\022\f\022\n0\002R\0060\000R\0020\0030\001:\001\020B\007¢\006\004\b\004\020\005J \020\006\032\n0\002R\0060\000R\0020\0032\006\020\007\032\0020\b2\006\020\t\032\0020\nH\026J\b\020\013\032\0020\nH\026J \020\f\032\0020\r2\016\020\016\032\n0\002R\0060\000R\0020\0032\006\020\017\032\0020\nH\026¨\006\021"}, d2 = {"Lcom/ltwoo/estep/view/GearView$GearAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;", "Lcom/ltwoo/estep/view/GearView;", "<init>", "(Lcom/ltwoo/estep/view/GearView;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "getItemCount", "onBindViewHolder", "", "holder", "position", "ViewHolder", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class GearAdapter extends RecyclerView.Adapter<GearAdapter.ViewHolder> {
    final GearView this$0;
    
    public int getItemCount() {
      return GearView.this.maxNum;
    }
    
    public void onBindViewHolder(ViewHolder param1ViewHolder, int param1Int) {
      Intrinsics.checkNotNullParameter(param1ViewHolder, "holder");
      LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
      layoutParams.setMargins((int)GearView.this.horizontalSpace, 0, (int)GearView.this.horizontalSpace, 0);
      if (GearView.this.isReversal) {
        layoutParams.height = (int)(GearView.this.firstViewHeight + param1Int * GearView.this.verticalSpace);
      } else {
        layoutParams.height = (int)(GearView.this.firstViewHeight - param1Int * GearView.this.verticalSpace);
      } 
      if (param1Int == GearView.this.selectIndex) {
        layoutParams.width = (int)GearView.this.selectViewWith;
      } else {
        layoutParams.width = (int)GearView.this.baseViewWith;
      } 
      param1ViewHolder.getItem_cd().setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      param1ViewHolder.getItem_iv().setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(layoutParams.width, layoutParams.height));
      if (param1Int == GearView.this.selectIndex) {
        param1ViewHolder.getItem_iv().setImageBitmap(GearView.this.selectImg);
      } else {
        param1ViewHolder.getItem_iv().setImageBitmap(GearView.this.baseDrawable);
      } 
    }
    
    public ViewHolder onCreateViewHolder(ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      View view = LayoutInflater.from(GearView.this.getContext()).inflate(R.layout.item_gear_img, param1ViewGroup, false);
      Intrinsics.checkNotNull(view);
      return new ViewHolder(view);
    }
    
    @Metadata(d1 = {"\000\"\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\017\022\006\020\002\032\0020\003¢\006\004\b\004\020\005R\032\020\006\032\0020\007X\016¢\006\016\n\000\032\004\b\b\020\t\"\004\b\n\020\013R\032\020\f\032\0020\rX\016¢\006\016\n\000\032\004\b\016\020\017\"\004\b\020\020\021¨\006\022"}, d2 = {"Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/ltwoo/estep/view/GearView$GearAdapter;Landroid/view/View;)V", "item_iv", "Landroid/widget/ImageView;", "getItem_iv", "()Landroid/widget/ImageView;", "setItem_iv", "(Landroid/widget/ImageView;)V", "item_cd", "Landroidx/cardview/widget/CardView;", "getItem_cd", "()Landroidx/cardview/widget/CardView;", "setItem_cd", "(Landroidx/cardview/widget/CardView;)V", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class ViewHolder extends RecyclerView.ViewHolder {
      private CardView item_cd;
      
      private ImageView item_iv;
      
      final GearView.GearAdapter this$0;
      
      public ViewHolder(View param2View) {
        super(param2View);
        this.item_iv = (ImageView)param2View.findViewById(R.id.iv_gear_view_item);
        this.item_cd = (CardView)param2View.findViewById(R.id.cd_gear_view_item);
      }
      
      public final CardView getItem_cd() {
        return this.item_cd;
      }
      
      public final ImageView getItem_iv() {
        return this.item_iv;
      }
      
      public final void setItem_cd(CardView param2CardView) {
        Intrinsics.checkNotNullParameter(param2CardView, "<set-?>");
        this.item_cd = param2CardView;
      }
      
      public final void setItem_iv(ImageView param2ImageView) {
        Intrinsics.checkNotNullParameter(param2ImageView, "<set-?>");
        this.item_iv = param2ImageView;
      }
    }
  }
  
  @Metadata(d1 = {"\000\"\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\017\022\006\020\002\032\0020\003¢\006\004\b\004\020\005R\032\020\006\032\0020\007X\016¢\006\016\n\000\032\004\b\b\020\t\"\004\b\n\020\013R\032\020\f\032\0020\rX\016¢\006\016\n\000\032\004\b\016\020\017\"\004\b\020\020\021¨\006\022"}, d2 = {"Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/ltwoo/estep/view/GearView$GearAdapter;Landroid/view/View;)V", "item_iv", "Landroid/widget/ImageView;", "getItem_iv", "()Landroid/widget/ImageView;", "setItem_iv", "(Landroid/widget/ImageView;)V", "item_cd", "Landroidx/cardview/widget/CardView;", "getItem_cd", "()Landroidx/cardview/widget/CardView;", "setItem_cd", "(Landroidx/cardview/widget/CardView;)V", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class ViewHolder extends RecyclerView.ViewHolder {
    private CardView item_cd;
    
    private ImageView item_iv;
    
    final GearView.GearAdapter this$0;
    
    public ViewHolder(View param1View) {
      super(param1View);
      this.item_iv = (ImageView)param1View.findViewById(R.id.iv_gear_view_item);
      this.item_cd = (CardView)param1View.findViewById(R.id.cd_gear_view_item);
    }
    
    public final CardView getItem_cd() {
      return this.item_cd;
    }
    
    public final ImageView getItem_iv() {
      return this.item_iv;
    }
    
    public final void setItem_cd(CardView param1CardView) {
      Intrinsics.checkNotNullParameter(param1CardView, "<set-?>");
      this.item_cd = param1CardView;
    }
    
    public final void setItem_iv(ImageView param1ImageView) {
      Intrinsics.checkNotNullParameter(param1ImageView, "<set-?>");
      this.item_iv = param1ImageView;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\GearView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */