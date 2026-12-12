package com.ltwoo.estep.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.blankj.utilcode.util.ConvertUtils;
import com.ltwoo.estep.R;
import java.util.ArrayList;
import java.util.List;

public class CusWheelViewPicker extends ScrollView {
  public static final int OFF_SET_DEFAULT = 1;
  
  private static final int SCROLL_DIRECTION_DOWN = 1;
  
  private static final int SCROLL_DIRECTION_UP = 0;
  
  public static final String TAG = "CusWheelViewPicker";
  
  private Context context;
  
  int displayItemCount;
  
  int initialY;
  
  int itemHeight = 0;
  
  List<String> items;
  
  int newCheck = 50;
  
  int offset = 1;
  
  private OnWheelViewListener onWheelViewListener;
  
  Paint paint;
  
  private int scrollDirection = -1;
  
  Runnable scrollerTask;
  
  int[] selectedAreaBorder;
  
  int selectedIndex = 1;
  
  int viewWidth;
  
  private LinearLayout views;
  
  public CusWheelViewPicker(Context paramContext) {
    super(paramContext);
    init(paramContext);
  }
  
  public CusWheelViewPicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramContext);
  }
  
  public CusWheelViewPicker(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext);
  }
  
  private TextView createView(String paramString) {
    TextView textView = new TextView(this.context);
    textView.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -2));
    textView.setSingleLine(true);
    textView.setTextSize(2, 20.0F);
    textView.setText(paramString);
    textView.setGravity(17);
    int i = dip2px(8.0F);
    textView.setPadding(i, i, i, i);
    if (this.itemHeight == 0) {
      this.itemHeight = getViewMeasuredHeight((View)textView);
      Log.d(TAG, "itemHeight: " + this.itemHeight);
      this.views.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-2, this.itemHeight * this.displayItemCount, 1));
      this.views.setGravity(17);
      setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(((LinearLayout.LayoutParams)getLayoutParams()).width, this.itemHeight * this.displayItemCount));
    } 
    return textView;
  }
  
  private int dip2px(float paramFloat) {
    return (int)(paramFloat * (this.context.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  private List<String> getItems() {
    return this.items;
  }
  
  private int getViewMeasuredHeight(View paramView) {
    paramView.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(536870911, -2147483648));
    return paramView.getMeasuredHeight();
  }
  
  private void init(Context paramContext) {
    this.context = paramContext;
    Log.d(TAG, "parent: " + getParent());
    setVerticalScrollBarEnabled(false);
    LinearLayout linearLayout = new LinearLayout(paramContext);
    this.views = linearLayout;
    linearLayout.setOrientation(1);
    addView((View)this.views);
    this.scrollerTask = new Runnable() {
        final CusWheelViewPicker this$0;
        
        public void run() {
          final int remainder = CusWheelViewPicker.this.getScrollY();
          if (CusWheelViewPicker.this.initialY - i == 0) {
            i = CusWheelViewPicker.this.initialY % CusWheelViewPicker.this.itemHeight;
            final int divided = CusWheelViewPicker.this.initialY / CusWheelViewPicker.this.itemHeight;
            if (i == 0) {
              CusWheelViewPicker cusWheelViewPicker = CusWheelViewPicker.this;
              cusWheelViewPicker.selectedIndex = j + cusWheelViewPicker.offset;
              CusWheelViewPicker.-$$Nest$monSelectedCallBack(CusWheelViewPicker.this);
            } else if (i > CusWheelViewPicker.this.itemHeight / 2) {
              CusWheelViewPicker.this.post(new Runnable() {
                    final CusWheelViewPicker.null this$1;
                    
                    final int val$divided;
                    
                    final int val$remainder;
                    
                    public void run() {
                      CusWheelViewPicker.this.smoothScrollTo(0, CusWheelViewPicker.this.initialY - remainder + CusWheelViewPicker.this.itemHeight);
                      CusWheelViewPicker.this.selectedIndex = divided + CusWheelViewPicker.this.offset + 1;
                      CusWheelViewPicker.-$$Nest$monSelectedCallBack(CusWheelViewPicker.this);
                    }
                  });
            } else {
              CusWheelViewPicker.this.post(new Runnable() {
                    final CusWheelViewPicker.null this$1;
                    
                    final int val$divided;
                    
                    final int val$remainder;
                    
                    public void run() {
                      CusWheelViewPicker.this.smoothScrollTo(0, CusWheelViewPicker.this.initialY - remainder);
                      CusWheelViewPicker.this.selectedIndex = divided + CusWheelViewPicker.this.offset;
                      CusWheelViewPicker.-$$Nest$monSelectedCallBack(CusWheelViewPicker.this);
                    }
                  });
            } 
          } else {
            CusWheelViewPicker cusWheelViewPicker = CusWheelViewPicker.this;
            cusWheelViewPicker.initialY = cusWheelViewPicker.getScrollY();
            cusWheelViewPicker = CusWheelViewPicker.this;
            cusWheelViewPicker.postDelayed(cusWheelViewPicker.scrollerTask, CusWheelViewPicker.this.newCheck);
          } 
        }
      };
    OnWheelViewListener onWheelViewListener = this.onWheelViewListener;
    if (onWheelViewListener != null) {
      int i = this.selectedIndex;
      onWheelViewListener.onSelected(i, this.items.get(i));
    } 
  }
  
  private void initData() {
    this.displayItemCount = this.offset * 2 + 1;
    this.views.removeAllViews();
    for (String str : this.items)
      this.views.addView((View)createView(str)); 
    refreshItemView(0);
  }
  
  private int[] obtainSelectedAreaBorder() {
    if (this.selectedAreaBorder == null) {
      int[] arrayOfInt = new int[2];
      this.selectedAreaBorder = arrayOfInt;
      int j = this.itemHeight;
      int i = this.offset;
      arrayOfInt[0] = j * i;
      arrayOfInt[1] = j * (i + 1);
    } 
    return this.selectedAreaBorder;
  }
  
  private void onSelectedCallBack() {
    OnWheelViewListener onWheelViewListener = this.onWheelViewListener;
    if (onWheelViewListener != null) {
      int i = this.selectedIndex;
      onWheelViewListener.onSelected(i, this.items.get(i));
    } 
  }
  
  private void refreshItemView(int paramInt) {
    int j = this.itemHeight;
    int i = paramInt / j;
    int k = this.offset;
    i += k;
    int m = paramInt % j;
    int n = paramInt / j;
    if (m == 0) {
      paramInt = n + k;
    } else {
      paramInt = i;
      if (m > j / 2)
        paramInt = n + k + 1; 
    } 
    j = this.views.getChildCount();
    for (i = 0; i < j; i++) {
      TextView textView = (TextView)this.views.getChildAt(i);
      if (textView == null)
        return; 
      if (paramInt == i) {
        textView.setTextColor(ContextCompat.getColor(this.context, R.color.white));
      } else {
        textView.setTextColor(ContextCompat.getColor(this.context, R.color.colorTextWhite));
      } 
    } 
  }
  
  public void fling(int paramInt) {
    super.fling(paramInt / 3);
  }
  
  public int getOffset() {
    return this.offset;
  }
  
  public OnWheelViewListener getOnWheelViewListener() {
    return this.onWheelViewListener;
  }
  
  public int getSelectedIndex() {
    return this.selectedIndex - this.offset;
  }
  
  public String getSelectedItem() {
    return this.items.get(this.selectedIndex);
  }
  
  protected void onScrollChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onScrollChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    refreshItemView(paramInt2);
    if (paramInt2 > paramInt4) {
      this.scrollDirection = 1;
    } else {
      this.scrollDirection = 0;
    } 
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    Log.d(TAG, "w: " + paramInt1 + ", h: " + paramInt2 + ", oldw: " + paramInt3 + ", oldh: " + paramInt4);
    this.viewWidth = paramInt1;
    setBackgroundDrawable((Drawable)null);
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if (paramMotionEvent.getAction() == 1)
      startScrollerTask(); 
    return super.onTouchEvent(paramMotionEvent);
  }
  
  public void setBackgroundDrawable(Drawable paramDrawable) {
    if (this.viewWidth == 0) {
      this.viewWidth = this.views.getWidth();
      Log.d(TAG, "viewWidth: " + this.viewWidth);
    } 
    if (this.paint == null) {
      Paint paint1 = new Paint();
      this.paint = paint1;
      paint1.setColor(Color.parseColor("#83cde6"));
      this.paint.setStrokeWidth(dip2px(1.0F));
    } 
    final RectF mRectFCurrentItem = new RectF();
    final Paint paintIndicator = new Paint();
    paint.setColor(-13618637);
    paint.setStyle(Paint.Style.FILL);
    super.setBackgroundDrawable(new Drawable() {
          final CusWheelViewPicker this$0;
          
          final RectF val$mRectFCurrentItem;
          
          final Paint val$paintIndicator;
          
          public void draw(Canvas param1Canvas) {
            mRectFCurrentItem.set(CusWheelViewPicker.this.viewWidth / 8.0F, (CusWheelViewPicker.-$$Nest$mobtainSelectedAreaBorder(CusWheelViewPicker.this)[0] + 16), CusWheelViewPicker.this.viewWidth * 7.0F / 8.0F, (CusWheelViewPicker.-$$Nest$mobtainSelectedAreaBorder(CusWheelViewPicker.this)[1] - 16));
            param1Canvas.drawRoundRect(mRectFCurrentItem, ConvertUtils.dp2px(12.0F), ConvertUtils.dp2px(12.0F), paintIndicator);
          }
          
          public int getOpacity() {
            return 0;
          }
          
          public void setAlpha(int param1Int) {}
          
          public void setColorFilter(ColorFilter param1ColorFilter) {}
        });
  }
  
  public void setItems(List<String> paramList) {
    if (this.items == null)
      this.items = new ArrayList<>(); 
    this.items.clear();
    this.items.addAll(paramList);
    for (byte b = 0; b < this.offset; b++) {
      this.items.add(0, "");
      this.items.add("");
    } 
    initData();
  }
  
  public void setOffset(int paramInt) {
    this.offset = paramInt;
  }
  
  public void setOnWheelViewListener(OnWheelViewListener paramOnWheelViewListener) {
    this.onWheelViewListener = paramOnWheelViewListener;
    int i = this.selectedIndex;
    paramOnWheelViewListener.onSelected(i, this.items.get(i));
  }
  
  public void setSelection(final int p) {
    this.selectedIndex = this.offset + p;
    post(new Runnable() {
          final CusWheelViewPicker this$0;
          
          final int val$p;
          
          public void run() {
            CusWheelViewPicker cusWheelViewPicker = CusWheelViewPicker.this;
            cusWheelViewPicker.smoothScrollTo(0, p * cusWheelViewPicker.itemHeight);
            cusWheelViewPicker = CusWheelViewPicker.this;
            CusWheelViewPicker.-$$Nest$mrefreshItemView(cusWheelViewPicker, p * cusWheelViewPicker.itemHeight);
          }
        });
  }
  
  public void startScrollerTask() {
    this.initialY = getScrollY();
    postDelayed(this.scrollerTask, this.newCheck);
  }
  
  public static class OnWheelViewListener {
    public void onSelected(int param1Int, String param1String) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\CusWheelViewPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */