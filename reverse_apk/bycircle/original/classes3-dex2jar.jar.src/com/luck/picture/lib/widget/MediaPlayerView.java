package com.luck.picture.lib.widget;

import android.content.Context;
import android.media.MediaPlayer;
import android.net.Uri;
import android.util.AttributeSet;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.luck.picture.lib.config.PictureMimeType;
import java.io.IOException;

public class MediaPlayerView extends FrameLayout implements SurfaceHolder.Callback {
  private MediaPlayer mediaPlayer;
  
  private VideoSurfaceView surfaceView;
  
  public MediaPlayerView(Context paramContext) {
    super(paramContext);
    init();
  }
  
  public MediaPlayerView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public MediaPlayerView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {
    this.surfaceView = new VideoSurfaceView(getContext());
    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
    layoutParams.gravity = 17;
    this.surfaceView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    addView((View)this.surfaceView);
    SurfaceHolder surfaceHolder = this.surfaceView.getHolder();
    surfaceHolder.setFormat(-2);
    surfaceHolder.addCallback(this);
  }
  
  public void clearCanvas() {
    this.surfaceView.getHolder().setFormat(-1);
    this.surfaceView.getHolder().setFormat(-2);
  }
  
  public MediaPlayer getMediaPlayer() {
    return this.mediaPlayer;
  }
  
  public VideoSurfaceView getSurfaceView() {
    return this.surfaceView;
  }
  
  public MediaPlayer initMediaPlayer() {
    if (this.mediaPlayer == null)
      this.mediaPlayer = new MediaPlayer(); 
    this.mediaPlayer.setOnVideoSizeChangedListener(new MediaPlayer.OnVideoSizeChangedListener() {
          final MediaPlayerView this$0;
          
          public void onVideoSizeChanged(MediaPlayer param1MediaPlayer, int param1Int1, int param1Int2) {
            MediaPlayerView.this.surfaceView.adjustVideoSize(param1MediaPlayer.getVideoWidth(), param1MediaPlayer.getVideoHeight());
          }
        });
    return this.mediaPlayer;
  }
  
  public void release() {
    MediaPlayer mediaPlayer = this.mediaPlayer;
    if (mediaPlayer != null) {
      mediaPlayer.release();
      this.mediaPlayer.setOnPreparedListener(null);
      this.mediaPlayer.setOnCompletionListener(null);
      this.mediaPlayer.setOnErrorListener(null);
      this.mediaPlayer = null;
    } 
  }
  
  public void start(String paramString) {
    try {
      if (PictureMimeType.isContent(paramString)) {
        this.mediaPlayer.setDataSource(getContext(), Uri.parse(paramString));
      } else {
        this.mediaPlayer.setDataSource(paramString);
      } 
      this.mediaPlayer.prepareAsync();
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } 
  }
  
  public void surfaceChanged(SurfaceHolder paramSurfaceHolder, int paramInt1, int paramInt2, int paramInt3) {}
  
  public void surfaceCreated(SurfaceHolder paramSurfaceHolder) {
    this.mediaPlayer.setAudioStreamType(3);
    this.mediaPlayer.setDisplay(paramSurfaceHolder);
  }
  
  public void surfaceDestroyed(SurfaceHolder paramSurfaceHolder) {}
  
  public static class VideoSurfaceView extends SurfaceView {
    private int videoHeight;
    
    private int videoWidth;
    
    public VideoSurfaceView(Context param1Context) {
      this(param1Context, (AttributeSet)null);
    }
    
    public VideoSurfaceView(Context param1Context, AttributeSet param1AttributeSet) {
      this(param1Context, param1AttributeSet, 0);
    }
    
    public VideoSurfaceView(Context param1Context, AttributeSet param1AttributeSet, int param1Int) {
      super(param1Context, param1AttributeSet, param1Int);
    }
    
    public void adjustVideoSize(int param1Int1, int param1Int2) {
      if (param1Int1 != 0 && param1Int2 != 0) {
        this.videoWidth = param1Int1;
        this.videoHeight = param1Int2;
        getHolder().setFixedSize(param1Int1, param1Int2);
        requestLayout();
      } 
    }
    
    protected void onMeasure(int param1Int1, int param1Int2) {
      // Byte code:
      //   0: aload_0
      //   1: getfield videoWidth : I
      //   4: iload_1
      //   5: invokestatic getDefaultSize : (II)I
      //   8: istore #5
      //   10: aload_0
      //   11: getfield videoHeight : I
      //   14: iload_2
      //   15: invokestatic getDefaultSize : (II)I
      //   18: istore #6
      //   20: iload #5
      //   22: istore_3
      //   23: iload #6
      //   25: istore #4
      //   27: aload_0
      //   28: getfield videoWidth : I
      //   31: ifle -> 315
      //   34: iload #5
      //   36: istore_3
      //   37: iload #6
      //   39: istore #4
      //   41: aload_0
      //   42: getfield videoHeight : I
      //   45: ifle -> 315
      //   48: iload_1
      //   49: invokestatic getMode : (I)I
      //   52: istore #8
      //   54: iload_1
      //   55: invokestatic getSize : (I)I
      //   58: istore #5
      //   60: iload_2
      //   61: invokestatic getMode : (I)I
      //   64: istore_3
      //   65: iload_2
      //   66: invokestatic getSize : (I)I
      //   69: istore_2
      //   70: iload #8
      //   72: ldc 1073741824
      //   74: if_icmpne -> 132
      //   77: iload_3
      //   78: ldc 1073741824
      //   80: if_icmpne -> 132
      //   83: aload_0
      //   84: getfield videoWidth : I
      //   87: istore_1
      //   88: aload_0
      //   89: getfield videoHeight : I
      //   92: istore_3
      //   93: iload_1
      //   94: iload_2
      //   95: imul
      //   96: iload #5
      //   98: iload_3
      //   99: imul
      //   100: if_icmpge -> 112
      //   103: iload_1
      //   104: iload_2
      //   105: imul
      //   106: iload_3
      //   107: idiv
      //   108: istore_1
      //   109: goto -> 228
      //   112: iload_1
      //   113: iload_2
      //   114: imul
      //   115: iload #5
      //   117: iload_3
      //   118: imul
      //   119: if_icmple -> 218
      //   122: iload_3
      //   123: iload #5
      //   125: imul
      //   126: iload_1
      //   127: idiv
      //   128: istore_1
      //   129: goto -> 166
      //   132: iload #8
      //   134: ldc 1073741824
      //   136: if_icmpne -> 175
      //   139: aload_0
      //   140: getfield videoHeight : I
      //   143: iload #5
      //   145: imul
      //   146: aload_0
      //   147: getfield videoWidth : I
      //   150: idiv
      //   151: istore_1
      //   152: iload_3
      //   153: ldc -2147483648
      //   155: if_icmpne -> 166
      //   158: iload_1
      //   159: iload_2
      //   160: if_icmple -> 166
      //   163: goto -> 218
      //   166: iload #5
      //   168: istore_3
      //   169: iload_1
      //   170: istore #4
      //   172: goto -> 315
      //   175: iload_3
      //   176: ldc 1073741824
      //   178: if_icmpne -> 236
      //   181: aload_0
      //   182: getfield videoWidth : I
      //   185: iload_2
      //   186: imul
      //   187: aload_0
      //   188: getfield videoHeight : I
      //   191: idiv
      //   192: istore #4
      //   194: iload #4
      //   196: istore_3
      //   197: iload_2
      //   198: istore_1
      //   199: iload #8
      //   201: ldc -2147483648
      //   203: if_icmpne -> 224
      //   206: iload #4
      //   208: istore_3
      //   209: iload_2
      //   210: istore_1
      //   211: iload #4
      //   213: iload #5
      //   215: if_icmple -> 224
      //   218: iload #5
      //   220: istore_1
      //   221: goto -> 228
      //   224: iload_1
      //   225: istore_2
      //   226: iload_3
      //   227: istore_1
      //   228: iload_1
      //   229: istore_3
      //   230: iload_2
      //   231: istore #4
      //   233: goto -> 315
      //   236: aload_0
      //   237: getfield videoWidth : I
      //   240: istore #6
      //   242: aload_0
      //   243: getfield videoHeight : I
      //   246: istore #7
      //   248: iload_3
      //   249: ldc -2147483648
      //   251: if_icmpne -> 272
      //   254: iload #7
      //   256: iload_2
      //   257: if_icmple -> 272
      //   260: iload_2
      //   261: iload #6
      //   263: imul
      //   264: iload #7
      //   266: idiv
      //   267: istore #4
      //   269: goto -> 279
      //   272: iload #6
      //   274: istore #4
      //   276: iload #7
      //   278: istore_2
      //   279: iload #4
      //   281: istore_3
      //   282: iload_2
      //   283: istore_1
      //   284: iload #8
      //   286: ldc -2147483648
      //   288: if_icmpne -> 224
      //   291: iload #4
      //   293: istore_3
      //   294: iload_2
      //   295: istore_1
      //   296: iload #4
      //   298: iload #5
      //   300: if_icmple -> 224
      //   303: iload #7
      //   305: iload #5
      //   307: imul
      //   308: iload #6
      //   310: idiv
      //   311: istore_1
      //   312: goto -> 166
      //   315: aload_0
      //   316: iload_3
      //   317: iload #4
      //   319: invokevirtual setMeasuredDimension : (II)V
      //   322: return
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\MediaPlayerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */