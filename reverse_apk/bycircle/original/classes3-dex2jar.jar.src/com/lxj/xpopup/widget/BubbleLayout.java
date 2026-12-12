package com.lxj.xpopup.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Xfermode;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import com.lxj.xpopup.util.XPopupUtils;

public class BubbleLayout extends FrameLayout {
  public int arrowOffset = 0;
  
  boolean isLookPositionCenter;
  
  private int mArrowDownLeftRadius;
  
  private int mArrowDownRightRadius;
  
  private int mArrowTopLeftRadius;
  
  private int mArrowTopRightRadius;
  
  private int mBottom;
  
  private int mBubbleBgRes = -1;
  
  private int mBubbleBorderColor = -16777216;
  
  private Paint mBubbleBorderPaint = new Paint(5);
  
  private int mBubbleBorderSize = 0;
  
  private int mBubbleColor;
  
  private Bitmap mBubbleImageBg = null;
  
  private Paint mBubbleImageBgBeforePaint = new Paint(5);
  
  private RectF mBubbleImageBgDstRectF = new RectF();
  
  private Paint mBubbleImageBgPaint = new Paint(5);
  
  private Rect mBubbleImageBgSrcRect = new Rect();
  
  private int mBubblePadding;
  
  private int mBubbleRadius;
  
  private int mHeight;
  
  private int mLDR = -1;
  
  private int mLTR;
  
  private int mLeft;
  
  private Look mLook;
  
  public int mLookLength;
  
  public int mLookPosition;
  
  public int mLookWidth;
  
  private Paint mPaint;
  
  private Path mPath;
  
  private int mRDR;
  
  private int mRTR;
  
  private int mRight;
  
  private int mShadowColor;
  
  private int mShadowRadius;
  
  private int mShadowX;
  
  private int mShadowY;
  
  private int mTop;
  
  private int mWidth;
  
  public BubbleLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BubbleLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public BubbleLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    setLayerType(1, null);
    setWillNotDraw(false);
    initAttr();
    Paint paint = new Paint(5);
    this.mPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    this.mPath = new Path();
    this.mBubbleImageBgPaint.setXfermode((Xfermode)new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
  }
  
  private void initAttr() {
    this.mLook = Look.BOTTOM;
    this.mLookPosition = 0;
    this.mLookWidth = XPopupUtils.dp2px(getContext(), 10.0F);
    this.mLookLength = XPopupUtils.dp2px(getContext(), 9.0F);
    this.mShadowX = 0;
    this.mShadowY = 0;
    this.mBubbleRadius = XPopupUtils.dp2px(getContext(), 8.0F);
    this.mLTR = -1;
    this.mRTR = -1;
    this.mRDR = -1;
    this.mLDR = -1;
    this.mArrowTopLeftRadius = XPopupUtils.dp2px(getContext(), 1.0F);
    this.mArrowTopRightRadius = XPopupUtils.dp2px(getContext(), 1.0F);
    this.mArrowDownLeftRadius = XPopupUtils.dp2px(getContext(), 1.0F);
    this.mArrowDownRightRadius = XPopupUtils.dp2px(getContext(), 1.0F);
    this.mBubblePadding = XPopupUtils.dp2px(getContext(), 0.0F);
    this.mShadowColor = -12303292;
    this.mBubbleColor = Color.parseColor("#3b3c3d");
    this.mBubbleBorderColor = 0;
    this.mBubbleBorderSize = 0;
  }
  
  private void initData() {
    initPadding();
    if (this.isLookPositionCenter) {
      int i1;
      if (this.mLook == Look.LEFT || this.mLook == Look.RIGHT) {
        j = this.mHeight / 2;
        i1 = this.mLookLength;
      } else {
        j = this.mWidth / 2;
        i1 = this.mLookWidth;
      } 
      this.mLookPosition = j - i1 / 2;
    } 
    this.mLookPosition += this.arrowOffset;
    this.mPaint.setShadowLayer(this.mShadowRadius, this.mShadowX, this.mShadowY, this.mShadowColor);
    this.mBubbleBorderPaint.setColor(this.mBubbleBorderColor);
    this.mBubbleBorderPaint.setStrokeWidth(this.mBubbleBorderSize);
    this.mBubbleBorderPaint.setStyle(Paint.Style.STROKE);
    int m = this.mShadowRadius;
    int i = this.mShadowX;
    int k = 0;
    if (i < 0) {
      i = -i;
    } else {
      i = 0;
    } 
    if (this.mLook == Look.LEFT) {
      j = this.mLookLength;
    } else {
      j = 0;
    } 
    this.mLeft = m + i + j;
    m = this.mShadowRadius;
    i = this.mShadowY;
    if (i < 0) {
      i = -i;
    } else {
      i = 0;
    } 
    if (this.mLook == Look.TOP) {
      j = this.mLookLength;
    } else {
      j = 0;
    } 
    this.mTop = m + i + j;
    m = this.mWidth;
    int n = this.mShadowRadius;
    i = this.mShadowX;
    if (i > 0) {
      i = -i;
    } else {
      i = 0;
    } 
    if (this.mLook == Look.RIGHT) {
      j = this.mLookLength;
    } else {
      j = 0;
    } 
    this.mRight = m - n + i - j;
    n = this.mHeight;
    m = this.mShadowRadius;
    i = this.mShadowY;
    if (i > 0) {
      i = -i;
    } else {
      i = 0;
    } 
    int j = k;
    if (this.mLook == Look.BOTTOM)
      j = this.mLookLength; 
    this.mBottom = n - m + i - j;
    this.mPaint.setColor(this.mBubbleColor);
    this.mPath.reset();
    j = this.mLookPosition;
    k = this.mLookLength;
    m = this.mBottom;
    i = j;
    if (k + j > m)
      i = m - this.mLookWidth; 
    k = Math.max(i, this.mShadowRadius);
    j = this.mLookPosition;
    m = this.mLookLength;
    n = this.mRight;
    i = j;
    if (m + j > n)
      i = n - this.mLookWidth; 
    i = Math.max(i, this.mShadowRadius);
    j = null.$SwitchMap$com$lxj$xpopup$widget$BubbleLayout$Look[this.mLook.ordinal()];
    if (j != 1) {
      if (j != 2) {
        if (j != 3) {
          if (j == 4) {
            i = getRTR();
            j = this.mArrowDownLeftRadius;
            if (k >= i + j) {
              this.mPath.moveTo(this.mRight, (k - j));
              Path path1 = this.mPath;
              m = this.mArrowDownLeftRadius;
              float f2 = m;
              i = this.mLookLength;
              float f1 = i;
              j = this.mLookWidth;
              path1.rCubicTo(0.0F, f2, f1, j / 2.0F - this.mArrowTopLeftRadius + m, i, j / 2.0F + m);
            } else {
              this.mPath.moveTo((this.mRight + this.mLookLength), k + this.mLookWidth / 2.0F);
            } 
            m = this.mLookWidth;
            n = this.mBottom;
            j = getRDR();
            i = this.mArrowDownRightRadius;
            if (m + k < n - j - i) {
              Path path1 = this.mPath;
              float f2 = this.mArrowTopRightRadius;
              j = this.mLookLength;
              float f1 = -j;
              m = this.mLookWidth;
              path1.rCubicTo(0.0F, f2, f1, m / 2.0F, -j, m / 2.0F + i);
              this.mPath.lineTo(this.mRight, (this.mBottom - getRDR()));
            } 
            Path path = this.mPath;
            i = this.mRight;
            path.quadTo(i, this.mBottom, (i - getRDR()), this.mBottom);
            this.mPath.lineTo((this.mLeft + getLDR()), this.mBottom);
            path = this.mPath;
            j = this.mLeft;
            float f = j;
            i = this.mBottom;
            path.quadTo(f, i, j, (i - getLDR()));
            this.mPath.lineTo(this.mLeft, (this.mTop + getLTR()));
            path = this.mPath;
            i = this.mLeft;
            path.quadTo(i, this.mTop, (i + getLTR()), this.mTop);
            this.mPath.lineTo((this.mRight - getRTR()), this.mTop);
            if (k >= getRTR() + this.mArrowDownLeftRadius) {
              path = this.mPath;
              i = this.mRight;
              f = i;
              j = this.mTop;
              path.quadTo(f, j, i, (j + getRTR()));
            } else {
              path = this.mPath;
              i = this.mRight;
              path.quadTo(i, this.mTop, (i + this.mLookLength), k + this.mLookWidth / 2.0F);
            } 
          } 
        } else {
          i = getLTR();
          j = this.mArrowDownRightRadius;
          if (k >= i + j) {
            this.mPath.moveTo(this.mLeft, (k - j));
            Path path1 = this.mPath;
            i = this.mArrowDownRightRadius;
            float f1 = i;
            j = this.mLookLength;
            float f2 = -j;
            m = this.mLookWidth;
            path1.rCubicTo(0.0F, f1, f2, m / 2.0F - this.mArrowTopRightRadius + i, -j, m / 2.0F + i);
          } else {
            this.mPath.moveTo((this.mLeft - this.mLookLength), k + this.mLookWidth / 2.0F);
          } 
          m = this.mLookWidth;
          n = this.mBottom;
          j = getLDR();
          i = this.mArrowDownLeftRadius;
          if (m + k < n - j - i) {
            Path path1 = this.mPath;
            float f2 = this.mArrowTopLeftRadius;
            m = this.mLookLength;
            float f1 = m;
            j = this.mLookWidth;
            path1.rCubicTo(0.0F, f2, f1, j / 2.0F, m, j / 2.0F + i);
            this.mPath.lineTo(this.mLeft, (this.mBottom - getLDR()));
          } 
          Path path = this.mPath;
          i = this.mLeft;
          path.quadTo(i, this.mBottom, (i + getLDR()), this.mBottom);
          this.mPath.lineTo((this.mRight - getRDR()), this.mBottom);
          path = this.mPath;
          i = this.mRight;
          float f = i;
          j = this.mBottom;
          path.quadTo(f, j, i, (j - getRDR()));
          this.mPath.lineTo(this.mRight, (this.mTop + getRTR()));
          path = this.mPath;
          i = this.mRight;
          path.quadTo(i, this.mTop, (i - getRTR()), this.mTop);
          this.mPath.lineTo((this.mLeft + getLTR()), this.mTop);
          if (k >= getLTR() + this.mArrowDownRightRadius) {
            path = this.mPath;
            j = this.mLeft;
            f = j;
            i = this.mTop;
            path.quadTo(f, i, j, (i + getLTR()));
          } else {
            path = this.mPath;
            i = this.mLeft;
            path.quadTo(i, this.mTop, (i - this.mLookLength), k + this.mLookWidth / 2.0F);
          } 
        } 
      } else {
        j = getLTR();
        k = this.mArrowDownLeftRadius;
        if (i >= j + k) {
          this.mPath.moveTo((i - k), this.mTop);
          Path path1 = this.mPath;
          k = this.mArrowDownLeftRadius;
          float f1 = k;
          m = this.mLookWidth;
          float f3 = m / 2.0F;
          float f4 = this.mArrowTopLeftRadius;
          float f2 = k;
          j = this.mLookLength;
          path1.rCubicTo(f1, 0.0F, f3 - f4 + f2, -j, m / 2.0F + k, -j);
        } else {
          this.mPath.moveTo(i + this.mLookWidth / 2.0F, (this.mTop - this.mLookLength));
        } 
        m = this.mLookWidth;
        n = this.mRight;
        k = getRTR();
        j = this.mArrowDownRightRadius;
        if (m + i < n - k - j) {
          Path path1 = this.mPath;
          float f1 = this.mArrowTopRightRadius;
          k = this.mLookWidth;
          float f2 = k / 2.0F;
          m = this.mLookLength;
          path1.rCubicTo(f1, 0.0F, f2, m, k / 2.0F + j, m);
          this.mPath.lineTo((this.mRight - getRTR()), this.mTop);
        } 
        Path path = this.mPath;
        k = this.mRight;
        float f = k;
        j = this.mTop;
        path.quadTo(f, j, k, (j + getRTR()));
        this.mPath.lineTo(this.mRight, (this.mBottom - getRDR()));
        path = this.mPath;
        j = this.mRight;
        path.quadTo(j, this.mBottom, (j - getRDR()), this.mBottom);
        this.mPath.lineTo((this.mLeft + getLDR()), this.mBottom);
        path = this.mPath;
        k = this.mLeft;
        f = k;
        j = this.mBottom;
        path.quadTo(f, j, k, (j - getLDR()));
        this.mPath.lineTo(this.mLeft, (this.mTop + getLTR()));
        if (i >= getLTR() + this.mArrowDownLeftRadius) {
          path = this.mPath;
          i = this.mLeft;
          path.quadTo(i, this.mTop, (i + getLTR()), this.mTop);
        } else {
          path = this.mPath;
          f = this.mLeft;
          j = this.mTop;
          path.quadTo(f, j, i + this.mLookWidth / 2.0F, (j - this.mLookLength));
        } 
      } 
    } else {
      j = getLDR();
      k = this.mArrowDownRightRadius;
      if (i >= j + k) {
        this.mPath.moveTo((i - k), this.mBottom);
        Path path1 = this.mPath;
        j = this.mArrowDownRightRadius;
        float f1 = j;
        m = this.mLookWidth;
        float f4 = m / 2.0F;
        float f2 = this.mArrowTopRightRadius;
        float f3 = j;
        k = this.mLookLength;
        path1.rCubicTo(f1, 0.0F, f4 - f2 + f3, k, m / 2.0F + j, k);
      } else {
        this.mPath.moveTo(i + this.mLookWidth / 2.0F, (this.mBottom + this.mLookLength));
      } 
      n = this.mLookWidth;
      m = this.mRight;
      k = getRDR();
      j = this.mArrowDownLeftRadius;
      if (n + i < m - k - j) {
        Path path1 = this.mPath;
        float f2 = this.mArrowTopLeftRadius;
        m = this.mLookWidth;
        float f1 = m / 2.0F;
        k = this.mLookLength;
        path1.rCubicTo(f2, 0.0F, f1, -k, m / 2.0F + j, -k);
        this.mPath.lineTo((this.mRight - getRDR()), this.mBottom);
      } 
      Path path = this.mPath;
      j = this.mRight;
      float f = j;
      k = this.mBottom;
      path.quadTo(f, k, j, (k - getRDR()));
      this.mPath.lineTo(this.mRight, (this.mTop + getRTR()));
      path = this.mPath;
      j = this.mRight;
      path.quadTo(j, this.mTop, (j - getRTR()), this.mTop);
      this.mPath.lineTo((this.mLeft + getLTR()), this.mTop);
      path = this.mPath;
      j = this.mLeft;
      f = j;
      k = this.mTop;
      path.quadTo(f, k, j, (k + getLTR()));
      this.mPath.lineTo(this.mLeft, (this.mBottom - getLDR()));
      if (i >= getLDR() + this.mArrowDownRightRadius) {
        path = this.mPath;
        i = this.mLeft;
        path.quadTo(i, this.mBottom, (i + getLDR()), this.mBottom);
      } else {
        path = this.mPath;
        f = this.mLeft;
        j = this.mBottom;
        path.quadTo(f, j, i + this.mLookWidth / 2.0F, (j + this.mLookLength));
      } 
    } 
    this.mPath.close();
  }
  
  public int getArrowDownLeftRadius() {
    return this.mArrowDownLeftRadius;
  }
  
  public int getArrowDownRightRadius() {
    return this.mArrowDownRightRadius;
  }
  
  public int getArrowTopLeftRadius() {
    return this.mArrowTopLeftRadius;
  }
  
  public int getArrowTopRightRadius() {
    return this.mArrowTopRightRadius;
  }
  
  public int getBubbleColor() {
    return this.mBubbleColor;
  }
  
  public int getBubbleRadius() {
    return this.mBubbleRadius;
  }
  
  public int getLDR() {
    int j = this.mLDR;
    int i = j;
    if (j == -1)
      i = this.mBubbleRadius; 
    return i;
  }
  
  public int getLTR() {
    int j = this.mLTR;
    int i = j;
    if (j == -1)
      i = this.mBubbleRadius; 
    return i;
  }
  
  public Look getLook() {
    return this.mLook;
  }
  
  public int getLookLength() {
    return this.mLookLength;
  }
  
  public int getLookPosition() {
    return this.mLookPosition;
  }
  
  public int getLookWidth() {
    return this.mLookWidth;
  }
  
  public Paint getPaint() {
    return this.mPaint;
  }
  
  public Path getPath() {
    return this.mPath;
  }
  
  public int getRDR() {
    int j = this.mRDR;
    int i = j;
    if (j == -1)
      i = this.mBubbleRadius; 
    return i;
  }
  
  public int getRTR() {
    int j = this.mRTR;
    int i = j;
    if (j == -1)
      i = this.mBubbleRadius; 
    return i;
  }
  
  public int getShadowColor() {
    return this.mShadowColor;
  }
  
  public int getShadowRadius() {
    return this.mShadowRadius;
  }
  
  public int getShadowX() {
    return this.mShadowX;
  }
  
  public int getShadowY() {
    return this.mShadowY;
  }
  
  public void initPadding() {
    int i = this.mBubblePadding + this.mShadowRadius;
    int j = null.$SwitchMap$com$lxj$xpopup$widget$BubbleLayout$Look[this.mLook.ordinal()];
    if (j != 1) {
      if (j != 2) {
        if (j != 3) {
          if (j == 4)
            setPadding(i, i, this.mLookLength + i + this.mShadowX, this.mShadowY + i); 
        } else {
          setPadding(this.mLookLength + i, i, this.mShadowX + i, this.mShadowY + i);
        } 
      } else {
        setPadding(i, this.mLookLength + i, this.mShadowX + i, this.mShadowY + i);
      } 
    } else {
      setPadding(i, i, this.mShadowX + i, this.mLookLength + i + this.mShadowY);
    } 
  }
  
  public void invalidate() {
    initData();
    super.invalidate();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    paramCanvas.drawPath(this.mPath, this.mPaint);
    if (this.mBubbleImageBg != null) {
      this.mPath.computeBounds(this.mBubbleImageBgDstRectF, true);
      int i = paramCanvas.saveLayer(this.mBubbleImageBgDstRectF, null, 31);
      paramCanvas.drawPath(this.mPath, this.mBubbleImageBgBeforePaint);
      float f = this.mBubbleImageBgDstRectF.width() / this.mBubbleImageBgDstRectF.height();
      if (f > this.mBubbleImageBg.getWidth() * 1.0F / this.mBubbleImageBg.getHeight()) {
        int k = (int)((this.mBubbleImageBg.getHeight() - this.mBubbleImageBg.getWidth() / f) / 2.0F);
        int j = (int)(this.mBubbleImageBg.getWidth() / f);
        this.mBubbleImageBgSrcRect.set(0, k, this.mBubbleImageBg.getWidth(), j + k);
      } else {
        int k = (int)((this.mBubbleImageBg.getWidth() - this.mBubbleImageBg.getHeight() * f) / 2.0F);
        int j = (int)(this.mBubbleImageBg.getHeight() * f);
        this.mBubbleImageBgSrcRect.set(k, 0, j + k, this.mBubbleImageBg.getHeight());
      } 
      paramCanvas.drawBitmap(this.mBubbleImageBg, this.mBubbleImageBgSrcRect, this.mBubbleImageBgDstRectF, this.mBubbleImageBgPaint);
      paramCanvas.restoreToCount(i);
    } 
    if (this.mBubbleBorderSize != 0)
      paramCanvas.drawPath(this.mPath, this.mBubbleBorderPaint); 
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    Bundle bundle;
    if (paramParcelable instanceof Bundle) {
      bundle = (Bundle)paramParcelable;
      this.mLookPosition = bundle.getInt("mLookPosition");
      this.mLookWidth = bundle.getInt("mLookWidth");
      this.mLookLength = bundle.getInt("mLookLength");
      this.mShadowColor = bundle.getInt("mShadowColor");
      this.mShadowRadius = bundle.getInt("mShadowRadius");
      this.mShadowX = bundle.getInt("mShadowX");
      this.mShadowY = bundle.getInt("mShadowY");
      this.mBubbleRadius = bundle.getInt("mBubbleRadius");
      this.mLTR = bundle.getInt("mLTR");
      this.mRTR = bundle.getInt("mRTR");
      this.mRDR = bundle.getInt("mRDR");
      this.mLDR = bundle.getInt("mLDR");
      this.mBubblePadding = bundle.getInt("mBubblePadding");
      this.mArrowTopLeftRadius = bundle.getInt("mArrowTopLeftRadius");
      this.mArrowTopRightRadius = bundle.getInt("mArrowTopRightRadius");
      this.mArrowDownLeftRadius = bundle.getInt("mArrowDownLeftRadius");
      this.mArrowDownRightRadius = bundle.getInt("mArrowDownRightRadius");
      this.mWidth = bundle.getInt("mWidth");
      this.mHeight = bundle.getInt("mHeight");
      this.mLeft = bundle.getInt("mLeft");
      this.mTop = bundle.getInt("mTop");
      this.mRight = bundle.getInt("mRight");
      this.mBottom = bundle.getInt("mBottom");
      int i = bundle.getInt("mBubbleBgRes");
      this.mBubbleBgRes = i;
      if (i != -1)
        this.mBubbleImageBg = BitmapFactory.decodeResource(getResources(), this.mBubbleBgRes); 
      this.mBubbleBorderSize = bundle.getInt("mBubbleBorderSize");
      this.mBubbleBorderColor = bundle.getInt("mBubbleBorderColor");
      super.onRestoreInstanceState(bundle.getParcelable("instanceState"));
      return;
    } 
    super.onRestoreInstanceState((Parcelable)bundle);
  }
  
  public Parcelable onSaveInstanceState() {
    Bundle bundle = new Bundle();
    bundle.putParcelable("instanceState", super.onSaveInstanceState());
    bundle.putInt("mLookPosition", this.mLookPosition);
    bundle.putInt("mLookWidth", this.mLookWidth);
    bundle.putInt("mLookLength", this.mLookLength);
    bundle.putInt("mShadowColor", this.mShadowColor);
    bundle.putInt("mShadowRadius", this.mShadowRadius);
    bundle.putInt("mShadowX", this.mShadowX);
    bundle.putInt("mShadowY", this.mShadowY);
    bundle.putInt("mBubbleRadius", this.mBubbleRadius);
    bundle.putInt("mLTR", this.mLTR);
    bundle.putInt("mRTR", this.mRTR);
    bundle.putInt("mRDR", this.mRDR);
    bundle.putInt("mLDR", this.mLDR);
    bundle.putInt("mBubblePadding", this.mBubblePadding);
    bundle.putInt("mArrowTopLeftRadius", this.mArrowTopLeftRadius);
    bundle.putInt("mArrowTopRightRadius", this.mArrowTopRightRadius);
    bundle.putInt("mArrowDownLeftRadius", this.mArrowDownLeftRadius);
    bundle.putInt("mArrowDownRightRadius", this.mArrowDownRightRadius);
    bundle.putInt("mWidth", this.mWidth);
    bundle.putInt("mHeight", this.mHeight);
    bundle.putInt("mLeft", this.mLeft);
    bundle.putInt("mTop", this.mTop);
    bundle.putInt("mRight", this.mRight);
    bundle.putInt("mBottom", this.mBottom);
    bundle.putInt("mBubbleBgRes", this.mBubbleBgRes);
    bundle.putInt("mBubbleBorderColor", this.mBubbleBorderColor);
    bundle.putInt("mBubbleBorderSize", this.mBubbleBorderSize);
    return (Parcelable)bundle;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.mWidth = paramInt1;
    this.mHeight = paramInt2;
    initData();
  }
  
  public void postInvalidate() {
    initData();
    super.postInvalidate();
  }
  
  public void setArrowDownLeftRadius(int paramInt) {
    this.mArrowDownLeftRadius = paramInt;
  }
  
  public void setArrowDownRightRadius(int paramInt) {
    this.mArrowDownRightRadius = paramInt;
  }
  
  public void setArrowRadius(int paramInt) {
    setArrowDownLeftRadius(paramInt);
    setArrowDownRightRadius(paramInt);
    setArrowTopLeftRadius(paramInt);
    setArrowTopRightRadius(paramInt);
  }
  
  public void setArrowTopLeftRadius(int paramInt) {
    this.mArrowTopLeftRadius = paramInt;
  }
  
  public void setArrowTopRightRadius(int paramInt) {
    this.mArrowTopRightRadius = paramInt;
  }
  
  public void setBubbleBorderColor(int paramInt) {
    this.mBubbleBorderColor = paramInt;
  }
  
  public void setBubbleBorderSize(int paramInt) {
    this.mBubbleBorderSize = paramInt;
  }
  
  public void setBubbleColor(int paramInt) {
    this.mBubbleColor = paramInt;
  }
  
  public void setBubbleImageBg(Bitmap paramBitmap) {
    this.mBubbleImageBg = paramBitmap;
  }
  
  public void setBubbleImageBgRes(int paramInt) {
    this.mBubbleImageBg = BitmapFactory.decodeResource(getResources(), paramInt);
  }
  
  public void setBubblePadding(int paramInt) {
    this.mBubblePadding = paramInt;
  }
  
  public void setBubbleRadius(int paramInt) {
    this.mBubbleRadius = paramInt;
  }
  
  public void setLDR(int paramInt) {
    this.mLDR = paramInt;
  }
  
  public void setLTR(int paramInt) {
    this.mLTR = paramInt;
  }
  
  public void setLook(Look paramLook) {
    this.mLook = paramLook;
    initPadding();
  }
  
  public void setLookLength(int paramInt) {
    this.mLookLength = paramInt;
    initPadding();
  }
  
  public void setLookPosition(int paramInt) {
    this.mLookPosition = paramInt;
  }
  
  public void setLookPositionCenter(boolean paramBoolean) {
    this.isLookPositionCenter = paramBoolean;
  }
  
  public void setLookWidth(int paramInt) {
    this.mLookWidth = paramInt;
  }
  
  public void setRDR(int paramInt) {
    this.mRDR = paramInt;
  }
  
  public void setRTR(int paramInt) {
    this.mRTR = paramInt;
  }
  
  public void setShadowColor(int paramInt) {
    this.mShadowColor = paramInt;
  }
  
  public void setShadowRadius(int paramInt) {
    this.mShadowRadius = paramInt;
  }
  
  public void setShadowX(int paramInt) {
    this.mShadowX = paramInt;
  }
  
  public void setShadowY(int paramInt) {
    this.mShadowY = paramInt;
  }
  
  public enum Look {
    BOTTOM, LEFT, RIGHT, TOP;
    
    private static final Look[] $VALUES;
    
    int value;
    
    static {
      Look look1 = new Look("LEFT", 0, 1);
      LEFT = look1;
      Look look4 = new Look("TOP", 1, 2);
      TOP = look4;
      Look look3 = new Look("RIGHT", 2, 3);
      RIGHT = look3;
      Look look2 = new Look("BOTTOM", 3, 4);
      BOTTOM = look2;
      $VALUES = new Look[] { look1, look4, look3, look2 };
    }
    
    Look(int param1Int1) {
      this.value = param1Int1;
    }
    
    public static Look getType(int param1Int) {
      Look look = BOTTOM;
      if (param1Int != 1) {
        if (param1Int != 2) {
          if (param1Int == 3)
            look = RIGHT; 
        } else {
          look = TOP;
        } 
      } else {
        look = LEFT;
      } 
      return look;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\BubbleLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */