package com.davemorrissey.labs.subscaleview.decoder;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapRegionDecoder;
import android.graphics.Point;
import android.graphics.Rect;
import android.net.Uri;
import android.util.Log;
import com.davemorrissey.labs.subscaleview.SubsamplingScaleImageView;
import java.io.File;
import java.io.FileFilter;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.locks.ReadWriteLock;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import java.util.regex.Pattern;

public class SkiaPooledImageRegionDecoder implements ImageRegionDecoder {
  private static final String ASSET_PREFIX = "file:///android_asset/";
  
  private static final String FILE_PREFIX = "file://";
  
  private static final String RESOURCE_PREFIX = "android.resource://";
  
  private static final String TAG = "SkiaPooledImageRegionDecoder";
  
  private static boolean debug = false;
  
  private final Bitmap.Config bitmapConfig;
  
  private Context context;
  
  private final ReadWriteLock decoderLock = new ReentrantReadWriteLock(true);
  
  private DecoderPool decoderPool = new DecoderPool();
  
  private long fileLength = Long.MAX_VALUE;
  
  private final Point imageDimensions = new Point(0, 0);
  
  private final AtomicBoolean lazyInited = new AtomicBoolean(false);
  
  private Uri uri;
  
  public SkiaPooledImageRegionDecoder() {
    this(null);
  }
  
  public SkiaPooledImageRegionDecoder(Bitmap.Config paramConfig) {
    Bitmap.Config config = SubsamplingScaleImageView.getPreferredBitmapConfig();
    if (paramConfig != null) {
      this.bitmapConfig = paramConfig;
    } else if (config != null) {
      this.bitmapConfig = config;
    } else {
      this.bitmapConfig = Bitmap.Config.RGB_565;
    } 
  }
  
  private void debug(String paramString) {
    if (debug)
      Log.d(TAG, paramString); 
  }
  
  private int getNumCoresOldPhones() {
    try {
      File file = new File();
      this("/sys/devices/system/cpu/");
      class CpuFilter implements FileFilter {
        final SkiaPooledImageRegionDecoder this$0;
        
        public boolean accept(File param1File) {
          return Pattern.matches("cpu[0-9]+", param1File.getName());
        }
      };
      CpuFilter cpuFilter = new CpuFilter();
      this(this);
      return (file.listFiles(cpuFilter)).length;
    } catch (Exception exception) {
      return 1;
    } 
  }
  
  private int getNumberOfCores() {
    return Runtime.getRuntime().availableProcessors();
  }
  
