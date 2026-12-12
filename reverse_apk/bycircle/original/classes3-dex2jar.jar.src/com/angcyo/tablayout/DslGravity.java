package com.angcyo.tablayout;

import android.graphics.Rect;
import android.graphics.RectF;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000H\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\027\n\002\020\013\n\002\b\005\n\002\020\007\n\002\b\016\n\002\030\002\n\002\b\f\n\002\020\002\n\002\b\003\n\002\030\002\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\006\030\0002\0020\001B\005¢\006\002\020\002JR\020=\032\0020>2\b\b\002\020?\032\0020\"2\b\b\002\020@\032\0020\"26\020A\0322\022\023\022\0210\004¢\006\f\bC\022\b\bD\022\004\b\b(E\022\023\022\0210\004¢\006\f\bC\022\b\bD\022\004\b\b(F\022\004\022\0020>0BJ\016\020G\032\0020>2\006\020H\032\0020IJ\016\020G\032\0020>2\006\020J\032\00201J&\020G\032\0020>2\006\020K\032\0020\"2\006\020L\032\0020\"2\006\020M\032\0020\"2\006\020N\032\0020\"J&\020G\032\0020>2\006\020K\032\0020\0042\006\020L\032\0020\0042\006\020M\032\0020\0042\006\020N\032\0020\004R\032\020\003\032\0020\004X\016¢\006\016\n\000\032\004\b\005\020\006\"\004\b\007\020\bR\032\020\t\032\0020\004X\016¢\006\016\n\000\032\004\b\n\020\006\"\004\b\013\020\bR\032\020\f\032\0020\004X\016¢\006\016\n\000\032\004\b\r\020\006\"\004\b\016\020\bR\032\020\017\032\0020\004X\016¢\006\016\n\000\032\004\b\020\020\006\"\004\b\021\020\bR\032\020\022\032\0020\004X\016¢\006\016\n\000\032\004\b\023\020\006\"\004\b\024\020\bR\032\020\025\032\0020\004X\016¢\006\016\n\000\032\004\b\026\020\006\"\004\b\027\020\bR\032\020\030\032\0020\004X\016¢\006\016\n\000\032\004\b\031\020\006\"\004\b\032\020\bR\032\020\033\032\0020\034X\016¢\006\016\n\000\032\004\b\035\020\036\"\004\b\037\020 R\032\020!\032\0020\"X\016¢\006\016\n\000\032\004\b#\020$\"\004\b%\020&R\032\020'\032\0020\"X\016¢\006\016\n\000\032\004\b(\020$\"\004\b)\020&R\032\020*\032\0020\004X\016¢\006\016\n\000\032\004\b+\020\006\"\004\b,\020\bR\032\020-\032\0020\004X\016¢\006\016\n\000\032\004\b.\020\006\"\004\b/\020\bR\021\0200\032\00201¢\006\b\n\000\032\004\b2\0203R\032\0204\032\0020\004X\016¢\006\016\n\000\032\004\b5\020\006\"\004\b6\020\bR\032\0207\032\0020\004X\016¢\006\016\n\000\032\004\b8\020\006\"\004\b9\020\bR\032\020:\032\0020\034X\016¢\006\016\n\000\032\004\b;\020\036\"\004\b<\020 ¨\006O"}, d2 = {"Lcom/angcyo/tablayout/DslGravity;", "", "()V", "_gravityBottom", "", "get_gravityBottom", "()I", "set_gravityBottom", "(I)V", "_gravityLeft", "get_gravityLeft", "set_gravityLeft", "_gravityOffsetX", "get_gravityOffsetX", "set_gravityOffsetX", "_gravityOffsetY", "get_gravityOffsetY", "set_gravityOffsetY", "_gravityRight", "get_gravityRight", "set_gravityRight", "_gravityTop", "get_gravityTop", "set_gravityTop", "_horizontalGravity", "get_horizontalGravity", "set_horizontalGravity", "_isCenterGravity", "", "get_isCenterGravity", "()Z", "set_isCenterGravity", "(Z)V", "_targetHeight", "", "get_targetHeight", "()F", "set_targetHeight", "(F)V", "_targetWidth", "get_targetWidth", "set_targetWidth", "_verticalGravity", "get_verticalGravity", "set_verticalGravity", "gravity", "getGravity", "setGravity", "gravityBounds", "Landroid/graphics/RectF;", "getGravityBounds", "()Landroid/graphics/RectF;", "gravityOffsetX", "getGravityOffsetX", "setGravityOffsetX", "gravityOffsetY", "getGravityOffsetY", "setGravityOffsetY", "gravityRelativeCenter", "getGravityRelativeCenter", "setGravityRelativeCenter", "applyGravity", "", "width", "height", "callback", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "centerX", "centerY", "setGravityBounds", "rect", "Landroid/graphics/Rect;", "rectF", "left", "top", "right", "bottom", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class DslGravity {
  private int _gravityBottom;
  
  private int _gravityLeft;
  
  private int _gravityOffsetX;
  
  private int _gravityOffsetY;
  
  private int _gravityRight;
  
  private int _gravityTop;
  
  private int _horizontalGravity = 3;
  
  private boolean _isCenterGravity;
  
  private float _targetHeight;
  
  private float _targetWidth;
  
  private int _verticalGravity = 48;
  
  private int gravity = 51;
  
  private final RectF gravityBounds = new RectF();
  
  private int gravityOffsetX;
  
  private int gravityOffsetY;
  
  private boolean gravityRelativeCenter = true;
  
  public final void applyGravity(float paramFloat1, float paramFloat2, Function2<? super Integer, ? super Integer, Unit> paramFunction2) {
    // Byte code:
    //   0: aload_3
    //   1: ldc 'callback'
    //   3: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
    //   6: aload_0
    //   7: fload_1
    //   8: putfield _targetWidth : F
    //   11: aload_0
    //   12: fload_2
    //   13: putfield _targetHeight : F
    //   16: aload_0
    //   17: getfield gravity : I
    //   20: istore #6
    //   22: iconst_0
    //   23: istore #11
    //   25: iload #6
    //   27: iconst_0
    //   28: invokestatic getAbsoluteGravity : (II)I
    //   31: istore #6
    //   33: aload_0
    //   34: getfield gravity : I
    //   37: bipush #112
    //   39: iand
    //   40: istore #7
    //   42: iload #6
    //   44: bipush #7
    //   46: iand
    //   47: istore #8
    //   49: iload #8
    //   51: iconst_5
    //   52: if_icmpeq -> 80
    //   55: iload #8
    //   57: ldc 8388613
    //   59: if_icmpeq -> 71
    //   62: aload_0
    //   63: getfield gravityOffsetX : I
    //   66: istore #6
    //   68: goto -> 91
    //   71: aload_0
    //   72: getfield gravityOffsetX : I
    //   75: istore #6
    //   77: goto -> 86
    //   80: aload_0
    //   81: getfield gravityOffsetX : I
    //   84: istore #6
    //   86: iload #6
    //   88: ineg
    //   89: istore #6
    //   91: aload_0
    //   92: iload #6
    //   94: putfield _gravityOffsetX : I
    //   97: iload #7
    //   99: bipush #80
    //   101: if_icmpne -> 114
    //   104: aload_0
    //   105: getfield gravityOffsetY : I
    //   108: ineg
    //   109: istore #6
    //   111: goto -> 120
    //   114: aload_0
    //   115: getfield gravityOffsetY : I
    //   118: istore #6
    //   120: aload_0
    //   121: iload #6
    //   123: putfield _gravityOffsetY : I
    //   126: fconst_0
    //   127: fstore #5
    //   129: fconst_0
    //   130: fstore #4
    //   132: iload #8
    //   134: iconst_1
    //   135: if_icmpeq -> 263
    //   138: iload #8
    //   140: iconst_5
    //   141: if_icmpeq -> 220
    //   144: iload #8
    //   146: ldc 8388613
    //   148: if_icmpeq -> 188
    //   151: aload_0
    //   152: getfield gravityBounds : Landroid/graphics/RectF;
    //   155: getfield left : F
    //   158: aload_0
    //   159: getfield _gravityOffsetX : I
    //   162: i2f
    //   163: fadd
    //   164: fstore_2
    //   165: aload_0
    //   166: getfield gravityRelativeCenter : Z
    //   169: ifeq -> 177
    //   172: fconst_0
    //   173: fstore_1
    //   174: goto -> 288
    //   177: aload_0
    //   178: getfield _targetWidth : F
    //   181: iconst_2
    //   182: i2f
    //   183: fdiv
    //   184: fstore_1
    //   185: goto -> 288
    //   188: aload_0
    //   189: getfield gravityBounds : Landroid/graphics/RectF;
    //   192: getfield right : F
    //   195: aload_0
    //   196: getfield _gravityOffsetX : I
    //   199: i2f
    //   200: fadd
    //   201: fstore_1
    //   202: aload_0
    //   203: getfield gravityRelativeCenter : Z
    //   206: ifeq -> 212
    //   209: goto -> 241
    //   212: aload_0
    //   213: getfield _targetWidth : F
    //   216: fstore_2
    //   217: goto -> 251
    //   220: aload_0
    //   221: getfield gravityBounds : Landroid/graphics/RectF;
    //   224: getfield right : F
    //   227: aload_0
    //   228: getfield _gravityOffsetX : I
    //   231: i2f
    //   232: fadd
    //   233: fstore_1
    //   234: aload_0
    //   235: getfield gravityRelativeCenter : Z
    //   238: ifeq -> 246
    //   241: fconst_0
    //   242: fstore_2
    //   243: goto -> 256
    //   246: aload_0
    //   247: getfield _targetWidth : F
    //   250: fstore_2
    //   251: fload_2
    //   252: iconst_2
    //   253: i2f
    //   254: fdiv
    //   255: fstore_2
    //   256: fload_1
    //   257: fload_2
    //   258: fsub
    //   259: fstore_1
    //   260: goto -> 292
    //   263: aload_0
    //   264: getfield gravityBounds : Landroid/graphics/RectF;
    //   267: getfield left : F
    //   270: aload_0
    //   271: getfield gravityBounds : Landroid/graphics/RectF;
    //   274: invokevirtual width : ()F
    //   277: iconst_2
    //   278: i2f
    //   279: fdiv
    //   280: fadd
    //   281: fstore_2
    //   282: aload_0
    //   283: getfield _gravityOffsetX : I
    //   286: i2f
    //   287: fstore_1
    //   288: fload_2
    //   289: fload_1
    //   290: fadd
    //   291: fstore_1
    //   292: fload_1
    //   293: f2i
    //   294: istore #9
    //   296: iload #7
    //   298: bipush #16
    //   300: if_icmpeq -> 394
    //   303: iload #7
    //   305: bipush #80
    //   307: if_icmpeq -> 348
    //   310: aload_0
    //   311: getfield gravityBounds : Landroid/graphics/RectF;
    //   314: getfield top : F
    //   317: aload_0
    //   318: getfield _gravityOffsetY : I
    //   321: i2f
    //   322: fadd
    //   323: fstore_2
    //   324: aload_0
    //   325: getfield gravityRelativeCenter : Z
    //   328: ifeq -> 337
    //   331: fload #5
    //   333: fstore_1
    //   334: goto -> 419
    //   337: aload_0
    //   338: getfield _targetHeight : F
    //   341: iconst_2
    //   342: i2f
    //   343: fdiv
    //   344: fstore_1
    //   345: goto -> 419
    //   348: aload_0
    //   349: getfield gravityBounds : Landroid/graphics/RectF;
    //   352: getfield bottom : F
    //   355: fstore_2
    //   356: aload_0
    //   357: getfield _gravityOffsetY : I
    //   360: i2f
    //   361: fstore #5
    //   363: aload_0
    //   364: getfield gravityRelativeCenter : Z
    //   367: ifeq -> 376
    //   370: fload #4
    //   372: fstore_1
    //   373: goto -> 384
    //   376: aload_0
    //   377: getfield _targetHeight : F
    //   380: iconst_2
    //   381: i2f
    //   382: fdiv
    //   383: fstore_1
    //   384: fload_2
    //   385: fload #5
    //   387: fadd
    //   388: fload_1
    //   389: fsub
    //   390: fstore_1
    //   391: goto -> 423
    //   394: aload_0
    //   395: getfield gravityBounds : Landroid/graphics/RectF;
    //   398: getfield top : F
    //   401: aload_0
    //   402: getfield gravityBounds : Landroid/graphics/RectF;
    //   405: invokevirtual height : ()F
    //   408: iconst_2
    //   409: i2f
    //   410: fdiv
    //   411: fadd
    //   412: fstore_2
    //   413: aload_0
    //   414: getfield _gravityOffsetY : I
    //   417: i2f
    //   418: fstore_1
    //   419: fload_2
    //   420: fload_1
    //   421: fadd
    //   422: fstore_1
    //   423: fload_1
    //   424: f2i
    //   425: istore #6
    //   427: aload_0
    //   428: iload #8
    //   430: putfield _horizontalGravity : I
    //   433: aload_0
    //   434: iload #7
    //   436: putfield _verticalGravity : I
    //   439: iload #11
    //   441: istore #10
    //   443: iload #8
    //   445: iconst_1
    //   446: if_icmpne -> 463
    //   449: iload #11
    //   451: istore #10
    //   453: iload #7
    //   455: bipush #16
    //   457: if_icmpne -> 463
    //   460: iconst_1
    //   461: istore #10
    //   463: aload_0
    //   464: iload #10
    //   466: putfield _isCenterGravity : Z
    //   469: iload #9
    //   471: i2f
    //   472: fstore #4
    //   474: aload_0
    //   475: getfield _targetWidth : F
    //   478: fstore_2
    //   479: iconst_2
    //   480: i2f
    //   481: fstore_1
    //   482: aload_0
    //   483: fload #4
    //   485: fload_2
    //   486: fload_1
    //   487: fdiv
    //   488: fsub
    //   489: f2i
    //   490: putfield _gravityLeft : I
    //   493: aload_0
    //   494: fload #4
    //   496: fload_2
    //   497: fload_1
    //   498: fdiv
    //   499: fadd
    //   500: f2i
    //   501: putfield _gravityRight : I
    //   504: iload #6
    //   506: i2f
    //   507: fstore #4
    //   509: aload_0
    //   510: getfield _targetHeight : F
    //   513: fstore_2
    //   514: aload_0
    //   515: fload #4
    //   517: fload_2
    //   518: fload_1
    //   519: fdiv
    //   520: fsub
    //   521: f2i
    //   522: putfield _gravityTop : I
    //   525: aload_0
    //   526: fload #4
    //   528: fload_2
    //   529: fload_1
    //   530: fdiv
    //   531: fadd
    //   532: f2i
    //   533: putfield _gravityBottom : I
    //   536: aload_3
    //   537: iload #9
    //   539: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   542: iload #6
    //   544: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   547: invokeinterface invoke : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   552: pop
    //   553: return
  }
  
  public final int getGravity() {
    return this.gravity;
  }
  
  public final RectF getGravityBounds() {
    return this.gravityBounds;
  }
  
  public final int getGravityOffsetX() {
    return this.gravityOffsetX;
  }
  
  public final int getGravityOffsetY() {
    return this.gravityOffsetY;
  }
  
  public final boolean getGravityRelativeCenter() {
    return this.gravityRelativeCenter;
  }
  
  public final int get_gravityBottom() {
    return this._gravityBottom;
  }
  
  public final int get_gravityLeft() {
    return this._gravityLeft;
  }
  
  public final int get_gravityOffsetX() {
    return this._gravityOffsetX;
  }
  
  public final int get_gravityOffsetY() {
    return this._gravityOffsetY;
  }
  
  public final int get_gravityRight() {
    return this._gravityRight;
  }
  
  public final int get_gravityTop() {
    return this._gravityTop;
  }
  
  public final int get_horizontalGravity() {
    return this._horizontalGravity;
  }
  
  public final boolean get_isCenterGravity() {
    return this._isCenterGravity;
  }
  
  public final float get_targetHeight() {
    return this._targetHeight;
  }
  
  public final float get_targetWidth() {
    return this._targetWidth;
  }
  
  public final int get_verticalGravity() {
    return this._verticalGravity;
  }
  
  public final void setGravity(int paramInt) {
    this.gravity = paramInt;
  }
  
  public final void setGravityBounds(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    this.gravityBounds.set(paramFloat1, paramFloat2, paramFloat3, paramFloat4);
  }
  
  public final void setGravityBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.gravityBounds.set(paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public final void setGravityBounds(Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramRect, "rect");
    this.gravityBounds.set(paramRect);
  }
  
  public final void setGravityBounds(RectF paramRectF) {
    Intrinsics.checkNotNullParameter(paramRectF, "rectF");
    this.gravityBounds.set(paramRectF);
  }
  
  public final void setGravityOffsetX(int paramInt) {
    this.gravityOffsetX = paramInt;
  }
  
  public final void setGravityOffsetY(int paramInt) {
    this.gravityOffsetY = paramInt;
  }
  
  public final void setGravityRelativeCenter(boolean paramBoolean) {
    this.gravityRelativeCenter = paramBoolean;
  }
  
  public final void set_gravityBottom(int paramInt) {
    this._gravityBottom = paramInt;
  }
  
  public final void set_gravityLeft(int paramInt) {
    this._gravityLeft = paramInt;
  }
  
  public final void set_gravityOffsetX(int paramInt) {
    this._gravityOffsetX = paramInt;
  }
  
  public final void set_gravityOffsetY(int paramInt) {
    this._gravityOffsetY = paramInt;
  }
  
  public final void set_gravityRight(int paramInt) {
    this._gravityRight = paramInt;
  }
  
  public final void set_gravityTop(int paramInt) {
    this._gravityTop = paramInt;
  }
  
  public final void set_horizontalGravity(int paramInt) {
    this._horizontalGravity = paramInt;
  }
  
  public final void set_isCenterGravity(boolean paramBoolean) {
    this._isCenterGravity = paramBoolean;
  }
  
  public final void set_targetHeight(float paramFloat) {
    this._targetHeight = paramFloat;
  }
  
  public final void set_targetWidth(float paramFloat) {
    this._targetWidth = paramFloat;
  }
  
  public final void set_verticalGravity(int paramInt) {
    this._verticalGravity = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslGravity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */