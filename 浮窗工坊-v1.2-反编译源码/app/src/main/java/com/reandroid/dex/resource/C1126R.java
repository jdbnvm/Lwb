package com.reandroid.dex.resource;

import com.reandroid.apk.XmlHelper;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.dex.dalvik.DalvikMemberClass;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexClass;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.model.DexMethod;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.UniqueIterator;
import com.reandroid.xml.XMLFactory;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import org.xmlpull.p020v1.XmlSerializer;

/* renamed from: com.reandroid.dex.resource.R */
/* loaded from: classes2.dex */
public class C1126R implements Iterable<RTypeItem> {
    private final DexClass dexClass;
    private final ArrayCollection<RTypeItem> typeList = new ArrayCollection<>();
    private boolean typeListLoaded;

    public C1126R(DexClass dexClass) {
        this.dexClass = dexClass;
    }

    @Override // java.lang.Iterable
    public Iterator<RTypeItem> iterator() {
        return getTypeList().iterator();
    }

    public Iterator<RStyleableType> getStyleables() {
        return InstanceIterator.m194of(getTypeList().iterator(), RStyleableType.class);
    }

    public Iterator<RDeclareStyleable> getRDeclareStyleables() {
        return new UniqueIterator(new IterableIterator<RStyleableType, RDeclareStyleable>(getStyleables()) { // from class: com.reandroid.dex.resource.R.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<RDeclareStyleable> iterator(RStyleableType rStyleableType) {
                return rStyleableType.getRDeclareStyleables();
            }
        });
    }

    public int size() {
        return getTypeList().size();
    }

    public List<RTypeItem> getTypeList() {
        loadTypes();
        return this.typeList;
    }

    private void loadTypes() {
        if (this.typeListLoaded) {
            return;
        }
        this.typeListLoaded = true;
        ArrayCollection<RTypeItem> arrayCollection = this.typeList;
        arrayCollection.clear();
        arrayCollection.addAll(ComputeIterator.m186of(getDexClass().getClassRepository().getDexClasses(), new Function() { // from class: com.reandroid.dex.resource.R$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return C1126R.this.createWithCheck((DexClass) obj);
            }
        }));
    }

    RTypeItem createWithCheck(DexClass dexClass) {
        if (!isChild(dexClass)) {
            return null;
        }
        RType createType = createType(dexClass);
        if (createType != null && createType.isValid()) {
            return createType;
        }
        RStyleableType createStyleableType = createStyleableType(dexClass);
        if (createStyleableType == null || !createStyleableType.isValid()) {
            return null;
        }
        return createStyleableType;
    }

    RType createType(DexClass dexClass) {
        if (dexClass != null) {
            return new RType(dexClass);
        }
        return null;
    }

    RStyleableType createStyleableType(DexClass dexClass) {
        if (dexClass != null) {
            return new RStyleableType(dexClass);
        }
        return null;
    }

    boolean isChild(DexClass dexClass) {
        if (dexClass == null || dexClass.isAbstract() || dexClass.isInterface() || dexClass.isEnum()) {
            return false;
        }
        TypeKey key = getKey();
        TypeKey key2 = dexClass.getKey();
        if (key.equals(key2) || !key.equalsPackage(key2)) {
            return false;
        }
        if (containsOnMembers(key)) {
            return true;
        }
        return key.equals(key2.getEnclosingClass());
    }

    private boolean containsOnMembers(TypeKey typeKey) {
        DalvikMemberClass m117of = DalvikMemberClass.m117of(getDexClass());
        if (m117of != null) {
            return m117of.contains(typeKey);
        }
        return false;
    }

    public String getName() {
        return getKey().getSimpleInnerName();
    }

    public TypeKey getKey() {
        return getDexClass().getKey();
    }

    public DexClass getDexClass() {
        return this.dexClass;
    }

    public void refresh() {
        this.typeListLoaded = false;
        loadTypes();
    }

    public boolean isValid() {
        DexClass dexClass = getDexClass();
        if (dexClass.isAbstract() || dexClass.isInterface() || dexClass.isEnum() || dexClass.isSynthetic() || dexClass.declaredFields().hasNext()) {
            return false;
        }
        Iterator<DexMethod> declaredMethods = dexClass.declaredMethods();
        while (declaredMethods.hasNext()) {
            if (!declaredMethods.next().isConstructor()) {
                return false;
            }
        }
        return isTypesValid();
    }

    private boolean isTypesValid() {
        Iterator<RTypeItem> it = iterator();
        boolean z = false;
        while (it.hasNext()) {
            if (!it.next().isValid()) {
                return false;
            }
            z = true;
        }
        return z;
    }

    public String toJavaString() {
        StringWriter stringWriter = new StringWriter();
        SmaliWriter smaliWriter = new SmaliWriter();
        smaliWriter.setWriter(stringWriter);
        try {
            appendJava(smaliWriter);
            smaliWriter.close();
        } catch (IOException unused) {
        }
        return stringWriter.toString();
    }

    public void appendJava(SmaliWriter smaliWriter) throws IOException {
        loadTypes();
        DexClass dexClass = getDexClass();
        smaliWriter.append("package ");
        smaliWriter.append((CharSequence) dexClass.getKey().getPackageSourceName());
        smaliWriter.append(';');
        smaliWriter.newLine();
        smaliWriter.newLine();
        smaliWriter.appendModifiers(dexClass.getAccessFlags());
        smaliWriter.append("class ");
        smaliWriter.append((CharSequence) getName());
        smaliWriter.append(" {");
        smaliWriter.indentPlus();
        Iterator<RTypeItem> it = iterator();
        while (it.hasNext()) {
            RTypeItem next = it.next();
            smaliWriter.newLine();
            next.appendJava(smaliWriter);
        }
        smaliWriter.indentMinus();
        smaliWriter.newLine();
        smaliWriter.append('}');
    }

    public String toXml(TableBlock tableBlock) throws IOException {
        StringWriter stringWriter = new StringWriter();
        XmlSerializer newSerializer = XMLFactory.newSerializer(stringWriter);
        serialize(tableBlock, newSerializer);
        newSerializer.flush();
        stringWriter.close();
        return stringWriter.toString();
    }

    public void serialize(TableBlock tableBlock, XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.startDocument("utf8", null);
        XmlHelper.setIndent(xmlSerializer, true);
        xmlSerializer.startTag(null, XmlHelper.RESOURCES_TAG);
        Iterator<RDeclareStyleable> rDeclareStyleables = getRDeclareStyleables();
        while (rDeclareStyleables.hasNext()) {
            rDeclareStyleables.next().serialize(tableBlock, xmlSerializer);
        }
        xmlSerializer.endTag(null, XmlHelper.RESOURCES_TAG);
        xmlSerializer.endDocument();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof C1126R) {
            return getKey().equals(((C1126R) obj).getKey());
        }
        return false;
    }

    public int hashCode() {
        return getKey().hashCode();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        boolean z = this.typeListLoaded;
        if (!z) {
            sb.append("NOT-LOADED: ");
        }
        sb.append(getKey());
        if (z) {
            sb.append(", size = ");
            sb.append(size());
        }
        return sb.toString();
    }

    static C1126R createValid(DexClass dexClass) {
        C1126R create = create(dexClass);
        if (create == null || !create.isValid()) {
            return null;
        }
        return create;
    }

    static C1126R create(DexClass dexClass) {
        if (dexClass != null) {
            return new C1126R(dexClass);
        }
        return null;
    }

    public static Iterator<C1126R> findAll(DexClassRepository dexClassRepository) {
        return findAll(dexClassRepository.getDexClasses());
    }

    public static Iterator<C1126R> findAll(Iterator<? extends DexClass> it) {
        return ComputeIterator.m186of(it, new Function() { // from class: com.reandroid.dex.resource.R$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return C1126R.createValid((DexClass) obj);
            }
        });
    }
}
