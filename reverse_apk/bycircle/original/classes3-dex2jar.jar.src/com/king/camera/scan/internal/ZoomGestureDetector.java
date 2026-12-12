package com.king.camera.scan.internal;

import android.content.Context;
import android.view.GestureDetector;
import android.view.MotionEvent;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;

@Metadata(d1 = {"\000F\n\002\030\002\n\002\020\000\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\003\n\002\020\007\n\002\b\005\n\002\020\013\n\000\n\002\020\t\n\002\b\003\n\002\030\002\n\002\b\023\n\002\030\002\n\002\b\004\b\000\030\000 -2\0020\001:\003-./B+\b\007\022\006\020\002\032\0020\003\022\b\b\003\020\004\032\0020\005\022\b\b\003\020\006\032\0020\005\022\006\020\007\032\0020\b¢\006\002\020\tJ\b\020(\032\0020\fH\002J\b\020)\032\0020\022H\002J\020\020*\032\0020\0222\006\020+\032\0020,H\007R\016\020\n\032\0020\005X\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\fX\016¢\006\002\n\000R\016\020\002\032\0020\003X\004¢\006\002\n\000R\016\020\016\032\0020\fX\016¢\006\002\n\000R\016\020\017\032\0020\fX\016¢\006\002\n\000R\016\020\020\032\0020\fX\016¢\006\002\n\000R\016\020\021\032\0020\022X\016¢\006\002\n\000R\016\020\023\032\0020\024X\016¢\006\002\n\000R\022\020\025\032\0020\0058\002@\002X\016¢\006\002\n\000R\022\020\026\032\0020\0058\002@\002X\016¢\006\002\n\000R\016\020\027\032\0020\030X\016¢\006\002\n\000R\016\020\031\032\0020\fX\016¢\006\002\n\000R\016\020\032\032\0020\022X\016¢\006\002\n\000R\032\020\033\032\0020\022X\016¢\006\016\n\000\032\004\b\033\020\034\"\004\b\035\020\036R\032\020\037\032\0020\022X\016¢\006\016\n\000\032\004\b\037\020\034\"\004\b \020\036R\016\020\007\032\0020\bX\004¢\006\002\n\000R\016\020\006\032\0020\005X\004¢\006\002\n\000R\016\020!\032\0020\024X\016¢\006\002\n\000R\016\020\"\032\0020\fX\016¢\006\002\n\000R\016\020#\032\0020\fX\016¢\006\002\n\000R\016\020$\032\0020\fX\016¢\006\002\n\000R\016\020\004\032\0020\005X\004¢\006\002\n\000R\021\020%\032\0020\0248F¢\006\006\032\004\b&\020'¨\0060"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector;", "", "context", "Landroid/content/Context;", "spanSlop", "", "minSpan", "listener", "Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;", "(Landroid/content/Context;IILcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V", "anchoredZoomMode", "anchoredZoomStartX", "", "anchoredZoomStartY", "currentSpan", "currentSpanX", "currentSpanY", "eventBeforeOrAboveStartingGestureEvent", "", "eventTime", "", "focusX", "focusY", "gestureDetector", "Landroid/view/GestureDetector;", "initialSpan", "isInProgress", "isQuickZoomEnabled", "()Z", "setQuickZoomEnabled", "(Z)V", "isStylusZoomEnabled", "setStylusZoomEnabled", "prevTime", "previousSpan", "previousSpanX", "previousSpanY", "timeDelta", "getTimeDelta", "()J", "getIncrementalScaleFactor", "inAnchoredZoomMode", "onTouchEvent", "event", "Landroid/view/MotionEvent;", "Companion", "OnZoomGestureListener", "ZoomEvent", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ZoomGestureDetector {
  private static final int ANCHORED_ZOOM_MODE_DOUBLE_TAP = 1;
  
  private static final int ANCHORED_ZOOM_MODE_NONE = 0;
  
  private static final int ANCHORED_ZOOM_MODE_STYLUS = 2;
  
  public static final Companion Companion = new Companion(null);
  
  private static final int DEFAULT_MIN_SPAN = 0;
  
  private static final float SCALE_FACTOR = 0.5F;
  
  private int anchoredZoomMode;
  
  private float anchoredZoomStartX;
  
  private float anchoredZoomStartY;
  
  private final Context context;
  
  private float currentSpan;
  
  private float currentSpanX;
  
  private float currentSpanY;
  
  private boolean eventBeforeOrAboveStartingGestureEvent;
  
  private long eventTime;
  
  private int focusX;
  
  private int focusY;
  
  private GestureDetector gestureDetector;
  
  private float initialSpan;
  
  private boolean isInProgress;
  
  private boolean isQuickZoomEnabled;
  
  private boolean isStylusZoomEnabled;
  
  private final OnZoomGestureListener listener;
  
  private final int minSpan;
  
  private long prevTime;
  
  private float previousSpan;
  
  private float previousSpanX;
  
  private float previousSpanY;
  
  private final int spanSlop;
  
  public ZoomGestureDetector(Context paramContext, int paramInt1, int paramInt2, OnZoomGestureListener paramOnZoomGestureListener) {
    this.context = paramContext;
    this.spanSlop = paramInt1;
    this.minSpan = paramInt2;
    this.listener = paramOnZoomGestureListener;
    this.isQuickZoomEnabled = true;
    this.isStylusZoomEnabled = true;
    this.gestureDetector = new GestureDetector(paramContext, (GestureDetector.OnGestureListener)new ZoomGestureDetector$gestureDetector$1());
  }
  
  public ZoomGestureDetector(Context paramContext, int paramInt, OnZoomGestureListener paramOnZoomGestureListener) {
    this(paramContext, paramInt, 0, paramOnZoomGestureListener, 4, null);
  }
  
  public ZoomGestureDetector(Context paramContext, OnZoomGestureListener paramOnZoomGestureListener) {
    this(paramContext, 0, 0, paramOnZoomGestureListener, 6, null);
  }
  
  private final float getIncrementalScaleFactor() {
    boolean bool = inAnchoredZoomMode();
    float f1 = 1.0F;
    if (bool) {
      boolean bool1;
      bool = this.eventBeforeOrAboveStartingGestureEvent;
      if ((bool && this.currentSpan < this.previousSpan) || (!bool && this.currentSpan > this.previousSpan)) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      float f = Math.abs(true - this.currentSpan / this.previousSpan) * 0.5F;
      if (this.previousSpan > this.spanSlop)
        if (bool1) {
          f1 = 1.0F + f;
        } else {
          f1 = 1.0F - f;
        }  
      return f1;
    } 
    float f2 = this.previousSpan;
    if (f2 > 0.0F)
      f1 = this.currentSpan / f2; 
    return f1;
  }
  
  private final boolean inAnchoredZoomMode() {
    boolean bool;
    if (this.anchoredZoomMode != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final long getTimeDelta() {
    return this.eventTime - this.prevTime;
  }
  
  public final boolean isQuickZoomEnabled() {
    return this.isQuickZoomEnabled;
  }
  
  public final boolean isStylusZoomEnabled() {
    return this.isStylusZoomEnabled;
  }
  
  public final boolean onTouchEvent(MotionEvent paramMotionEvent) {
    float f1;
    float f2;
    int i;
    int j;
    int k;
    Intrinsics.checkNotNullParameter(paramMotionEvent, "event");
    this.eventTime = paramMotionEvent.getEventTime();
    int n = paramMotionEvent.getActionMasked();
    if (this.isQuickZoomEnabled)
      this.gestureDetector.onTouchEvent(paramMotionEvent); 
    int m = paramMotionEvent.getPointerCount();
    if ((paramMotionEvent.getButtonState() & 0x20) != 0) {
      i = 1;
    } else {
      i = 0;
    } 
    if (this.anchoredZoomMode == 2 && !i) {
      j = 1;
    } else {
      j = 0;
    } 
    if (n == 1 || n == 3 || j) {
      k = 1;
    } else {
      k = 0;
    } 
    float f5 = 0.0F;
    if (n == 0 || k) {
      if (this.isInProgress) {
        this.listener.onZoomEvent(new ZoomEvent.End(this.eventTime, this.focusX, this.focusY, getIncrementalScaleFactor()));
        this.isInProgress = false;
        this.initialSpan = 0.0F;
        this.anchoredZoomMode = 0;
      } else if (inAnchoredZoomMode() && k) {
        this.isInProgress = false;
        this.initialSpan = 0.0F;
        this.anchoredZoomMode = 0;
      } 
      if (k)
        return true; 
    } 
    if (!this.isInProgress && this.isStylusZoomEnabled && !inAnchoredZoomMode() && !k && i) {
      this.anchoredZoomStartX = paramMotionEvent.getX();
      this.anchoredZoomStartY = paramMotionEvent.getY();
      this.anchoredZoomMode = 2;
      this.initialSpan = 0.0F;
    } 
    if (n == 0 || n == 6 || n == 5 || j) {
      i = 1;
    } else {
      i = 0;
    } 
    if (n == 6) {
      k = 1;
    } else {
      k = 0;
    } 
    if (k) {
      j = paramMotionEvent.getActionIndex();
    } else {
      j = -1;
    } 
    if (k) {
      k = m - 1;
    } else {
      k = m;
    } 
    if (inAnchoredZoomMode()) {
      boolean bool1;
      f2 = this.anchoredZoomStartX;
      f1 = this.anchoredZoomStartY;
      if (paramMotionEvent.getY() < f1) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.eventBeforeOrAboveStartingGestureEvent = bool1;
    } else {
      byte b1 = 0;
      float f7 = 0.0F;
      for (f1 = 0.0F; b1 < m; f1 = f9) {
        float f10 = f7;
        float f9 = f1;
        if (j != b1) {
          f10 = f7 + paramMotionEvent.getX(b1);
          f9 = f1 + paramMotionEvent.getY(b1);
        } 
        b1++;
        f7 = f10;
      } 
      float f8 = k;
      f2 = f7 / f8;
      f1 /= f8;
    } 
    byte b = 0;
    float f3 = 0.0F;
    float f4 = f5;
    while (b < m) {
      float f = f4;
      f5 = f3;
      if (j != b) {
        f = f4 + Math.abs(paramMotionEvent.getX(b) - f2);
        f5 = f3 + Math.abs(paramMotionEvent.getY(b) - f1);
      } 
      b++;
      f4 = f;
      f3 = f5;
    } 
    f5 = k;
    f4 /= f5;
    float f6 = f3 / f5;
    f3 = 2;
    f5 = f4 * f3;
    f4 = f6 * f3;
    if (inAnchoredZoomMode()) {
      f3 = f4;
    } else {
      f3 = (float)Math.hypot(f5, f4);
    } 
    boolean bool = this.isInProgress;
    this.focusX = MathKt.roundToInt(f2);
    this.focusY = MathKt.roundToInt(f1);
    if (!inAnchoredZoomMode() && this.isInProgress && (f3 < this.minSpan || i)) {
      this.listener.onZoomEvent(new ZoomEvent.End(this.eventTime, this.focusX, this.focusY, getIncrementalScaleFactor()));
      this.isInProgress = false;
      this.initialSpan = f3;
    } 
    if (i) {
      this.currentSpanX = f5;
      this.previousSpanX = f5;
      this.currentSpanY = f4;
      this.previousSpanY = f4;
      this.currentSpan = f3;
      this.previousSpan = f3;
      this.initialSpan = f3;
    } 
    if (inAnchoredZoomMode()) {
      i = this.spanSlop;
    } else {
      i = this.minSpan;
    } 
    if (!this.isInProgress && f3 >= i && (bool || Math.abs(f3 - this.initialSpan) > this.spanSlop)) {
      this.currentSpanX = f5;
      this.previousSpanX = f5;
      this.currentSpanY = f4;
      this.previousSpanY = f4;
      this.currentSpan = f3;
      this.previousSpan = f3;
      this.prevTime = this.eventTime;
      this.isInProgress = this.listener.onZoomEvent(new ZoomEvent.Begin(this.eventTime, this.focusX, this.focusY));
    } 
    if (n == 2) {
      this.currentSpanX = f5;
      this.currentSpanY = f4;
      this.currentSpan = f3;
      if (this.isInProgress) {
        bool = this.listener.onZoomEvent(new ZoomEvent.Move(this.eventTime, this.focusX, this.focusY, getIncrementalScaleFactor()));
      } else {
        bool = true;
      } 
      if (bool) {
        this.previousSpanX = this.currentSpanX;
        this.previousSpanY = this.currentSpanY;
        this.previousSpan = this.currentSpan;
        this.prevTime = this.eventTime;
      } 
    } 
    return true;
  }
  
  public final void setQuickZoomEnabled(boolean paramBoolean) {
    this.isQuickZoomEnabled = paramBoolean;
  }
  
  public final void setStylusZoomEnabled(boolean paramBoolean) {
    this.isStylusZoomEnabled = paramBoolean;
  }
  
  @Metadata(d1 = {"\000\032\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\004\n\002\020\007\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000R\016\020\006\032\0020\004XT¢\006\002\n\000R\016\020\007\032\0020\004XT¢\006\002\n\000R\016\020\b\032\0020\tXT¢\006\002\n\000¨\006\n"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$Companion;", "", "()V", "ANCHORED_ZOOM_MODE_DOUBLE_TAP", "", "ANCHORED_ZOOM_MODE_NONE", "ANCHORED_ZOOM_MODE_STYLUS", "DEFAULT_MIN_SPAN", "SCALE_FACTOR", "", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
  
  @Metadata(d1 = {"\000\026\n\002\030\002\n\002\020\000\n\000\n\002\020\013\n\000\n\002\030\002\n\000\bæ\001\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H'¨\006\006"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;", "", "onZoomEvent", "", "zoomEvent", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static interface OnZoomGestureListener {
    boolean onZoomEvent(ZoomGestureDetector.ZoomEvent param1ZoomEvent);
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\020\000\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\013\b&\030\0002\0020\001:\003\r\016\017B%\b\002\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005¢\006\002\020\007R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\b\020\tR\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\n\020\013R\021\020\006\032\0020\005¢\006\b\n\000\032\004\b\f\020\013¨\006\020"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "", "eventTime", "", "focusX", "", "focusY", "(JII)V", "getEventTime", "()J", "getFocusX", "()I", "getFocusY", "Begin", "End", "Move", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static abstract class ZoomEvent {
    private final long eventTime;
    
    private final int focusX;
    
    private final int focusY;
    
    private ZoomEvent(long param1Long, int param1Int1, int param1Int2) {
      this.eventTime = param1Long;
      this.focusX = param1Int1;
      this.focusY = param1Int2;
    }
    
    public final long getEventTime() {
      return this.eventTime;
    }
    
    public final int getFocusX() {
      return this.focusX;
    }
    
    public final int getFocusY() {
      return this.focusY;
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\003\030\0002\0020\001B#\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005¢\006\002\020\007¨\006\b"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Begin;", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "eventTime", "", "focusX", "", "focusY", "(JII)V", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Begin extends ZoomEvent {
      public Begin(long param2Long, int param2Int1, int param2Int2) {
        super(param2Long, param2Int1, param2Int2, null);
      }
    }
    
    @Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\002\n\002\020\007\n\002\b\004\030\0002\0020\001B-\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005\022\b\b\001\020\007\032\0020\b¢\006\002\020\tR\021\020\007\032\0020\b¢\006\b\n\000\032\004\b\n\020\013¨\006\f"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "eventTime", "", "focusX", "", "focusY", "incrementalScaleFactor", "", "(JIIF)V", "getIncrementalScaleFactor", "()F", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class End extends ZoomEvent {
      private final float incrementalScaleFactor;
      
      public End(long param2Long, int param2Int1, int param2Int2, float param2Float) {
        super(param2Long, param2Int1, param2Int2, null);
        this.incrementalScaleFactor = param2Float;
      }
      
      public final float getIncrementalScaleFactor() {
        return this.incrementalScaleFactor;
      }
    }
    
    @Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\002\n\002\020\007\n\002\b\004\030\0002\0020\001B-\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005\022\b\b\001\020\007\032\0020\b¢\006\002\020\tR\021\020\007\032\0020\b¢\006\b\n\000\032\004\b\n\020\013¨\006\f"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "eventTime", "", "focusX", "", "focusY", "incrementalScaleFactor", "", "(JIIF)V", "getIncrementalScaleFactor", "()F", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Move extends ZoomEvent {
      private final float incrementalScaleFactor;
      
      public Move(long param2Long, int param2Int1, int param2Int2, float param2Float) {
        super(param2Long, param2Int1, param2Int2, null);
        this.incrementalScaleFactor = param2Float;
      }
      
      public final float getIncrementalScaleFactor() {
        return this.incrementalScaleFactor;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\003\030\0002\0020\001B#\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005¢\006\002\020\007¨\006\b"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Begin;", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "eventTime", "", "focusX", "", "focusY", "(JII)V", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Begin extends ZoomEvent {
    public Begin(long param1Long, int param1Int1, int param1Int2) {
      super(param1Long, param1Int1, param1Int2, null);
    }
  }
  
  @Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\002\n\002\020\007\n\002\b\004\030\0002\0020\001B-\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005\022\b\b\001\020\007\032\0020\b¢\006\002\020\tR\021\020\007\032\0020\b¢\006\b\n\000\032\004\b\n\020\013¨\006\f"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$End;", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "eventTime", "", "focusX", "", "focusY", "incrementalScaleFactor", "", "(JIIF)V", "getIncrementalScaleFactor", "()F", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class End extends ZoomEvent {
    private final float incrementalScaleFactor;
    
    public End(long param1Long, int param1Int1, int param1Int2, float param1Float) {
      super(param1Long, param1Int1, param1Int2, null);
      this.incrementalScaleFactor = param1Float;
    }
    
    public final float getIncrementalScaleFactor() {
      return this.incrementalScaleFactor;
    }
  }
  
  @Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\000\n\002\020\t\n\000\n\002\020\b\n\002\b\002\n\002\020\007\n\002\b\004\030\0002\0020\001B-\022\b\b\001\020\002\032\0020\003\022\b\b\001\020\004\032\0020\005\022\b\b\001\020\006\032\0020\005\022\b\b\001\020\007\032\0020\b¢\006\002\020\tR\021\020\007\032\0020\b¢\006\b\n\000\032\004\b\n\020\013¨\006\f"}, d2 = {"Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;", "Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;", "eventTime", "", "focusX", "", "focusY", "incrementalScaleFactor", "", "(JIIF)V", "getIncrementalScaleFactor", "()F", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class Move extends ZoomEvent {
    private final float incrementalScaleFactor;
    
    public Move(long param1Long, int param1Int1, int param1Int2, float param1Float) {
      super(param1Long, param1Int1, param1Int2, null);
      this.incrementalScaleFactor = param1Float;
    }
    
    public final float getIncrementalScaleFactor() {
      return this.incrementalScaleFactor;
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026¨\006\006"}, d2 = {"com/king/camera/scan/internal/ZoomGestureDetector$gestureDetector$1", "Landroid/view/GestureDetector$SimpleOnGestureListener;", "onDoubleTap", "", "e", "Landroid/view/MotionEvent;", "camera-scan_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
  public static final class ZoomGestureDetector$gestureDetector$1 extends GestureDetector.SimpleOnGestureListener {
    final ZoomGestureDetector this$0;
    
    public boolean onDoubleTap(MotionEvent param1MotionEvent) {
      Intrinsics.checkNotNullParameter(param1MotionEvent, "e");
      ZoomGestureDetector.this.anchoredZoomStartX = param1MotionEvent.getX();
      ZoomGestureDetector.this.anchoredZoomStartY = param1MotionEvent.getY();
      ZoomGestureDetector.this.anchoredZoomMode = 1;
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\internal\ZoomGestureDetector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */