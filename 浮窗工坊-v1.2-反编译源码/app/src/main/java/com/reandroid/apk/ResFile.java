package com.reandroid.apk;

import com.reandroid.apk.xmlencoder.XMLEncodeSource;
import com.reandroid.archive.BlockInputSource;
import com.reandroid.archive.InputSource;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.xml.ResXmlDocument;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResConfig;
import com.reandroid.arsc.value.ResValue;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ResFile implements Iterable<Entry> {
    public static String EXT_9_PNG = ObjectsUtil.m174of(".9.png");
    private final List<Entry> entryList;
    private final InputSource inputSource;
    private boolean mBinXml;
    private boolean mBinXmlChecked;
    private String mFileExtension;
    private Entry mSelectedEntry;

    public ResFile(InputSource inputSource, List<Entry> list) {
        this.inputSource = inputSource;
        this.entryList = list;
    }

    @Override // java.lang.Iterable
    public Iterator<Entry> iterator() {
        return getEntries().iterator();
    }

    public Iterator<Entry> iterator(Predicate<? super Entry> predicate) {
        return FilterIterator.m191of(iterator(), predicate);
    }

    public int size() {
        return getEntries().size();
    }

    public Entry get(int i) {
        return getEntries().get(i);
    }

    public Entry getFirst() {
        if (size() != 0) {
            return get(0);
        }
        return null;
    }

    public void delete() {
        delete(true);
    }

    public void delete(boolean z) {
        Iterator<Entry> it = iterator();
        while (it.hasNext()) {
            Entry next = it.next();
            next.setNull(true);
            if (!z) {
                next.getTypeBlock().removeNullEntries(next.getId());
            }
        }
        getEntries().clear();
    }

    private List<Entry> getEntries() {
        return this.entryList;
    }

    @Deprecated
    public List<Entry> getEntryList() {
        return getEntries();
    }

    public PackageBlock getPackageBlock() {
        Entry pickOne = pickOne();
        if (pickOne != null) {
            return pickOne.getPackageBlock();
        }
        return null;
    }

    public ResXmlDocument getResXmlDocument() {
        if (!isBinaryXml()) {
            return null;
        }
        try {
            return readAsXmlDocument();
        } catch (IOException unused) {
            return null;
        }
    }

    public ResXmlDocument readAsXmlDocument() throws IOException {
        InputSource inputSource = getInputSource();
        if (inputSource instanceof BlockInputSource) {
            Block block = ((BlockInputSource) inputSource).getBlock();
            if (block instanceof ResXmlDocument) {
                return (ResXmlDocument) block;
            }
        }
        ResXmlDocument resXmlDocument = new ResXmlDocument();
        resXmlDocument.setPackageBlock(getPackageBlock());
        resXmlDocument.readBytes(getInputSource().openStream());
        return resXmlDocument;
    }

    public String validateTypeDirectoryName() {
        String rootNameFromPath = getRootNameFromPath();
        if (StringsUtil.isEmpty(rootNameFromPath)) {
            rootNameFromPath = PackageBlock.RES_DIRECTORY_NAME;
        }
        return validateTypeDirectoryName(rootNameFromPath);
    }

    public String validateTypeDirectoryName(String str) {
        Entry pickOne = pickOne();
        if (pickOne == null) {
            return null;
        }
        return FileUtil.combineUnixPath(FileUtil.combineUnixPath(str, pickOne.getTypeName() + pickOne.getResConfig().getQualifiers()), getSimpleName());
    }

    public Entry pickOne() {
        Entry entry = this.mSelectedEntry;
        if (entry != null) {
            return entry;
        }
        Entry selectMatching = selectMatching();
        this.mSelectedEntry = selectMatching;
        return selectMatching;
    }

    public String getFilePath() {
        return getInputSource().getAlias();
    }

    public void setFilePath(String str) {
        getInputSource().setAlias(str);
        Iterator<Entry> it = iterator();
        while (it.hasNext()) {
            ResValue resValue = it.next().getResValue();
            if (resValue != null) {
                resValue.setValueAsString(str);
            }
        }
    }

    public InputSource getInputSource() {
        return this.inputSource;
    }

    public boolean isBinaryXml() {
        if (this.mBinXmlChecked) {
            return this.mBinXml;
        }
        this.mBinXmlChecked = true;
        InputSource inputSource = getInputSource();
        if ((inputSource instanceof XMLEncodeSource) || (inputSource instanceof JsonXmlInputSource)) {
            this.mBinXml = true;
        } else if ((inputSource instanceof BlockInputSource) && (((BlockInputSource) inputSource).getBlock() instanceof ResXmlDocument)) {
            this.mBinXml = true;
        }
        if (!this.mBinXml) {
            try {
                this.mBinXml = ResXmlDocument.isResXmlBlock(inputSource.getBytes(8));
            } catch (IOException unused) {
            }
            if (!this.mBinXml && getFilePath().endsWith(".xml")) {
                try {
                    this.mBinXml = !readAsXmlDocument().getStringPool().isEmpty();
                } catch (IOException unused2) {
                }
            }
        }
        return this.mBinXml;
    }

    public File buildOutFile(File file) {
        return new File(file, getFilePath().replace('/', File.separatorChar));
    }

    public String buildPath() {
        String rootNameFromPath = getRootNameFromPath();
        if (StringsUtil.isEmpty(rootNameFromPath)) {
            rootNameFromPath = PackageBlock.RES_DIRECTORY_NAME;
        }
        return buildPath(rootNameFromPath);
    }

    public String buildPath(String str) {
        Entry pickOne = pickOne();
        StringBuilder sb = new StringBuilder();
        if (str != null) {
            sb.append(str);
            if (!str.endsWith("/")) {
                sb.append('/');
            }
        }
        sb.append(pickOne.getTypeName());
        sb.append(pickOne.getResConfig().getQualifiers());
        sb.append('/');
        sb.append(pickOne.getName());
        sb.append(getFileExtension());
        return sb.toString();
    }

    private Entry selectMatching() {
        if (size() < 2) {
            return getFirst();
        }
        final String typeNameFromPath = getTypeNameFromPath();
        if (typeNameFromPath == null) {
            return getFirst();
        }
        List list = CollectionUtil.toList(iterator(new Predicate() { // from class: com.reandroid.apk.ResFile$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = typeNameFromPath.equals(((Entry) obj).getTypeName());
                return equals;
            }
        }));
        if (list.isEmpty()) {
            return getFirst();
        }
        if (list.size() == 1) {
            return (Entry) list.get(0);
        }
        final String entryNameFromPath = getEntryNameFromPath();
        if (entryNameFromPath == null) {
            return (Entry) list.get(0);
        }
        List<Entry> list2 = CollectionUtil.toList(iterator(new Predicate() { // from class: com.reandroid.apk.ResFile$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = entryNameFromPath.equals(((Entry) obj).getName());
                return equals;
            }
        }));
        if (list2.isEmpty()) {
            return (Entry) list.get(0);
        }
        return selectConfigMatching(list2);
    }

    private Entry selectConfigMatching(List<Entry> list) {
        if (list.size() == 1) {
            return list.get(0);
        }
        ResConfig resConfigFromPath = getResConfigFromPath();
        Entry entry = null;
        for (Entry entry2 : list) {
            ResConfig resConfig = entry2.getResConfig();
            if (resConfig.equals(resConfigFromPath)) {
                return entry2;
            }
            if (entry == null || (!entry.getResConfig().isDefault() && resConfig.isDefault())) {
                entry = entry2;
            }
        }
        return entry;
    }

    private ResConfig getResConfigFromPath() {
        String str;
        String[] splitPath = splitPath();
        if (splitPath.length != 3) {
            return null;
        }
        String str2 = splitPath[1];
        int indexOf = str2.indexOf(45);
        if (indexOf > 0) {
            str = str2.substring(indexOf);
        } else {
            str = StringsUtil.EMPTY;
        }
        return ResConfig.parse(str);
    }

    public String getTypeNameFromPath() {
        String[] splitPath = splitPath();
        if (splitPath.length != 3) {
            return null;
        }
        String str = splitPath[1];
        int indexOf = str.indexOf(45);
        return indexOf > 0 ? str.substring(0, indexOf) : str;
    }

    public String getEntryNameFromPath() {
        String[] splitPath = splitPath();
        if (splitPath.length != 3) {
            return null;
        }
        String str = splitPath[2];
        String str2 = EXT_9_PNG;
        if (str.endsWith(str2)) {
            return str.substring(0, str.length() - str2.length());
        }
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf > 0 ? str.substring(0, lastIndexOf) : str;
    }

    public String getRootNameFromPath() {
        String[] splitPath = splitPath();
        if (splitPath.length > 1) {
            return splitPath[0];
        }
        return null;
    }

    public String getSimpleName() {
        return splitPath()[r1.length - 1];
    }

    private String[] splitPath() {
        return StringsUtil.split(getFilePath(), '/', true);
    }

    public String getFileExtension() {
        String str = this.mFileExtension;
        if (str != null) {
            return str;
        }
        String computeFileExtension = computeFileExtension();
        this.mFileExtension = computeFileExtension;
        return computeFileExtension;
    }

    private String computeFileExtension() {
        String str;
        if (isBinaryXml()) {
            return ".xml";
        }
        String filePath = getFilePath();
        if (filePath.endsWith(EXT_9_PNG)) {
            return EXT_9_PNG;
        }
        int lastIndexOf = filePath.lastIndexOf(46);
        if (lastIndexOf > 0) {
            return filePath.substring(lastIndexOf);
        }
        try {
            str = FileMagic.getExtensionFromMagic(getInputSource());
        } catch (IOException unused) {
            str = null;
        }
        return str == null ? StringsUtil.EMPTY : str;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof ResFile) {
            return getFilePath().equals(((ResFile) obj).getFilePath());
        }
        return false;
    }

    public int hashCode() {
        return getFilePath().hashCode();
    }

    public String toString() {
        return getFilePath();
    }
}
