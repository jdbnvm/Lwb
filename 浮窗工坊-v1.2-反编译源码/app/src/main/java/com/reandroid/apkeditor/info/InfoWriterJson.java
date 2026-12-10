package com.reandroid.apkeditor.info;

import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.reandroid.archive.block.CertificateBlock;
import com.reandroid.arsc.array.ResValueMapArray;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TypeBlock;
import com.reandroid.arsc.chunk.xml.ResXmlDocument;
import com.reandroid.arsc.container.SpecTypePair;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.pool.StringPool;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResTableEntry;
import com.reandroid.arsc.value.ResTableMapEntry;
import com.reandroid.arsc.value.ResValue;
import com.reandroid.arsc.value.ResValueMap;
import com.reandroid.dex.model.DexFile;
import com.reandroid.dex.sections.Marker;
import com.reandroid.json.JSONObject;
import com.reandroid.json.JSONWriter;
import com.reandroid.utils.collection.CollectionUtil;
import java.io.IOException;
import java.io.Writer;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public class InfoWriterJson extends InfoWriter {
    private final JSONObject mJsonObject;
    private final JSONWriter mJsonWriter;

    public InfoWriterJson(Writer writer) {
        super(writer);
        JSONWriter array = new JSONWriter(writer).array();
        JSONObject jSONObject = new JSONObject();
        this.mJsonWriter = array;
        this.mJsonObject = jSONObject;
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeStringPool(String str, StringPool<?> stringPool) throws IOException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("source", str);
        jSONObject.put("count", stringPool.size());
        jSONObject.put("styles", stringPool.countStyles());
        jSONObject.put("sorted", stringPool.getHeaderBlock().isSorted());
        jSONObject.put("utf8", stringPool.isUtf8());
        jSONObject.put("bytes", stringPool.getHeaderBlock().getChunkSize());
        jSONObject.put("strings", stringPool.toJson());
        this.mJsonObject.put("string_pool", jSONObject);
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeXmlDocument(String str, ResXmlDocument resXmlDocument) throws IOException {
        JSONWriter object = this.mJsonWriter.object();
        object.key("source_path").value(str);
        object.key("document").value(resXmlDocument.toJson());
        object.endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeCertificates(List<CertificateBlock> list, boolean z) throws IOException {
        JSONWriter array = this.mJsonWriter.object().key("certificates").array();
        for (CertificateBlock certificateBlock : list) {
            JSONObject json = certificateBlock.toJson();
            if (z) {
                json.put("base64", toBase64(certificateBlock.getCertificateBytes()));
            }
            array.value(json);
        }
        array.endArray().endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeDexInfo(DexFile dexFile, boolean z) throws IOException {
        JSONWriter array = this.mJsonWriter.object().key("name").value(dexFile.getFileName()).key(Marker.VERSION).value(dexFile.getVersion()).key("markers").array();
        Iterator it = CollectionUtil.toList(dexFile.getMarkers()).iterator();
        while (it.hasNext()) {
            array.value(((Marker) it.next()).getJsonObject());
        }
        array.endArray().endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeResources(PackageBlock packageBlock, List<String> list, boolean z) throws IOException {
        packageBlock.sortTypes();
        JSONWriter array = this.mJsonWriter.object().key("id").value(packageBlock.getId()).key("package").value(packageBlock.getName()).key(SpecTypePair.NAME_types).array();
        for (SpecTypePair specTypePair : packageBlock.listSpecTypePairs()) {
            if (contains(specTypePair, list)) {
                writeResources(specTypePair, z);
            }
        }
        array.endArray().endObject();
    }

    public void writeResources(SpecTypePair specTypePair, boolean z) throws IOException {
        JSONWriter array = this.mJsonWriter.object().key("id").value(specTypePair.getId()).key(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY).value(specTypePair.getTypeName()).key(TypeBlock.NAME_entries).array();
        Iterator<ResourceEntry> resources = specTypePair.getResources();
        while (resources.hasNext()) {
            writeResources(resources.next(), z);
        }
        array.endArray().endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeResources(ResourceEntry resourceEntry, boolean z) throws IOException {
        if (resourceEntry.isEmpty()) {
            return;
        }
        JSONWriter value = this.mJsonWriter.object().key("id").value(resourceEntry.getResourceId()).key(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY).value(resourceEntry.getType()).key("name").value(resourceEntry.getName());
        if (z) {
            value.key("configs");
            writeEntries(resourceEntry);
        }
        value.endObject();
    }

    public void writeEntries(ResourceEntry resourceEntry) throws IOException {
        JSONWriter array = this.mJsonWriter.array();
        Iterator<Entry> it = resourceEntry.iterator();
        while (it.hasNext()) {
            writeEntry(it.next());
        }
        array.endArray();
    }

    public void writeEntry(Entry entry) throws IOException {
        if (entry.isComplex()) {
            writeBagEntry(entry);
        } else {
            writeResEntry(entry);
        }
    }

    private void writeResEntry(Entry entry) throws IOException {
        ResValue resValue = entry.getResValue();
        if (resValue == null) {
            return;
        }
        this.mJsonWriter.object().key("qualifiers").value(entry.getResConfig().getQualifiers()).key(ResTableEntry.NAME_value).value(getValueAsString(resValue)).endObject();
    }

    private void writeBagEntry(Entry entry) {
        ResValueMapArray resValueMapArray = entry.getResValueMapArray();
        JSONWriter array = this.mJsonWriter.object().key("qualifiers").value(entry.getResConfig().getQualifiers()).key("size").value(resValueMapArray.size()).key("parent").value(((ResTableMapEntry) entry.getTableEntry()).getParentId()).key("bag").array();
        Iterator it = resValueMapArray.getChildes().iterator();
        while (it.hasNext()) {
            writeValueMap((ResValueMap) it.next());
        }
        array.endArray().endObject();
    }

    private void writeValueMap(ResValueMap resValueMap) {
        this.mJsonWriter.object().key("name").value(resValueMap.decodeName()).key("id").value(resValueMap.getNameId()).key(ResTableEntry.NAME_value).value(getValueAsString(resValueMap)).endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writePackageNames(Collection<PackageBlock> collection) throws IOException {
        if (collection == null || collection.size() == 0) {
            return;
        }
        JSONWriter array = this.mJsonWriter.object().key("resource-packages").array();
        Iterator<PackageBlock> it = collection.iterator();
        while (it.hasNext()) {
            array.object().key("id").value(r0.getId()).key("name").value(it.next().getName()).endObject();
        }
        array.endArray().endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeEntries(String str, List<Entry> list) throws IOException {
        if (list == null || list.size() == 0) {
            return;
        }
        Entry entry = list.get(0);
        JSONWriter array = this.mJsonWriter.object().key("id").value(entry.getResourceId()).key(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY).value(entry.getTypeName()).key("name").value(entry.getName()).key(TypeBlock.NAME_entries).array();
        Iterator<Entry> it = list.iterator();
        while (it.hasNext()) {
            writeEntry(it.next());
        }
        array.endArray().endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeArray(String str, Object[] objArr) throws IOException {
        JSONWriter array = this.mJsonWriter.object().key(str).array();
        for (Object obj : objArr) {
            array.value(obj);
        }
        array.endArray().endObject();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void writeNameValue(String str, Object obj) throws IOException {
        this.mJsonObject.put(str, obj);
        getWriter().flush();
    }

    @Override // com.reandroid.apkeditor.info.InfoWriter
    public void flush() throws IOException {
        Writer writer = getWriter();
        if (!this.mJsonObject.isEmpty()) {
            this.mJsonWriter.value(this.mJsonObject);
        }
        this.mJsonWriter.endArray();
        writer.write("\n");
        writer.flush();
    }
}
