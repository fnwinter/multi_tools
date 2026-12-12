package com.blankj.utilcode.util;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedList;
import java.util.List;

public class ArrayUtils {
  public static final int INDEX_NOT_FOUND = -1;
  
  private ArrayUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static byte[] add(byte[] paramArrayOfbyte, byte paramByte) {
    return (byte[])realAddOne(paramArrayOfbyte, Byte.valueOf(paramByte), byte.class);
  }
  
  public static byte[] add(byte[] paramArrayOfbyte, int paramInt, byte paramByte) {
    return (byte[])realAdd(paramArrayOfbyte, paramInt, Byte.valueOf(paramByte), byte.class);
  }
  
  public static byte[] add(byte[] paramArrayOfbyte1, int paramInt, byte[] paramArrayOfbyte2) {
    Object object = realAddArr(paramArrayOfbyte1, paramInt, paramArrayOfbyte2, byte.class);
    return (object == null) ? null : (byte[])object;
  }
  
  public static byte[] add(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return (byte[])realAddArr(paramArrayOfbyte1, paramArrayOfbyte2);
  }
  
  public static char[] add(char[] paramArrayOfchar, char paramChar) {
    return (char[])realAddOne(paramArrayOfchar, Character.valueOf(paramChar), char.class);
  }
  
  public static char[] add(char[] paramArrayOfchar, int paramInt, char paramChar) {
    return (char[])realAdd(paramArrayOfchar, paramInt, Character.valueOf(paramChar), char.class);
  }
  
  public static char[] add(char[] paramArrayOfchar1, int paramInt, char[] paramArrayOfchar2) {
    Object object = realAddArr(paramArrayOfchar1, paramInt, paramArrayOfchar2, char.class);
    return (object == null) ? null : (char[])object;
  }
  
  public static char[] add(char[] paramArrayOfchar1, char[] paramArrayOfchar2) {
    return (char[])realAddArr(paramArrayOfchar1, paramArrayOfchar2);
  }
  
  public static double[] add(double[] paramArrayOfdouble, double paramDouble) {
    return (double[])realAddOne(paramArrayOfdouble, Double.valueOf(paramDouble), double.class);
  }
  
  public static double[] add(double[] paramArrayOfdouble, int paramInt, double paramDouble) {
    return (double[])realAdd(paramArrayOfdouble, paramInt, Double.valueOf(paramDouble), double.class);
  }
  
  public static double[] add(double[] paramArrayOfdouble1, int paramInt, double[] paramArrayOfdouble2) {
    Object object = realAddArr(paramArrayOfdouble1, paramInt, paramArrayOfdouble2, double.class);
    return (object == null) ? null : (double[])object;
  }
  
  public static double[] add(double[] paramArrayOfdouble1, double[] paramArrayOfdouble2) {
    return (double[])realAddArr(paramArrayOfdouble1, paramArrayOfdouble2);
  }
  
  public static float[] add(float[] paramArrayOffloat, float paramFloat) {
    return (float[])realAddOne(paramArrayOffloat, Float.valueOf(paramFloat), float.class);
  }
  
  public static float[] add(float[] paramArrayOffloat, int paramInt, float paramFloat) {
    return (float[])realAdd(paramArrayOffloat, paramInt, Float.valueOf(paramFloat), float.class);
  }
  
  public static float[] add(float[] paramArrayOffloat1, int paramInt, float[] paramArrayOffloat2) {
    Object object = realAddArr(paramArrayOffloat1, paramInt, paramArrayOffloat2, float.class);
    return (object == null) ? null : (float[])object;
  }
  
  public static float[] add(float[] paramArrayOffloat1, float[] paramArrayOffloat2) {
    return (float[])realAddArr(paramArrayOffloat1, paramArrayOffloat2);
  }
  
  public static int[] add(int[] paramArrayOfint, int paramInt) {
    return (int[])realAddOne(paramArrayOfint, Integer.valueOf(paramInt), int.class);
  }
  
  public static int[] add(int[] paramArrayOfint, int paramInt1, int paramInt2) {
    return (int[])realAdd(paramArrayOfint, paramInt1, Integer.valueOf(paramInt2), int.class);
  }
  
  public static int[] add(int[] paramArrayOfint1, int paramInt, int[] paramArrayOfint2) {
    Object object = realAddArr(paramArrayOfint1, paramInt, paramArrayOfint2, int.class);
    return (object == null) ? null : (int[])object;
  }
  
  public static int[] add(int[] paramArrayOfint1, int[] paramArrayOfint2) {
    return (int[])realAddArr(paramArrayOfint1, paramArrayOfint2);
  }
  
  public static long[] add(long[] paramArrayOflong, int paramInt, long paramLong) {
    return (long[])realAdd(paramArrayOflong, paramInt, Long.valueOf(paramLong), long.class);
  }
  
  public static long[] add(long[] paramArrayOflong1, int paramInt, long[] paramArrayOflong2) {
    Object object = realAddArr(paramArrayOflong1, paramInt, paramArrayOflong2, long.class);
    return (object == null) ? null : (long[])object;
  }
  
  public static long[] add(long[] paramArrayOflong, long paramLong) {
    return (long[])realAddOne(paramArrayOflong, Long.valueOf(paramLong), long.class);
  }
  
  public static long[] add(long[] paramArrayOflong1, long[] paramArrayOflong2) {
    return (long[])realAddArr(paramArrayOflong1, paramArrayOflong2);
  }
  
  public static <T> T[] add(T[] paramArrayOfT, int paramInt, T paramT) {
    Class<?> clazz;
    if (paramArrayOfT != null) {
      clazz = paramArrayOfT.getClass().getComponentType();
    } else {
      if (paramT != null) {
        clazz = paramT.getClass();
        return (T[])realAdd(paramArrayOfT, paramInt, paramT, clazz);
      } 
      return (T[])new Object[] { null };
    } 
    return (T[])realAdd(paramArrayOfT, paramInt, paramT, clazz);
  }
  
  public static <T> T[] add(T[] paramArrayOfT1, int paramInt, T[] paramArrayOfT2) {
    Class<?> clazz;
    if (paramArrayOfT1 != null) {
      clazz = paramArrayOfT1.getClass().getComponentType();
    } else {
      if (paramArrayOfT2 != null) {
        clazz = paramArrayOfT2.getClass().getComponentType();
        return (T[])realAddArr(paramArrayOfT1, paramInt, paramArrayOfT2, clazz);
      } 
      return null;
    } 
    return (T[])realAddArr(paramArrayOfT1, paramInt, paramArrayOfT2, clazz);
  }
  
  public static <T> T[] add(T[] paramArrayOfT, T paramT) {
    Class<Object> clazz;
    if (paramArrayOfT != null) {
      clazz = (Class)paramArrayOfT.getClass();
    } else if (paramT != null) {
      clazz = (Class)paramT.getClass();
    } else {
      clazz = Object.class;
    } 
    return (T[])realAddOne(paramArrayOfT, paramT, clazz);
  }
  
  public static <T> T[] add(T[] paramArrayOfT1, T[] paramArrayOfT2) {
    return (T[])realAddArr(paramArrayOfT1, paramArrayOfT2);
  }
  
  public static short[] add(short[] paramArrayOfshort, int paramInt, short paramShort) {
    return (short[])realAdd(paramArrayOfshort, paramInt, Short.valueOf(paramShort), short.class);
  }
  
  public static short[] add(short[] paramArrayOfshort1, int paramInt, short[] paramArrayOfshort2) {
    Object object = realAddArr(paramArrayOfshort1, paramInt, paramArrayOfshort2, short.class);
    return (object == null) ? null : (short[])object;
  }
  
  public static short[] add(short[] paramArrayOfshort, short paramShort) {
    return (short[])realAddOne(paramArrayOfshort, Short.valueOf(paramShort), short.class);
  }
  
  public static short[] add(short[] paramArrayOfshort1, short[] paramArrayOfshort2) {
    return (short[])realAddArr(paramArrayOfshort1, paramArrayOfshort2);
  }
  
  public static boolean[] add(boolean[] paramArrayOfboolean, int paramInt, boolean paramBoolean) {
    return (boolean[])realAdd(paramArrayOfboolean, paramInt, Boolean.valueOf(paramBoolean), boolean.class);
  }
  
  public static boolean[] add(boolean[] paramArrayOfboolean1, int paramInt, boolean[] paramArrayOfboolean2) {
    Object object = realAddArr(paramArrayOfboolean1, paramInt, paramArrayOfboolean2, boolean.class);
    return (object == null) ? null : (boolean[])object;
  }
  
  public static boolean[] add(boolean[] paramArrayOfboolean, boolean paramBoolean) {
    return (boolean[])realAddOne(paramArrayOfboolean, Boolean.valueOf(paramBoolean), boolean.class);
  }
  
  public static boolean[] add(boolean[] paramArrayOfboolean1, boolean[] paramArrayOfboolean2) {
    return (boolean[])realAddArr(paramArrayOfboolean1, paramArrayOfboolean2);
  }
  
  public static <T> List<T> asArrayList(T... paramVarArgs) {
    ArrayList<T> arrayList = new ArrayList();
    if (paramVarArgs != null && paramVarArgs.length != 0)
      arrayList.addAll(Arrays.asList(paramVarArgs)); 
    return arrayList;
  }
  
  public static <T> List<T> asLinkedList(T... paramVarArgs) {
    LinkedList<T> linkedList = new LinkedList();
    if (paramVarArgs != null && paramVarArgs.length != 0)
      linkedList.addAll(Arrays.asList(paramVarArgs)); 
    return linkedList;
  }
  
  public static <T> List<T> asList(T... paramVarArgs) {
    return (paramVarArgs == null || paramVarArgs.length == 0) ? Collections.emptyList() : Arrays.asList(paramVarArgs);
  }
  
  public static <T> List<T> asUnmodifiableList(T... paramVarArgs) {
    return Collections.unmodifiableList(asList(paramVarArgs));
  }
  
  public static boolean contains(byte[] paramArrayOfbyte, byte paramByte) {
    boolean bool;
    if (indexOf(paramArrayOfbyte, paramByte) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(char[] paramArrayOfchar, char paramChar) {
    boolean bool;
    if (indexOf(paramArrayOfchar, paramChar) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(double[] paramArrayOfdouble, double paramDouble) {
    boolean bool;
    if (indexOf(paramArrayOfdouble, paramDouble) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(double[] paramArrayOfdouble, double paramDouble1, double paramDouble2) {
    boolean bool;
    if (indexOf(paramArrayOfdouble, paramDouble1, 0, paramDouble2) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(float[] paramArrayOffloat, float paramFloat) {
    boolean bool;
    if (indexOf(paramArrayOffloat, paramFloat) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(int[] paramArrayOfint, int paramInt) {
    boolean bool;
    if (indexOf(paramArrayOfint, paramInt) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(long[] paramArrayOflong, long paramLong) {
    boolean bool;
    if (indexOf(paramArrayOflong, paramLong) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(Object[] paramArrayOfObject, Object paramObject) {
    boolean bool;
    if (indexOf(paramArrayOfObject, paramObject) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(short[] paramArrayOfshort, short paramShort) {
    boolean bool;
    if (indexOf(paramArrayOfshort, paramShort) != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean contains(boolean[] paramArrayOfboolean, boolean paramBoolean) {
    if (indexOf(paramArrayOfboolean, paramBoolean) != -1) {
      paramBoolean = true;
    } else {
      paramBoolean = false;
    } 
    return paramBoolean;
  }
  
  public static byte[] copy(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null) ? null : subArray(paramArrayOfbyte, 0, paramArrayOfbyte.length);
  }
  
  public static char[] copy(char[] paramArrayOfchar) {
    return (paramArrayOfchar == null) ? null : subArray(paramArrayOfchar, 0, paramArrayOfchar.length);
  }
  
  public static double[] copy(double[] paramArrayOfdouble) {
    return (paramArrayOfdouble == null) ? null : subArray(paramArrayOfdouble, 0, paramArrayOfdouble.length);
  }
  
  public static float[] copy(float[] paramArrayOffloat) {
    return (paramArrayOffloat == null) ? null : subArray(paramArrayOffloat, 0, paramArrayOffloat.length);
  }
  
  public static int[] copy(int[] paramArrayOfint) {
    return (paramArrayOfint == null) ? null : subArray(paramArrayOfint, 0, paramArrayOfint.length);
  }
  
  public static long[] copy(long[] paramArrayOflong) {
    return (paramArrayOflong == null) ? null : subArray(paramArrayOflong, 0, paramArrayOflong.length);
  }
  
  public static <T> T[] copy(T[] paramArrayOfT) {
    return (paramArrayOfT == null) ? null : subArray(paramArrayOfT, 0, paramArrayOfT.length);
  }
  
  public static short[] copy(short[] paramArrayOfshort) {
    return (paramArrayOfshort == null) ? null : subArray(paramArrayOfshort, 0, paramArrayOfshort.length);
  }
  
  public static boolean[] copy(boolean[] paramArrayOfboolean) {
    return (paramArrayOfboolean == null) ? null : subArray(paramArrayOfboolean, 0, paramArrayOfboolean.length);
  }
  
  public static boolean equals(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return Arrays.equals(paramArrayOfbyte1, paramArrayOfbyte2);
  }
  
  public static boolean equals(char[] paramArrayOfchar1, char[] paramArrayOfchar2) {
    return Arrays.equals(paramArrayOfchar1, paramArrayOfchar2);
  }
  
  public static boolean equals(double[] paramArrayOfdouble1, double[] paramArrayOfdouble2) {
    return Arrays.equals(paramArrayOfdouble1, paramArrayOfdouble2);
  }
  
  public static boolean equals(float[] paramArrayOffloat1, float[] paramArrayOffloat2) {
    return Arrays.equals(paramArrayOffloat1, paramArrayOffloat2);
  }
  
  public static boolean equals(int[] paramArrayOfint1, int[] paramArrayOfint2) {
    return Arrays.equals(paramArrayOfint1, paramArrayOfint2);
  }
  
  public static boolean equals(Object[] paramArrayOfObject1, Object[] paramArrayOfObject2) {
    return Arrays.deepEquals(paramArrayOfObject1, paramArrayOfObject2);
  }
  
  public static boolean equals(short[] paramArrayOfshort1, short[] paramArrayOfshort2) {
    return Arrays.equals(paramArrayOfshort1, paramArrayOfshort2);
  }
  
  public static boolean equals(boolean[] paramArrayOfboolean1, boolean[] paramArrayOfboolean2) {
    return Arrays.equals(paramArrayOfboolean1, paramArrayOfboolean2);
  }
  
  public static <E> void forAllDo(Object paramObject, Closure<E> paramClosure) {
    if (paramObject == null || paramClosure == null)
      return; 
    boolean bool = paramObject instanceof Object[];
    byte b = 0;
    int j = 0;
    boolean bool2 = false;
    boolean bool1 = false;
    boolean bool5 = false;
    boolean bool4 = false;
    boolean bool3 = false;
    int i = 0;
    int k = 0;
    if (bool) {
      paramObject = paramObject;
      j = paramObject.length;
      for (i = k; i < j; i++)
        paramClosure.execute(i, (E)paramObject[i]); 
    } else if (paramObject instanceof boolean[]) {
      boolean[] arrayOfBoolean = (boolean[])paramObject;
      j = arrayOfBoolean.length;
      for (i = b; i < j; i++) {
        if (arrayOfBoolean[i]) {
          paramObject = Boolean.TRUE;
        } else {
          paramObject = Boolean.FALSE;
        } 
        paramClosure.execute(i, (E)paramObject);
      } 
    } else if (paramObject instanceof byte[]) {
      paramObject = paramObject;
      k = paramObject.length;
      for (i = j; i < k; i++)
        paramClosure.execute(i, (E)Byte.valueOf(paramObject[i])); 
    } else if (paramObject instanceof char[]) {
      paramObject = paramObject;
      j = paramObject.length;
      for (i = bool2; i < j; i++)
        paramClosure.execute(i, (E)Character.valueOf(paramObject[i])); 
    } else if (paramObject instanceof short[]) {
      paramObject = paramObject;
      j = paramObject.length;
      for (i = bool1; i < j; i++)
        paramClosure.execute(i, (E)Short.valueOf(paramObject[i])); 
    } else if (paramObject instanceof int[]) {
      paramObject = paramObject;
      j = paramObject.length;
      for (i = bool5; i < j; i++)
        paramClosure.execute(i, (E)Integer.valueOf(paramObject[i])); 
    } else if (paramObject instanceof long[]) {
      paramObject = paramObject;
      j = paramObject.length;
      for (i = bool4; i < j; i++)
        paramClosure.execute(i, (E)Long.valueOf(paramObject[i])); 
    } else if (paramObject instanceof float[]) {
      paramObject = paramObject;
      j = paramObject.length;
      for (i = bool3; i < j; i++)
        paramClosure.execute(i, (E)Float.valueOf(paramObject[i])); 
    } else {
      if (paramObject instanceof double[]) {
        paramObject = paramObject;
        j = paramObject.length;
        while (i < j) {
          paramClosure.execute(i, (E)Double.valueOf(paramObject[i]));
          i++;
        } 
        return;
      } 
      throw new IllegalArgumentException("Not an array: " + paramObject.getClass());
    } 
  }
  
  public static Object get(Object paramObject, int paramInt) {
    return get(paramObject, paramInt, null);
  }
  
  public static Object get(Object paramObject1, int paramInt, Object paramObject2) {
    if (paramObject1 == null)
      return paramObject2; 
    try {
      return Array.get(paramObject1, paramInt);
    } catch (Exception exception) {
      return paramObject2;
    } 
  }
  
  public static int getLength(Object paramObject) {
    return (paramObject == null) ? 0 : Array.getLength(paramObject);
  }
  
  public static int indexOf(byte[] paramArrayOfbyte, byte paramByte) {
    return indexOf(paramArrayOfbyte, paramByte, 0);
  }
  
  public static int indexOf(byte[] paramArrayOfbyte, byte paramByte, int paramInt) {
    if (paramArrayOfbyte == null)
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOfbyte.length) {
      if (paramByte == paramArrayOfbyte[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(char[] paramArrayOfchar, char paramChar) {
    return indexOf(paramArrayOfchar, paramChar, 0);
  }
  
  public static int indexOf(char[] paramArrayOfchar, char paramChar, int paramInt) {
    if (paramArrayOfchar == null)
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOfchar.length) {
      if (paramChar == paramArrayOfchar[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(double[] paramArrayOfdouble, double paramDouble) {
    return indexOf(paramArrayOfdouble, paramDouble, 0);
  }
  
  public static int indexOf(double[] paramArrayOfdouble, double paramDouble1, double paramDouble2) {
    return indexOf(paramArrayOfdouble, paramDouble1, 0, paramDouble2);
  }
  
  public static int indexOf(double[] paramArrayOfdouble, double paramDouble, int paramInt) {
    if (isEmpty(paramArrayOfdouble))
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOfdouble.length) {
      if (paramDouble == paramArrayOfdouble[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(double[] paramArrayOfdouble, double paramDouble1, int paramInt, double paramDouble2) {
    if (isEmpty(paramArrayOfdouble))
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOfdouble.length) {
      double d = paramArrayOfdouble[i];
      if (d >= paramDouble1 - paramDouble2 && d <= paramDouble1 + paramDouble2)
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(float[] paramArrayOffloat, float paramFloat) {
    return indexOf(paramArrayOffloat, paramFloat, 0);
  }
  
  public static int indexOf(float[] paramArrayOffloat, float paramFloat, int paramInt) {
    if (isEmpty(paramArrayOffloat))
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOffloat.length) {
      if (paramFloat == paramArrayOffloat[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(int[] paramArrayOfint, int paramInt) {
    return indexOf(paramArrayOfint, paramInt, 0);
  }
  
  public static int indexOf(int[] paramArrayOfint, int paramInt1, int paramInt2) {
    if (paramArrayOfint == null)
      return -1; 
    int i = paramInt2;
    if (paramInt2 < 0)
      i = 0; 
    while (i < paramArrayOfint.length) {
      if (paramInt1 == paramArrayOfint[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(long[] paramArrayOflong, long paramLong) {
    return indexOf(paramArrayOflong, paramLong, 0);
  }
  
  public static int indexOf(long[] paramArrayOflong, long paramLong, int paramInt) {
    if (paramArrayOflong == null)
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOflong.length) {
      if (paramLong == paramArrayOflong[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(Object[] paramArrayOfObject, Object paramObject) {
    return indexOf(paramArrayOfObject, paramObject, 0);
  }
  
  public static int indexOf(Object[] paramArrayOfObject, Object paramObject, int paramInt) {
    if (paramArrayOfObject == null)
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    paramInt = i;
    if (paramObject == null) {
      while (i < paramArrayOfObject.length) {
        if (paramArrayOfObject[i] == null)
          return i; 
        i++;
      } 
    } else {
      while (paramInt < paramArrayOfObject.length) {
        if (paramObject.equals(paramArrayOfObject[paramInt]))
          return paramInt; 
        paramInt++;
      } 
    } 
    return -1;
  }
  
  public static int indexOf(short[] paramArrayOfshort, short paramShort) {
    return indexOf(paramArrayOfshort, paramShort, 0);
  }
  
  public static int indexOf(short[] paramArrayOfshort, short paramShort, int paramInt) {
    if (paramArrayOfshort == null)
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOfshort.length) {
      if (paramShort == paramArrayOfshort[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static int indexOf(boolean[] paramArrayOfboolean, boolean paramBoolean) {
    return indexOf(paramArrayOfboolean, paramBoolean, 0);
  }
  
  public static int indexOf(boolean[] paramArrayOfboolean, boolean paramBoolean, int paramInt) {
    if (isEmpty(paramArrayOfboolean))
      return -1; 
    int i = paramInt;
    if (paramInt < 0)
      i = 0; 
    while (i < paramArrayOfboolean.length) {
      if (paramBoolean == paramArrayOfboolean[i])
        return i; 
      i++;
    } 
    return -1;
  }
  
  public static boolean isEmpty(Object paramObject) {
    boolean bool;
    if (getLength(paramObject) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isSameLength(Object paramObject1, Object paramObject2) {
    boolean bool;
    if (getLength(paramObject1) == getLength(paramObject2)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static int lastIndexOf(byte[] paramArrayOfbyte, byte paramByte) {
    return lastIndexOf(paramArrayOfbyte, paramByte, 2147483647);
  }
  
  public static int lastIndexOf(byte[] paramArrayOfbyte, byte paramByte, int paramInt) {
    if (paramArrayOfbyte == null)
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfbyte.length)
      i = paramArrayOfbyte.length - 1; 
    while (i >= 0) {
      if (paramByte == paramArrayOfbyte[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(char[] paramArrayOfchar, char paramChar) {
    return lastIndexOf(paramArrayOfchar, paramChar, 2147483647);
  }
  
  public static int lastIndexOf(char[] paramArrayOfchar, char paramChar, int paramInt) {
    if (paramArrayOfchar == null)
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfchar.length)
      i = paramArrayOfchar.length - 1; 
    while (i >= 0) {
      if (paramChar == paramArrayOfchar[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(double[] paramArrayOfdouble, double paramDouble) {
    return lastIndexOf(paramArrayOfdouble, paramDouble, 2147483647);
  }
  
  public static int lastIndexOf(double[] paramArrayOfdouble, double paramDouble1, double paramDouble2) {
    return lastIndexOf(paramArrayOfdouble, paramDouble1, 2147483647, paramDouble2);
  }
  
  public static int lastIndexOf(double[] paramArrayOfdouble, double paramDouble, int paramInt) {
    if (isEmpty(paramArrayOfdouble))
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfdouble.length)
      i = paramArrayOfdouble.length - 1; 
    while (i >= 0) {
      if (paramDouble == paramArrayOfdouble[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(double[] paramArrayOfdouble, double paramDouble1, int paramInt, double paramDouble2) {
    if (isEmpty(paramArrayOfdouble))
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfdouble.length)
      i = paramArrayOfdouble.length - 1; 
    while (i >= 0) {
      double d = paramArrayOfdouble[i];
      if (d >= paramDouble1 - paramDouble2 && d <= paramDouble1 + paramDouble2)
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(float[] paramArrayOffloat, float paramFloat) {
    return lastIndexOf(paramArrayOffloat, paramFloat, 2147483647);
  }
  
  public static int lastIndexOf(float[] paramArrayOffloat, float paramFloat, int paramInt) {
    if (isEmpty(paramArrayOffloat))
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOffloat.length)
      i = paramArrayOffloat.length - 1; 
    while (i >= 0) {
      if (paramFloat == paramArrayOffloat[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(int[] paramArrayOfint, int paramInt) {
    return lastIndexOf(paramArrayOfint, paramInt, 2147483647);
  }
  
  public static int lastIndexOf(int[] paramArrayOfint, int paramInt1, int paramInt2) {
    if (paramArrayOfint == null)
      return -1; 
    if (paramInt2 < 0)
      return -1; 
    int i = paramInt2;
    if (paramInt2 >= paramArrayOfint.length)
      i = paramArrayOfint.length - 1; 
    while (i >= 0) {
      if (paramInt1 == paramArrayOfint[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(long[] paramArrayOflong, long paramLong) {
    return lastIndexOf(paramArrayOflong, paramLong, 2147483647);
  }
  
  public static int lastIndexOf(long[] paramArrayOflong, long paramLong, int paramInt) {
    if (paramArrayOflong == null)
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOflong.length)
      i = paramArrayOflong.length - 1; 
    while (i >= 0) {
      if (paramLong == paramArrayOflong[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(Object[] paramArrayOfObject, Object paramObject) {
    return lastIndexOf(paramArrayOfObject, paramObject, 2147483647);
  }
  
  public static int lastIndexOf(Object[] paramArrayOfObject, Object paramObject, int paramInt) {
    if (paramArrayOfObject == null)
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfObject.length)
      i = paramArrayOfObject.length - 1; 
    paramInt = i;
    if (paramObject == null) {
      while (i >= 0) {
        if (paramArrayOfObject[i] == null)
          return i; 
        i--;
      } 
    } else {
      while (paramInt >= 0) {
        if (paramObject.equals(paramArrayOfObject[paramInt]))
          return paramInt; 
        paramInt--;
      } 
    } 
    return -1;
  }
  
  public static int lastIndexOf(short[] paramArrayOfshort, short paramShort) {
    return lastIndexOf(paramArrayOfshort, paramShort, 2147483647);
  }
  
  public static int lastIndexOf(short[] paramArrayOfshort, short paramShort, int paramInt) {
    if (paramArrayOfshort == null)
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfshort.length)
      i = paramArrayOfshort.length - 1; 
    while (i >= 0) {
      if (paramShort == paramArrayOfshort[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static int lastIndexOf(boolean[] paramArrayOfboolean, boolean paramBoolean) {
    return lastIndexOf(paramArrayOfboolean, paramBoolean, 2147483647);
  }
  
  public static int lastIndexOf(boolean[] paramArrayOfboolean, boolean paramBoolean, int paramInt) {
    if (isEmpty(paramArrayOfboolean))
      return -1; 
    if (paramInt < 0)
      return -1; 
    int i = paramInt;
    if (paramInt >= paramArrayOfboolean.length)
      i = paramArrayOfboolean.length - 1; 
    while (i >= 0) {
      if (paramBoolean == paramArrayOfboolean[i])
        return i; 
      i--;
    } 
    return -1;
  }
  
  public static <T> T[] newArray(T... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static boolean[] newBooleanArray(boolean... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static byte[] newByteArray(byte... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static char[] newCharArray(char... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static double[] newDoubleArray(double... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static float[] newFloatArray(float... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static int[] newIntArray(int... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static long[] newLongArray(long... paramVarArgs) {
    return paramVarArgs;
  }
  
  public static short[] newShortArray(short... paramVarArgs) {
    return paramVarArgs;
  }
  
  private static Object realAdd(Object paramObject1, int paramInt, Object paramObject2, Class<?> paramClass) {
    if (paramObject1 == null) {
      if (paramInt == 0) {
        paramObject1 = Array.newInstance(paramClass, 1);
        Array.set(paramObject1, 0, paramObject2);
        return paramObject1;
      } 
      throw new IndexOutOfBoundsException("Index: " + paramInt + ", Length: 0");
    } 
    int i = Array.getLength(paramObject1);
    if (paramInt <= i && paramInt >= 0) {
      Object object = Array.newInstance(paramClass, i + 1);
      System.arraycopy(paramObject1, 0, object, 0, paramInt);
      Array.set(object, paramInt, paramObject2);
      if (paramInt < i)
        System.arraycopy(paramObject1, paramInt, object, paramInt + 1, i - paramInt); 
      return object;
    } 
    throw new IndexOutOfBoundsException("Index: " + paramInt + ", Length: " + i);
  }
  
  private static Object realAddArr(Object paramObject1, int paramInt, Object paramObject2, Class paramClass) {
    if (paramObject1 == null && paramObject2 == null)
      return null; 
    int i = getLength(paramObject1);
    int j = getLength(paramObject2);
    if (i == 0) {
      if (paramInt == 0)
        return realCopy(paramObject2); 
      throw new IndexOutOfBoundsException("Index: " + paramInt + ", array1 Length: 0");
    } 
    if (j == 0)
      return realCopy(paramObject1); 
    if (paramInt <= i && paramInt >= 0) {
      Object object = Array.newInstance(paramObject1.getClass().getComponentType(), i + j);
      if (paramInt == i) {
        System.arraycopy(paramObject1, 0, object, 0, i);
        System.arraycopy(paramObject2, 0, object, i, j);
      } else if (paramInt == 0) {
        System.arraycopy(paramObject2, 0, object, 0, j);
        System.arraycopy(paramObject1, 0, object, j, i);
      } else {
        System.arraycopy(paramObject1, 0, object, 0, paramInt);
        System.arraycopy(paramObject2, 0, object, paramInt, j);
        System.arraycopy(paramObject1, paramInt, object, j + paramInt, i - paramInt);
      } 
      return object;
    } 
    throw new IndexOutOfBoundsException("Index: " + paramInt + ", array1 Length: " + i);
  }
  
  private static Object realAddArr(Object paramObject1, Object paramObject2) {
    if (paramObject1 == null && paramObject2 == null)
      return null; 
    if (paramObject1 == null)
      return realCopy(paramObject2); 
    if (paramObject2 == null)
      return realCopy(paramObject1); 
    int i = getLength(paramObject1);
    int j = getLength(paramObject2);
    Object object = Array.newInstance(paramObject1.getClass().getComponentType(), i + j);
    System.arraycopy(paramObject1, 0, object, 0, i);
    System.arraycopy(paramObject2, 0, object, i, j);
    return object;
  }
  
  private static Object realAddOne(Object paramObject1, Object paramObject2, Class paramClass) {
    Object object;
    int i = 0;
    if (paramObject1 != null) {
      i = getLength(paramObject1);
      object = Array.newInstance(paramObject1.getClass().getComponentType(), i + 1);
      System.arraycopy(paramObject1, 0, object, 0, i);
      paramObject1 = object;
    } else {
      paramObject1 = Array.newInstance((Class<?>)object, 1);
    } 
    Array.set(paramObject1, i, paramObject2);
    return paramObject1;
  }
  
  private static Object realCopy(Object paramObject) {
    return (paramObject == null) ? null : realSubArray(paramObject, 0, getLength(paramObject));
  }
  
  private static Object realSubArray(Object paramObject, int paramInt1, int paramInt2) {
    if (paramObject == null)
      return null; 
    int i = paramInt1;
    if (paramInt1 < 0)
      i = 0; 
    int j = getLength(paramObject);
    paramInt1 = paramInt2;
    if (paramInt2 > j)
      paramInt1 = j; 
    paramInt1 -= i;
    Class<?> clazz = paramObject.getClass().getComponentType();
    if (paramInt1 <= 0)
      return Array.newInstance(clazz, 0); 
    Object object = Array.newInstance(clazz, paramInt1);
    System.arraycopy(paramObject, i, object, 0, paramInt1);
    return object;
  }
  
  private static Object remove(Object paramObject, int paramInt) {
    int i = getLength(paramObject);
    if (paramInt >= 0 && paramInt < i) {
      Class<?> clazz = paramObject.getClass().getComponentType();
      int j = i - 1;
      Object object = Array.newInstance(clazz, j);
      System.arraycopy(paramObject, 0, object, 0, paramInt);
      if (paramInt < j)
        System.arraycopy(paramObject, paramInt + 1, object, paramInt, i - paramInt - 1); 
      return object;
    } 
    throw new IndexOutOfBoundsException("Index: " + paramInt + ", Length: " + i);
  }
  
  public static byte[] remove(byte[] paramArrayOfbyte, int paramInt) {
    return (paramArrayOfbyte == null) ? null : (byte[])remove(paramArrayOfbyte, paramInt);
  }
  
  public static char[] remove(char[] paramArrayOfchar, int paramInt) {
    return (paramArrayOfchar == null) ? null : (char[])remove(paramArrayOfchar, paramInt);
  }
  
  public static double[] remove(double[] paramArrayOfdouble, int paramInt) {
    return (paramArrayOfdouble == null) ? null : (double[])remove(paramArrayOfdouble, paramInt);
  }
  
  public static float[] remove(float[] paramArrayOffloat, int paramInt) {
    return (paramArrayOffloat == null) ? null : (float[])remove(paramArrayOffloat, paramInt);
  }
  
  public static int[] remove(int[] paramArrayOfint, int paramInt) {
    return (paramArrayOfint == null) ? null : (int[])remove(paramArrayOfint, paramInt);
  }
  
  public static long[] remove(long[] paramArrayOflong, int paramInt) {
    return (paramArrayOflong == null) ? null : (long[])remove(paramArrayOflong, paramInt);
  }
  
  public static Object[] remove(Object[] paramArrayOfObject, int paramInt) {
    return (paramArrayOfObject == null) ? null : (Object[])remove(paramArrayOfObject, paramInt);
  }
  
  public static short[] remove(short[] paramArrayOfshort, int paramInt) {
    return (paramArrayOfshort == null) ? null : (short[])remove(paramArrayOfshort, paramInt);
  }
  
  public static boolean[] remove(boolean[] paramArrayOfboolean, int paramInt) {
    return (paramArrayOfboolean == null) ? null : (boolean[])remove(paramArrayOfboolean, paramInt);
  }
  
  public static byte[] removeElement(byte[] paramArrayOfbyte, byte paramByte) {
    int i = indexOf(paramArrayOfbyte, paramByte);
    return (i == -1) ? copy(paramArrayOfbyte) : remove(paramArrayOfbyte, i);
  }
  
  public static char[] removeElement(char[] paramArrayOfchar, char paramChar) {
    int i = indexOf(paramArrayOfchar, paramChar);
    return (i == -1) ? copy(paramArrayOfchar) : remove(paramArrayOfchar, i);
  }
  
  public static double[] removeElement(double[] paramArrayOfdouble, double paramDouble) {
    int i = indexOf(paramArrayOfdouble, paramDouble);
    return (i == -1) ? copy(paramArrayOfdouble) : remove(paramArrayOfdouble, i);
  }
  
  public static float[] removeElement(float[] paramArrayOffloat, float paramFloat) {
    int i = indexOf(paramArrayOffloat, paramFloat);
    return (i == -1) ? copy(paramArrayOffloat) : remove(paramArrayOffloat, i);
  }
  
  public static int[] removeElement(int[] paramArrayOfint, int paramInt) {
    paramInt = indexOf(paramArrayOfint, paramInt);
    return (paramInt == -1) ? copy(paramArrayOfint) : remove(paramArrayOfint, paramInt);
  }
  
  public static long[] removeElement(long[] paramArrayOflong, long paramLong) {
    int i = indexOf(paramArrayOflong, paramLong);
    return (i == -1) ? copy(paramArrayOflong) : remove(paramArrayOflong, i);
  }
  
  public static Object[] removeElement(Object[] paramArrayOfObject, Object paramObject) {
    int i = indexOf(paramArrayOfObject, paramObject);
    return (i == -1) ? copy(paramArrayOfObject) : remove(paramArrayOfObject, i);
  }
  
  public static short[] removeElement(short[] paramArrayOfshort, short paramShort) {
    int i = indexOf(paramArrayOfshort, paramShort);
    return (i == -1) ? copy(paramArrayOfshort) : remove(paramArrayOfshort, i);
  }
  
  public static boolean[] removeElement(boolean[] paramArrayOfboolean, boolean paramBoolean) {
    int i = indexOf(paramArrayOfboolean, paramBoolean);
    return (i == -1) ? copy(paramArrayOfboolean) : remove(paramArrayOfboolean, i);
  }
  
  public static void reverse(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null)
      return; 
    int i = paramArrayOfbyte.length - 1;
    for (byte b = 0; i > b; b++) {
      byte b1 = paramArrayOfbyte[i];
      paramArrayOfbyte[i] = paramArrayOfbyte[b];
      paramArrayOfbyte[b] = b1;
      i--;
    } 
  }
  
  public static void reverse(char[] paramArrayOfchar) {
    if (paramArrayOfchar == null)
      return; 
    int i = paramArrayOfchar.length - 1;
    for (byte b = 0; i > b; b++) {
      char c = paramArrayOfchar[i];
      paramArrayOfchar[i] = paramArrayOfchar[b];
      paramArrayOfchar[b] = c;
      i--;
    } 
  }
  
  public static void reverse(double[] paramArrayOfdouble) {
    if (paramArrayOfdouble == null)
      return; 
    int i = paramArrayOfdouble.length - 1;
    for (byte b = 0; i > b; b++) {
      double d = paramArrayOfdouble[i];
      paramArrayOfdouble[i] = paramArrayOfdouble[b];
      paramArrayOfdouble[b] = d;
      i--;
    } 
  }
  
  public static void reverse(float[] paramArrayOffloat) {
    if (paramArrayOffloat == null)
      return; 
    int i = paramArrayOffloat.length - 1;
    for (byte b = 0; i > b; b++) {
      float f = paramArrayOffloat[i];
      paramArrayOffloat[i] = paramArrayOffloat[b];
      paramArrayOffloat[b] = f;
      i--;
    } 
  }
  
  public static void reverse(int[] paramArrayOfint) {
    if (paramArrayOfint == null)
      return; 
    int i = paramArrayOfint.length - 1;
    for (byte b = 0; i > b; b++) {
      int j = paramArrayOfint[i];
      paramArrayOfint[i] = paramArrayOfint[b];
      paramArrayOfint[b] = j;
      i--;
    } 
  }
  
  public static void reverse(long[] paramArrayOflong) {
    if (paramArrayOflong == null)
      return; 
    int i = paramArrayOflong.length - 1;
    for (byte b = 0; i > b; b++) {
      long l = paramArrayOflong[i];
      paramArrayOflong[i] = paramArrayOflong[b];
      paramArrayOflong[b] = l;
      i--;
    } 
  }
  
  public static <T> void reverse(T[] paramArrayOfT) {
    if (paramArrayOfT == null)
      return; 
    int i = paramArrayOfT.length - 1;
    for (byte b = 0; i > b; b++) {
      T t = paramArrayOfT[i];
      paramArrayOfT[i] = paramArrayOfT[b];
      paramArrayOfT[b] = t;
      i--;
    } 
  }
  
  public static void reverse(short[] paramArrayOfshort) {
    if (paramArrayOfshort == null)
      return; 
    int i = paramArrayOfshort.length - 1;
    for (byte b = 0; i > b; b++) {
      short s = paramArrayOfshort[i];
      paramArrayOfshort[i] = paramArrayOfshort[b];
      paramArrayOfshort[b] = s;
      i--;
    } 
  }
  
  public static void reverse(boolean[] paramArrayOfboolean) {
    if (paramArrayOfboolean == null)
      return; 
    int i = paramArrayOfboolean.length - 1;
    for (byte b = 0; i > b; b++) {
      boolean bool = paramArrayOfboolean[i];
      paramArrayOfboolean[i] = paramArrayOfboolean[b];
      paramArrayOfboolean[b] = bool;
      i--;
    } 
  }
  
  public static void set(Object paramObject1, int paramInt, Object paramObject2) {
    if (paramObject1 == null)
      return; 
    Array.set(paramObject1, paramInt, paramObject2);
  }
  
  public static void sort(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte != null && paramArrayOfbyte.length >= 2)
      Arrays.sort(paramArrayOfbyte); 
  }
  
  public static void sort(char[] paramArrayOfchar) {
    if (paramArrayOfchar != null && paramArrayOfchar.length >= 2)
      Arrays.sort(paramArrayOfchar); 
  }
  
  public static void sort(double[] paramArrayOfdouble) {
    if (paramArrayOfdouble != null && paramArrayOfdouble.length >= 2)
      Arrays.sort(paramArrayOfdouble); 
  }
  
  public static void sort(float[] paramArrayOffloat) {
    if (paramArrayOffloat != null && paramArrayOffloat.length >= 2)
      Arrays.sort(paramArrayOffloat); 
  }
  
  public static void sort(int[] paramArrayOfint) {
    if (paramArrayOfint != null && paramArrayOfint.length >= 2)
      Arrays.sort(paramArrayOfint); 
  }
  
  public static void sort(long[] paramArrayOflong) {
    if (paramArrayOflong != null && paramArrayOflong.length >= 2)
      Arrays.sort(paramArrayOflong); 
  }
  
  public static <T> void sort(T[] paramArrayOfT, Comparator<? super T> paramComparator) {
    if (paramArrayOfT != null && paramArrayOfT.length >= 2)
      Arrays.sort(paramArrayOfT, paramComparator); 
  }
  
  public static void sort(short[] paramArrayOfshort) {
    if (paramArrayOfshort != null && paramArrayOfshort.length >= 2)
      Arrays.sort(paramArrayOfshort); 
  }
  
  public static byte[] subArray(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    return (byte[])realSubArray(paramArrayOfbyte, paramInt1, paramInt2);
  }
  
  public static char[] subArray(char[] paramArrayOfchar, int paramInt1, int paramInt2) {
    return (char[])realSubArray(paramArrayOfchar, paramInt1, paramInt2);
  }
  
  public static double[] subArray(double[] paramArrayOfdouble, int paramInt1, int paramInt2) {
    return (double[])realSubArray(paramArrayOfdouble, paramInt1, paramInt2);
  }
  
  public static float[] subArray(float[] paramArrayOffloat, int paramInt1, int paramInt2) {
    return (float[])realSubArray(paramArrayOffloat, paramInt1, paramInt2);
  }
  
  public static int[] subArray(int[] paramArrayOfint, int paramInt1, int paramInt2) {
    return (int[])realSubArray(paramArrayOfint, paramInt1, paramInt2);
  }
  
  public static long[] subArray(long[] paramArrayOflong, int paramInt1, int paramInt2) {
    return (long[])realSubArray(paramArrayOflong, paramInt1, paramInt2);
  }
  
  public static <T> T[] subArray(T[] paramArrayOfT, int paramInt1, int paramInt2) {
    return (T[])realSubArray(paramArrayOfT, paramInt1, paramInt2);
  }
  
  public static short[] subArray(short[] paramArrayOfshort, int paramInt1, int paramInt2) {
    return (short[])realSubArray(paramArrayOfshort, paramInt1, paramInt2);
  }
  
  public static boolean[] subArray(boolean[] paramArrayOfboolean, int paramInt1, int paramInt2) {
    return (boolean[])realSubArray(paramArrayOfboolean, paramInt1, paramInt2);
  }
  
  public static Boolean[] toObject(boolean[] paramArrayOfboolean) {
    if (paramArrayOfboolean == null)
      return null; 
    int i = paramArrayOfboolean.length;
    byte b = 0;
    if (i == 0)
      return new Boolean[0]; 
    Boolean[] arrayOfBoolean = new Boolean[paramArrayOfboolean.length];
    while (b < paramArrayOfboolean.length) {
      Boolean bool;
      if (paramArrayOfboolean[b]) {
        bool = Boolean.TRUE;
      } else {
        bool = Boolean.FALSE;
      } 
      arrayOfBoolean[b] = bool;
      b++;
    } 
    return arrayOfBoolean;
  }
  
  public static Byte[] toObject(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null)
      return null; 
    int i = paramArrayOfbyte.length;
    byte b = 0;
    if (i == 0)
      return new Byte[0]; 
    Byte[] arrayOfByte = new Byte[paramArrayOfbyte.length];
    while (b < paramArrayOfbyte.length) {
      arrayOfByte[b] = new Byte(paramArrayOfbyte[b]);
      b++;
    } 
    return arrayOfByte;
  }
  
  public static Character[] toObject(char[] paramArrayOfchar) {
    if (paramArrayOfchar == null)
      return null; 
    int i = paramArrayOfchar.length;
    byte b = 0;
    if (i == 0)
      return new Character[0]; 
    Character[] arrayOfCharacter = new Character[paramArrayOfchar.length];
    while (b < paramArrayOfchar.length) {
      arrayOfCharacter[b] = new Character(paramArrayOfchar[b]);
      b++;
    } 
    return arrayOfCharacter;
  }
  
  public static Double[] toObject(double[] paramArrayOfdouble) {
    if (paramArrayOfdouble == null)
      return null; 
    int i = paramArrayOfdouble.length;
    byte b = 0;
    if (i == 0)
      return new Double[0]; 
    Double[] arrayOfDouble = new Double[paramArrayOfdouble.length];
    while (b < paramArrayOfdouble.length) {
      arrayOfDouble[b] = new Double(paramArrayOfdouble[b]);
      b++;
    } 
    return arrayOfDouble;
  }
  
  public static Float[] toObject(float[] paramArrayOffloat) {
    if (paramArrayOffloat == null)
      return null; 
    int i = paramArrayOffloat.length;
    byte b = 0;
    if (i == 0)
      return new Float[0]; 
    Float[] arrayOfFloat = new Float[paramArrayOffloat.length];
    while (b < paramArrayOffloat.length) {
      arrayOfFloat[b] = new Float(paramArrayOffloat[b]);
      b++;
    } 
    return arrayOfFloat;
  }
  
  public static Integer[] toObject(int[] paramArrayOfint) {
    if (paramArrayOfint == null)
      return null; 
    int i = paramArrayOfint.length;
    byte b = 0;
    if (i == 0)
      return new Integer[0]; 
    Integer[] arrayOfInteger = new Integer[paramArrayOfint.length];
    while (b < paramArrayOfint.length) {
      arrayOfInteger[b] = new Integer(paramArrayOfint[b]);
      b++;
    } 
    return arrayOfInteger;
  }
  
  public static Long[] toObject(long[] paramArrayOflong) {
    if (paramArrayOflong == null)
      return null; 
    int i = paramArrayOflong.length;
    byte b = 0;
    if (i == 0)
      return new Long[0]; 
    Long[] arrayOfLong = new Long[paramArrayOflong.length];
    while (b < paramArrayOflong.length) {
      arrayOfLong[b] = new Long(paramArrayOflong[b]);
      b++;
    } 
    return arrayOfLong;
  }
  
  public static Short[] toObject(short[] paramArrayOfshort) {
    if (paramArrayOfshort == null)
      return null; 
    int i = paramArrayOfshort.length;
    byte b = 0;
    if (i == 0)
      return new Short[0]; 
    Short[] arrayOfShort = new Short[paramArrayOfshort.length];
    while (b < paramArrayOfshort.length) {
      arrayOfShort[b] = new Short(paramArrayOfshort[b]);
      b++;
    } 
    return arrayOfShort;
  }
  
  public static byte[] toPrimitive(Byte[] paramArrayOfByte) {
    if (paramArrayOfByte == null)
      return null; 
    int i = paramArrayOfByte.length;
    byte b = 0;
    if (i == 0)
      return new byte[0]; 
    byte[] arrayOfByte = new byte[paramArrayOfByte.length];
    while (b < paramArrayOfByte.length) {
      arrayOfByte[b] = paramArrayOfByte[b].byteValue();
      b++;
    } 
    return arrayOfByte;
  }
  
  public static byte[] toPrimitive(Byte[] paramArrayOfByte, byte paramByte) {
    if (paramArrayOfByte == null)
      return null; 
    int i = paramArrayOfByte.length;
    byte b = 0;
    if (i == 0)
      return new byte[0]; 
    byte[] arrayOfByte = new byte[paramArrayOfByte.length];
    while (b < paramArrayOfByte.length) {
      byte b1;
      Byte byte_ = paramArrayOfByte[b];
      if (byte_ == null) {
        b1 = paramByte;
      } else {
        b1 = byte_.byteValue();
      } 
      arrayOfByte[b] = b1;
      b++;
    } 
    return arrayOfByte;
  }
  
  public static char[] toPrimitive(Character[] paramArrayOfCharacter) {
    if (paramArrayOfCharacter == null)
      return null; 
    int i = paramArrayOfCharacter.length;
    byte b = 0;
    if (i == 0)
      return new char[0]; 
    char[] arrayOfChar = new char[paramArrayOfCharacter.length];
    while (b < paramArrayOfCharacter.length) {
      arrayOfChar[b] = paramArrayOfCharacter[b].charValue();
      b++;
    } 
    return arrayOfChar;
  }
  
  public static char[] toPrimitive(Character[] paramArrayOfCharacter, char paramChar) {
    if (paramArrayOfCharacter == null)
      return null; 
    int i = paramArrayOfCharacter.length;
    byte b = 0;
    if (i == 0)
      return new char[0]; 
    char[] arrayOfChar = new char[paramArrayOfCharacter.length];
    while (b < paramArrayOfCharacter.length) {
      char c;
      Character character = paramArrayOfCharacter[b];
      if (character == null) {
        c = paramChar;
      } else {
        c = character.charValue();
      } 
      arrayOfChar[b] = c;
      b++;
    } 
    return arrayOfChar;
  }
  
  public static double[] toPrimitive(Double[] paramArrayOfDouble) {
    if (paramArrayOfDouble == null)
      return null; 
    int i = paramArrayOfDouble.length;
    byte b = 0;
    if (i == 0)
      return new double[0]; 
    double[] arrayOfDouble = new double[paramArrayOfDouble.length];
    while (b < paramArrayOfDouble.length) {
      arrayOfDouble[b] = paramArrayOfDouble[b].doubleValue();
      b++;
    } 
    return arrayOfDouble;
  }
  
  public static double[] toPrimitive(Double[] paramArrayOfDouble, double paramDouble) {
    if (paramArrayOfDouble == null)
      return null; 
    int i = paramArrayOfDouble.length;
    byte b = 0;
    if (i == 0)
      return new double[0]; 
    double[] arrayOfDouble = new double[paramArrayOfDouble.length];
    while (b < paramArrayOfDouble.length) {
      double d;
      Double double_ = paramArrayOfDouble[b];
      if (double_ == null) {
        d = paramDouble;
      } else {
        d = double_.doubleValue();
      } 
      arrayOfDouble[b] = d;
      b++;
    } 
    return arrayOfDouble;
  }
  
  public static float[] toPrimitive(Float[] paramArrayOfFloat) {
    if (paramArrayOfFloat == null)
      return null; 
    int i = paramArrayOfFloat.length;
    byte b = 0;
    if (i == 0)
      return new float[0]; 
    float[] arrayOfFloat = new float[paramArrayOfFloat.length];
    while (b < paramArrayOfFloat.length) {
      arrayOfFloat[b] = paramArrayOfFloat[b].floatValue();
      b++;
    } 
    return arrayOfFloat;
  }
  
  public static float[] toPrimitive(Float[] paramArrayOfFloat, float paramFloat) {
    if (paramArrayOfFloat == null)
      return null; 
    int i = paramArrayOfFloat.length;
    byte b = 0;
    if (i == 0)
      return new float[0]; 
    float[] arrayOfFloat = new float[paramArrayOfFloat.length];
    while (b < paramArrayOfFloat.length) {
      float f;
      Float float_ = paramArrayOfFloat[b];
      if (float_ == null) {
        f = paramFloat;
      } else {
        f = float_.floatValue();
      } 
      arrayOfFloat[b] = f;
      b++;
    } 
    return arrayOfFloat;
  }
  
  public static int[] toPrimitive(Integer[] paramArrayOfInteger) {
    if (paramArrayOfInteger == null)
      return null; 
    int i = paramArrayOfInteger.length;
    byte b = 0;
    if (i == 0)
      return new int[0]; 
    int[] arrayOfInt = new int[paramArrayOfInteger.length];
    while (b < paramArrayOfInteger.length) {
      arrayOfInt[b] = paramArrayOfInteger[b].intValue();
      b++;
    } 
    return arrayOfInt;
  }
  
  public static int[] toPrimitive(Integer[] paramArrayOfInteger, int paramInt) {
    if (paramArrayOfInteger == null)
      return null; 
    int i = paramArrayOfInteger.length;
    byte b = 0;
    if (i == 0)
      return new int[0]; 
    int[] arrayOfInt = new int[paramArrayOfInteger.length];
    while (b < paramArrayOfInteger.length) {
      Integer integer = paramArrayOfInteger[b];
      if (integer == null) {
        i = paramInt;
      } else {
        i = integer.intValue();
      } 
      arrayOfInt[b] = i;
      b++;
    } 
    return arrayOfInt;
  }
  
  public static long[] toPrimitive(Long[] paramArrayOfLong) {
    if (paramArrayOfLong == null)
      return null; 
    int i = paramArrayOfLong.length;
    byte b = 0;
    if (i == 0)
      return new long[0]; 
    long[] arrayOfLong = new long[paramArrayOfLong.length];
    while (b < paramArrayOfLong.length) {
      arrayOfLong[b] = paramArrayOfLong[b].longValue();
      b++;
    } 
    return arrayOfLong;
  }
  
  public static long[] toPrimitive(Long[] paramArrayOfLong, long paramLong) {
    if (paramArrayOfLong == null)
      return null; 
    int i = paramArrayOfLong.length;
    byte b = 0;
    if (i == 0)
      return new long[0]; 
    long[] arrayOfLong = new long[paramArrayOfLong.length];
    while (b < paramArrayOfLong.length) {
      long l;
      Long long_ = paramArrayOfLong[b];
      if (long_ == null) {
        l = paramLong;
      } else {
        l = long_.longValue();
      } 
      arrayOfLong[b] = l;
      b++;
    } 
    return arrayOfLong;
  }
  
  public static short[] toPrimitive(Short[] paramArrayOfShort) {
    if (paramArrayOfShort == null)
      return null; 
    int i = paramArrayOfShort.length;
    byte b = 0;
    if (i == 0)
      return new short[0]; 
    short[] arrayOfShort = new short[paramArrayOfShort.length];
    while (b < paramArrayOfShort.length) {
      arrayOfShort[b] = paramArrayOfShort[b].shortValue();
      b++;
    } 
    return arrayOfShort;
  }
  
  public static short[] toPrimitive(Short[] paramArrayOfShort, short paramShort) {
    if (paramArrayOfShort == null)
      return null; 
    int i = paramArrayOfShort.length;
    byte b = 0;
    if (i == 0)
      return new short[0]; 
    short[] arrayOfShort = new short[paramArrayOfShort.length];
    while (b < paramArrayOfShort.length) {
      short s;
      Short short_ = paramArrayOfShort[b];
      if (short_ == null) {
        s = paramShort;
      } else {
        s = short_.shortValue();
      } 
      arrayOfShort[b] = s;
      b++;
    } 
    return arrayOfShort;
  }
  
  public static boolean[] toPrimitive(Boolean[] paramArrayOfBoolean) {
    if (paramArrayOfBoolean == null)
      return null; 
    int i = paramArrayOfBoolean.length;
    byte b = 0;
    if (i == 0)
      return new boolean[0]; 
    boolean[] arrayOfBoolean = new boolean[paramArrayOfBoolean.length];
    while (b < paramArrayOfBoolean.length) {
      arrayOfBoolean[b] = paramArrayOfBoolean[b].booleanValue();
      b++;
    } 
    return arrayOfBoolean;
  }
  
  public static boolean[] toPrimitive(Boolean[] paramArrayOfBoolean, boolean paramBoolean) {
    if (paramArrayOfBoolean == null)
      return null; 
    int i = paramArrayOfBoolean.length;
    byte b = 0;
    if (i == 0)
      return new boolean[0]; 
    boolean[] arrayOfBoolean = new boolean[paramArrayOfBoolean.length];
    while (b < paramArrayOfBoolean.length) {
      boolean bool;
      Boolean bool1 = paramArrayOfBoolean[b];
      if (bool1 == null) {
        bool = paramBoolean;
      } else {
        bool = bool1.booleanValue();
      } 
      arrayOfBoolean[b] = bool;
      b++;
    } 
    return arrayOfBoolean;
  }
  
  public static String toString(Object paramObject) {
    if (paramObject == null)
      return "null"; 
    if (paramObject instanceof Object[])
      return Arrays.deepToString((Object[])paramObject); 
    if (paramObject instanceof boolean[])
      return Arrays.toString((boolean[])paramObject); 
    if (paramObject instanceof byte[])
      return Arrays.toString((byte[])paramObject); 
    if (paramObject instanceof char[])
      return Arrays.toString((char[])paramObject); 
    if (paramObject instanceof double[])
      return Arrays.toString((double[])paramObject); 
    if (paramObject instanceof float[])
      return Arrays.toString((float[])paramObject); 
    if (paramObject instanceof int[])
      return Arrays.toString((int[])paramObject); 
    if (paramObject instanceof long[])
      return Arrays.toString((long[])paramObject); 
    if (paramObject instanceof short[])
      return Arrays.toString((short[])paramObject); 
    throw new IllegalArgumentException("Array has incompatible type: " + paramObject.getClass());
  }
  
  public static interface Closure<E> {
    void execute(int param1Int, E param1E);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ArrayUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */