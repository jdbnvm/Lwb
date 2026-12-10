package com.reandroid.dex.dexopt;

import com.reandroid.archive.ByteInputSource;
import com.reandroid.archive.InputSource;
import com.reandroid.archive.ZipEntryMap;
import com.reandroid.arsc.item.ByteItem;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.Crc32;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ProfileDataFile extends ProfileFile {
    private final ProfileDataBody body;
    private final ProfileMagic magic;
    private final ProfileVersion version;

    public ProfileDataFile() {
        super(6);
        ProfileMagic profileMagic = new ProfileMagic();
        this.magic = profileMagic;
        ProfileVersion profileVersion = new ProfileVersion();
        this.version = profileVersion;
        ByteItem byteItem = new ByteItem();
        IntegerItem newBodySize = profileVersion.newBodySize();
        IntegerItem newBodySize2 = profileVersion.newBodySize();
        ProfileDataBody profileDataBody = new ProfileDataBody(profileVersion, byteItem, newBodySize, newBodySize2);
        this.body = profileDataBody;
        addChild(0, profileMagic);
        addChild(1, profileVersion);
        addChild(2, byteItem);
        addChild(3, newBodySize);
        addChild(4, newBodySize2);
        addChild(5, profileDataBody);
        profileMagic.set(ProfileMagic.MAGIC_PROF);
        profileVersion.set(ProfileVersion.V010_P);
    }

    @Override // com.reandroid.dex.dexopt.ProfileFile
    public ProfileMagic magic() {
        return this.magic;
    }

    @Override // com.reandroid.dex.dexopt.ProfileFile
    public ProfileVersion version() {
        return this.version;
    }

    @Override // com.reandroid.dex.dexopt.ProfileFile
    public ProfileDataBody body() {
        return this.body;
    }

    @Override // com.reandroid.dex.dexopt.ProfileFile
    public DexProfileData get(String str) {
        return (DexProfileData) super.get(str);
    }

    @Override // com.reandroid.dex.dexopt.ProfileFile
    public Iterator<DexProfileData> iterator() {
        return body().iterator();
    }

    public void updateFileChecksum(File file) throws IOException {
        DexProfileData dexProfileData = get(file.getName());
        if (dexProfileData != null) {
            dexProfileData.setChecksum(Crc32.m164of(file));
        }
    }

    static /* synthetic */ boolean lambda$updateChecksum$0(ZipEntryMap zipEntryMap, String str) {
        return !zipEntryMap.contains(str);
    }

    public void updateChecksum(final ZipEntryMap zipEntryMap) throws IOException {
        removeIfName(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileDataFile$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileDataFile.lambda$updateChecksum$0(ZipEntryMap.this, (String) obj);
            }
        });
        Iterator<DexProfileData> it = iterator();
        while (it.hasNext()) {
            DexProfileData next = it.next();
            next.setChecksum(zipEntryMap.getInputSource(next.getName()).getCrc());
        }
    }

    public static ProfileDataFile read(File file) throws IOException {
        ProfileDataFile profileDataFile = new ProfileDataFile();
        profileDataFile.readBytes(new BlockReader(file));
        return profileDataFile;
    }

    public static ProfileDataFile read(InputStream inputStream) throws IOException {
        ProfileDataFile profileDataFile = new ProfileDataFile();
        profileDataFile.readBytes(new BlockReader(inputStream));
        return profileDataFile;
    }

    public static void update(ZipEntryMap zipEntryMap) throws IOException {
        InputSource inputSource = zipEntryMap.getInputSource(PATH_PROF);
        if (inputSource == null) {
            return;
        }
        ProfileDataFile read = read(inputSource.openStream());
        read.updateChecksum(zipEntryMap);
        read.refresh();
        ByteInputSource byteInputSource = new ByteInputSource(read.getBytes(), PATH_PROF);
        byteInputSource.copyAttributes(inputSource);
        zipEntryMap.add(byteInputSource);
    }
}
