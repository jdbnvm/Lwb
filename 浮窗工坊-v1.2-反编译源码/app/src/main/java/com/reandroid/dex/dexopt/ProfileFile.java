package com.reandroid.dex.dexopt;

import com.reandroid.archive.InputSource;
import com.reandroid.archive.ZipEntryMap;
import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.common.BytesOutputStream;
import com.reandroid.dex.model.DexFile;
import com.reandroid.dex.sections.Marker;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public abstract class ProfileFile extends FixedBlockContainer implements LinkableProfileItem, JSONConvert<JSONObject> {
    public static final String DECODE_DIR_NAME = ObjectsUtil.m174of("dexopt");
    public static final String NAME_PROF = ObjectsUtil.m174of("baseline.prof");
    public static final String NAME_PROFM = ObjectsUtil.m174of("baseline.profm");
    public static final String JSON_NAME_PROF = ObjectsUtil.m174of("baseline.prof.json");
    public static final String JSON_NAME_PROFM = ObjectsUtil.m174of("baseline.profm.json");
    public static final String PATH_PROF = ObjectsUtil.m174of("assets/dexopt/baseline.prof");
    public static final String PATH_PROFM = ObjectsUtil.m174of("assets/dexopt/baseline.profm");

    public abstract ProfileBody body();

    public abstract ProfileMagic magic();

    public abstract ProfileVersion version();

    public ProfileFile(int i) {
        super(i);
    }

    public ProfileData get(String str) {
        return body().get(str);
    }

    public ProfileData getOrCreate(String str) {
        ProfileData profileData = get(str);
        if (profileData != null) {
            return profileData;
        }
        ProfileData createNew = body().createNew();
        createNew.setName(str);
        return createNew;
    }

    public Iterator<? extends ProfileData> iterator() {
        return body().iterator();
    }

    public boolean removeIfName(Predicate<String> predicate) {
        return body().removeIfName(predicate);
    }

    public boolean removeData(String str) {
        return body().removeData(str);
    }

    static /* synthetic */ boolean lambda$syncApk$0(ZipEntryMap zipEntryMap, String str) {
        return !zipEntryMap.contains(str);
    }

    public void syncApk(final ZipEntryMap zipEntryMap) {
        removeIfName(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileFile$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileFile.lambda$syncApk$0(ZipEntryMap.this, (String) obj);
            }
        });
        Iterator<InputSource> iteratorWithPath = zipEntryMap.iteratorWithPath(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileFile$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ProfileFile.lambda$syncApk$1((String) obj);
            }
        });
        while (iteratorWithPath.hasNext()) {
            getOrCreate(iteratorWithPath.next().getAlias());
        }
    }

    static /* synthetic */ boolean lambda$syncApk$1(String str) {
        return DexFile.getDexFileNumber(str) >= 0;
    }

    public void ensureDex(DexFile dexFile) {
        String simpleName = dexFile.getSimpleName();
        if (StringsUtil.isEmpty(simpleName)) {
            throw new IllegalArgumentException("Unnamed dex: " + dexFile);
        }
        if (get(simpleName) != null) {
            return;
        }
        getOrCreate(simpleName).update(dexFile);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        body().link(dexFile);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        body().update(dexFile);
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        body().refresh();
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("magic", magic().get());
        jSONObject.put(Marker.VERSION, version().name());
        jSONObject.put("body", body().toJson());
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        magic().set(jSONObject.getInt("magic"));
        version().name(jSONObject.getString(Marker.VERSION));
        body().fromJson(jSONObject.getJSONArray("body"));
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        BytesOutputStream bytesOutputStream = new BytesOutputStream();
        try {
            writeBytes(bytesOutputStream);
            bytesOutputStream.close();
        } catch (IOException unused) {
        }
        return bytesOutputStream.toByteArray();
    }

    public void write(File file) throws IOException {
        OutputStream outputStream = FileUtil.outputStream(file);
        writeBytes(outputStream);
        outputStream.close();
    }

    public String toString() {
        return "magic=" + magic() + ", version=" + version() + ", body=" + body();
    }
}
