package com.reandroid.archive;

import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.MergingIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Objects;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class PathTree<T> implements Comparable<PathTree<?>>, Iterable<PathTree<T>>, JSONConvert<JSONObject> {
    public static final String NAME_elements = "elements";
    public static final String NAME_path = "path";
    private final LinkedHashMap<String, PathTree<T>> elementsMap;
    private T item;
    private String name;
    private PathTree<T> parent;

    public PathTree(T t, String str) {
        this.item = t;
        this.name = str;
        this.elementsMap = new LinkedHashMap<>();
    }

    public PathTree(String str) {
        this(null, str);
    }

    public PathTree<T> copy() {
        return copy(getName());
    }

    public PathTree<T> copy(String str) {
        PathTree<T> pathTree = new PathTree<>(getItem(), str);
        pathTree.setItem(getItem());
        Iterator<PathTree<T>> it = iterator();
        while (it.hasNext()) {
            pathTree.add(it.next().copy());
        }
        return pathTree;
    }

    public void setName(String str) {
        String str2 = this.name;
        if (str2.equals(str)) {
            return;
        }
        this.name = str;
        PathTree<T> pathTree = this.parent;
        if (pathTree != null) {
            pathTree.elementsMap.remove(str2);
            pathTree.elementsMap.put(str, this);
        }
    }

    public void sort() {
        sort(true);
    }

    public void sort(boolean z) {
        sort(CompareUtil.getComparableComparator(), z);
    }

    public void sort(Comparator<? super PathTree<?>> comparator, boolean z) {
        LinkedHashMap<String, PathTree<T>> linkedHashMap = this.elementsMap;
        if (linkedHashMap.size() != 0) {
            PathTree<T>[] pathTreeArr = (PathTree[]) linkedHashMap.values().toArray(new PathTree[0]);
            Arrays.sort(pathTreeArr, comparator);
            linkedHashMap.clear();
            for (PathTree<T> pathTree : pathTreeArr) {
                linkedHashMap.put(pathTree.getName(), pathTree);
            }
            if (z) {
                for (PathTree<T> pathTree2 : pathTreeArr) {
                    pathTree2.sort(comparator, true);
                }
            }
        }
    }

    public List<PathTree<T>> toList() {
        return ArrayCollection.m177of((Iterable) this.elementsMap.values());
    }

    @Override // java.lang.Iterable
    public Iterator<PathTree<T>> iterator() {
        return this.elementsMap.values().iterator();
    }

    public Iterator<PathTree<T>> getFiles() {
        return new MergingIterator(ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.archive.PathTree$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return PathTree.lambda$getFiles$0((PathTree) obj);
            }
        }));
    }

    static /* synthetic */ Iterator lambda$getFiles$0(PathTree pathTree) {
        if (pathTree.isFile()) {
            return SingleIterator.m208of(pathTree);
        }
        return pathTree.getFiles();
    }

    public Iterator<T> getFileItems() {
        return ComputeIterator.m186of(getFiles(), new Function() { // from class: com.reandroid.archive.PathTree$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((PathTree) obj).getItem();
            }
        });
    }

    public int size() {
        return this.elementsMap.size();
    }

    public boolean contains(String str) {
        return this.elementsMap.containsKey(str);
    }

    public PathTree<T> remove(String str) {
        return this.elementsMap.remove(str);
    }

    public PathTree<T> getOrCreate(String str) {
        PathTree<T> pathTree = get(str);
        if (pathTree != null) {
            return pathTree;
        }
        PathTree<T> pathTree2 = new PathTree<>(str);
        add(pathTree2);
        return pathTree2;
    }

    public PathTree<T> get(String str) {
        return this.elementsMap.get(str);
    }

    public PathTree<T> find(String str) {
        if (str.equals(getName())) {
            return this;
        }
        int indexOf = str.indexOf(47);
        if (indexOf >= 0) {
            int i = indexOf + 1;
            String substring = str.substring(0, i);
            String substring2 = str.substring(i);
            PathTree<T> pathTree = get(substring);
            return (pathTree == null || substring2.length() == 0) ? pathTree : pathTree.find(substring2);
        }
        if (str.length() > 0) {
            return get(str);
        }
        return null;
    }

    public PathTree<T> add(String str, T t) {
        int indexOf = str.indexOf(47);
        if (indexOf >= 0) {
            int i = indexOf + 1;
            String substring = str.substring(0, i);
            String substring2 = str.substring(i);
            PathTree<T> orCreate = getOrCreate(substring);
            if (substring2.length() == 0) {
                orCreate.setItemNonNull(t);
                return orCreate;
            }
            return orCreate.add(substring2, t);
        }
        if (str.length() <= 0) {
            return this;
        }
        PathTree<T> orCreate2 = getOrCreate(str);
        orCreate2.setItem(t);
        return orCreate2;
    }

    public boolean add(PathTree<T> pathTree) {
        if (pathTree == null) {
            return false;
        }
        pathTree.setParent(this);
        this.elementsMap.put(pathTree.getName(), pathTree);
        return true;
    }

    public T getItem() {
        return this.item;
    }

    public void setItem(T t) {
        this.item = t;
    }

    private void setItemNonNull(T t) {
        if (t != null) {
            setItem(t);
        }
    }

    public boolean isDirectory() {
        return getName().endsWith("/");
    }

    public boolean isFile() {
        return !isDirectory();
    }

    public boolean isRoot() {
        return isDirectory() && getParent() == null;
    }

    public String getName() {
        return this.name;
    }

    public PathTree<T> getParent() {
        return this.parent;
    }

    public void setParent(PathTree<T> pathTree) {
        if (pathTree != this) {
            this.parent = pathTree;
        }
    }

    public int getDepth() {
        int i = 0;
        while (this != null && !this.isRoot()) {
            i++;
            this = this.getParent();
        }
        return i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private PathTree<?>[] getParentElements() {
        int depth = getDepth();
        PathTree<?>[] pathTreeArr = new PathTree[depth];
        int i = depth - 1;
        while (this != null && !this.isRoot()) {
            pathTreeArr[i] = this;
            i--;
            this = this.getParent();
        }
        return pathTreeArr;
    }

    public String getPath() {
        StringBuilder sb = new StringBuilder();
        for (PathTree<?> pathTree : getParentElements()) {
            sb.append(pathTree.getName());
        }
        return sb.toString();
    }

    @Override // java.lang.Comparable
    public int compareTo(PathTree<?> pathTree) {
        boolean isDirectory = isDirectory();
        if (isDirectory != pathTree.isDirectory()) {
            return isDirectory ? -1 : 1;
        }
        String name = getName();
        String name2 = pathTree.getName();
        if (isDirectory) {
            name = name.substring(0, name.length() - 1);
            name2 = name2.substring(0, name2.length() - 1);
        }
        return StringsUtil.toLowercase(name).compareTo(StringsUtil.toLowercase(name2));
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray(NAME_elements);
        if (optJSONArray != null) {
            int length = optJSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObject2 = optJSONArray.getJSONObject(i);
                getOrCreate(getName(jSONObject2.optString(NAME_path, ""))).fromJson(jSONObject2);
            }
        }
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(NAME_path, getPath());
        JSONArray jSONArray = new JSONArray();
        Iterator<PathTree<T>> it = iterator();
        while (it.hasNext()) {
            jSONArray.put(it.next().toJson());
        }
        if (!jSONArray.isEmpty()) {
            jSONObject.put(NAME_elements, jSONArray);
        }
        return jSONObject;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof PathTree) {
            return Objects.equals(getName(), ((PathTree) obj).getName());
        }
        return false;
    }

    public int hashCode() {
        return getName().hashCode();
    }

    public String toString() {
        return getPath();
    }

    public static <T1> PathTree<T1> newRoot() {
        return new PathTree<>("/");
    }

    public static Iterator<String> sortPaths(Iterator<String> it) {
        PathTree newRoot = newRoot();
        while (it.hasNext()) {
            String next = it.next();
            newRoot.add(next, next);
        }
        newRoot.sort();
        return newRoot.getFileItems();
    }

    private static String getName(String str) {
        int length = str.length();
        if (length < 2) {
            return str;
        }
        int i = length - 1;
        boolean z = false;
        if (str.charAt(i) == '/') {
            str = str.substring(0, i);
            z = true;
        }
        int lastIndexOf = str.lastIndexOf(47);
        if (lastIndexOf >= 0) {
            str = str.substring(lastIndexOf + 1);
        }
        return z ? str + '/' : str;
    }
}