  private void initialiseDecoder() throws Exception {
    // Byte code:
    //   0: aload_0
    //   1: getfield uri : Landroid/net/Uri;
    //   4: invokevirtual toString : ()Ljava/lang/String;
    //   7: astore #9
    //   9: aload #9
    //   11: ldc 'android.resource://'
    //   13: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   16: istore #6
    //   18: ldc2_w 9223372036854775807
    //   21: lstore_2
    //   22: iload #6
    //   24: ifeq -> 223
    //   27: aload_0
    //   28: getfield uri : Landroid/net/Uri;
    //   31: invokevirtual getAuthority : ()Ljava/lang/String;
    //   34: astore #8
    //   36: aload_0
    //   37: getfield context : Landroid/content/Context;
    //   40: invokevirtual getPackageName : ()Ljava/lang/String;
    //   43: aload #8
    //   45: invokevirtual equals : (Ljava/lang/Object;)Z
    //   48: ifeq -> 63
    //   51: aload_0
    //   52: getfield context : Landroid/content/Context;
    //   55: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   58: astore #7
    //   60: goto -> 77
    //   63: aload_0
    //   64: getfield context : Landroid/content/Context;
    //   67: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   70: aload #8
    //   72: invokevirtual getResourcesForApplication : (Ljava/lang/String;)Landroid/content/res/Resources;
    //   75: astore #7
    //   77: aload_0
    //   78: getfield uri : Landroid/net/Uri;
    //   81: invokevirtual getPathSegments : ()Ljava/util/List;
    //   84: astore #9
    //   86: aload #9
    //   88: invokeinterface size : ()I
    //   93: istore_1
    //   94: iload_1
    //   95: iconst_2
    //   96: if_icmpne -> 142
    //   99: aload #9
    //   101: iconst_0
    //   102: invokeinterface get : (I)Ljava/lang/Object;
    //   107: checkcast java/lang/String
    //   110: ldc 'drawable'
    //   112: invokevirtual equals : (Ljava/lang/Object;)Z
    //   115: ifeq -> 142
    //   118: aload #7
    //   120: aload #9
    //   122: iconst_1
    //   123: invokeinterface get : (I)Ljava/lang/Object;
    //   128: checkcast java/lang/String
    //   131: ldc 'drawable'
    //   133: aload #8
    //   135: invokevirtual getIdentifier : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    //   138: istore_1
    //   139: goto -> 184
    //   142: iload_1
    //   143: iconst_1
    //   144: if_icmpne -> 182
    //   147: aload #9
    //   149: iconst_0
    //   150: invokeinterface get : (I)Ljava/lang/Object;
    //   155: checkcast java/lang/CharSequence
    //   158: invokestatic isDigitsOnly : (Ljava/lang/CharSequence;)Z
    //   161: ifeq -> 182
    //   164: aload #9
    //   166: iconst_0
    //   167: invokeinterface get : (I)Ljava/lang/Object;
    //   172: checkcast java/lang/String
    //   175: invokestatic parseInt : (Ljava/lang/String;)I
    //   178: istore_1
    //   179: goto -> 184
    //   182: iconst_0
    //   183: istore_1
    //   184: aload_0
    //   185: getfield context : Landroid/content/Context;
    //   188: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   191: iload_1
    //   192: invokevirtual openRawResourceFd : (I)Landroid/content/res/AssetFileDescriptor;
    //   195: invokevirtual getLength : ()J
    //   198: lstore #4
    //   200: lload #4
    //   202: lstore_2
    //   203: aload_0
    //   204: getfield context : Landroid/content/Context;
    //   207: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   210: iload_1
    //   211: invokevirtual openRawResource : (I)Ljava/io/InputStream;
    //   214: iconst_0
    //   215: invokestatic newInstance : (Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    //   218: astore #7
    //   220: goto -> 446
    //   223: aload #9
    //   225: ldc 'file:///android_asset/'
    //   227: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   230: ifeq -> 287
    //   233: aload #9
    //   235: ldc 'file:///android_asset/'
    //   237: invokevirtual length : ()I
    //   240: invokevirtual substring : (I)Ljava/lang/String;
    //   243: astore #8
    //   245: aload_0
    //   246: getfield context : Landroid/content/Context;
    //   249: invokevirtual getAssets : ()Landroid/content/res/AssetManager;
    //   252: aload #8
    //   254: invokevirtual openFd : (Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    //   257: invokevirtual getLength : ()J
    //   260: lstore #4
    //   262: lload #4
    //   264: lstore_2
    //   265: aload_0
    //   266: getfield context : Landroid/content/Context;
    //   269: invokevirtual getAssets : ()Landroid/content/res/AssetManager;
    //   272: aload #8
    //   274: iconst_1
    //   275: invokevirtual open : (Ljava/lang/String;I)Ljava/io/InputStream;
    //   278: iconst_0
    //   279: invokestatic newInstance : (Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    //   282: astore #7
    //   284: goto -> 446
    //   287: aload #9
    //   289: ldc 'file://'
    //   291: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   294: ifeq -> 349
    //   297: aload #9
    //   299: ldc 'file://'
    //   301: invokevirtual length : ()I
    //   304: invokevirtual substring : (I)Ljava/lang/String;
    //   307: iconst_0
    //   308: invokestatic newInstance : (Ljava/lang/String;Z)Landroid/graphics/BitmapRegionDecoder;
    //   311: astore #7
    //   313: new java/io/File
    //   316: astore #8
    //   318: aload #8
    //   320: aload #9
    //   322: invokespecial <init> : (Ljava/lang/String;)V
    //   325: lload_2
    //   326: lstore #4
    //   328: aload #8
    //   330: invokevirtual exists : ()Z
    //   333: ifeq -> 343
    //   336: aload #8
    //   338: invokevirtual length : ()J
    //   341: lstore #4
    //   343: lload #4
    //   345: lstore_2
    //   346: goto -> 446
    //   349: aconst_null
    //   350: astore #8
    //   352: aload #8
    //   354: astore #7
    //   356: aload_0
    //   357: getfield context : Landroid/content/Context;
    //   360: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   363: astore #10
    //   365: aload #8
    //   367: astore #7
    //   369: aload #10
    //   371: aload_0
    //   372: getfield uri : Landroid/net/Uri;
    //   375: invokevirtual openInputStream : (Landroid/net/Uri;)Ljava/io/InputStream;
    //   378: astore #9
    //   380: aload #9
    //   382: astore #7
    //   384: aload #9
    //   386: iconst_0
    //   387: invokestatic newInstance : (Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    //   390: astore #8
    //   392: aload #9
    //   394: astore #7
    //   396: aload #10
    //   398: aload_0
    //   399: getfield uri : Landroid/net/Uri;
    //   402: ldc_w 'r'
    //   405: invokevirtual openAssetFileDescriptor : (Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    //   408: astore #10
    //   410: lload_2
    //   411: lstore #4
    //   413: aload #10
    //   415: ifnull -> 429
    //   418: aload #9
    //   420: astore #7
    //   422: aload #10
    //   424: invokevirtual getLength : ()J
    //   427: lstore #4
    //   429: aload #9
    //   431: ifnull -> 439
    //   434: aload #9
    //   436: invokevirtual close : ()V
    //   439: aload #8
    //   441: astore #7
    //   443: lload #4
    //   445: lstore_2
    //   446: aload_0
    //   447: lload_2
    //   448: putfield fileLength : J
    //   451: aload_0
    //   452: getfield imageDimensions : Landroid/graphics/Point;
    //   455: aload #7
    //   457: invokevirtual getWidth : ()I
    //   460: aload #7
    //   462: invokevirtual getHeight : ()I
    //   465: invokevirtual set : (II)V
    //   468: aload_0
    //   469: getfield decoderLock : Ljava/util/concurrent/locks/ReadWriteLock;
    //   472: invokeinterface writeLock : ()Ljava/util/concurrent/locks/Lock;
    //   477: invokeinterface lock : ()V
    //   482: aload_0
    //   483: getfield decoderPool : Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    //   486: astore #8
    //   488: aload #8
    //   490: ifnull -> 500
    //   493: aload #8
    //   495: aload #7
    //   497: invokestatic access$600 : (Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
    //   500: aload_0
    //   501: getfield decoderLock : Ljava/util/concurrent/locks/ReadWriteLock;
    //   504: invokeinterface writeLock : ()Ljava/util/concurrent/locks/Lock;
    //   509: invokeinterface unlock : ()V
    //   514: return
    //   515: astore #7
    //   517: aload_0
    //   518: getfield decoderLock : Ljava/util/concurrent/locks/ReadWriteLock;
    //   521: invokeinterface writeLock : ()Ljava/util/concurrent/locks/Lock;
    //   526: invokeinterface unlock : ()V
    //   531: aload #7
    //   533: athrow
    //   534: astore #8
    //   536: aload #7
    //   538: ifnull -> 546
    //   541: aload #7
    //   543: invokevirtual close : ()V
    //   546: aload #8
    //   548: athrow
    //   549: astore #7
    //   551: goto -> 182
    //   554: astore #7
    //   556: goto -> 203
    //   559: astore #7
    //   561: goto -> 265
    //   564: astore #8
    //   566: lload_2
    //   567: lstore #4
    //   569: goto -> 343
    //   572: astore #7
    //   574: lload_2
    //   575: lstore #4
    //   577: goto -> 429
    //   580: astore #7
    //   582: goto -> 439
    //   585: astore #7
    //   587: goto -> 546
    // Exception table:
    //   from	to	target	type
    //   164	179	549	java/lang/NumberFormatException
    //   184	200	554	java/lang/Exception
    //   245	262	559	java/lang/Exception
    //   313	325	564	java/lang/Exception
    //   328	343	564	java/lang/Exception
    //   356	365	534	finally
    //   369	380	534	finally
    //   384	392	534	finally
    //   396	410	572	java/lang/Exception
    //   396	410	534	finally
    //   422	429	572	java/lang/Exception
    //   422	429	534	finally
    //   434	439	580	java/lang/Exception
    //   482	488	515	finally
    //   493	500	515	finally
    //   541	546	585	java/lang/Exception
  }
  
  private boolean isLowMemory() {
    ActivityManager activityManager = (ActivityManager)this.context.getSystemService("activity");
    if (activityManager != null) {
      ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
      activityManager.getMemoryInfo(memoryInfo);
      return memoryInfo.lowMemory;
    } 
    return true;
  }
  
  private void lazyInit() {
    if (this.lazyInited.compareAndSet(false, true) && this.fileLength < Long.MAX_VALUE) {
      debug("Starting lazy init of additional decoders");
      (new Thread() {
          final SkiaPooledImageRegionDecoder this$0;
          
          public void run() {
            while (SkiaPooledImageRegionDecoder.this.decoderPool != null) {
              SkiaPooledImageRegionDecoder skiaPooledImageRegionDecoder = SkiaPooledImageRegionDecoder.this;
              if (skiaPooledImageRegionDecoder.allowAdditionalDecoder(skiaPooledImageRegionDecoder.decoderPool.size(), SkiaPooledImageRegionDecoder.this.fileLength))
                try {
                  if (SkiaPooledImageRegionDecoder.this.decoderPool != null) {
                    long l2 = System.currentTimeMillis();
                    SkiaPooledImageRegionDecoder.this.debug("Starting decoder");
                    SkiaPooledImageRegionDecoder.this.initialiseDecoder();
                    long l1 = System.currentTimeMillis();
                    SkiaPooledImageRegionDecoder skiaPooledImageRegionDecoder1 = SkiaPooledImageRegionDecoder.this;
                    StringBuilder stringBuilder = new StringBuilder();
                    this();
                    skiaPooledImageRegionDecoder1.debug(stringBuilder.append("Started decoder, took ").append(l1 - l2).append("ms").toString());
                  } 
                } catch (Exception exception) {
                  SkiaPooledImageRegionDecoder.this.debug("Failed to start decoder: " + exception.getMessage());
                }  
            } 
          }
        }).start();
    } 
  }
  
  public static void setDebug(boolean paramBoolean) {
    debug = paramBoolean;
  }
  
  protected boolean allowAdditionalDecoder(int paramInt, long paramLong) {
    if (paramInt >= 4) {
      debug("No additional decoders allowed, reached hard limit (4)");
      return false;
    } 
    paramLong = paramInt * paramLong;
    if (paramLong > 20971520L) {
      debug("No additional encoders allowed, reached hard memory limit (20Mb)");
      return false;
    } 
    if (paramInt >= getNumberOfCores()) {
      debug("No additional encoders allowed, limited by CPU cores (" + getNumberOfCores() + ")");
      return false;
    } 
    if (isLowMemory()) {
      debug("No additional encoders allowed, memory is low");
      return false;
    } 
    debug("Additional decoder allowed, current count is " + paramInt + ", estimated native memory " + (paramLong / 1048576L) + "Mb");
    return true;
  }
  
  public Bitmap decodeRegion(Rect paramRect, int paramInt) {
    debug("Decode region " + paramRect + " on thread " + Thread.currentThread().getName());
    if (paramRect.width() < this.imageDimensions.x || paramRect.height() < this.imageDimensions.y)
      lazyInit(); 
    this.decoderLock.readLock().lock();
    try {
      DecoderPool decoderPool = this.decoderPool;
      if (decoderPool != null) {
        BitmapRegionDecoder bitmapRegionDecoder = decoderPool.acquire();
        if (bitmapRegionDecoder != null)
          try {
            if (!bitmapRegionDecoder.isRecycled()) {
              BitmapFactory.Options options = new BitmapFactory.Options();
              this();
              options.inSampleSize = paramInt;
              options.inPreferredConfig = this.bitmapConfig;
              Bitmap bitmap = bitmapRegionDecoder.decodeRegion(paramRect, options);
              if (bitmap != null)
                return bitmap; 
              RuntimeException runtimeException = new RuntimeException();
              this("Skia image decoder returned null bitmap - image format may not be supported");
              throw runtimeException;
            } 
          } finally {
            if (bitmapRegionDecoder != null)
              this.decoderPool.release(bitmapRegionDecoder); 
          }  
        if (bitmapRegionDecoder != null)
          this.decoderPool.release(bitmapRegionDecoder); 
      } 
      IllegalStateException illegalStateException = new IllegalStateException();
      this("Cannot decode region after decoder has been recycled");
      throw illegalStateException;
    } finally {
      this.decoderLock.readLock().unlock();
    } 
  }
  
  public Point init(Context paramContext, Uri paramUri) throws Exception {
    this.context = paramContext;
    this.uri = paramUri;
    initialiseDecoder();
    return this.imageDimensions;
  }
  
  public boolean isReady() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield decoderPool : Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    //   6: astore_2
    //   7: aload_2
    //   8: ifnull -> 25
    //   11: aload_2
    //   12: invokestatic access$900 : (Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)Z
    //   15: istore_1
    //   16: iload_1
    //   17: ifne -> 25
    //   20: iconst_1
    //   21: istore_1
    //   22: goto -> 27
    //   25: iconst_0
    //   26: istore_1
    //   27: aload_0
    //   28: monitorexit
    //   29: iload_1
    //   30: ireturn
    //   31: astore_2
    //   32: aload_0
    //   33: monitorexit
    //   34: aload_2
    //   35: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	31	finally
    //   11	16	31	finally
    //   32	34	31	finally
  }
  
  public void recycle() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield decoderLock : Ljava/util/concurrent/locks/ReadWriteLock;
    //   6: invokeinterface writeLock : ()Ljava/util/concurrent/locks/Lock;
    //   11: invokeinterface lock : ()V
    //   16: aload_0
    //   17: getfield decoderPool : Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    //   20: astore_1
    //   21: aload_1
    //   22: ifnull -> 44
    //   25: aload_1
    //   26: invokestatic access$1000 : (Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)V
    //   29: aload_0
    //   30: aconst_null
    //   31: putfield decoderPool : Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    //   34: aload_0
    //   35: aconst_null
    //   36: putfield context : Landroid/content/Context;
    //   39: aload_0
    //   40: aconst_null
    //   41: putfield uri : Landroid/net/Uri;
    //   44: aload_0
    //   45: getfield decoderLock : Ljava/util/concurrent/locks/ReadWriteLock;
    //   48: invokeinterface writeLock : ()Ljava/util/concurrent/locks/Lock;
    //   53: invokeinterface unlock : ()V
    //   58: aload_0
    //   59: monitorexit
    //   60: return
    //   61: astore_1
    //   62: aload_0
    //   63: getfield decoderLock : Ljava/util/concurrent/locks/ReadWriteLock;
    //   66: invokeinterface writeLock : ()Ljava/util/concurrent/locks/Lock;
    //   71: invokeinterface unlock : ()V
    //   76: aload_1
    //   77: athrow
    //   78: astore_1
    //   79: aload_0
    //   80: monitorexit
    //   81: aload_1
    //   82: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	78	finally
    //   16	21	61	finally
    //   25	44	61	finally
    //   44	58	78	finally
    //   62	78	78	finally
    //   79	81	78	finally
  }
  
  private static class DecoderPool {
    private final Semaphore available = new Semaphore(0, true);
    
    private final Map<BitmapRegionDecoder, Boolean> decoders = new ConcurrentHashMap<>();
    
    private DecoderPool() {}
    
    private BitmapRegionDecoder acquire() {
      this.available.acquireUninterruptibly();
      return getNextAvailable();
    }
    
    private void add(BitmapRegionDecoder param1BitmapRegionDecoder) {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield decoders : Ljava/util/Map;
      //   6: aload_1
      //   7: iconst_0
      //   8: invokestatic valueOf : (Z)Ljava/lang/Boolean;
      //   11: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
      //   16: pop
      //   17: aload_0
      //   18: getfield available : Ljava/util/concurrent/Semaphore;
      //   21: invokevirtual release : ()V
      //   24: aload_0
      //   25: monitorexit
      //   26: return
      //   27: astore_1
      //   28: aload_0
      //   29: monitorexit
      //   30: aload_1
      //   31: athrow
      // Exception table:
      //   from	to	target	type
      //   2	24	27	finally
      //   28	30	27	finally
    }
    
    private BitmapRegionDecoder getNextAvailable() {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield decoders : Ljava/util/Map;
      //   6: invokeinterface entrySet : ()Ljava/util/Set;
      //   11: invokeinterface iterator : ()Ljava/util/Iterator;
      //   16: astore_1
      //   17: aload_1
      //   18: invokeinterface hasNext : ()Z
      //   23: ifeq -> 76
      //   26: aload_1
      //   27: invokeinterface next : ()Ljava/lang/Object;
      //   32: checkcast java/util/Map$Entry
      //   35: astore_2
      //   36: aload_2
      //   37: invokeinterface getValue : ()Ljava/lang/Object;
      //   42: checkcast java/lang/Boolean
      //   45: invokevirtual booleanValue : ()Z
      //   48: ifne -> 17
      //   51: aload_2
      //   52: iconst_1
      //   53: invokestatic valueOf : (Z)Ljava/lang/Boolean;
      //   56: invokeinterface setValue : (Ljava/lang/Object;)Ljava/lang/Object;
      //   61: pop
      //   62: aload_2
      //   63: invokeinterface getKey : ()Ljava/lang/Object;
      //   68: checkcast android/graphics/BitmapRegionDecoder
      //   71: astore_1
      //   72: aload_0
      //   73: monitorexit
      //   74: aload_1
      //   75: areturn
      //   76: aload_0
      //   77: monitorexit
      //   78: aconst_null
      //   79: areturn
      //   80: astore_1
      //   81: aload_0
      //   82: monitorexit
      //   83: aload_1
      //   84: athrow
      // Exception table:
      //   from	to	target	type
      //   2	17	80	finally
      //   17	72	80	finally
      //   81	83	80	finally
    }
    
    private boolean isEmpty() {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield decoders : Ljava/util/Map;
      //   6: invokeinterface isEmpty : ()Z
      //   11: istore_1
      //   12: aload_0
      //   13: monitorexit
      //   14: iload_1
      //   15: ireturn
      //   16: astore_2
      //   17: aload_0
      //   18: monitorexit
      //   19: aload_2
      //   20: athrow
      // Exception table:
      //   from	to	target	type
      //   2	12	16	finally
      //   17	19	16	finally
    }
    
    private boolean markAsUnused(BitmapRegionDecoder param1BitmapRegionDecoder) {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield decoders : Ljava/util/Map;
      //   6: invokeinterface entrySet : ()Ljava/util/Set;
      //   11: invokeinterface iterator : ()Ljava/util/Iterator;
      //   16: astore_2
      //   17: aload_2
      //   18: invokeinterface hasNext : ()Z
      //   23: ifeq -> 80
      //   26: aload_2
      //   27: invokeinterface next : ()Ljava/lang/Object;
      //   32: checkcast java/util/Map$Entry
      //   35: astore_3
      //   36: aload_1
      //   37: aload_3
      //   38: invokeinterface getKey : ()Ljava/lang/Object;
      //   43: if_acmpne -> 17
      //   46: aload_3
      //   47: invokeinterface getValue : ()Ljava/lang/Object;
      //   52: checkcast java/lang/Boolean
      //   55: invokevirtual booleanValue : ()Z
      //   58: ifeq -> 76
      //   61: aload_3
      //   62: iconst_0
      //   63: invokestatic valueOf : (Z)Ljava/lang/Boolean;
      //   66: invokeinterface setValue : (Ljava/lang/Object;)Ljava/lang/Object;
      //   71: pop
      //   72: aload_0
      //   73: monitorexit
      //   74: iconst_1
      //   75: ireturn
      //   76: aload_0
      //   77: monitorexit
      //   78: iconst_0
      //   79: ireturn
      //   80: aload_0
      //   81: monitorexit
      //   82: iconst_0
      //   83: ireturn
      //   84: astore_1
      //   85: aload_0
      //   86: monitorexit
      //   87: aload_1
      //   88: athrow
      // Exception table:
      //   from	to	target	type
      //   2	17	84	finally
      //   17	72	84	finally
      //   85	87	84	finally
    }
    
    private void recycle() {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield decoders : Ljava/util/Map;
      //   6: invokeinterface isEmpty : ()Z
      //   11: ifne -> 37
      //   14: aload_0
      //   15: invokespecial acquire : ()Landroid/graphics/BitmapRegionDecoder;
      //   18: astore_1
      //   19: aload_1
      //   20: invokevirtual recycle : ()V
      //   23: aload_0
      //   24: getfield decoders : Ljava/util/Map;
      //   27: aload_1
      //   28: invokeinterface remove : (Ljava/lang/Object;)Ljava/lang/Object;
      //   33: pop
      //   34: goto -> 2
      //   37: aload_0
      //   38: monitorexit
      //   39: return
      //   40: astore_1
      //   41: aload_0
      //   42: monitorexit
      //   43: aload_1
      //   44: athrow
      // Exception table:
      //   from	to	target	type
      //   2	34	40	finally
      //   41	43	40	finally
    }
    
    private void release(BitmapRegionDecoder param1BitmapRegionDecoder) {
      if (markAsUnused(param1BitmapRegionDecoder))
        this.available.release(); 
    }
    
    private int size() {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield decoders : Ljava/util/Map;
      //   6: invokeinterface size : ()I
      //   11: istore_1
      //   12: aload_0
      //   13: monitorexit
      //   14: iload_1
      //   15: ireturn
      //   16: astore_2
      //   17: aload_0
      //   18: monitorexit
      //   19: aload_2
      //   20: athrow
      // Exception table:
      //   from	to	target	type
      //   2	12	16	finally
      //   17	19	16	finally
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\davemorrissey\labs\subscaleview\decoder\SkiaPooledImageRegionDecoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */