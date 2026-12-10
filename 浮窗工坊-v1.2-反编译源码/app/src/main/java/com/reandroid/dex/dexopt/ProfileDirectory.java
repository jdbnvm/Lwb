package com.reandroid.dex.dexopt;

import com.reandroid.archive.ByteInputSource;
import com.reandroid.archive.InputSource;
import com.reandroid.archive.ZipEntryMap;
import com.reandroid.dex.model.DexFile;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.Crc32;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.p014io.FileUtil;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ProfileDirectory implements LinkableProfileItem, Closeable {
    private ProfileMetadataFile mMetadataFile;
    private ProfileDataFile mProfileFile;

    public boolean hasProfile() {
        return getProfileFile() != null;
    }

    public ProfileDataFile getProfileFile() {
        return this.mProfileFile;
    }

    public void setProfileFile(ProfileDataFile profileDataFile) {
        this.mProfileFile = profileDataFile;
    }

    public ProfileMetadataFile getMetadataFile() {
        return this.mMetadataFile;
    }

    public void setMetadataFile(ProfileMetadataFile profileMetadataFile) {
        this.mMetadataFile = profileMetadataFile;
    }

    public DexProfileData getProfile(String str) {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            return profileFile.get(str);
        }
        return null;
    }

    public ProfileMetadata getMetadata(String str) {
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            return metadataFile.get(str);
        }
        return null;
    }

    public void removeIfName(Predicate<String> predicate) {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.removeIfName(predicate);
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.removeIfName(predicate);
        }
    }

    public void ensureDexFile(String str) {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.getOrCreate(str);
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.getOrCreate(str);
        }
    }

    public void readApk(ZipEntryMap zipEntryMap) throws IOException {
        InputSource inputSource;
        InputSource inputSource2;
        if (getProfileFile() == null && (inputSource2 = zipEntryMap.getInputSource(ProfileFile.PATH_PROF)) != null) {
            setProfileFile(ProfileDataFile.read(inputSource2.openStream()));
        }
        if (getMetadataFile() != null || (inputSource = zipEntryMap.getInputSource(ProfileFile.PATH_PROFM)) == null) {
            return;
        }
        setMetadataFile(ProfileMetadataFile.read(inputSource.openStream()));
    }

    public void encodeJsonDir(File file) throws IOException {
        File file2 = new File(file, ProfileFile.JSON_NAME_PROF);
        if (file2.isFile()) {
            ProfileDataFile profileFile = getProfileFile();
            if (profileFile == null) {
                setProfileFile(new ProfileDataFile());
                profileFile = getProfileFile();
            }
            profileFile.fromJson(new JSONObject(file2));
        }
        File file3 = new File(file, ProfileFile.JSON_NAME_PROFM);
        if (file3.isFile()) {
            ProfileMetadataFile metadataFile = getMetadataFile();
            if (metadataFile == null) {
                setMetadataFile(new ProfileMetadataFile());
                metadataFile = getMetadataFile();
            }
            metadataFile.fromJson(new JSONObject(file3));
        }
    }

    public void decodeToJsonDir(File file) throws IOException {
        File file2 = new File(file, ProfileFile.JSON_NAME_PROF);
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.toJson().write(file2);
        }
        File file3 = new File(file, ProfileFile.JSON_NAME_PROFM);
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.toJson().write(file3);
        }
    }

    public void writeTo(File file) throws IOException {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.write(new File(file, ProfileFile.NAME_PROF));
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.write(new File(file, ProfileFile.NAME_PROFM));
        }
    }

    public void writeTo(ZipEntryMap zipEntryMap) {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            zipEntryMap.add(new ByteInputSource(profileFile.getBytes(), ProfileFile.PATH_PROF));
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            zipEntryMap.add(new ByteInputSource(metadataFile.getBytes(), ProfileFile.PATH_PROFM));
        }
    }

    public void updateChecksum(ZipEntryMap zipEntryMap) throws IOException {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.updateChecksum(zipEntryMap);
        }
    }

    public void updateFileChecksum(File file) throws IOException {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.updateFileChecksum(file);
        }
    }

    public void updateFileChecksum(InputSource inputSource) throws IOException {
        DexProfileData profile = getProfile(inputSource.getAlias());
        if (profile != null) {
            profile.setChecksum(inputSource.getCrc());
        }
    }

    public void updateChecksumInDexDirectory(File file) throws IOException {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            Iterator<DexProfileData> it = profileFile.iterator();
            while (it.hasNext()) {
                DexProfileData next = it.next();
                File file2 = new File(file, next.getName());
                if (file2.isFile()) {
                    next.setChecksum(Crc32.m164of(file2));
                }
            }
        }
    }

    private void linkUninitialized(InputSource inputSource) throws IOException {
        String alias = inputSource.getAlias();
        if (isUninitialized(alias)) {
            DexProfileData profile = getProfile(alias);
            ProfileMetadata metadata = getMetadata(alias);
            DexFile read = DexFile.read(inputSource.openStream(), SectionType.minimal());
            read.setSimpleName(alias);
            if (profile != null && !profile.isInitialized()) {
                profile.update(read);
            }
            if (metadata == null || metadata.isInitialized()) {
                return;
            }
            metadata.update(read);
        }
    }

    private void linkUninitialized(File file) throws IOException {
        String name = file.getName();
        if (isUninitialized(name)) {
            DexProfileData profile = getProfile(name);
            ProfileMetadata metadata = getMetadata(name);
            DexFile read = DexFile.read(file, SectionType.minimal());
            read.setSimpleName(name);
            if (profile != null && !profile.isInitialized()) {
                profile.update(read);
            }
            if (metadata == null || metadata.isInitialized()) {
                return;
            }
            metadata.update(read);
        }
    }

    private boolean isUninitialized(String str) {
        DexProfileData profile = getProfile(str);
        ProfileMetadata metadata = getMetadata(str);
        if (profile == null) {
            if (metadata == null) {
                return false;
            }
        } else if (profile.isInitialized() && (metadata == null || metadata.isInitialized())) {
            return false;
        }
        if (metadata == null || !metadata.isInitialized()) {
            return true;
        }
        return (profile == null || profile.isInitialized()) ? false : true;
    }

    public void syncApk(final ZipEntryMap zipEntryMap) throws IOException {
        List<InputSource> listDexFiles = listDexFiles(zipEntryMap);
        if (listDexFiles.isEmpty()) {
            return;
        }
        removeIfName(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileDirectory$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileDirectory.lambda$syncApk$0(ZipEntryMap.this, (String) obj);
            }
        });
        for (InputSource inputSource : listDexFiles) {
            ensureDexFile(inputSource.getAlias());
            linkUninitialized(inputSource);
            updateFileChecksum(inputSource);
        }
    }

    static /* synthetic */ boolean lambda$syncApk$0(ZipEntryMap zipEntryMap, String str) {
        return !zipEntryMap.contains(str);
    }

    public void syncDexDirectory(final File file) throws IOException {
        final List<File> listClassesDex = FileUtil.listClassesDex(file);
        if (listClassesDex.isEmpty()) {
            return;
        }
        removeIfName(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileDirectory$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileDirectory.lambda$syncDexDirectory$1(file, listClassesDex, (String) obj);
            }
        });
        for (File file2 : listClassesDex) {
            ensureDexFile(file2.getName());
            updateFileChecksum(file2);
            linkUninitialized(file2);
        }
    }

    static /* synthetic */ boolean lambda$syncDexDirectory$1(File file, List list, String str) {
        return !list.contains(new File(file, str));
    }

    public void syncSmaliDirectory(final File file) {
        final List<File> listSmaliDirectories = listSmaliDirectories(file);
        if (listSmaliDirectories.isEmpty()) {
            return;
        }
        removeIfName(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileDirectory$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileDirectory.lambda$syncSmaliDirectory$2(file, listSmaliDirectories, (String) obj);
            }
        });
        Iterator<File> it = listSmaliDirectories.iterator();
        while (it.hasNext()) {
            ensureDexFile(it.next().getName() + ".dex");
        }
    }

    static /* synthetic */ boolean lambda$syncSmaliDirectory$2(File file, List list, String str) {
        if (str.endsWith(".dex")) {
            return !list.contains(new File(file, str.substring(0, str.length() - ".dex".length())));
        }
        return true;
    }

    public void linkApk(ZipEntryMap zipEntryMap) throws IOException {
        Iterator<InputSource> it = listDexFiles(zipEntryMap).iterator();
        while (it.hasNext()) {
            linkDex(it.next());
        }
    }

    public void linkDex(InputSource inputSource) throws IOException {
        String alias = inputSource.getAlias();
        DexProfileData profile = getProfile(alias);
        ProfileMetadata metadata = getMetadata(alias);
        if (profile == null && metadata == null) {
            return;
        }
        DexFile read = DexFile.read(inputSource.openStream(), SectionType.minimal());
        read.setSimpleName(alias);
        if (profile != null) {
            profile.link(read);
        }
        if (metadata != null) {
            metadata.link(read);
        }
        read.close();
    }

    public void updateDexDirectory(File file) throws IOException {
        Iterator<File> it = FileUtil.listClassesDex(file).iterator();
        while (it.hasNext()) {
            updateDexFile(it.next());
        }
    }

    public void updateDexFile(File file) throws IOException {
        String name = file.getName();
        DexProfileData profile = getProfile(name);
        ProfileMetadata metadata = getMetadata(name);
        if (profile == null && metadata == null) {
            return;
        }
        DexFile read = DexFile.read(file, SectionType.minimal());
        read.setSimpleName(name);
        if (profile != null) {
            profile.update(read);
        }
        if (metadata != null) {
            metadata.update(read);
        }
        read.close();
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.link(dexFile);
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.link(dexFile);
        }
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.update(dexFile);
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.update(dexFile);
        }
    }

    public void refresh() {
        ProfileDataFile profileFile = getProfileFile();
        if (profileFile != null) {
            profileFile.refresh();
        }
        ProfileMetadataFile metadataFile = getMetadataFile();
        if (metadataFile != null) {
            metadataFile.refresh();
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        setProfileFile(null);
        setMetadataFile(null);
    }

    public String toString() {
        return "DexOpt{profile=" + this.mProfileFile + ", metadata=" + this.mMetadataFile + '}';
    }

    private static List<InputSource> listDexFiles(ZipEntryMap zipEntryMap) {
        List<InputSource> list = CollectionUtil.toList(zipEntryMap.iteratorWithPath(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileDirectory$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileDirectory.lambda$listDexFiles$3((String) obj);
            }
        }));
        list.sort(new Comparator() { // from class: com.reandroid.dex.dexopt.ProfileDirectory$$ExternalSyntheticLambda1
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = CompareUtil.compare(DexFile.getDexFileNumber(((InputSource) obj).getAlias()), DexFile.getDexFileNumber(((InputSource) obj2).getAlias()));
                return compare;
            }
        });
        return list;
    }

    static /* synthetic */ boolean lambda$listDexFiles$3(String str) {
        return DexFile.getDexFileNumber(str) >= 0;
    }

    private static List<File> listSmaliDirectories(File file) {
        File[] listFiles;
        ArrayCollection arrayCollection = new ArrayCollection();
        if (file.isDirectory() && (listFiles = file.listFiles()) != null) {
            for (File file2 : listFiles) {
                if (file2.isDirectory() && DexFile.getDexFileNumber(file2.getName() + ".dex") >= 0) {
                    arrayCollection.add(file2);
                }
            }
        }
        return arrayCollection;
    }
}
