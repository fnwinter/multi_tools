package com.google.android.material.shape;

import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.PathShape;
import android.graphics.drawable.shapes.Shape;
import androidx.graphics.shapes.CornerRounding;
import androidx.graphics.shapes.RoundedPolygon;
import androidx.graphics.shapes.RoundedPolygonKt;
import androidx.graphics.shapes.ShapesKt;
import androidx.graphics.shapes.Shapes_androidKt;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

public final class MaterialShapes {
  public static final RoundedPolygon ARCH;
  
  public static final RoundedPolygon ARROW;
  
  public static final RoundedPolygon BOOM;
  
  public static final RoundedPolygon BUN;
  
  public static final RoundedPolygon BURST;
  
  public static final RoundedPolygon CIRCLE;
  
  public static final RoundedPolygon CLAM_SHELL;
  
  public static final RoundedPolygon CLOVER_4;
  
  public static final RoundedPolygon CLOVER_8;
  
  public static final RoundedPolygon COOKIE_12;
  
  public static final RoundedPolygon COOKIE_4;
  
  public static final RoundedPolygon COOKIE_6;
  
  public static final RoundedPolygon COOKIE_7;
  
  public static final RoundedPolygon COOKIE_9;
  
  private static final CornerRounding CORNER_ROUND_100;
  
  private static final CornerRounding CORNER_ROUND_15 = new CornerRounding(0.15F, 0.0F);
  
  private static final CornerRounding CORNER_ROUND_20 = new CornerRounding(0.2F, 0.0F);
  
  private static final CornerRounding CORNER_ROUND_30 = new CornerRounding(0.3F, 0.0F);
  
  private static final CornerRounding CORNER_ROUND_50 = new CornerRounding(0.5F, 0.0F);
  
  public static final RoundedPolygon DIAMOND;
  
  public static final RoundedPolygon FAN;
  
  public static final RoundedPolygon FLOWER;
  
  public static final RoundedPolygon GEM;
  
  public static final RoundedPolygon GHOSTISH;
  
  public static final RoundedPolygon HEART;
  
  public static final RoundedPolygon OVAL;
  
  public static final RoundedPolygon PENTAGON;
  
  public static final RoundedPolygon PILL;
  
  public static final RoundedPolygon PIXEL_CIRCLE;
  
  public static final RoundedPolygon PIXEL_TRIANGLE;
  
  public static final RoundedPolygon PUFFY;
  
  public static final RoundedPolygon PUFFY_DIAMOND;
  
  public static final RoundedPolygon SEMI_CIRCLE;
  
  public static final RoundedPolygon SLANTED_SQUARE;
  
  public static final RoundedPolygon SOFT_BOOM;
  
  public static final RoundedPolygon SOFT_BURST;
  
  public static final RoundedPolygon SQUARE;
  
  public static final RoundedPolygon SUNNY;
  
  public static final RoundedPolygon TRIANGLE;
  
  public static final RoundedPolygon VERY_SUNNY;
  
  static {
    CORNER_ROUND_100 = new CornerRounding(1.0F, 0.0F);
    CIRCLE = normalize(getCircle(), true);
    SQUARE = normalize(getSquare(), true);
    SLANTED_SQUARE = normalize(getSlantedSquare(), true);
    ARCH = normalize(getArch(), true);
    FAN = normalize(getFan(), true);
    ARROW = normalize(getArrow(), true);
    SEMI_CIRCLE = normalize(getSemiCircle(), true);
    OVAL = normalize(getOval(-45.0F), true);
    PILL = normalize(getPill(), true);
    TRIANGLE = normalize(getTriangle(-90.0F), true);
    DIAMOND = normalize(getDiamond(), true);
    CLAM_SHELL = normalize(getClamShell(), true);
    PENTAGON = normalize(getPentagon(), true);
    GEM = normalize(getGem(-90.0F), true);
    SUNNY = normalize(getSunny(), true);
    VERY_SUNNY = normalize(getVerySunny(), true);
    COOKIE_4 = normalize(getCookie4(), true);
    COOKIE_6 = normalize(getCookie6(), true);
    COOKIE_7 = normalize(getCookie7(), true);
    COOKIE_9 = normalize(getCookie9(), true);
    COOKIE_12 = normalize(getCookie12(), true);
    GHOSTISH = normalize(getGhostish(), true);
    CLOVER_4 = normalize(getClover4(), true);
    CLOVER_8 = normalize(getClover8(), true);
    BURST = normalize(getBurst(), true);
    SOFT_BURST = normalize(getSoftBurst(), true);
    BOOM = normalize(getBoom(), true);
    SOFT_BOOM = normalize(getSoftBoom(), true);
    FLOWER = normalize(getFlower(), true);
    PUFFY = normalize(getPuffy(), true);
    PUFFY_DIAMOND = normalize(getPuffyDiamond(), true);
    PIXEL_CIRCLE = normalize(getPixelCircle(), true);
    PIXEL_TRIANGLE = normalize(getPixelTriangle(), true);
    BUN = normalize(getBun(), true);
    HEART = normalize(getHeart(), true);
  }
  
  static Matrix createRotationMatrix(float paramFloat) {
    Matrix matrix = new Matrix();
    matrix.setRotate(paramFloat);
    return matrix;
  }
  
  static Matrix createScaleMatrix(float paramFloat1, float paramFloat2) {
    Matrix matrix = new Matrix();
    matrix.setScale(paramFloat1, paramFloat2);
    return matrix;
  }
  
  public static ShapeDrawable createShapeDrawable(RoundedPolygon paramRoundedPolygon) {
    return new ShapeDrawable((Shape)new PathShape(Shapes_androidKt.toPath(paramRoundedPolygon), 1.0F, 1.0F));
  }
  
  static Matrix createSkewMatrix(float paramFloat1, float paramFloat2) {
    Matrix matrix = new Matrix();
    matrix.setSkew(paramFloat1, paramFloat2);
    return matrix;
  }
  
  private static RoundedPolygon customPolygon(List<VertexAndRounding> paramList, int paramInt, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    repeatAroundCenter(paramList, arrayList, paramInt, paramFloat1, paramFloat2, paramBoolean);
    float[] arrayOfFloat = toVerticesXyArray(arrayList);
    List<CornerRounding> list = toRoundingsList(arrayList);
    return RoundedPolygonKt.RoundedPolygon(arrayOfFloat, CornerRounding.Unrounded, list, paramFloat1, paramFloat2);
  }
  
  private static RoundedPolygon getArch() {
    CornerRounding cornerRounding2 = CornerRounding.Unrounded;
    CornerRounding cornerRounding3 = CORNER_ROUND_100;
    CornerRounding cornerRounding1 = CORNER_ROUND_20;
    return Shapes_androidKt.transformed(RoundedPolygonKt.RoundedPolygon(4, 1.0F, 0.0F, 0.0F, cornerRounding2, Arrays.asList(new CornerRounding[] { cornerRounding3, cornerRounding3, cornerRounding1, cornerRounding1 })), createRotationMatrix(-135.0F));
  }
  
  private static RoundedPolygon getArrow() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.892F), new CornerRounding(0.313F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(-0.216F, 1.05F), new CornerRounding(0.207F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.499F, -0.16F), new CornerRounding(0.215F, 1.0F)));
    arrayList.add(new VertexAndRounding(new PointF(1.225F, 1.06F), new CornerRounding(0.211F, 0.0F)));
    return customPolygon(arrayList, 1, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getBoom() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.457F, 0.296F), new CornerRounding(0.007F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.5F, -0.051F), new CornerRounding(0.007F, 0.0F)));
    return customPolygon(arrayList, 15, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getBun() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.796F, 0.5F)));
    PointF pointF = new PointF(0.853F, 0.518F);
    CornerRounding cornerRounding = CORNER_ROUND_100;
    arrayList.add(new VertexAndRounding(pointF, cornerRounding));
    arrayList.add(new VertexAndRounding(new PointF(0.992F, 0.631F), cornerRounding));
    arrayList.add(new VertexAndRounding(new PointF(0.968F, 1.0F), cornerRounding));
    return customPolygon(arrayList, 2, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getBurst() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, -0.006F), new CornerRounding(0.006F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.592F, 0.158F), new CornerRounding(0.006F, 0.0F)));
    return customPolygon(arrayList, 12, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getCircle() {
    return ShapesKt.circle(RoundedPolygon.Companion, 10);
  }
  
  private static RoundedPolygon getClamShell() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.171F, 0.841F), new CornerRounding(0.159F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(-0.02F, 0.5F), new CornerRounding(0.14F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.17F, 0.159F), new CornerRounding(0.159F, 0.0F)));
    return customPolygon(arrayList, 2, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getClover4() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.074F)));
    arrayList.add(new VertexAndRounding(new PointF(0.725F, -0.099F), new CornerRounding(0.476F, 0.0F)));
    return customPolygon(arrayList, 4, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getClover8() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.036F)));
    arrayList.add(new VertexAndRounding(new PointF(0.758F, -0.101F), new CornerRounding(0.209F, 0.0F)));
    return customPolygon(arrayList, 8, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getCookie12() {
    return Shapes_androidKt.transformed(ShapesKt.star(RoundedPolygon.Companion, 12, 1.0F, 0.8F, CORNER_ROUND_50), createRotationMatrix(-90.0F));
  }
  
  private static RoundedPolygon getCookie4() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(1.237F, 1.236F), new CornerRounding(0.258F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.918F), new CornerRounding(0.233F, 0.0F)));
    return customPolygon(arrayList, 4, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getCookie6() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.723F, 0.884F), new CornerRounding(0.394F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 1.099F), new CornerRounding(0.398F, 0.0F)));
    return customPolygon(arrayList, 6, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getCookie7() {
    return Shapes_androidKt.transformed(ShapesKt.star(RoundedPolygon.Companion, 7, 1.0F, 0.75F, CORNER_ROUND_50), createRotationMatrix(-90.0F));
  }
  
  private static RoundedPolygon getCookie9() {
    return Shapes_androidKt.transformed(ShapesKt.star(RoundedPolygon.Companion, 9, 1.0F, 0.8F, CORNER_ROUND_50), createRotationMatrix(-90.0F));
  }
  
  private static RoundedPolygon getDiamond() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 1.096F), new CornerRounding(0.151F, 0.524F)));
    arrayList.add(new VertexAndRounding(new PointF(0.04F, 0.5F), new CornerRounding(0.159F, 0.0F)));
    return customPolygon(arrayList, 2, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getFan() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(1.0F, 1.0F), new CornerRounding(0.148F, 0.417F)));
    arrayList.add(new VertexAndRounding(new PointF(0.0F, 1.0F), new CornerRounding(0.151F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.0F, 0.0F), new CornerRounding(0.148F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.978F, 0.02F), new CornerRounding(0.803F, 0.0F)));
    return customPolygon(arrayList, 1, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getFlower() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.37F, 0.187F)));
    arrayList.add(new VertexAndRounding(new PointF(0.416F, 0.049F), new CornerRounding(0.381F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.479F, 0.0F), new CornerRounding(0.095F, 0.0F)));
    return customPolygon(arrayList, 8, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getGem() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.499F, 1.023F), new CornerRounding(0.241F, 0.778F)));
    arrayList.add(new VertexAndRounding(new PointF(-0.005F, 0.792F), new CornerRounding(0.208F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.073F, 0.258F), new CornerRounding(0.228F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.433F, 0.0F), new CornerRounding(0.491F, 0.0F)));
    return customPolygon(arrayList, 1, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getGem(float paramFloat) {
    return Shapes_androidKt.transformed(getGem(), createRotationMatrix(paramFloat));
  }
  
  private static RoundedPolygon getGhostish() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    PointF pointF = new PointF(0.5F, 0.0F);
    CornerRounding cornerRounding = CORNER_ROUND_100;
    arrayList.add(new VertexAndRounding(pointF, cornerRounding));
    arrayList.add(new VertexAndRounding(new PointF(1.0F, 0.0F), cornerRounding));
    arrayList.add(new VertexAndRounding(new PointF(1.0F, 1.14F), new CornerRounding(0.254F, 0.106F)));
    arrayList.add(new VertexAndRounding(new PointF(0.575F, 0.906F), new CornerRounding(0.253F, 0.0F)));
    return customPolygon(arrayList, 1, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getHeart() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.268F), new CornerRounding(0.016F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.792F, -0.066F), new CornerRounding(0.958F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(1.064F, 0.276F), CORNER_ROUND_100));
    arrayList.add(new VertexAndRounding(new PointF(0.501F, 0.946F), new CornerRounding(0.129F, 0.0F)));
    return customPolygon(arrayList, 1, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getOval() {
    return Shapes_androidKt.transformed(ShapesKt.circle(RoundedPolygon.Companion), createScaleMatrix(1.0F, 0.64F));
  }
  
  private static RoundedPolygon getOval(float paramFloat) {
    return Shapes_androidKt.transformed(getOval(), createRotationMatrix(paramFloat));
  }
  
  private static RoundedPolygon getPentagon() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, -0.009F), new CornerRounding(0.172F, 0.0F)));
    return customPolygon(arrayList, 5, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getPill() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.961F, 0.039F), new CornerRounding(0.426F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(1.001F, 0.428F)));
    arrayList.add(new VertexAndRounding(new PointF(1.0F, 0.609F), CORNER_ROUND_100));
    return customPolygon(arrayList, 2, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getPixelCircle() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.704F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.704F, 0.065F)));
    arrayList.add(new VertexAndRounding(new PointF(0.843F, 0.065F)));
    arrayList.add(new VertexAndRounding(new PointF(0.843F, 0.148F)));
    arrayList.add(new VertexAndRounding(new PointF(0.926F, 0.148F)));
    arrayList.add(new VertexAndRounding(new PointF(0.926F, 0.296F)));
    arrayList.add(new VertexAndRounding(new PointF(1.0F, 0.296F)));
    return customPolygon(arrayList, 2, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getPixelTriangle() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.11F, 0.5F)));
    arrayList.add(new VertexAndRounding(new PointF(0.113F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.287F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.287F, 0.087F)));
    arrayList.add(new VertexAndRounding(new PointF(0.421F, 0.087F)));
    arrayList.add(new VertexAndRounding(new PointF(0.421F, 0.17F)));
    arrayList.add(new VertexAndRounding(new PointF(0.56F, 0.17F)));
    arrayList.add(new VertexAndRounding(new PointF(0.56F, 0.265F)));
    arrayList.add(new VertexAndRounding(new PointF(0.674F, 0.265F)));
    arrayList.add(new VertexAndRounding(new PointF(0.675F, 0.344F)));
    arrayList.add(new VertexAndRounding(new PointF(0.789F, 0.344F)));
    arrayList.add(new VertexAndRounding(new PointF(0.789F, 0.439F)));
    arrayList.add(new VertexAndRounding(new PointF(0.888F, 0.439F)));
    return customPolygon(arrayList, 1, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getPuffy() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 0.053F)));
    arrayList.add(new VertexAndRounding(new PointF(0.545F, -0.04F), new CornerRounding(0.405F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.67F, -0.035F), new CornerRounding(0.426F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.717F, 0.066F), new CornerRounding(0.574F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.722F, 0.128F)));
    arrayList.add(new VertexAndRounding(new PointF(0.777F, 0.002F), new CornerRounding(0.36F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.914F, 0.149F), new CornerRounding(0.66F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.926F, 0.289F), new CornerRounding(0.66F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.881F, 0.346F)));
    arrayList.add(new VertexAndRounding(new PointF(0.94F, 0.344F), new CornerRounding(0.126F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(1.003F, 0.437F), new CornerRounding(0.255F, 0.0F)));
    return Shapes_androidKt.transformed(customPolygon(arrayList, 2, 0.5F, 0.5F, true), createScaleMatrix(1.0F, 0.742F));
  }
  
  private static RoundedPolygon getPuffyDiamond() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.87F, 0.13F), new CornerRounding(0.146F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.818F, 0.357F)));
    arrayList.add(new VertexAndRounding(new PointF(1.0F, 0.332F), new CornerRounding(0.853F, 0.0F)));
    return customPolygon(arrayList, 4, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getSemiCircle() {
    RoundedPolygon.Companion companion = RoundedPolygon.Companion;
    CornerRounding cornerRounding2 = CornerRounding.Unrounded;
    CornerRounding cornerRounding3 = CORNER_ROUND_20;
    CornerRounding cornerRounding1 = CORNER_ROUND_100;
    return ShapesKt.rectangle(companion, 1.6F, 1.0F, cornerRounding2, Arrays.asList(new CornerRounding[] { cornerRounding3, cornerRounding3, cornerRounding1, cornerRounding1 }, ), 0.0F, 0.0F);
  }
  
  private static RoundedPolygon getSlantedSquare() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.926F, 0.97F), new CornerRounding(0.189F, 0.811F)));
    arrayList.add(new VertexAndRounding(new PointF(-0.021F, 0.967F), new CornerRounding(0.187F, 0.057F)));
    return customPolygon(arrayList, 2, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getSoftBoom() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.733F, 0.454F)));
    arrayList.add(new VertexAndRounding(new PointF(0.839F, 0.437F), new CornerRounding(0.532F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.949F, 0.449F), new CornerRounding(0.439F, 1.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.998F, 0.478F), new CornerRounding(0.174F, 0.0F)));
    return customPolygon(arrayList, 16, 0.5F, 0.5F, true);
  }
  
  private static RoundedPolygon getSoftBurst() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.193F, 0.277F), new CornerRounding(0.053F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.176F, 0.055F), new CornerRounding(0.053F, 0.0F)));
    return customPolygon(arrayList, 10, 0.5F, 0.5F, false);
  }
  
  private static RoundedPolygon getSquare() {
    return ShapesKt.rectangle(RoundedPolygon.Companion, 1.0F, 1.0F, CORNER_ROUND_30, null, 0.0F, 0.0F);
  }
  
  private static RoundedPolygon getSunny() {
    return ShapesKt.star(RoundedPolygon.Companion, 8, 1.0F, 0.8F, CORNER_ROUND_15);
  }
  
  private static RoundedPolygon getTriangle() {
    return RoundedPolygonKt.RoundedPolygon(3, 1.0F, 0.0F, 0.0F, CORNER_ROUND_20);
  }
  
  private static RoundedPolygon getTriangle(float paramFloat) {
    return Shapes_androidKt.transformed(getTriangle(), createRotationMatrix(paramFloat));
  }
  
  private static RoundedPolygon getVerySunny() {
    ArrayList<VertexAndRounding> arrayList = new ArrayList();
    arrayList.add(new VertexAndRounding(new PointF(0.5F, 1.08F), new CornerRounding(0.085F, 0.0F)));
    arrayList.add(new VertexAndRounding(new PointF(0.358F, 0.843F), new CornerRounding(0.085F, 0.0F)));
    return customPolygon(arrayList, 8, 0.5F, 0.5F, false);
  }
  
  public static RoundedPolygon normalize(RoundedPolygon paramRoundedPolygon, boolean paramBoolean) {
    return normalize(paramRoundedPolygon, paramBoolean, new RectF(0.0F, 0.0F, 1.0F, 1.0F));
  }
  
  public static RoundedPolygon normalize(RoundedPolygon paramRoundedPolygon, boolean paramBoolean, RectF paramRectF) {
    float[] arrayOfFloat = new float[4];
    if (paramBoolean) {
      paramRoundedPolygon.calculateMaxBounds(arrayOfFloat);
    } else {
      paramRoundedPolygon.calculateBounds(arrayOfFloat);
    } 
    RectF rectF = new RectF(arrayOfFloat[0], arrayOfFloat[1], arrayOfFloat[2], arrayOfFloat[3]);
    float f = Math.min(paramRectF.width() / rectF.width(), paramRectF.height() / rectF.height());
    Matrix matrix = createScaleMatrix(f, f);
    matrix.preTranslate(-rectF.centerX(), -rectF.centerY());
    matrix.postTranslate(paramRectF.centerX(), paramRectF.centerY());
    return Shapes_androidKt.transformed(paramRoundedPolygon, matrix);
  }
  
  private static void repeatAroundCenter(List<VertexAndRounding> paramList1, List<VertexAndRounding> paramList2, int paramInt, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    paramList2.clear();
    toRadial(paramList1, paramFloat1, paramFloat2);
    float f = (float)(6.283185307179586D / paramInt);
    byte b = 0;
    if (paramBoolean) {
      float f1 = f / 2.0F;
      for (byte b1 = 0; b1 < paramInt * 2; b1++) {
        for (b = 0; b < paramList1.size(); b++) {
          boolean bool;
          byte b2;
          if (b1 % 2 != 0) {
            bool = true;
          } else {
            bool = false;
          } 
          if (bool) {
            b2 = paramList1.size() - 1 - b;
          } else {
            b2 = b;
          } 
          VertexAndRounding vertexAndRounding = paramList1.get(b2);
          if (b2 > 0 || !bool) {
            float f2 = b1;
            if (bool) {
              f = f1 - vertexAndRounding.vertex.x + ((VertexAndRounding)paramList1.get(0)).vertex.x * 2.0F;
            } else {
              f = vertexAndRounding.vertex.x;
            } 
            paramList2.add(new VertexAndRounding(new PointF(f2 * f1 + f, vertexAndRounding.vertex.y), vertexAndRounding.rounding));
          } 
        } 
      } 
    } else {
      while (b < paramInt) {
        for (VertexAndRounding vertexAndRounding : paramList1)
          paramList2.add(new VertexAndRounding(new PointF(b * f + vertexAndRounding.vertex.x, vertexAndRounding.vertex.y), vertexAndRounding.rounding)); 
        b++;
      } 
    } 
    toCartesian(paramList2, paramFloat1, paramFloat2);
  }
  
  private static void toCartesian(List<VertexAndRounding> paramList, float paramFloat1, float paramFloat2) {
    Iterator<VertexAndRounding> iterator = paramList.iterator();
    while (iterator.hasNext())
      ((VertexAndRounding)iterator.next()).toCartesian(paramFloat1, paramFloat2); 
  }
  
  private static void toRadial(List<VertexAndRounding> paramList, float paramFloat1, float paramFloat2) {
    Iterator<VertexAndRounding> iterator = paramList.iterator();
    while (iterator.hasNext())
      ((VertexAndRounding)iterator.next()).toRadial(paramFloat1, paramFloat2); 
  }
  
  private static List<CornerRounding> toRoundingsList(List<VertexAndRounding> paramList) {
    ArrayList<CornerRounding> arrayList = new ArrayList();
    for (byte b = 0; b < paramList.size(); b++)
      arrayList.add((paramList.get(b)).rounding); 
    return arrayList;
  }
  
  private static float[] toVerticesXyArray(List<VertexAndRounding> paramList) {
    float[] arrayOfFloat = new float[paramList.size() * 2];
    for (byte b = 0; b < paramList.size(); b++) {
      int i = b * 2;
      arrayOfFloat[i] = ((VertexAndRounding)paramList.get(b)).vertex.x;
      arrayOfFloat[i + 1] = ((VertexAndRounding)paramList.get(b)).vertex.y;
    } 
    return arrayOfFloat;
  }
  
  static class VertexAndRounding {
    private CornerRounding rounding;
    
    private PointF vertex;
    
    private VertexAndRounding(PointF param1PointF) {
      this(param1PointF, CornerRounding.Unrounded);
    }
    
    private VertexAndRounding(PointF param1PointF, CornerRounding param1CornerRounding) {
      this.vertex = param1PointF;
      this.rounding = param1CornerRounding;
    }
    
    private void toCartesian(float param1Float1, float param1Float2) {
      param1Float1 = (float)(this.vertex.y * Math.cos(this.vertex.x) + param1Float1);
      param1Float2 = (float)(this.vertex.y * Math.sin(this.vertex.x) + param1Float2);
      this.vertex.x = param1Float1;
      this.vertex.y = param1Float2;
    }
    
    private void toRadial(float param1Float1, float param1Float2) {
      this.vertex.offset(-param1Float1, -param1Float2);
      param1Float1 = (float)Math.atan2(this.vertex.y, this.vertex.x);
      param1Float2 = (float)Math.hypot(this.vertex.x, this.vertex.y);
      this.vertex.x = param1Float1;
      this.vertex.y = param1Float2;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\MaterialShapes.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */