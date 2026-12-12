package com.blankj.utilcode.util;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import java.util.TreeSet;

public final class CollectionUtils {
  private CollectionUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static <E> void addAll(Collection<E> paramCollection, Enumeration<E> paramEnumeration) {
    if (paramCollection != null && paramEnumeration != null)
      while (paramEnumeration.hasMoreElements())
        paramCollection.add(paramEnumeration.nextElement());  
  }
  
  public static <E> void addAll(Collection<E> paramCollection, Iterator<E> paramIterator) {
    if (paramCollection != null && paramIterator != null)
      while (paramIterator.hasNext())
        paramCollection.add(paramIterator.next());  
  }
  
  public static <E> void addAll(Collection<E> paramCollection, E[] paramArrayOfE) {
    if (paramCollection != null && paramArrayOfE != null && paramArrayOfE.length != 0)
      paramCollection.addAll(Arrays.asList(paramArrayOfE)); 
  }
  
  public static <E> boolean addIgnoreNull(Collection<E> paramCollection, E paramE) {
    boolean bool2 = false;
    if (paramCollection == null)
      return false; 
    boolean bool1 = bool2;
    if (paramE != null) {
      bool1 = bool2;
      if (paramCollection.add(paramE))
        bool1 = true; 
    } 
    return bool1;
  }
  
  public static <E> int cardinality(E paramE, Collection<E> paramCollection) {
    Iterator<E> iterator;
    byte b2 = 0;
    byte b1 = 0;
    if (paramCollection == null)
      return 0; 
    if (paramCollection instanceof java.util.Set)
      return paramCollection.contains(paramE); 
    if (paramE == null) {
      iterator = paramCollection.iterator();
      while (true) {
        b2 = b1;
        if (iterator.hasNext()) {
          if (iterator.next() == null)
            b1++; 
          continue;
        } 
        break;
      } 
    } else {
      Iterator<E> iterator1 = paramCollection.iterator();
      b1 = b2;
      while (true) {
        b2 = b1;
        if (iterator1.hasNext()) {
          if (iterator.equals(iterator1.next()))
            b1++; 
          continue;
        } 
        break;
      } 
    } 
    return b2;
  }
  
  public static <E1, E2> Collection<E2> collect(Collection<E1> paramCollection, Transformer<E1, E2> paramTransformer) {
    ArrayList<E2> arrayList = new ArrayList();
    if (paramCollection != null && paramTransformer != null) {
      Iterator<E1> iterator = paramCollection.iterator();
      while (iterator.hasNext())
        arrayList.add(paramTransformer.transform(iterator.next())); 
    } 
    return arrayList;
  }
  
  public static boolean containsAny(Collection paramCollection1, Collection paramCollection2) {
    if (paramCollection1 != null && paramCollection2 != null) {
      Iterator iterator;
      if (paramCollection1.size() < paramCollection2.size()) {
        iterator = paramCollection1.iterator();
        while (iterator.hasNext()) {
          if (paramCollection2.contains(iterator.next()))
            return true; 
        } 
      } else {
        Iterator iterator1 = paramCollection2.iterator();
        while (iterator1.hasNext()) {
          if (iterator.contains(iterator1.next()))
            return true; 
        } 
      } 
    } 
    return false;
  }
  
  public static <E> int countMatches(Collection<E> paramCollection, Predicate<E> paramPredicate) {
    byte b3 = 0;
    byte b1 = 0;
    byte b2 = b3;
    if (paramCollection != null)
      if (paramPredicate == null) {
        b2 = b3;
      } else {
        Iterator<E> iterator = paramCollection.iterator();
        while (true) {
          b2 = b1;
          if (iterator.hasNext()) {
            if (paramPredicate.evaluate(iterator.next()))
              b1++; 
            continue;
          } 
          break;
        } 
      }  
    return b2;
  }
  
  public static Collection disjunction(Collection<?> paramCollection1, Collection<?> paramCollection2) {
    if (paramCollection1 == null && paramCollection2 == null)
      return new ArrayList(); 
    if (paramCollection1 == null)
      return new ArrayList(paramCollection2); 
    if (paramCollection2 == null)
      return new ArrayList(paramCollection1); 
    ArrayList<Collection<?>> arrayList = new ArrayList();
    Map<Object, Integer> map1 = getCardinalityMap(paramCollection1);
    Map<Object, Integer> map2 = getCardinalityMap(paramCollection2);
    paramCollection1 = new HashSet(paramCollection1);
    paramCollection1.addAll(paramCollection2);
    for (Collection<?> paramCollection2 : paramCollection1) {
      int i = Math.max(getFreq(paramCollection2, map1), getFreq(paramCollection2, map2));
      int j = Math.min(getFreq(paramCollection2, map1), getFreq(paramCollection2, map2));
      for (byte b = 0; b < i - j; b++)
        arrayList.add(paramCollection2); 
    } 
    return arrayList;
  }
  
  public static <E> boolean exists(Collection<E> paramCollection, Predicate<E> paramPredicate) {
    if (paramCollection != null && paramPredicate != null) {
      Iterator<E> iterator = paramCollection.iterator();
      while (iterator.hasNext()) {
        if (paramPredicate.evaluate(iterator.next()))
          return true; 
      } 
    } 
    return false;
  }
  
  public static <E> void filter(Collection<E> paramCollection, Predicate<E> paramPredicate) {
    if (paramCollection != null && paramPredicate != null) {
      Iterator<E> iterator = paramCollection.iterator();
      while (iterator.hasNext()) {
        if (!paramPredicate.evaluate(iterator.next()))
          iterator.remove(); 
      } 
    } 
  }
  
  public static <E> E find(Collection<E> paramCollection, Predicate<E> paramPredicate) {
    if (paramCollection != null && paramPredicate != null)
      for (Collection<E> paramCollection : paramCollection) {
        if (paramPredicate.evaluate((E)paramCollection))
          return (E)paramCollection; 
      }  
    return null;
  }
  
  public static <E> void forAllDo(Collection<E> paramCollection, Closure<E> paramClosure) {
    if (paramCollection != null && paramClosure != null) {
      Iterator<E> iterator = paramCollection.iterator();
      for (byte b = 0; iterator.hasNext(); b++)
        paramClosure.execute(b, iterator.next()); 
    } 
  }
  
  public static Object get(Object paramObject, int paramInt) {
    if (paramObject == null)
      return null; 
    if (paramInt >= 0) {
      if (paramObject instanceof Map)
        return get(((Map)paramObject).entrySet().iterator(), paramInt); 
      if (paramObject instanceof List)
        return ((List)paramObject).get(paramInt); 
      if (paramObject instanceof Object[])
        return ((Object[])paramObject)[paramInt]; 
      if (paramObject instanceof Iterator) {
        paramObject = paramObject;
        while (paramObject.hasNext()) {
          if (--paramInt == -1)
            return paramObject.next(); 
          paramObject.next();
        } 
        throw new IndexOutOfBoundsException("Entry does not exist: " + paramInt);
      } 
      if (paramObject instanceof Collection)
        return get(((Collection)paramObject).iterator(), paramInt); 
      if (paramObject instanceof Enumeration) {
        paramObject = paramObject;
        while (paramObject.hasMoreElements()) {
          if (--paramInt == -1)
            return paramObject.nextElement(); 
          paramObject.nextElement();
        } 
        throw new IndexOutOfBoundsException("Entry does not exist: " + paramInt);
      } 
      try {
        return Array.get(paramObject, paramInt);
      } catch (IllegalArgumentException illegalArgumentException) {
        throw new IllegalArgumentException("Unsupported object type: " + paramObject.getClass().getName());
      } 
    } 
    throw new IndexOutOfBoundsException("Index cannot be negative: " + paramInt);
  }
  
  public static Map<Object, Integer> getCardinalityMap(Collection paramCollection) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    if (paramCollection == null)
      return (Map)hashMap; 
    for (Object object : paramCollection) {
      Integer integer = (Integer)hashMap.get(object);
      if (integer == null) {
        hashMap.put(object, Integer.valueOf(1));
        continue;
      } 
      hashMap.put(object, Integer.valueOf(integer.intValue() + 1));
    } 
    return (Map)hashMap;
  }
  
  private static int getFreq(Object paramObject, Map paramMap) {
    paramObject = paramMap.get(paramObject);
    return (paramObject != null) ? paramObject.intValue() : 0;
  }
  
  public static Collection intersection(Collection<?> paramCollection1, Collection<?> paramCollection2) {
    if (paramCollection1 == null || paramCollection2 == null)
      return new ArrayList(); 
    ArrayList<Collection<?>> arrayList = new ArrayList();
    Map<Object, Integer> map2 = getCardinalityMap(paramCollection1);
    Map<Object, Integer> map1 = getCardinalityMap(paramCollection2);
    paramCollection1 = new HashSet(paramCollection1);
    paramCollection1.addAll(paramCollection2);
    for (Collection<?> paramCollection1 : paramCollection1) {
      int i = Math.min(getFreq(paramCollection1, map2), getFreq(paramCollection1, map1));
      for (byte b = 0; b < i; b++)
        arrayList.add(paramCollection1); 
    } 
    return arrayList;
  }
  
  public static boolean isEmpty(Collection paramCollection) {
    return (paramCollection == null || paramCollection.size() == 0);
  }
  
  public static boolean isEqualCollection(Collection paramCollection1, Collection paramCollection2) {
    if (paramCollection1 == null || paramCollection2 == null)
      return false; 
    if (paramCollection1.size() != paramCollection2.size())
      return false; 
    Map<Object, Integer> map1 = getCardinalityMap(paramCollection1);
    Map<Object, Integer> map2 = getCardinalityMap(paramCollection2);
    if (map1.size() != map2.size())
      return false; 
    for (Collection paramCollection2 : map1.keySet()) {
      if (getFreq(paramCollection2, map1) != getFreq(paramCollection2, map2))
        return false; 
    } 
    return true;
  }
  
  public static boolean isNotEmpty(Collection paramCollection) {
    return isEmpty(paramCollection) ^ true;
  }
  
  public static boolean isProperSubCollection(Collection paramCollection1, Collection paramCollection2) {
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (paramCollection1 != null)
      if (paramCollection2 == null) {
        bool1 = bool2;
      } else {
        bool1 = bool2;
        if (paramCollection1.size() < paramCollection2.size()) {
          bool1 = bool2;
          if (isSubCollection(paramCollection1, paramCollection2))
            bool1 = true; 
        } 
      }  
    return bool1;
  }
  
  public static boolean isSubCollection(Collection paramCollection1, Collection paramCollection2) {
    if (paramCollection1 == null || paramCollection2 == null)
      return false; 
    Map<Object, Integer> map2 = getCardinalityMap(paramCollection1);
    Map<Object, Integer> map1 = getCardinalityMap(paramCollection2);
    for (Object object : paramCollection1) {
      if (getFreq(object, map2) > getFreq(object, map1))
        return false; 
    } 
    return true;
  }
  
  @SafeVarargs
  public static <E> ArrayList<E> newArrayList(E... paramVarArgs) {
    ArrayList<E> arrayList = new ArrayList();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++)
        arrayList.add(paramVarArgs[b]); 
    } 
    return arrayList;
  }
  
  @SafeVarargs
  public static <E> ArrayList<E> newArrayListNotNull(E... paramVarArgs) {
    ArrayList<E> arrayList = new ArrayList();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        E e = paramVarArgs[b];
        if (e != null)
          arrayList.add(e); 
      } 
    } 
    return arrayList;
  }
  
  @SafeVarargs
  public static <E> HashSet<E> newHashSet(E... paramVarArgs) {
    HashSet<E> hashSet = new HashSet();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++)
        hashSet.add(paramVarArgs[b]); 
    } 
    return hashSet;
  }
  
  @SafeVarargs
  public static <E> HashSet<E> newHashSetNotNull(E... paramVarArgs) {
    HashSet<E> hashSet = new HashSet();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        E e = paramVarArgs[b];
        if (e != null)
          hashSet.add(e); 
      } 
    } 
    return hashSet;
  }
  
  @SafeVarargs
  public static <E> LinkedList<E> newLinkedList(E... paramVarArgs) {
    LinkedList<E> linkedList = new LinkedList();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++)
        linkedList.add(paramVarArgs[b]); 
    } 
    return linkedList;
  }
  
  @SafeVarargs
  public static <E> LinkedList<E> newLinkedListNotNull(E... paramVarArgs) {
    LinkedList<E> linkedList = new LinkedList();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        E e = paramVarArgs[b];
        if (e != null)
          linkedList.add(e); 
      } 
    } 
    return linkedList;
  }
  
  public static Collection newSynchronizedCollection(Collection<?> paramCollection) {
    return Collections.synchronizedCollection(paramCollection);
  }
  
  @SafeVarargs
  public static <E> TreeSet<E> newTreeSet(Comparator<E> paramComparator, E... paramVarArgs) {
    TreeSet<E> treeSet = new TreeSet<>(paramComparator);
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++)
        treeSet.add(paramVarArgs[b]); 
    } 
    return treeSet;
  }
  
  @SafeVarargs
  public static <E> TreeSet<E> newTreeSetNotNull(Comparator<E> paramComparator, E... paramVarArgs) {
    TreeSet<E> treeSet = new TreeSet<>(paramComparator);
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        E e = paramVarArgs[b];
        if (e != null)
          treeSet.add(e); 
      } 
    } 
    return treeSet;
  }
  
  public static Collection newUnmodifiableCollection(Collection<?> paramCollection) {
    return Collections.unmodifiableCollection(paramCollection);
  }
  
  @SafeVarargs
  public static <E> List<E> newUnmodifiableList(E... paramVarArgs) {
    return Collections.unmodifiableList(newArrayList(paramVarArgs));
  }
  
  @SafeVarargs
  public static <E> List<E> newUnmodifiableListNotNull(E... paramVarArgs) {
    return Collections.unmodifiableList(newArrayListNotNull(paramVarArgs));
  }
  
  public static <E> Collection<E> removeAll(Collection<E> paramCollection1, Collection<E> paramCollection2) {
    // Byte code:
    //   0: aload_0
    //   1: ifnonnull -> 12
    //   4: new java/util/ArrayList
    //   7: dup
    //   8: invokespecial <init> : ()V
    //   11: areturn
    //   12: aload_1
    //   13: ifnonnull -> 25
    //   16: new java/util/ArrayList
    //   19: dup
    //   20: aload_0
    //   21: invokespecial <init> : (Ljava/util/Collection;)V
    //   24: areturn
    //   25: new java/util/ArrayList
    //   28: dup
    //   29: invokespecial <init> : ()V
    //   32: astore_2
    //   33: aload_0
    //   34: invokeinterface iterator : ()Ljava/util/Iterator;
    //   39: astore_0
    //   40: aload_0
    //   41: invokeinterface hasNext : ()Z
    //   46: ifeq -> 77
    //   49: aload_0
    //   50: invokeinterface next : ()Ljava/lang/Object;
    //   55: astore_3
    //   56: aload_1
    //   57: aload_3
    //   58: invokeinterface contains : (Ljava/lang/Object;)Z
    //   63: ifne -> 40
    //   66: aload_2
    //   67: aload_3
    //   68: invokeinterface add : (Ljava/lang/Object;)Z
    //   73: pop
    //   74: goto -> 40
    //   77: aload_2
    //   78: areturn
  }
  
  public static <E> Collection<E> retainAll(Collection<E> paramCollection1, Collection<E> paramCollection2) {
    // Byte code:
    //   0: aload_0
    //   1: ifnull -> 65
    //   4: aload_1
    //   5: ifnonnull -> 11
    //   8: goto -> 65
    //   11: new java/util/ArrayList
    //   14: dup
    //   15: invokespecial <init> : ()V
    //   18: astore_2
    //   19: aload_0
    //   20: invokeinterface iterator : ()Ljava/util/Iterator;
    //   25: astore_0
    //   26: aload_0
    //   27: invokeinterface hasNext : ()Z
    //   32: ifeq -> 63
    //   35: aload_0
    //   36: invokeinterface next : ()Ljava/lang/Object;
    //   41: astore_3
    //   42: aload_1
    //   43: aload_3
    //   44: invokeinterface contains : (Ljava/lang/Object;)Z
    //   49: ifeq -> 26
    //   52: aload_2
    //   53: aload_3
    //   54: invokeinterface add : (Ljava/lang/Object;)Z
    //   59: pop
    //   60: goto -> 26
    //   63: aload_2
    //   64: areturn
    //   65: new java/util/ArrayList
    //   68: dup
    //   69: invokespecial <init> : ()V
    //   72: areturn
  }
  
  public static <E> Collection<E> select(Collection<E> paramCollection, Predicate<E> paramPredicate) {
    // Byte code:
    //   0: aload_0
    //   1: ifnull -> 69
    //   4: aload_1
    //   5: ifnonnull -> 11
    //   8: goto -> 69
    //   11: new java/util/ArrayList
    //   14: dup
    //   15: aload_0
    //   16: invokeinterface size : ()I
    //   21: invokespecial <init> : (I)V
    //   24: astore_2
    //   25: aload_0
    //   26: invokeinterface iterator : ()Ljava/util/Iterator;
    //   31: astore_0
    //   32: aload_0
    //   33: invokeinterface hasNext : ()Z
    //   38: ifeq -> 67
    //   41: aload_0
    //   42: invokeinterface next : ()Ljava/lang/Object;
    //   47: astore_3
    //   48: aload_1
    //   49: aload_3
    //   50: invokeinterface evaluate : (Ljava/lang/Object;)Z
    //   55: ifeq -> 32
    //   58: aload_2
    //   59: aload_3
    //   60: invokevirtual add : (Ljava/lang/Object;)Z
    //   63: pop
    //   64: goto -> 32
    //   67: aload_2
    //   68: areturn
    //   69: new java/util/ArrayList
    //   72: dup
    //   73: invokespecial <init> : ()V
    //   76: areturn
  }
  
  public static <E> Collection<E> selectRejected(Collection<E> paramCollection, Predicate<E> paramPredicate) {
    // Byte code:
    //   0: aload_0
    //   1: ifnull -> 69
    //   4: aload_1
    //   5: ifnonnull -> 11
    //   8: goto -> 69
    //   11: new java/util/ArrayList
    //   14: dup
    //   15: aload_0
    //   16: invokeinterface size : ()I
    //   21: invokespecial <init> : (I)V
    //   24: astore_2
    //   25: aload_0
    //   26: invokeinterface iterator : ()Ljava/util/Iterator;
    //   31: astore_0
    //   32: aload_0
    //   33: invokeinterface hasNext : ()Z
    //   38: ifeq -> 67
    //   41: aload_0
    //   42: invokeinterface next : ()Ljava/lang/Object;
    //   47: astore_3
    //   48: aload_1
    //   49: aload_3
    //   50: invokeinterface evaluate : (Ljava/lang/Object;)Z
    //   55: ifne -> 32
    //   58: aload_2
    //   59: aload_3
    //   60: invokevirtual add : (Ljava/lang/Object;)Z
    //   63: pop
    //   64: goto -> 32
    //   67: aload_2
    //   68: areturn
    //   69: new java/util/ArrayList
    //   72: dup
    //   73: invokespecial <init> : ()V
    //   76: areturn
  }
  
  public static <T> void shuffle(List<T> paramList) {
    Collections.shuffle(paramList);
  }
  
  public static int size(Object paramObject) {
    int i = 0;
    int j = 0;
    if (paramObject == null)
      return 0; 
    if (paramObject instanceof Map) {
      i = ((Map)paramObject).size();
    } else if (paramObject instanceof Collection) {
      i = ((Collection)paramObject).size();
    } else if (paramObject instanceof Object[]) {
      i = ((Object[])paramObject).length;
    } else if (paramObject instanceof Iterator) {
      paramObject = paramObject;
      while (true) {
        i = j;
        if (paramObject.hasNext()) {
          j++;
          paramObject.next();
          continue;
        } 
        break;
      } 
    } else if (paramObject instanceof Enumeration) {
      paramObject = paramObject;
      j = i;
      while (true) {
        i = j;
        if (paramObject.hasMoreElements()) {
          j++;
          paramObject.nextElement();
          continue;
        } 
        break;
      } 
    } else {
      try {
        return Array.getLength(paramObject);
      } catch (IllegalArgumentException illegalArgumentException) {
        throw new IllegalArgumentException("Unsupported object type: " + paramObject.getClass().getName());
      } 
    } 
    return i;
  }
  
  public static boolean sizeIsEmpty(Object paramObject) {
    boolean bool2 = true;
    boolean bool1 = true;
    if (paramObject == null)
      return true; 
    if (paramObject instanceof Collection)
      return ((Collection)paramObject).isEmpty(); 
    if (paramObject instanceof Map)
      return ((Map)paramObject).isEmpty(); 
    if (paramObject instanceof Object[]) {
      if (((Object[])paramObject).length != 0)
        bool1 = false; 
      return bool1;
    } 
    if (paramObject instanceof Iterator)
      return ((Iterator)paramObject).hasNext() ^ true; 
    if (paramObject instanceof Enumeration)
      return ((Enumeration)paramObject).hasMoreElements() ^ true; 
    try {
      int i = Array.getLength(paramObject);
      if (i == 0) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } catch (IllegalArgumentException illegalArgumentException) {
      throw new IllegalArgumentException("Unsupported object type: " + paramObject.getClass().getName());
    } 
  }
  
  public static Collection subtract(Collection<?> paramCollection1, Collection paramCollection2) {
    if (paramCollection1 == null)
      return new ArrayList(); 
    if (paramCollection2 == null)
      return new ArrayList(paramCollection1); 
    paramCollection1 = new ArrayList(paramCollection1);
    Iterator iterator = paramCollection2.iterator();
    while (iterator.hasNext())
      paramCollection1.remove(iterator.next()); 
    return paramCollection1;
  }
  
  public static String toString(Collection paramCollection) {
    return (paramCollection == null) ? "null" : paramCollection.toString();
  }
  
  public static <E1, E2> void transform(Collection<E1> paramCollection, Transformer<E1, E2> paramTransformer) {
    if (paramCollection != null && paramTransformer != null) {
      ListIterator<E1> listIterator;
      if (paramCollection instanceof List) {
        listIterator = ((List)paramCollection).listIterator();
        while (listIterator.hasNext())
          listIterator.set(paramTransformer.transform(listIterator.next())); 
      } else {
        Collection<E2> collection = collect((Collection<E1>)listIterator, paramTransformer);
        listIterator.clear();
        listIterator.addAll(collection);
      } 
    } 
  }
  
  public static Collection union(Collection<?> paramCollection1, Collection<?> paramCollection2) {
    if (paramCollection1 == null && paramCollection2 == null)
      return new ArrayList(); 
    if (paramCollection1 == null)
      return new ArrayList(paramCollection2); 
    if (paramCollection2 == null)
      return new ArrayList(paramCollection1); 
    ArrayList<Collection<?>> arrayList = new ArrayList();
    Map<Object, Integer> map1 = getCardinalityMap(paramCollection1);
    Map<Object, Integer> map2 = getCardinalityMap(paramCollection2);
    paramCollection1 = new HashSet(paramCollection1);
    paramCollection1.addAll(paramCollection2);
    for (Collection<?> paramCollection1 : paramCollection1) {
      int i = Math.max(getFreq(paramCollection1, map1), getFreq(paramCollection1, map2));
      for (byte b = 0; b < i; b++)
        arrayList.add(paramCollection1); 
    } 
    return arrayList;
  }
  
  public static interface Closure<E> {
    void execute(int param1Int, E param1E);
  }
  
  public static interface Predicate<E> {
    boolean evaluate(E param1E);
  }
  
  public static interface Transformer<E1, E2> {
    E2 transform(E1 param1E1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CollectionUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */