package com.bigkoo.pickerview.view;

import android.view.View;
import com.bigkoo.pickerview.R;
import com.bigkoo.pickerview.adapter.ArrayWheelAdapter;
import com.bigkoo.pickerview.adapter.NumericWheelAdapter;
import com.bigkoo.pickerview.listener.ISelectTimeCallback;
import com.bigkoo.pickerview.utils.ChinaDate;
import com.bigkoo.pickerview.utils.LunarCalendar;
import com.contrarywind.adapter.WheelAdapter;
import com.contrarywind.listener.OnItemSelectedListener;
import com.contrarywind.view.WheelView;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.List;

public class WheelTime {
  private static final int DEFAULT_END_DAY = 31;
  
  private static final int DEFAULT_END_MONTH = 12;
  
  private static final int DEFAULT_END_YEAR = 2100;
  
  private static final int DEFAULT_START_DAY = 1;
  
  private static final int DEFAULT_START_MONTH = 1;
  
  private static final int DEFAULT_START_YEAR = 1900;
  
  public static DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
  
  private int currentYear;
  
  private int endDay = 31;
  
  private int endMonth = 12;
  
  private int endYear = 2100;
  
  private int gravity;
  
  private boolean isLunarCalendar = false;
  
  private ISelectTimeCallback mSelectChangeCallback;
  
  private int startDay = 1;
  
  private int startMonth = 1;
  
  private int startYear = 1900;
  
  private int textSize;
  
  private boolean[] type;
  
  private View view;
  
  private WheelView wv_day;
  
  private WheelView wv_hours;
  
  private WheelView wv_minutes;
  
  private WheelView wv_month;
  
  private WheelView wv_seconds;
  
  private WheelView wv_year;
  
  public WheelTime(View paramView, boolean[] paramArrayOfboolean, int paramInt1, int paramInt2) {
    this.view = paramView;
    this.type = paramArrayOfboolean;
    this.gravity = paramInt1;
    this.textSize = paramInt2;
  }
  
  private String getLunarTime() {
    int i;
    StringBuilder stringBuilder = new StringBuilder();
    int j = this.wv_year.getCurrentItem() + this.startYear;
    if (ChinaDate.leapMonth(j) == 0) {
      i = this.wv_month.getCurrentItem();
    } else if (this.wv_month.getCurrentItem() + 1 - ChinaDate.leapMonth(j) <= 0) {
      i = this.wv_month.getCurrentItem();
    } else {
      boolean bool1;
      if (this.wv_month.getCurrentItem() + 1 - ChinaDate.leapMonth(j) == 1) {
        i = this.wv_month.getCurrentItem();
        bool1 = true;
      } else {
        i = this.wv_month.getCurrentItem();
        bool1 = false;
      } 
      int[] arrayOfInt = LunarCalendar.lunarToSolar(j, i, this.wv_day.getCurrentItem() + 1, bool1);
      stringBuilder.append(arrayOfInt[0]).append("-").append(arrayOfInt[1]).append("-").append(arrayOfInt[2]).append(" ").append(this.wv_hours.getCurrentItem()).append(":").append(this.wv_minutes.getCurrentItem()).append(":").append(this.wv_seconds.getCurrentItem());
      return stringBuilder.toString();
    } 
    i++;
    boolean bool = false;
  }
  
  private void setChangedListener(WheelView paramWheelView) {
    if (this.mSelectChangeCallback != null)
      paramWheelView.setOnItemSelectedListener(new OnItemSelectedListener() {
            final WheelTime this$0;
            
            public void onItemSelected(int param1Int) {
              WheelTime.this.mSelectChangeCallback.onTimeSelectChanged();
            }
          }); 
  }
  
  private void setContentTextSize() {
    this.wv_day.setTextSize(this.textSize);
    this.wv_month.setTextSize(this.textSize);
    this.wv_year.setTextSize(this.textSize);
    this.wv_hours.setTextSize(this.textSize);
    this.wv_minutes.setTextSize(this.textSize);
    this.wv_seconds.setTextSize(this.textSize);
  }
  
  private void setLunar(int paramInt1, int paramInt2, int paramInt3, boolean paramBoolean, int paramInt4, int paramInt5, int paramInt6) {
    WheelView wheelView = (WheelView)this.view.findViewById(R.id.year);
    this.wv_year = wheelView;
    wheelView.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getYears(this.startYear, this.endYear)));
    this.wv_year.setLabel("");
    this.wv_year.setCurrentItem(paramInt1 - this.startYear);
    this.wv_year.setGravity(this.gravity);
    wheelView = (WheelView)this.view.findViewById(R.id.month);
    this.wv_month = wheelView;
    wheelView.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getMonths(paramInt1)));
    this.wv_month.setLabel("");
    paramInt6 = ChinaDate.leapMonth(paramInt1);
    if (paramInt6 != 0 && (paramInt2 > paramInt6 - 1 || paramBoolean)) {
      this.wv_month.setCurrentItem(paramInt2 + 1);
    } else {
      this.wv_month.setCurrentItem(paramInt2);
    } 
    this.wv_month.setGravity(this.gravity);
    this.wv_day = (WheelView)this.view.findViewById(R.id.day);
    if (ChinaDate.leapMonth(paramInt1) == 0) {
      this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.monthDays(paramInt1, paramInt2))));
    } else {
      this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.leapDays(paramInt1))));
    } 
    this.wv_day.setLabel("");
    this.wv_day.setCurrentItem(paramInt3 - 1);
    this.wv_day.setGravity(this.gravity);
    wheelView = (WheelView)this.view.findViewById(R.id.hour);
    this.wv_hours = wheelView;
    paramInt2 = 0;
    wheelView.setAdapter((WheelAdapter)new NumericWheelAdapter(0, 23));
    this.wv_hours.setCurrentItem(paramInt4);
    this.wv_hours.setGravity(this.gravity);
    wheelView = (WheelView)this.view.findViewById(R.id.min);
    this.wv_minutes = wheelView;
    wheelView.setAdapter((WheelAdapter)new NumericWheelAdapter(0, 59));
    this.wv_minutes.setCurrentItem(paramInt5);
    this.wv_minutes.setGravity(this.gravity);
    wheelView = (WheelView)this.view.findViewById(R.id.second);
    this.wv_seconds = wheelView;
    wheelView.setAdapter((WheelAdapter)new NumericWheelAdapter(0, 59));
    this.wv_seconds.setCurrentItem(paramInt5);
    this.wv_seconds.setGravity(this.gravity);
    this.wv_year.setOnItemSelectedListener(new OnItemSelectedListener() {
          final WheelTime this$0;
          
          public void onItemSelected(int param1Int) {
            param1Int += WheelTime.this.startYear;
            WheelTime.this.wv_month.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getMonths(param1Int)));
            if (ChinaDate.leapMonth(param1Int) != 0 && WheelTime.this.wv_month.getCurrentItem() > ChinaDate.leapMonth(param1Int) - 1) {
              WheelTime.this.wv_month.setCurrentItem(WheelTime.this.wv_month.getCurrentItem() + 1);
            } else {
              WheelTime.this.wv_month.setCurrentItem(WheelTime.this.wv_month.getCurrentItem());
            } 
            int i = WheelTime.this.wv_day.getCurrentItem();
            if (ChinaDate.leapMonth(param1Int) != 0 && WheelTime.this.wv_month.getCurrentItem() > ChinaDate.leapMonth(param1Int) - 1) {
              if (WheelTime.this.wv_month.getCurrentItem() == ChinaDate.leapMonth(param1Int) + 1) {
                WheelTime.this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.leapDays(param1Int))));
                param1Int = ChinaDate.leapDays(param1Int);
              } else {
                WheelTime.this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.monthDays(param1Int, WheelTime.this.wv_month.getCurrentItem()))));
                param1Int = ChinaDate.monthDays(param1Int, WheelTime.this.wv_month.getCurrentItem());
              } 
            } else {
              WheelTime.this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.monthDays(param1Int, WheelTime.this.wv_month.getCurrentItem() + 1))));
              param1Int = ChinaDate.monthDays(param1Int, WheelTime.this.wv_month.getCurrentItem() + 1);
            } 
            if (i > --param1Int)
              WheelTime.this.wv_day.setCurrentItem(param1Int); 
            if (WheelTime.this.mSelectChangeCallback != null)
              WheelTime.this.mSelectChangeCallback.onTimeSelectChanged(); 
          }
        });
    this.wv_month.setOnItemSelectedListener(new OnItemSelectedListener() {
          final WheelTime this$0;
          
          public void onItemSelected(int param1Int) {
            int j = WheelTime.this.wv_year.getCurrentItem() + WheelTime.this.startYear;
            int i = WheelTime.this.wv_day.getCurrentItem();
            if (ChinaDate.leapMonth(j) != 0 && param1Int > ChinaDate.leapMonth(j) - 1) {
              if (WheelTime.this.wv_month.getCurrentItem() == ChinaDate.leapMonth(j) + 1) {
                WheelTime.this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.leapDays(j))));
                param1Int = ChinaDate.leapDays(j);
              } else {
                WheelTime.this.wv_day.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.monthDays(j, param1Int))));
                param1Int = ChinaDate.monthDays(j, param1Int);
              } 
            } else {
              WheelView wheelView = WheelTime.this.wv_day;
              wheelView.setAdapter((WheelAdapter)new ArrayWheelAdapter(ChinaDate.getLunarDays(ChinaDate.monthDays(j, ++param1Int))));
              param1Int = ChinaDate.monthDays(j, param1Int);
            } 
            if (i > --param1Int)
              WheelTime.this.wv_day.setCurrentItem(param1Int); 
            if (WheelTime.this.mSelectChangeCallback != null)
              WheelTime.this.mSelectChangeCallback.onTimeSelectChanged(); 
          }
        });
    setChangedListener(this.wv_day);
    setChangedListener(this.wv_hours);
    setChangedListener(this.wv_minutes);
    setChangedListener(this.wv_seconds);
    boolean[] arrayOfBoolean = this.type;
    if (arrayOfBoolean.length == 6) {
      WheelView wheelView2 = this.wv_year;
      if (arrayOfBoolean[0]) {
        paramInt1 = 0;
      } else {
        paramInt1 = 8;
      } 
      wheelView2.setVisibility(paramInt1);
      WheelView wheelView1 = this.wv_month;
      if (this.type[1]) {
        paramInt1 = 0;
      } else {
        paramInt1 = 8;
      } 
      wheelView1.setVisibility(paramInt1);
      wheelView1 = this.wv_day;
      if (this.type[2]) {
        paramInt1 = 0;
      } else {
        paramInt1 = 8;
      } 
      wheelView1.setVisibility(paramInt1);
      wheelView1 = this.wv_hours;
      if (this.type[3]) {
        paramInt1 = 0;
      } else {
        paramInt1 = 8;
      } 
      wheelView1.setVisibility(paramInt1);
      wheelView1 = this.wv_minutes;
      if (this.type[4]) {
        paramInt1 = 0;
      } else {
        paramInt1 = 8;
      } 
      wheelView1.setVisibility(paramInt1);
      wheelView1 = this.wv_seconds;
      if (this.type[5]) {
        paramInt1 = paramInt2;
      } else {
        paramInt1 = 8;
      } 
      wheelView1.setVisibility(paramInt1);
      setContentTextSize();
      return;
    } 
    throw new RuntimeException("type[] length is not 6");
  }
  
  private void setReDay(int paramInt1, int paramInt2, int paramInt3, int paramInt4, List<String> paramList1, List<String> paramList2) {
    int i = this.wv_day.getCurrentItem();
    if (paramList1.contains(String.valueOf(paramInt2))) {
      paramInt1 = paramInt4;
      if (paramInt4 > 31)
        paramInt1 = 31; 
      this.wv_day.setAdapter((WheelAdapter)new NumericWheelAdapter(paramInt3, paramInt1));
    } else if (paramList2.contains(String.valueOf(paramInt2))) {
      paramInt1 = paramInt4;
      if (paramInt4 > 30)
        paramInt1 = 30; 
      this.wv_day.setAdapter((WheelAdapter)new NumericWheelAdapter(paramInt3, paramInt1));
    } else if ((paramInt1 % 4 == 0 && paramInt1 % 100 != 0) || paramInt1 % 400 == 0) {
      paramInt1 = paramInt4;
      if (paramInt4 > 29)
        paramInt1 = 29; 
      this.wv_day.setAdapter((WheelAdapter)new NumericWheelAdapter(paramInt3, paramInt1));
    } else {
      paramInt1 = paramInt4;
      if (paramInt4 > 28)
        paramInt1 = 28; 
      this.wv_day.setAdapter((WheelAdapter)new NumericWheelAdapter(paramInt3, paramInt1));
    } 
    if (i > this.wv_day.getAdapter().getItemsCount() - 1) {
      paramInt1 = this.wv_day.getAdapter().getItemsCount();
      this.wv_day.setCurrentItem(paramInt1 - 1);
    } 
  }
  
  private void setSolar(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    // Byte code:
    //   0: iconst_0
    //   1: istore #9
    //   3: bipush #7
    //   5: anewarray java/lang/String
    //   8: dup
    //   9: iconst_0
    //   10: ldc_w '1'
    //   13: aastore
    //   14: dup
    //   15: iconst_1
    //   16: ldc_w '3'
    //   19: aastore
    //   20: dup
    //   21: iconst_2
    //   22: ldc_w '5'
    //   25: aastore
    //   26: dup
    //   27: iconst_3
    //   28: ldc_w '7'
    //   31: aastore
    //   32: dup
    //   33: iconst_4
    //   34: ldc_w '8'
    //   37: aastore
    //   38: dup
    //   39: iconst_5
    //   40: ldc_w '10'
    //   43: aastore
    //   44: dup
    //   45: bipush #6
    //   47: ldc_w '12'
    //   50: aastore
    //   51: invokestatic asList : ([Ljava/lang/Object;)Ljava/util/List;
    //   54: astore #12
    //   56: iconst_4
    //   57: anewarray java/lang/String
    //   60: dup
    //   61: iconst_0
    //   62: ldc_w '4'
    //   65: aastore
    //   66: dup
    //   67: iconst_1
    //   68: ldc_w '6'
    //   71: aastore
    //   72: dup
    //   73: iconst_2
    //   74: ldc_w '9'
    //   77: aastore
    //   78: dup
    //   79: iconst_3
    //   80: ldc_w '11'
    //   83: aastore
    //   84: invokestatic asList : ([Ljava/lang/Object;)Ljava/util/List;
    //   87: astore #13
    //   89: aload_0
    //   90: iload_1
    //   91: putfield currentYear : I
    //   94: aload_0
    //   95: getfield view : Landroid/view/View;
    //   98: getstatic com/bigkoo/pickerview/R$id.year : I
    //   101: invokevirtual findViewById : (I)Landroid/view/View;
    //   104: checkcast com/contrarywind/view/WheelView
    //   107: astore #14
    //   109: aload_0
    //   110: aload #14
    //   112: putfield wv_year : Lcom/contrarywind/view/WheelView;
    //   115: aload #14
    //   117: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   120: dup
    //   121: aload_0
    //   122: getfield startYear : I
    //   125: aload_0
    //   126: getfield endYear : I
    //   129: invokespecial <init> : (II)V
    //   132: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   135: aload_0
    //   136: getfield wv_year : Lcom/contrarywind/view/WheelView;
    //   139: iload_1
    //   140: aload_0
    //   141: getfield startYear : I
    //   144: isub
    //   145: invokevirtual setCurrentItem : (I)V
    //   148: aload_0
    //   149: getfield wv_year : Lcom/contrarywind/view/WheelView;
    //   152: aload_0
    //   153: getfield gravity : I
    //   156: invokevirtual setGravity : (I)V
    //   159: aload_0
    //   160: getfield view : Landroid/view/View;
    //   163: getstatic com/bigkoo/pickerview/R$id.month : I
    //   166: invokevirtual findViewById : (I)Landroid/view/View;
    //   169: checkcast com/contrarywind/view/WheelView
    //   172: astore #14
    //   174: aload_0
    //   175: aload #14
    //   177: putfield wv_month : Lcom/contrarywind/view/WheelView;
    //   180: aload_0
    //   181: getfield startYear : I
    //   184: istore #8
    //   186: aload_0
    //   187: getfield endYear : I
    //   190: istore #7
    //   192: iload #8
    //   194: iload #7
    //   196: if_icmpne -> 237
    //   199: aload #14
    //   201: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   204: dup
    //   205: aload_0
    //   206: getfield startMonth : I
    //   209: aload_0
    //   210: getfield endMonth : I
    //   213: invokespecial <init> : (II)V
    //   216: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   219: aload_0
    //   220: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   223: iload_2
    //   224: iconst_1
    //   225: iadd
    //   226: aload_0
    //   227: getfield startMonth : I
    //   230: isub
    //   231: invokevirtual setCurrentItem : (I)V
    //   234: goto -> 336
    //   237: iload_1
    //   238: iload #8
    //   240: if_icmpne -> 279
    //   243: aload #14
    //   245: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   248: dup
    //   249: aload_0
    //   250: getfield startMonth : I
    //   253: bipush #12
    //   255: invokespecial <init> : (II)V
    //   258: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   261: aload_0
    //   262: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   265: iload_2
    //   266: iconst_1
    //   267: iadd
    //   268: aload_0
    //   269: getfield startMonth : I
    //   272: isub
    //   273: invokevirtual setCurrentItem : (I)V
    //   276: goto -> 336
    //   279: iload_1
    //   280: iload #7
    //   282: if_icmpne -> 313
    //   285: aload #14
    //   287: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   290: dup
    //   291: iconst_1
    //   292: aload_0
    //   293: getfield endMonth : I
    //   296: invokespecial <init> : (II)V
    //   299: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   302: aload_0
    //   303: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   306: iload_2
    //   307: invokevirtual setCurrentItem : (I)V
    //   310: goto -> 336
    //   313: aload #14
    //   315: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   318: dup
    //   319: iconst_1
    //   320: bipush #12
    //   322: invokespecial <init> : (II)V
    //   325: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   328: aload_0
    //   329: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   332: iload_2
    //   333: invokevirtual setCurrentItem : (I)V
    //   336: aload_0
    //   337: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   340: aload_0
    //   341: getfield gravity : I
    //   344: invokevirtual setGravity : (I)V
    //   347: aload_0
    //   348: aload_0
    //   349: getfield view : Landroid/view/View;
    //   352: getstatic com/bigkoo/pickerview/R$id.day : I
    //   355: invokevirtual findViewById : (I)Landroid/view/View;
    //   358: checkcast com/contrarywind/view/WheelView
    //   361: putfield wv_day : Lcom/contrarywind/view/WheelView;
    //   364: iload_1
    //   365: iconst_4
    //   366: irem
    //   367: ifne -> 377
    //   370: iload_1
    //   371: bipush #100
    //   373: irem
    //   374: ifne -> 385
    //   377: iload_1
    //   378: sipush #400
    //   381: irem
    //   382: ifne -> 391
    //   385: iconst_1
    //   386: istore #7
    //   388: goto -> 394
    //   391: iconst_0
    //   392: istore #7
    //   394: aload_0
    //   395: getfield startYear : I
    //   398: istore #11
    //   400: aload_0
    //   401: getfield endYear : I
    //   404: istore #10
    //   406: bipush #29
    //   408: istore #8
    //   410: iload #11
    //   412: iload #10
    //   414: if_icmpne -> 638
    //   417: aload_0
    //   418: getfield startMonth : I
    //   421: aload_0
    //   422: getfield endMonth : I
    //   425: if_icmpne -> 638
    //   428: iload_2
    //   429: iconst_1
    //   430: iadd
    //   431: istore_1
    //   432: aload #12
    //   434: iload_1
    //   435: invokestatic valueOf : (I)Ljava/lang/String;
    //   438: invokeinterface contains : (Ljava/lang/Object;)Z
    //   443: ifeq -> 486
    //   446: aload_0
    //   447: getfield endDay : I
    //   450: bipush #31
    //   452: if_icmple -> 461
    //   455: aload_0
    //   456: bipush #31
    //   458: putfield endDay : I
    //   461: aload_0
    //   462: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   465: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   468: dup
    //   469: aload_0
    //   470: getfield startDay : I
    //   473: aload_0
    //   474: getfield endDay : I
    //   477: invokespecial <init> : (II)V
    //   480: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   483: goto -> 622
    //   486: aload #13
    //   488: iload_1
    //   489: invokestatic valueOf : (I)Ljava/lang/String;
    //   492: invokeinterface contains : (Ljava/lang/Object;)Z
    //   497: ifeq -> 540
    //   500: aload_0
    //   501: getfield endDay : I
    //   504: bipush #30
    //   506: if_icmple -> 515
    //   509: aload_0
    //   510: bipush #30
    //   512: putfield endDay : I
    //   515: aload_0
    //   516: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   519: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   522: dup
    //   523: aload_0
    //   524: getfield startDay : I
    //   527: aload_0
    //   528: getfield endDay : I
    //   531: invokespecial <init> : (II)V
    //   534: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   537: goto -> 622
    //   540: iload #7
    //   542: ifeq -> 585
    //   545: aload_0
    //   546: getfield endDay : I
    //   549: bipush #29
    //   551: if_icmple -> 560
    //   554: aload_0
    //   555: bipush #29
    //   557: putfield endDay : I
    //   560: aload_0
    //   561: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   564: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   567: dup
    //   568: aload_0
    //   569: getfield startDay : I
    //   572: aload_0
    //   573: getfield endDay : I
    //   576: invokespecial <init> : (II)V
    //   579: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   582: goto -> 622
    //   585: aload_0
    //   586: getfield endDay : I
    //   589: bipush #28
    //   591: if_icmple -> 600
    //   594: aload_0
    //   595: bipush #28
    //   597: putfield endDay : I
    //   600: aload_0
    //   601: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   604: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   607: dup
    //   608: aload_0
    //   609: getfield startDay : I
    //   612: aload_0
    //   613: getfield endDay : I
    //   616: invokespecial <init> : (II)V
    //   619: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   622: aload_0
    //   623: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   626: iload_3
    //   627: aload_0
    //   628: getfield startDay : I
    //   631: isub
    //   632: invokevirtual setCurrentItem : (I)V
    //   635: goto -> 1117
    //   638: iload_1
    //   639: iload #11
    //   641: if_icmpne -> 788
    //   644: iload_2
    //   645: iconst_1
    //   646: iadd
    //   647: istore #11
    //   649: iload #11
    //   651: aload_0
    //   652: getfield startMonth : I
    //   655: if_icmpne -> 788
    //   658: aload #12
    //   660: iload #11
    //   662: invokestatic valueOf : (I)Ljava/lang/String;
    //   665: invokeinterface contains : (Ljava/lang/Object;)Z
    //   670: ifeq -> 696
    //   673: aload_0
    //   674: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   677: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   680: dup
    //   681: aload_0
    //   682: getfield startDay : I
    //   685: bipush #31
    //   687: invokespecial <init> : (II)V
    //   690: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   693: goto -> 772
    //   696: aload #13
    //   698: iload #11
    //   700: invokestatic valueOf : (I)Ljava/lang/String;
    //   703: invokeinterface contains : (Ljava/lang/Object;)Z
    //   708: ifeq -> 734
    //   711: aload_0
    //   712: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   715: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   718: dup
    //   719: aload_0
    //   720: getfield startDay : I
    //   723: bipush #30
    //   725: invokespecial <init> : (II)V
    //   728: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   731: goto -> 772
    //   734: aload_0
    //   735: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   738: astore #14
    //   740: aload_0
    //   741: getfield startDay : I
    //   744: istore_1
    //   745: iload #7
    //   747: ifeq -> 753
    //   750: goto -> 757
    //   753: bipush #28
    //   755: istore #8
    //   757: aload #14
    //   759: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   762: dup
    //   763: iload_1
    //   764: iload #8
    //   766: invokespecial <init> : (II)V
    //   769: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   772: aload_0
    //   773: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   776: iload_3
    //   777: aload_0
    //   778: getfield startDay : I
    //   781: isub
    //   782: invokevirtual setCurrentItem : (I)V
    //   785: goto -> 1117
    //   788: iload_1
    //   789: iload #10
    //   791: if_icmpne -> 997
    //   794: iload_2
    //   795: iconst_1
    //   796: iadd
    //   797: istore_1
    //   798: iload_1
    //   799: aload_0
    //   800: getfield endMonth : I
    //   803: if_icmpne -> 997
    //   806: aload #12
    //   808: iload_1
    //   809: invokestatic valueOf : (I)Ljava/lang/String;
    //   812: invokeinterface contains : (Ljava/lang/Object;)Z
    //   817: ifeq -> 857
    //   820: aload_0
    //   821: getfield endDay : I
    //   824: bipush #31
    //   826: if_icmple -> 835
    //   829: aload_0
    //   830: bipush #31
    //   832: putfield endDay : I
    //   835: aload_0
    //   836: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   839: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   842: dup
    //   843: iconst_1
    //   844: aload_0
    //   845: getfield endDay : I
    //   848: invokespecial <init> : (II)V
    //   851: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   854: goto -> 984
    //   857: aload #13
    //   859: iload_1
    //   860: invokestatic valueOf : (I)Ljava/lang/String;
    //   863: invokeinterface contains : (Ljava/lang/Object;)Z
    //   868: ifeq -> 908
    //   871: aload_0
    //   872: getfield endDay : I
    //   875: bipush #30
    //   877: if_icmple -> 886
    //   880: aload_0
    //   881: bipush #30
    //   883: putfield endDay : I
    //   886: aload_0
    //   887: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   890: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   893: dup
    //   894: iconst_1
    //   895: aload_0
    //   896: getfield endDay : I
    //   899: invokespecial <init> : (II)V
    //   902: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   905: goto -> 984
    //   908: iload #7
    //   910: ifeq -> 950
    //   913: aload_0
    //   914: getfield endDay : I
    //   917: bipush #29
    //   919: if_icmple -> 928
    //   922: aload_0
    //   923: bipush #29
    //   925: putfield endDay : I
    //   928: aload_0
    //   929: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   932: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   935: dup
    //   936: iconst_1
    //   937: aload_0
    //   938: getfield endDay : I
    //   941: invokespecial <init> : (II)V
    //   944: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   947: goto -> 984
    //   950: aload_0
    //   951: getfield endDay : I
    //   954: bipush #28
    //   956: if_icmple -> 965
    //   959: aload_0
    //   960: bipush #28
    //   962: putfield endDay : I
    //   965: aload_0
    //   966: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   969: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   972: dup
    //   973: iconst_1
    //   974: aload_0
    //   975: getfield endDay : I
    //   978: invokespecial <init> : (II)V
    //   981: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   984: aload_0
    //   985: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   988: iload_3
    //   989: iconst_1
    //   990: isub
    //   991: invokevirtual setCurrentItem : (I)V
    //   994: goto -> 1117
    //   997: iload_2
    //   998: iconst_1
    //   999: iadd
    //   1000: istore_1
    //   1001: aload #12
    //   1003: iload_1
    //   1004: invokestatic valueOf : (I)Ljava/lang/String;
    //   1007: invokeinterface contains : (Ljava/lang/Object;)Z
    //   1012: ifeq -> 1035
    //   1015: aload_0
    //   1016: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1019: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   1022: dup
    //   1023: iconst_1
    //   1024: bipush #31
    //   1026: invokespecial <init> : (II)V
    //   1029: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   1032: goto -> 1107
    //   1035: aload #13
    //   1037: iload_1
    //   1038: invokestatic valueOf : (I)Ljava/lang/String;
    //   1041: invokeinterface contains : (Ljava/lang/Object;)Z
    //   1046: ifeq -> 1069
    //   1049: aload_0
    //   1050: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1053: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   1056: dup
    //   1057: iconst_1
    //   1058: bipush #30
    //   1060: invokespecial <init> : (II)V
    //   1063: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   1066: goto -> 1107
    //   1069: aload_0
    //   1070: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1073: astore #14
    //   1075: aload_0
    //   1076: getfield startDay : I
    //   1079: istore_1
    //   1080: iload #7
    //   1082: ifeq -> 1088
    //   1085: goto -> 1092
    //   1088: bipush #28
    //   1090: istore #8
    //   1092: aload #14
    //   1094: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   1097: dup
    //   1098: iload_1
    //   1099: iload #8
    //   1101: invokespecial <init> : (II)V
    //   1104: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   1107: aload_0
    //   1108: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1111: iload_3
    //   1112: iconst_1
    //   1113: isub
    //   1114: invokevirtual setCurrentItem : (I)V
    //   1117: aload_0
    //   1118: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1121: aload_0
    //   1122: getfield gravity : I
    //   1125: invokevirtual setGravity : (I)V
    //   1128: aload_0
    //   1129: getfield view : Landroid/view/View;
    //   1132: getstatic com/bigkoo/pickerview/R$id.hour : I
    //   1135: invokevirtual findViewById : (I)Landroid/view/View;
    //   1138: checkcast com/contrarywind/view/WheelView
    //   1141: astore #14
    //   1143: aload_0
    //   1144: aload #14
    //   1146: putfield wv_hours : Lcom/contrarywind/view/WheelView;
    //   1149: aload #14
    //   1151: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   1154: dup
    //   1155: iconst_0
    //   1156: bipush #23
    //   1158: invokespecial <init> : (II)V
    //   1161: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   1164: aload_0
    //   1165: getfield wv_hours : Lcom/contrarywind/view/WheelView;
    //   1168: iload #4
    //   1170: invokevirtual setCurrentItem : (I)V
    //   1173: aload_0
    //   1174: getfield wv_hours : Lcom/contrarywind/view/WheelView;
    //   1177: aload_0
    //   1178: getfield gravity : I
    //   1181: invokevirtual setGravity : (I)V
    //   1184: aload_0
    //   1185: getfield view : Landroid/view/View;
    //   1188: getstatic com/bigkoo/pickerview/R$id.min : I
    //   1191: invokevirtual findViewById : (I)Landroid/view/View;
    //   1194: checkcast com/contrarywind/view/WheelView
    //   1197: astore #14
    //   1199: aload_0
    //   1200: aload #14
    //   1202: putfield wv_minutes : Lcom/contrarywind/view/WheelView;
    //   1205: aload #14
    //   1207: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   1210: dup
    //   1211: iconst_0
    //   1212: bipush #59
    //   1214: invokespecial <init> : (II)V
    //   1217: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   1220: aload_0
    //   1221: getfield wv_minutes : Lcom/contrarywind/view/WheelView;
    //   1224: iload #5
    //   1226: invokevirtual setCurrentItem : (I)V
    //   1229: aload_0
    //   1230: getfield wv_minutes : Lcom/contrarywind/view/WheelView;
    //   1233: aload_0
    //   1234: getfield gravity : I
    //   1237: invokevirtual setGravity : (I)V
    //   1240: aload_0
    //   1241: getfield view : Landroid/view/View;
    //   1244: getstatic com/bigkoo/pickerview/R$id.second : I
    //   1247: invokevirtual findViewById : (I)Landroid/view/View;
    //   1250: checkcast com/contrarywind/view/WheelView
    //   1253: astore #14
    //   1255: aload_0
    //   1256: aload #14
    //   1258: putfield wv_seconds : Lcom/contrarywind/view/WheelView;
    //   1261: aload #14
    //   1263: new com/bigkoo/pickerview/adapter/NumericWheelAdapter
    //   1266: dup
    //   1267: iconst_0
    //   1268: bipush #59
    //   1270: invokespecial <init> : (II)V
    //   1273: invokevirtual setAdapter : (Lcom/contrarywind/adapter/WheelAdapter;)V
    //   1276: aload_0
    //   1277: getfield wv_seconds : Lcom/contrarywind/view/WheelView;
    //   1280: iload #6
    //   1282: invokevirtual setCurrentItem : (I)V
    //   1285: aload_0
    //   1286: getfield wv_seconds : Lcom/contrarywind/view/WheelView;
    //   1289: aload_0
    //   1290: getfield gravity : I
    //   1293: invokevirtual setGravity : (I)V
    //   1296: aload_0
    //   1297: getfield wv_year : Lcom/contrarywind/view/WheelView;
    //   1300: new com/bigkoo/pickerview/view/WheelTime$3
    //   1303: dup
    //   1304: aload_0
    //   1305: aload #12
    //   1307: aload #13
    //   1309: invokespecial <init> : (Lcom/bigkoo/pickerview/view/WheelTime;Ljava/util/List;Ljava/util/List;)V
    //   1312: invokevirtual setOnItemSelectedListener : (Lcom/contrarywind/listener/OnItemSelectedListener;)V
    //   1315: aload_0
    //   1316: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   1319: new com/bigkoo/pickerview/view/WheelTime$4
    //   1322: dup
    //   1323: aload_0
    //   1324: aload #12
    //   1326: aload #13
    //   1328: invokespecial <init> : (Lcom/bigkoo/pickerview/view/WheelTime;Ljava/util/List;Ljava/util/List;)V
    //   1331: invokevirtual setOnItemSelectedListener : (Lcom/contrarywind/listener/OnItemSelectedListener;)V
    //   1334: aload_0
    //   1335: aload_0
    //   1336: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1339: invokespecial setChangedListener : (Lcom/contrarywind/view/WheelView;)V
    //   1342: aload_0
    //   1343: aload_0
    //   1344: getfield wv_hours : Lcom/contrarywind/view/WheelView;
    //   1347: invokespecial setChangedListener : (Lcom/contrarywind/view/WheelView;)V
    //   1350: aload_0
    //   1351: aload_0
    //   1352: getfield wv_minutes : Lcom/contrarywind/view/WheelView;
    //   1355: invokespecial setChangedListener : (Lcom/contrarywind/view/WheelView;)V
    //   1358: aload_0
    //   1359: aload_0
    //   1360: getfield wv_seconds : Lcom/contrarywind/view/WheelView;
    //   1363: invokespecial setChangedListener : (Lcom/contrarywind/view/WheelView;)V
    //   1366: aload_0
    //   1367: getfield type : [Z
    //   1370: astore #12
    //   1372: aload #12
    //   1374: arraylength
    //   1375: bipush #6
    //   1377: if_icmpne -> 1558
    //   1380: aload_0
    //   1381: getfield wv_year : Lcom/contrarywind/view/WheelView;
    //   1384: astore #13
    //   1386: aload #12
    //   1388: iconst_0
    //   1389: baload
    //   1390: ifeq -> 1398
    //   1393: iconst_0
    //   1394: istore_1
    //   1395: goto -> 1401
    //   1398: bipush #8
    //   1400: istore_1
    //   1401: aload #13
    //   1403: iload_1
    //   1404: invokevirtual setVisibility : (I)V
    //   1407: aload_0
    //   1408: getfield wv_month : Lcom/contrarywind/view/WheelView;
    //   1411: astore #12
    //   1413: aload_0
    //   1414: getfield type : [Z
    //   1417: iconst_1
    //   1418: baload
    //   1419: ifeq -> 1427
    //   1422: iconst_0
    //   1423: istore_1
    //   1424: goto -> 1430
    //   1427: bipush #8
    //   1429: istore_1
    //   1430: aload #12
    //   1432: iload_1
    //   1433: invokevirtual setVisibility : (I)V
    //   1436: aload_0
    //   1437: getfield wv_day : Lcom/contrarywind/view/WheelView;
    //   1440: astore #12
    //   1442: aload_0
    //   1443: getfield type : [Z
    //   1446: iconst_2
    //   1447: baload
    //   1448: ifeq -> 1456
    //   1451: iconst_0
    //   1452: istore_1
    //   1453: goto -> 1459
    //   1456: bipush #8
    //   1458: istore_1
    //   1459: aload #12
    //   1461: iload_1
    //   1462: invokevirtual setVisibility : (I)V
    //   1465: aload_0
    //   1466: getfield wv_hours : Lcom/contrarywind/view/WheelView;
    //   1469: astore #12
    //   1471: aload_0
    //   1472: getfield type : [Z
    //   1475: iconst_3
    //   1476: baload
    //   1477: ifeq -> 1485
    //   1480: iconst_0
    //   1481: istore_1
    //   1482: goto -> 1488
    //   1485: bipush #8
    //   1487: istore_1
    //   1488: aload #12
    //   1490: iload_1
    //   1491: invokevirtual setVisibility : (I)V
    //   1494: aload_0
    //   1495: getfield wv_minutes : Lcom/contrarywind/view/WheelView;
    //   1498: astore #12
    //   1500: aload_0
    //   1501: getfield type : [Z
    //   1504: iconst_4
    //   1505: baload
    //   1506: ifeq -> 1514
    //   1509: iconst_0
    //   1510: istore_1
    //   1511: goto -> 1517
    //   1514: bipush #8
    //   1516: istore_1
    //   1517: aload #12
    //   1519: iload_1
    //   1520: invokevirtual setVisibility : (I)V
    //   1523: aload_0
    //   1524: getfield wv_seconds : Lcom/contrarywind/view/WheelView;
    //   1527: astore #12
    //   1529: aload_0
    //   1530: getfield type : [Z
    //   1533: iconst_5
    //   1534: baload
    //   1535: ifeq -> 1544
    //   1538: iload #9
    //   1540: istore_1
    //   1541: goto -> 1547
    //   1544: bipush #8
    //   1546: istore_1
    //   1547: aload #12
    //   1549: iload_1
    //   1550: invokevirtual setVisibility : (I)V
    //   1553: aload_0
    //   1554: invokespecial setContentTextSize : ()V
    //   1557: return
    //   1558: new java/lang/IllegalArgumentException
    //   1561: dup
    //   1562: ldc_w 'type[] length is not 6'
    //   1565: invokespecial <init> : (Ljava/lang/String;)V
    //   1568: athrow
  }
  
  public int getEndYear() {
    return this.endYear;
  }
  
  public int getStartYear() {
    return this.startYear;
  }
  
  public String getTime() {
    if (this.isLunarCalendar)
      return getLunarTime(); 
    StringBuilder stringBuilder = new StringBuilder();
    if (this.currentYear == this.startYear) {
      int j = this.wv_month.getCurrentItem();
      int i = this.startMonth;
      if (j + i == i) {
        stringBuilder.append(this.wv_year.getCurrentItem() + this.startYear).append("-").append(this.wv_month.getCurrentItem() + this.startMonth).append("-").append(this.wv_day.getCurrentItem() + this.startDay).append(" ").append(this.wv_hours.getCurrentItem()).append(":").append(this.wv_minutes.getCurrentItem()).append(":").append(this.wv_seconds.getCurrentItem());
      } else {
        stringBuilder.append(this.wv_year.getCurrentItem() + this.startYear).append("-").append(this.wv_month.getCurrentItem() + this.startMonth).append("-").append(this.wv_day.getCurrentItem() + 1).append(" ").append(this.wv_hours.getCurrentItem()).append(":").append(this.wv_minutes.getCurrentItem()).append(":").append(this.wv_seconds.getCurrentItem());
      } 
    } else {
      stringBuilder.append(this.wv_year.getCurrentItem() + this.startYear).append("-").append(this.wv_month.getCurrentItem() + 1).append("-").append(this.wv_day.getCurrentItem() + 1).append(" ").append(this.wv_hours.getCurrentItem()).append(":").append(this.wv_minutes.getCurrentItem()).append(":").append(this.wv_seconds.getCurrentItem());
    } 
    return stringBuilder.toString();
  }
  
  public View getView() {
    return this.view;
  }
  
  public void isCenterLabel(boolean paramBoolean) {
    this.wv_day.isCenterLabel(paramBoolean);
    this.wv_month.isCenterLabel(paramBoolean);
    this.wv_year.isCenterLabel(paramBoolean);
    this.wv_hours.isCenterLabel(paramBoolean);
    this.wv_minutes.isCenterLabel(paramBoolean);
    this.wv_seconds.isCenterLabel(paramBoolean);
  }
  
  public boolean isLunarMode() {
    return this.isLunarCalendar;
  }
  
  public void setAlphaGradient(boolean paramBoolean) {
    this.wv_day.setAlphaGradient(paramBoolean);
    this.wv_month.setAlphaGradient(paramBoolean);
    this.wv_year.setAlphaGradient(paramBoolean);
    this.wv_hours.setAlphaGradient(paramBoolean);
    this.wv_minutes.setAlphaGradient(paramBoolean);
    this.wv_seconds.setAlphaGradient(paramBoolean);
  }
  
  public void setCyclic(boolean paramBoolean) {
    this.wv_year.setCyclic(paramBoolean);
    this.wv_month.setCyclic(paramBoolean);
    this.wv_day.setCyclic(paramBoolean);
    this.wv_hours.setCyclic(paramBoolean);
    this.wv_minutes.setCyclic(paramBoolean);
    this.wv_seconds.setCyclic(paramBoolean);
  }
  
  public void setDividerColor(int paramInt) {
    this.wv_day.setDividerColor(paramInt);
    this.wv_month.setDividerColor(paramInt);
    this.wv_year.setDividerColor(paramInt);
    this.wv_hours.setDividerColor(paramInt);
    this.wv_minutes.setDividerColor(paramInt);
    this.wv_seconds.setDividerColor(paramInt);
  }
  
  public void setDividerType(WheelView.DividerType paramDividerType) {
    this.wv_day.setDividerType(paramDividerType);
    this.wv_month.setDividerType(paramDividerType);
    this.wv_year.setDividerType(paramDividerType);
    this.wv_hours.setDividerType(paramDividerType);
    this.wv_minutes.setDividerType(paramDividerType);
    this.wv_seconds.setDividerType(paramDividerType);
  }
  
  public void setEndYear(int paramInt) {
    this.endYear = paramInt;
  }
  
  public void setItemsVisible(int paramInt) {
    this.wv_day.setItemsVisibleCount(paramInt);
    this.wv_month.setItemsVisibleCount(paramInt);
    this.wv_year.setItemsVisibleCount(paramInt);
    this.wv_hours.setItemsVisibleCount(paramInt);
    this.wv_minutes.setItemsVisibleCount(paramInt);
    this.wv_seconds.setItemsVisibleCount(paramInt);
  }
  
  public void setLabels(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, String paramString6) {
    if (this.isLunarCalendar)
      return; 
    if (paramString1 != null) {
      this.wv_year.setLabel(paramString1);
    } else {
      this.wv_year.setLabel(this.view.getContext().getString(R.string.pickerview_year));
    } 
    if (paramString2 != null) {
      this.wv_month.setLabel(paramString2);
    } else {
      this.wv_month.setLabel(this.view.getContext().getString(R.string.pickerview_month));
    } 
    if (paramString3 != null) {
      this.wv_day.setLabel(paramString3);
    } else {
      this.wv_day.setLabel(this.view.getContext().getString(R.string.pickerview_day));
    } 
    if (paramString4 != null) {
      this.wv_hours.setLabel(paramString4);
    } else {
      this.wv_hours.setLabel(this.view.getContext().getString(R.string.pickerview_hours));
    } 
    if (paramString5 != null) {
      this.wv_minutes.setLabel(paramString5);
    } else {
      this.wv_minutes.setLabel(this.view.getContext().getString(R.string.pickerview_minutes));
    } 
    if (paramString6 != null) {
      this.wv_seconds.setLabel(paramString6);
    } else {
      this.wv_seconds.setLabel(this.view.getContext().getString(R.string.pickerview_seconds));
    } 
  }
  
  public void setLineSpacingMultiplier(float paramFloat) {
    this.wv_day.setLineSpacingMultiplier(paramFloat);
    this.wv_month.setLineSpacingMultiplier(paramFloat);
    this.wv_year.setLineSpacingMultiplier(paramFloat);
    this.wv_hours.setLineSpacingMultiplier(paramFloat);
    this.wv_minutes.setLineSpacingMultiplier(paramFloat);
    this.wv_seconds.setLineSpacingMultiplier(paramFloat);
  }
  
  public void setLunarMode(boolean paramBoolean) {
    this.isLunarCalendar = paramBoolean;
  }
  
  public void setPicker(int paramInt1, int paramInt2, int paramInt3) {
    setPicker(paramInt1, paramInt2, paramInt3, 0, 0, 0);
  }
  
  public void setPicker(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    if (this.isLunarCalendar) {
      boolean bool;
      int[] arrayOfInt = LunarCalendar.solarToLunar(paramInt1, paramInt2 + 1, paramInt3);
      paramInt1 = arrayOfInt[0];
      paramInt3 = arrayOfInt[1];
      paramInt2 = arrayOfInt[2];
      if (arrayOfInt[3] == 1) {
        bool = true;
      } else {
        bool = false;
      } 
      setLunar(paramInt1, paramInt3 - 1, paramInt2, bool, paramInt4, paramInt5, paramInt6);
    } else {
      setSolar(paramInt1, paramInt2, paramInt3, paramInt4, paramInt5, paramInt6);
    } 
  }
  
  public void setRangDate(Calendar paramCalendar1, Calendar paramCalendar2) {
    if (paramCalendar1 == null && paramCalendar2 != null) {
      int j = paramCalendar2.get(1);
      int i = paramCalendar2.get(2) + 1;
      int k = paramCalendar2.get(5);
      int m = this.startYear;
      if (j > m) {
        this.endYear = j;
        this.endMonth = i;
        this.endDay = k;
      } else if (j == m) {
        m = this.startMonth;
        if (i > m) {
          this.endYear = j;
          this.endMonth = i;
          this.endDay = k;
        } else if (i == m && k > this.startDay) {
          this.endYear = j;
          this.endMonth = i;
          this.endDay = k;
        } 
      } 
    } else if (paramCalendar1 != null && paramCalendar2 == null) {
      int k = paramCalendar1.get(1);
      int i = paramCalendar1.get(2) + 1;
      int j = paramCalendar1.get(5);
      int m = this.endYear;
      if (k < m) {
        this.startMonth = i;
        this.startDay = j;
        this.startYear = k;
      } else if (k == m) {
        m = this.endMonth;
        if (i < m) {
          this.startMonth = i;
          this.startDay = j;
          this.startYear = k;
        } else if (i == m && j < this.endDay) {
          this.startMonth = i;
          this.startDay = j;
          this.startYear = k;
        } 
      } 
    } else if (paramCalendar1 != null && paramCalendar2 != null) {
      this.startYear = paramCalendar1.get(1);
      this.endYear = paramCalendar2.get(1);
      this.startMonth = paramCalendar1.get(2) + 1;
      this.endMonth = paramCalendar2.get(2) + 1;
      this.startDay = paramCalendar1.get(5);
      this.endDay = paramCalendar2.get(5);
    } 
  }
  
  public void setSelectChangeCallback(ISelectTimeCallback paramISelectTimeCallback) {
    this.mSelectChangeCallback = paramISelectTimeCallback;
  }
  
  public void setStartYear(int paramInt) {
    this.startYear = paramInt;
  }
  
  public void setTextColorCenter(int paramInt) {
    this.wv_day.setTextColorCenter(paramInt);
    this.wv_month.setTextColorCenter(paramInt);
    this.wv_year.setTextColorCenter(paramInt);
    this.wv_hours.setTextColorCenter(paramInt);
    this.wv_minutes.setTextColorCenter(paramInt);
    this.wv_seconds.setTextColorCenter(paramInt);
  }
  
  public void setTextColorOut(int paramInt) {
    this.wv_day.setTextColorOut(paramInt);
    this.wv_month.setTextColorOut(paramInt);
    this.wv_year.setTextColorOut(paramInt);
    this.wv_hours.setTextColorOut(paramInt);
    this.wv_minutes.setTextColorOut(paramInt);
    this.wv_seconds.setTextColorOut(paramInt);
  }
  
  public void setTextXOffset(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    this.wv_year.setTextXOffset(paramInt1);
    this.wv_month.setTextXOffset(paramInt2);
    this.wv_day.setTextXOffset(paramInt3);
    this.wv_hours.setTextXOffset(paramInt4);
    this.wv_minutes.setTextXOffset(paramInt5);
    this.wv_seconds.setTextXOffset(paramInt6);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\view\WheelTime.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */