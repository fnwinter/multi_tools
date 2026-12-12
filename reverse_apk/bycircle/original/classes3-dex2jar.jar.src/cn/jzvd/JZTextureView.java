package cn.jzvd;

import android.content.Context;
import android.util.AttributeSet;
import android.view.TextureView;

public class JZTextureView extends TextureView {
  protected static final String TAG = "JZResizeTextureView";
  
  public int currentVideoHeight = 0;
  
  public int currentVideoWidth = 0;
  
  public JZTextureView(Context paramContext) {
    super(paramContext);
  }
  
  public JZTextureView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    // Byte code:
    //   0: ldc 'JZResizeTextureView'
    //   2: new java/lang/StringBuilder
    //   5: dup
    //   6: ldc 'onMeasure  ['
    //   8: invokespecial <init> : (Ljava/lang/String;)V
    //   11: aload_0
    //   12: invokevirtual hashCode : ()I
    //   15: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   18: ldc '] '
    //   20: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   23: invokevirtual toString : ()Ljava/lang/String;
    //   26: invokestatic i : (Ljava/lang/String;Ljava/lang/String;)I
    //   29: pop
    //   30: aload_0
    //   31: invokevirtual getRotation : ()F
    //   34: f2i
    //   35: istore #19
    //   37: aload_0
    //   38: getfield currentVideoWidth : I
    //   41: istore #16
    //   43: aload_0
    //   44: getfield currentVideoHeight : I
    //   47: istore #17
    //   49: aload_0
    //   50: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   53: checkcast android/view/View
    //   56: invokevirtual getMeasuredHeight : ()I
    //   59: istore #15
    //   61: aload_0
    //   62: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   65: checkcast android/view/View
    //   68: invokevirtual getMeasuredWidth : ()I
    //   71: istore #14
    //   73: iload #17
    //   75: istore #11
    //   77: iload #15
    //   79: istore #13
    //   81: iload #14
    //   83: istore #12
    //   85: iload #14
    //   87: ifeq -> 201
    //   90: iload #17
    //   92: istore #11
    //   94: iload #15
    //   96: istore #13
    //   98: iload #14
    //   100: istore #12
    //   102: iload #15
    //   104: ifeq -> 201
    //   107: iload #17
    //   109: istore #11
    //   111: iload #15
    //   113: istore #13
    //   115: iload #14
    //   117: istore #12
    //   119: iload #16
    //   121: ifeq -> 201
    //   124: iload #17
    //   126: istore #11
    //   128: iload #15
    //   130: istore #13
    //   132: iload #14
    //   134: istore #12
    //   136: iload #17
    //   138: ifeq -> 201
    //   141: iload #17
    //   143: istore #11
    //   145: iload #15
    //   147: istore #13
    //   149: iload #14
    //   151: istore #12
    //   153: getstatic cn/jzvd/Jzvd.VIDEO_IMAGE_DISPLAY_TYPE : I
    //   156: iconst_1
    //   157: if_icmpne -> 201
    //   160: iload #19
    //   162: bipush #90
    //   164: if_icmpeq -> 183
    //   167: iload #15
    //   169: istore #13
    //   171: iload #14
    //   173: istore #12
    //   175: iload #19
    //   177: sipush #270
    //   180: if_icmpne -> 191
    //   183: iload #15
    //   185: istore #12
    //   187: iload #14
    //   189: istore #13
    //   191: iload #16
    //   193: iload #13
    //   195: imul
    //   196: iload #12
    //   198: idiv
    //   199: istore #11
    //   201: iload #19
    //   203: bipush #90
    //   205: if_icmpeq -> 228
    //   208: iload #19
    //   210: sipush #270
    //   213: if_icmpne -> 219
    //   216: goto -> 228
    //   219: iload_1
    //   220: istore #15
    //   222: iload_2
    //   223: istore #14
    //   225: goto -> 234
    //   228: iload_1
    //   229: istore #14
    //   231: iload_2
    //   232: istore #15
    //   234: iload #16
    //   236: iload #15
    //   238: invokestatic getDefaultSize : (II)I
    //   241: istore #17
    //   243: iload #11
    //   245: iload #14
    //   247: invokestatic getDefaultSize : (II)I
    //   250: istore #18
    //   252: iload #17
    //   254: istore_1
    //   255: iload #18
    //   257: istore_2
    //   258: iload #16
    //   260: ifle -> 611
    //   263: iload #17
    //   265: istore_1
    //   266: iload #18
    //   268: istore_2
    //   269: iload #11
    //   271: ifle -> 611
    //   274: iload #15
    //   276: invokestatic getMode : (I)I
    //   279: istore #18
    //   281: iload #15
    //   283: invokestatic getSize : (I)I
    //   286: istore #17
    //   288: iload #14
    //   290: invokestatic getMode : (I)I
    //   293: istore #20
    //   295: iload #14
    //   297: invokestatic getSize : (I)I
    //   300: istore_2
    //   301: ldc 'JZResizeTextureView'
    //   303: new java/lang/StringBuilder
    //   306: dup
    //   307: ldc 'widthMeasureSpec  ['
    //   309: invokespecial <init> : (Ljava/lang/String;)V
    //   312: iload #15
    //   314: invokestatic toString : (I)Ljava/lang/String;
    //   317: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   320: ldc ']'
    //   322: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   325: invokevirtual toString : ()Ljava/lang/String;
    //   328: invokestatic i : (Ljava/lang/String;Ljava/lang/String;)I
    //   331: pop
    //   332: ldc 'JZResizeTextureView'
    //   334: new java/lang/StringBuilder
    //   337: dup
    //   338: ldc 'heightMeasureSpec ['
    //   340: invokespecial <init> : (Ljava/lang/String;)V
    //   343: iload #14
    //   345: invokestatic toString : (I)Ljava/lang/String;
    //   348: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   351: ldc ']'
    //   353: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   356: invokevirtual toString : ()Ljava/lang/String;
    //   359: invokestatic i : (Ljava/lang/String;Ljava/lang/String;)I
    //   362: pop
    //   363: iload #18
    //   365: ldc 1073741824
    //   367: if_icmpne -> 424
    //   370: iload #20
    //   372: ldc 1073741824
    //   374: if_icmpne -> 424
    //   377: iload #16
    //   379: iload_2
    //   380: imul
    //   381: istore_1
    //   382: iload #17
    //   384: iload #11
    //   386: imul
    //   387: istore #14
    //   389: iload_1
    //   390: iload #14
    //   392: if_icmpge -> 403
    //   395: iload_1
    //   396: iload #11
    //   398: idiv
    //   399: istore_1
    //   400: goto -> 538
    //   403: iload_1
    //   404: iload #14
    //   406: if_icmple -> 418
    //   409: iload #14
    //   411: iload #16
    //   413: idiv
    //   414: istore_1
    //   415: goto -> 471
    //   418: iload #17
    //   420: istore_1
    //   421: goto -> 538
    //   424: iload #18
    //   426: ldc 1073741824
    //   428: if_icmpne -> 479
    //   431: iload #17
    //   433: iload #11
    //   435: imul
    //   436: iload #16
    //   438: idiv
    //   439: istore #14
    //   441: iload #14
    //   443: istore_1
    //   444: iload #20
    //   446: ldc -2147483648
    //   448: if_icmpne -> 471
    //   451: iload #14
    //   453: istore_1
    //   454: iload #14
    //   456: iload_2
    //   457: if_icmple -> 471
    //   460: iload_2
    //   461: iload #16
    //   463: imul
    //   464: iload #11
    //   466: idiv
    //   467: istore_1
    //   468: goto -> 538
    //   471: iload_1
    //   472: istore_2
    //   473: iload #17
    //   475: istore_1
    //   476: goto -> 611
    //   479: iload #20
    //   481: ldc 1073741824
    //   483: if_icmpne -> 541
    //   486: iload_2
    //   487: iload #16
    //   489: imul
    //   490: iload #11
    //   492: idiv
    //   493: istore #15
    //   495: iload #15
    //   497: istore #14
    //   499: iload_2
    //   500: istore_1
    //   501: iload #18
    //   503: ldc -2147483648
    //   505: if_icmpne -> 533
    //   508: iload #15
    //   510: istore #14
    //   512: iload_2
    //   513: istore_1
    //   514: iload #15
    //   516: iload #17
    //   518: if_icmple -> 533
    //   521: iload #17
    //   523: iload #11
    //   525: imul
    //   526: iload #16
    //   528: idiv
    //   529: istore_1
    //   530: goto -> 471
    //   533: iload_1
    //   534: istore_2
    //   535: iload #14
    //   537: istore_1
    //   538: goto -> 611
    //   541: iload #20
    //   543: ldc -2147483648
    //   545: if_icmpne -> 566
    //   548: iload #11
    //   550: iload_2
    //   551: if_icmple -> 566
    //   554: iload_2
    //   555: iload #16
    //   557: imul
    //   558: iload #11
    //   560: idiv
    //   561: istore #15
    //   563: goto -> 573
    //   566: iload #16
    //   568: istore #15
    //   570: iload #11
    //   572: istore_2
    //   573: iload #15
    //   575: istore #14
    //   577: iload_2
    //   578: istore_1
    //   579: iload #18
    //   581: ldc -2147483648
    //   583: if_icmpne -> 533
    //   586: iload #15
    //   588: istore #14
    //   590: iload_2
    //   591: istore_1
    //   592: iload #15
    //   594: iload #17
    //   596: if_icmple -> 533
    //   599: iload #17
    //   601: iload #11
    //   603: imul
    //   604: iload #16
    //   606: idiv
    //   607: istore_1
    //   608: goto -> 471
    //   611: iload #12
    //   613: ifeq -> 755
    //   616: iload #13
    //   618: ifeq -> 755
    //   621: iload #16
    //   623: ifeq -> 755
    //   626: iload #11
    //   628: ifeq -> 755
    //   631: getstatic cn/jzvd/Jzvd.VIDEO_IMAGE_DISPLAY_TYPE : I
    //   634: iconst_3
    //   635: if_icmpne -> 644
    //   638: iload #16
    //   640: istore_1
    //   641: goto -> 758
    //   644: getstatic cn/jzvd/Jzvd.VIDEO_IMAGE_DISPLAY_TYPE : I
    //   647: iconst_2
    //   648: if_icmpne -> 755
    //   651: iload #19
    //   653: bipush #90
    //   655: if_icmpeq -> 674
    //   658: iload #13
    //   660: istore #15
    //   662: iload #12
    //   664: istore #14
    //   666: iload #19
    //   668: sipush #270
    //   671: if_icmpne -> 682
    //   674: iload #13
    //   676: istore #14
    //   678: iload #12
    //   680: istore #15
    //   682: iload #11
    //   684: i2d
    //   685: iload #16
    //   687: i2d
    //   688: ddiv
    //   689: dstore #9
    //   691: iload #15
    //   693: i2d
    //   694: dstore #7
    //   696: iload #14
    //   698: i2d
    //   699: dstore_3
    //   700: dload #7
    //   702: dload_3
    //   703: ddiv
    //   704: dstore #5
    //   706: dload #9
    //   708: dload #5
    //   710: dcmpl
    //   711: ifle -> 730
    //   714: dload_3
    //   715: iload_1
    //   716: i2d
    //   717: ddiv
    //   718: iload_2
    //   719: i2d
    //   720: dmul
    //   721: d2i
    //   722: istore #11
    //   724: iload #14
    //   726: istore_1
    //   727: goto -> 758
    //   730: dload #9
    //   732: dload #5
    //   734: dcmpg
    //   735: ifge -> 755
    //   738: dload #7
    //   740: iload_2
    //   741: i2d
    //   742: ddiv
    //   743: iload_1
    //   744: i2d
    //   745: dmul
    //   746: d2i
    //   747: istore_1
    //   748: iload #15
    //   750: istore #11
    //   752: goto -> 758
    //   755: iload_2
    //   756: istore #11
    //   758: aload_0
    //   759: iload_1
    //   760: iload #11
    //   762: invokevirtual setMeasuredDimension : (II)V
    //   765: return
  }
  
  public void setRotation(float paramFloat) {
    if (paramFloat != getRotation()) {
      super.setRotation(paramFloat);
      requestLayout();
    } 
  }
  
  public void setVideoSize(int paramInt1, int paramInt2) {
    if (this.currentVideoWidth != paramInt1 || this.currentVideoHeight != paramInt2) {
      this.currentVideoWidth = paramInt1;
      this.currentVideoHeight = paramInt2;
      requestLayout();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\cn\jzvd\JZTextureView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */