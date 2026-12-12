package com.bumptech.glide.load.engine.bitmap_recycle;

import android.graphics.Bitmap;
import android.util.Log;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

public class LruBitmapPool implements BitmapPool {
  private static final Bitmap.Config DEFAULT_CONFIG = Bitmap.Config.ARGB_8888;
  
  private static final String TAG = "LruBitmapPool";
  
  private final Set<Bitmap.Config> allowedConfigs;
  
  private long currentSize;
  
  private int evictions;
  
  private int hits;
  
  private final long initialMaxSize;
  
  private long maxSize;
  
  private int misses;
  
  private int puts;
  
  private final LruPoolStrategy strategy;
  
  private final BitmapTracker tracker;
  
  public LruBitmapPool(long paramLong) {
    this(paramLong, getDefaultStrategy(), getDefaultAllowedConfigs());
  }
  
  LruBitmapPool(long paramLong, LruPoolStrategy paramLruPoolStrategy, Set<Bitmap.Config> paramSet) {
    this.initialMaxSize = paramLong;
    this.maxSize = paramLong;
    this.strategy = paramLruPoolStrategy;
    this.allowedConfigs = paramSet;
    this.tracker = new NullBitmapTracker();
  }
  
  public LruBitmapPool(long paramLong, Set<Bitmap.Config> paramSet) {
    this(paramLong, getDefaultStrategy(), paramSet);
  }
  
  private static void assertNotHardwareConfig(Bitmap.Config paramConfig) {
    if (paramConfig != Bitmap.Config.HARDWARE)
      return; 
    throw new IllegalArgumentException("Cannot create a mutable Bitmap with config: " + paramConfig + ". Consider setting Downsampler#ALLOW_HARDWARE_CONFIG to false in your RequestOptions and/or in GlideBuilder.setDefaultRequestOptions");
  }
  
  private static Bitmap createBitmap(int paramInt1, int paramInt2, Bitmap.Config paramConfig) {
    if (paramConfig == null)
      paramConfig = DEFAULT_CONFIG; 
    return Bitmap.createBitmap(paramInt1, paramInt2, paramConfig);
  }
  
  private void dump() {
    if (Log.isLoggable("LruBitmapPool", 2))
      dumpUnchecked(); 
  }
  
  private void dumpUnchecked() {
    Log.v("LruBitmapPool", "Hits=" + this.hits + ", misses=" + this.misses + ", puts=" + this.puts + ", evictions=" + this.evictions + ", currentSize=" + this.currentSize + ", maxSize=" + this.maxSize + "\nStrategy=" + this.strategy);
  }
  
  private void evict() {
    trimToSize(this.maxSize);
  }
  
  private static Set<Bitmap.Config> getDefaultAllowedConfigs() {
    HashSet<? extends Bitmap.Config> hashSet = new HashSet(Arrays.asList((Object[])Bitmap.Config.values()));
    hashSet.add(null);
    hashSet.remove(Bitmap.Config.HARDWARE);
    return Collections.unmodifiableSet(hashSet);
  }
  
  private static LruPoolStrategy getDefaultStrategy() {
    return new SizeConfigStrategy();
  }
  
  private Bitmap getDirtyOrNull(int paramInt1, int paramInt2, Bitmap.Config paramConfig) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_3
    //   3: invokestatic assertNotHardwareConfig : (Landroid/graphics/Bitmap$Config;)V
    //   6: aload_0
    //   7: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   10: astore #5
    //   12: aload_3
    //   13: ifnull -> 22
    //   16: aload_3
    //   17: astore #4
    //   19: goto -> 27
    //   22: getstatic com/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool.DEFAULT_CONFIG : Landroid/graphics/Bitmap$Config;
    //   25: astore #4
    //   27: aload #5
    //   29: iload_1
    //   30: iload_2
    //   31: aload #4
    //   33: invokeinterface get : (IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    //   38: astore #4
    //   40: aload #4
    //   42: ifnonnull -> 105
    //   45: ldc 'LruBitmapPool'
    //   47: iconst_3
    //   48: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   51: ifeq -> 92
    //   54: new java/lang/StringBuilder
    //   57: astore #5
    //   59: aload #5
    //   61: ldc 'Missing bitmap='
    //   63: invokespecial <init> : (Ljava/lang/String;)V
    //   66: ldc 'LruBitmapPool'
    //   68: aload #5
    //   70: aload_0
    //   71: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   74: iload_1
    //   75: iload_2
    //   76: aload_3
    //   77: invokeinterface logBitmap : (IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
    //   82: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   85: invokevirtual toString : ()Ljava/lang/String;
    //   88: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   91: pop
    //   92: aload_0
    //   93: aload_0
    //   94: getfield misses : I
    //   97: iconst_1
    //   98: iadd
    //   99: putfield misses : I
    //   102: goto -> 152
    //   105: aload_0
    //   106: aload_0
    //   107: getfield hits : I
    //   110: iconst_1
    //   111: iadd
    //   112: putfield hits : I
    //   115: aload_0
    //   116: aload_0
    //   117: getfield currentSize : J
    //   120: aload_0
    //   121: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   124: aload #4
    //   126: invokeinterface getSize : (Landroid/graphics/Bitmap;)I
    //   131: i2l
    //   132: lsub
    //   133: putfield currentSize : J
    //   136: aload_0
    //   137: getfield tracker : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool$BitmapTracker;
    //   140: aload #4
    //   142: invokeinterface remove : (Landroid/graphics/Bitmap;)V
    //   147: aload #4
    //   149: invokestatic normalize : (Landroid/graphics/Bitmap;)V
    //   152: ldc 'LruBitmapPool'
    //   154: iconst_2
    //   155: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   158: ifeq -> 199
    //   161: new java/lang/StringBuilder
    //   164: astore #5
    //   166: aload #5
    //   168: ldc 'Get bitmap='
    //   170: invokespecial <init> : (Ljava/lang/String;)V
    //   173: ldc 'LruBitmapPool'
    //   175: aload #5
    //   177: aload_0
    //   178: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   181: iload_1
    //   182: iload_2
    //   183: aload_3
    //   184: invokeinterface logBitmap : (IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
    //   189: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   192: invokevirtual toString : ()Ljava/lang/String;
    //   195: invokestatic v : (Ljava/lang/String;Ljava/lang/String;)I
    //   198: pop
    //   199: aload_0
    //   200: invokespecial dump : ()V
    //   203: aload_0
    //   204: monitorexit
    //   205: aload #4
    //   207: areturn
    //   208: astore_3
    //   209: aload_0
    //   210: monitorexit
    //   211: aload_3
    //   212: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	208	finally
    //   22	27	208	finally
    //   27	40	208	finally
    //   45	92	208	finally
    //   92	102	208	finally
    //   105	152	208	finally
    //   152	199	208	finally
    //   199	203	208	finally
    //   209	211	208	finally
  }
  
  private static void maybeSetPreMultiplied(Bitmap paramBitmap) {
    paramBitmap.setPremultiplied(true);
  }
  
  private static void normalize(Bitmap paramBitmap) {
    paramBitmap.setHasAlpha(true);
    maybeSetPreMultiplied(paramBitmap);
  }
  
  private void trimToSize(long paramLong) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield currentSize : J
    //   6: lload_1
    //   7: lcmp
    //   8: ifle -> 156
    //   11: aload_0
    //   12: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   15: invokeinterface removeLast : ()Landroid/graphics/Bitmap;
    //   20: astore #4
    //   22: aload #4
    //   24: ifnonnull -> 56
    //   27: ldc 'LruBitmapPool'
    //   29: iconst_5
    //   30: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   33: ifeq -> 48
    //   36: ldc 'LruBitmapPool'
    //   38: ldc 'Size mismatch, resetting'
    //   40: invokestatic w : (Ljava/lang/String;Ljava/lang/String;)I
    //   43: pop
    //   44: aload_0
    //   45: invokespecial dumpUnchecked : ()V
    //   48: aload_0
    //   49: lconst_0
    //   50: putfield currentSize : J
    //   53: aload_0
    //   54: monitorexit
    //   55: return
    //   56: aload_0
    //   57: getfield tracker : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool$BitmapTracker;
    //   60: aload #4
    //   62: invokeinterface remove : (Landroid/graphics/Bitmap;)V
    //   67: aload_0
    //   68: aload_0
    //   69: getfield currentSize : J
    //   72: aload_0
    //   73: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   76: aload #4
    //   78: invokeinterface getSize : (Landroid/graphics/Bitmap;)I
    //   83: i2l
    //   84: lsub
    //   85: putfield currentSize : J
    //   88: aload_0
    //   89: aload_0
    //   90: getfield evictions : I
    //   93: iconst_1
    //   94: iadd
    //   95: putfield evictions : I
    //   98: ldc 'LruBitmapPool'
    //   100: iconst_3
    //   101: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   104: ifeq -> 144
    //   107: new java/lang/StringBuilder
    //   110: astore_3
    //   111: aload_3
    //   112: invokespecial <init> : ()V
    //   115: ldc 'LruBitmapPool'
    //   117: aload_3
    //   118: ldc 'Evicting bitmap='
    //   120: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   123: aload_0
    //   124: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   127: aload #4
    //   129: invokeinterface logBitmap : (Landroid/graphics/Bitmap;)Ljava/lang/String;
    //   134: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   137: invokevirtual toString : ()Ljava/lang/String;
    //   140: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   143: pop
    //   144: aload_0
    //   145: invokespecial dump : ()V
    //   148: aload #4
    //   150: invokevirtual recycle : ()V
    //   153: goto -> 2
    //   156: aload_0
    //   157: monitorexit
    //   158: return
    //   159: astore_3
    //   160: aload_0
    //   161: monitorexit
    //   162: aload_3
    //   163: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	159	finally
    //   27	48	159	finally
    //   48	53	159	finally
    //   56	144	159	finally
    //   144	153	159	finally
    //   160	162	159	finally
  }
  
  public void clearMemory() {
    if (Log.isLoggable("LruBitmapPool", 3))
      Log.d("LruBitmapPool", "clearMemory"); 
    trimToSize(0L);
  }
  
  public long evictionCount() {
    return this.evictions;
  }
  
  public Bitmap get(int paramInt1, int paramInt2, Bitmap.Config paramConfig) {
    Bitmap bitmap1;
    Bitmap bitmap2 = getDirtyOrNull(paramInt1, paramInt2, paramConfig);
    if (bitmap2 != null) {
      bitmap2.eraseColor(0);
      bitmap1 = bitmap2;
    } else {
      bitmap1 = createBitmap(paramInt1, paramInt2, (Bitmap.Config)bitmap1);
    } 
    return bitmap1;
  }
  
  public long getCurrentSize() {
    return this.currentSize;
  }
  
  public Bitmap getDirty(int paramInt1, int paramInt2, Bitmap.Config paramConfig) {
    Bitmap bitmap2 = getDirtyOrNull(paramInt1, paramInt2, paramConfig);
    Bitmap bitmap1 = bitmap2;
    if (bitmap2 == null)
      bitmap1 = createBitmap(paramInt1, paramInt2, paramConfig); 
    return bitmap1;
  }
  
  public long getMaxSize() {
    return this.maxSize;
  }
  
  public long hitCount() {
    return this.hits;
  }
  
  public long missCount() {
    return this.misses;
  }
  
  public void put(Bitmap paramBitmap) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: ifnull -> 266
    //   6: aload_1
    //   7: invokevirtual isRecycled : ()Z
    //   10: ifne -> 249
    //   13: aload_1
    //   14: invokevirtual isMutable : ()Z
    //   17: ifeq -> 164
    //   20: aload_0
    //   21: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   24: aload_1
    //   25: invokeinterface getSize : (Landroid/graphics/Bitmap;)I
    //   30: i2l
    //   31: aload_0
    //   32: getfield maxSize : J
    //   35: lcmp
    //   36: ifgt -> 164
    //   39: aload_0
    //   40: getfield allowedConfigs : Ljava/util/Set;
    //   43: aload_1
    //   44: invokevirtual getConfig : ()Landroid/graphics/Bitmap$Config;
    //   47: invokeinterface contains : (Ljava/lang/Object;)Z
    //   52: ifne -> 58
    //   55: goto -> 164
    //   58: aload_0
    //   59: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   62: aload_1
    //   63: invokeinterface getSize : (Landroid/graphics/Bitmap;)I
    //   68: istore_2
    //   69: aload_0
    //   70: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   73: aload_1
    //   74: invokeinterface put : (Landroid/graphics/Bitmap;)V
    //   79: aload_0
    //   80: getfield tracker : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruBitmapPool$BitmapTracker;
    //   83: aload_1
    //   84: invokeinterface add : (Landroid/graphics/Bitmap;)V
    //   89: aload_0
    //   90: aload_0
    //   91: getfield puts : I
    //   94: iconst_1
    //   95: iadd
    //   96: putfield puts : I
    //   99: aload_0
    //   100: aload_0
    //   101: getfield currentSize : J
    //   104: iload_2
    //   105: i2l
    //   106: ladd
    //   107: putfield currentSize : J
    //   110: ldc 'LruBitmapPool'
    //   112: iconst_2
    //   113: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   116: ifeq -> 153
    //   119: new java/lang/StringBuilder
    //   122: astore_3
    //   123: aload_3
    //   124: ldc_w 'Put bitmap in pool='
    //   127: invokespecial <init> : (Ljava/lang/String;)V
    //   130: ldc 'LruBitmapPool'
    //   132: aload_3
    //   133: aload_0
    //   134: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   137: aload_1
    //   138: invokeinterface logBitmap : (Landroid/graphics/Bitmap;)Ljava/lang/String;
    //   143: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   146: invokevirtual toString : ()Ljava/lang/String;
    //   149: invokestatic v : (Ljava/lang/String;Ljava/lang/String;)I
    //   152: pop
    //   153: aload_0
    //   154: invokespecial dump : ()V
    //   157: aload_0
    //   158: invokespecial evict : ()V
    //   161: aload_0
    //   162: monitorexit
    //   163: return
    //   164: ldc 'LruBitmapPool'
    //   166: iconst_2
    //   167: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   170: ifeq -> 242
    //   173: new java/lang/StringBuilder
    //   176: astore_3
    //   177: aload_3
    //   178: ldc_w 'Reject bitmap from pool, bitmap: '
    //   181: invokespecial <init> : (Ljava/lang/String;)V
    //   184: ldc 'LruBitmapPool'
    //   186: aload_3
    //   187: aload_0
    //   188: getfield strategy : Lcom/bumptech/glide/load/engine/bitmap_recycle/LruPoolStrategy;
    //   191: aload_1
    //   192: invokeinterface logBitmap : (Landroid/graphics/Bitmap;)Ljava/lang/String;
    //   197: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   200: ldc_w ', is mutable: '
    //   203: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   206: aload_1
    //   207: invokevirtual isMutable : ()Z
    //   210: invokevirtual append : (Z)Ljava/lang/StringBuilder;
    //   213: ldc_w ', is allowed config: '
    //   216: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   219: aload_0
    //   220: getfield allowedConfigs : Ljava/util/Set;
    //   223: aload_1
    //   224: invokevirtual getConfig : ()Landroid/graphics/Bitmap$Config;
    //   227: invokeinterface contains : (Ljava/lang/Object;)Z
    //   232: invokevirtual append : (Z)Ljava/lang/StringBuilder;
    //   235: invokevirtual toString : ()Ljava/lang/String;
    //   238: invokestatic v : (Ljava/lang/String;Ljava/lang/String;)I
    //   241: pop
    //   242: aload_1
    //   243: invokevirtual recycle : ()V
    //   246: aload_0
    //   247: monitorexit
    //   248: return
    //   249: new java/lang/IllegalStateException
    //   252: astore_1
    //   253: aload_1
    //   254: ldc_w 'Cannot pool recycled bitmap'
    //   257: invokespecial <init> : (Ljava/lang/String;)V
    //   260: aload_1
    //   261: athrow
    //   262: astore_1
    //   263: goto -> 279
    //   266: new java/lang/NullPointerException
    //   269: astore_1
    //   270: aload_1
    //   271: ldc_w 'Bitmap must not be null'
    //   274: invokespecial <init> : (Ljava/lang/String;)V
    //   277: aload_1
    //   278: athrow
    //   279: aload_0
    //   280: monitorexit
    //   281: aload_1
    //   282: athrow
    // Exception table:
    //   from	to	target	type
    //   6	55	262	finally
    //   58	153	262	finally
    //   153	161	262	finally
    //   164	242	262	finally
    //   242	246	262	finally
    //   249	262	262	finally
    //   266	279	262	finally
    //   279	281	262	finally
  }
  
  public void setSizeMultiplier(float paramFloat) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_0
    //   4: getfield initialMaxSize : J
    //   7: l2f
    //   8: fload_1
    //   9: fmul
    //   10: invokestatic round : (F)I
    //   13: i2l
    //   14: putfield maxSize : J
    //   17: aload_0
    //   18: invokespecial evict : ()V
    //   21: aload_0
    //   22: monitorexit
    //   23: return
    //   24: astore_2
    //   25: aload_0
    //   26: monitorexit
    //   27: aload_2
    //   28: athrow
    // Exception table:
    //   from	to	target	type
    //   2	21	24	finally
    //   25	27	24	finally
  }
  
  public void trimMemory(int paramInt) {
    if (Log.isLoggable("LruBitmapPool", 3))
      Log.d("LruBitmapPool", "trimMemory, level=" + paramInt); 
    if (paramInt >= 40 || paramInt >= 20) {
      clearMemory();
      return;
    } 
    if (paramInt >= 20 || paramInt == 15)
      trimToSize(getMaxSize() / 2L); 
  }
  
  private static interface BitmapTracker {
    void add(Bitmap param1Bitmap);
    
    void remove(Bitmap param1Bitmap);
  }
  
  private static final class NullBitmapTracker implements BitmapTracker {
    public void add(Bitmap param1Bitmap) {}
    
    public void remove(Bitmap param1Bitmap) {}
  }
  
  private static class ThrowingBitmapTracker implements BitmapTracker {
    private final Set<Bitmap> bitmaps = Collections.synchronizedSet(new HashSet<>());
    
    public void add(Bitmap param1Bitmap) {
      if (!this.bitmaps.contains(param1Bitmap)) {
        this.bitmaps.add(param1Bitmap);
        return;
      } 
      throw new IllegalStateException("Can't add already added bitmap: " + param1Bitmap + " [" + param1Bitmap.getWidth() + "x" + param1Bitmap.getHeight() + "]");
    }
    
    public void remove(Bitmap param1Bitmap) {
      if (this.bitmaps.contains(param1Bitmap)) {
        this.bitmaps.remove(param1Bitmap);
        return;
      } 
      throw new IllegalStateException("Cannot remove bitmap not in tracker");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\engine\bitmap_recycle\LruBitmapPool.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */