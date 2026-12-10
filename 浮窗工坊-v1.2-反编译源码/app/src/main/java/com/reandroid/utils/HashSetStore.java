package com.reandroid.utils;

import com.reandroid.utils.collection.ArrayIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class HashSetStore {
    public static boolean isEmpty(Object obj) {
        if (obj == null) {
            return true;
        }
        if (obj.getClass() == ObjectsSet.class) {
            return ((ObjectsSet) obj).isEmpty();
        }
        return false;
    }

    public static int size(Object obj) {
        if (obj == null) {
            return 0;
        }
        if (obj.getClass() == ObjectsSet.class) {
            return ((ObjectsSet) obj).size();
        }
        return 1;
    }

    public static boolean contains(Object obj, Object obj2) {
        if (obj == null) {
            return false;
        }
        if (obj.getClass() == ObjectsSet.class) {
            return ((ObjectsSet) obj).contains(obj2);
        }
        return obj.equals(obj2);
    }

    public static <T> boolean containsIf(Object obj, Predicate<T> predicate) {
        return iteratorIf(obj, predicate).hasNext();
    }

    public static Object clear(Object obj) {
        if (obj == null || obj.getClass() != ObjectsSet.class) {
            return null;
        }
        ((ObjectsSet) obj).clear();
        return null;
    }

    public static <T> Iterator<T> iterator(Object obj) throws ClassCastException {
        Object m208of;
        if (obj == null) {
            m208of = EmptyIterator.m187of();
        } else if (obj.getClass() == ObjectsSet.class) {
            m208of = ((ObjectsSet) obj).iterator();
        } else {
            m208of = SingleIterator.m208of(obj);
        }
        return (Iterator) ObjectsUtil.cast(m208of);
    }

    public static <T> Iterator<T> iterator(Object obj, Class<T> cls) throws ClassCastException {
        Iterator<T> m187of;
        if (obj == null) {
            m187of = EmptyIterator.m187of();
        } else if (obj.getClass() == ObjectsSet.class) {
            m187of = ((ObjectsSet) obj).iterator(cls);
        } else if (cls.isInstance(obj)) {
            m187of = SingleIterator.m208of(obj);
        } else {
            m187of = EmptyIterator.m187of();
        }
        return (Iterator) ObjectsUtil.cast(m187of);
    }

    public static <T> Iterator<T> clonedIterator(Object obj) throws ClassCastException {
        Iterator<Object> m208of;
        if (obj == null) {
            m208of = EmptyIterator.m187of();
        } else if (obj.getClass() == ObjectsSet.class) {
            m208of = ((ObjectsSet) obj).clonedIterator();
        } else {
            m208of = SingleIterator.m208of(obj);
        }
        return (Iterator) ObjectsUtil.cast(m208of);
    }

    public static <T> Iterator<T> iteratorIf(Object obj, Predicate<T> predicate) throws ClassCastException {
        return FilterIterator.m191of(iterator(obj), predicate);
    }

    public static Object remove(Object obj, Object obj2) {
        if (obj2 == null || obj == null || obj2 == obj) {
            return null;
        }
        if (obj.getClass() != ObjectsSet.class) {
            if (obj.equals(obj2)) {
                return null;
            }
            return obj;
        }
        ObjectsSet objectsSet = (ObjectsSet) obj;
        objectsSet.remove(obj2);
        int size = objectsSet.size();
        if (size == 0) {
            return null;
        }
        return size == 1 ? objectsSet.iterator().next() : objectsSet;
    }

    public static Object add(Object obj, Object obj2) {
        ObjectsSet objectsSet;
        Object obj3 = obj;
        obj3 = obj;
        if (obj2 != null && obj2 != obj) {
            if (obj == null) {
                return obj2;
            }
            if (obj.getClass() == ObjectsSet.class) {
                objectsSet = (ObjectsSet) obj;
            } else {
                ObjectsSet objectsSet2 = new ObjectsSet();
                objectsSet2.add(obj);
                objectsSet = objectsSet2;
            }
            objectsSet.add(obj2);
            obj3 = objectsSet;
        }
        return obj3;
    }

    public static Object addAll(Object obj, Iterator<?> it) {
        ObjectsSet objectsSet;
        if (it == null || !it.hasNext()) {
            return obj;
        }
        Object next = it.next();
        if (!it.hasNext()) {
            return add(obj, next);
        }
        if (obj != null && obj.getClass() == ObjectsSet.class) {
            objectsSet = (ObjectsSet) obj;
        } else {
            ObjectsSet objectsSet2 = new ObjectsSet();
            if (obj != null) {
                objectsSet2.add(obj);
            }
            objectsSet = objectsSet2;
        }
        objectsSet.add(next);
        objectsSet.add(it.next());
        objectsSet.addAll(it);
        int size = objectsSet.size();
        if (size == 0) {
            return null;
        }
        return size == 1 ? objectsSet.iterator().next() : objectsSet;
    }

    public static Object addAll(Object obj, Collection<?> collection) {
        ObjectsSet objectsSet;
        if (collection == null || collection.isEmpty()) {
            return obj;
        }
        if (obj != null) {
            if (obj.getClass() == ObjectsSet.class) {
                objectsSet = (ObjectsSet) obj;
                objectsSet.addAll(collection);
            } else {
                ObjectsSet objectsSet2 = new ObjectsSet();
                objectsSet2.add(obj);
                objectsSet2.addAll(collection);
                objectsSet = objectsSet2;
            }
        } else {
            objectsSet = new ObjectsSet(collection);
        }
        int size = objectsSet.size();
        if (size == 0) {
            return null;
        }
        return size == 1 ? objectsSet.getFirst() : objectsSet;
    }

    public static Object addAll(Object obj, Object[] objArr) {
        ObjectsSet objectsSet;
        if (objArr == null || objArr.length == 0) {
            return obj;
        }
        if (obj != null) {
            if (obj.getClass() == ObjectsSet.class) {
                objectsSet = (ObjectsSet) obj;
                objectsSet.addAll(objArr);
            } else {
                ObjectsSet objectsSet2 = new ObjectsSet();
                objectsSet2.add(obj);
                objectsSet2.addAll(objArr);
                objectsSet = objectsSet2;
            }
        } else {
            objectsSet = new ObjectsSet(objArr);
        }
        int size = objectsSet.size();
        if (size == 0) {
            return null;
        }
        return size == 1 ? objectsSet.getFirst() : objectsSet;
    }

    public static void collect(Object obj, Object[] objArr) {
        if (obj == null || objArr == null || objArr.length == 0) {
            return;
        }
        if (obj.getClass() == ObjectsSet.class) {
            ((ObjectsSet) obj).toArrayFill(objArr);
        } else {
            objArr[0] = obj;
        }
    }

    public static Object create(Object[] objArr) {
        int length;
        if (objArr == null || (length = objArr.length) == 0) {
            return null;
        }
        if (length == 1) {
            return objArr[0];
        }
        return new ObjectsSet(objArr);
    }

    public static Object create(Iterator<?> it) {
        if (it == null || !it.hasNext()) {
            return null;
        }
        Object next = it.next();
        if (!it.hasNext()) {
            return next;
        }
        ObjectsSet objectsSet = new ObjectsSet();
        objectsSet.add(next);
        objectsSet.addAll(it);
        return objectsSet;
    }

    static final class ObjectsSet extends HashSet<Object> {
        ObjectsSet() {
        }

        ObjectsSet(Object[] objArr) {
            super(objArr.length);
            for (Object obj : objArr) {
                add(obj);
            }
        }

        ObjectsSet(Collection<?> collection) {
            super(collection);
        }

        public <T> Iterator<T> iterator(Class<? extends T> cls) {
            return (Iterator) ObjectsUtil.cast(InstanceIterator.m194of(iterator(), cls));
        }

        public Object getFirst() {
            if (isEmpty()) {
                return null;
            }
            return iterator().next();
        }

        public Iterator<Object> clonedIterator() {
            return ArrayIterator.m179of(toArray());
        }

        public void addAll(Iterator<?> it) {
            while (it.hasNext()) {
                add(it.next());
            }
        }

        public void addAll(Object[] objArr) {
            if (objArr != null) {
                for (Object obj : objArr) {
                    add(obj);
                }
            }
        }

        public void toArrayFill(Object[] objArr) {
            Object[] array = toArray();
            System.arraycopy(array, 0, objArr, 0, NumbersUtil.min(objArr.length, array.length));
        }
    }
}
