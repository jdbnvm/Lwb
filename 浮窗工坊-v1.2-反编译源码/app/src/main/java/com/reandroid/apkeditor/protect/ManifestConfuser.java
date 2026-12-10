package com.reandroid.apkeditor.protect;

import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.arsc.chunk.xml.ResXmlAttribute;
import com.reandroid.arsc.chunk.xml.ResXmlDocument;
import com.reandroid.arsc.chunk.xml.ResXmlElement;
import com.reandroid.arsc.chunk.xml.ResXmlElementApi;
import com.reandroid.arsc.chunk.xml.UnknownResXmlNode;
import com.reandroid.arsc.item.ByteArray;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.pool.ResXmlStringPool;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.collection.CollectionUtil;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.Random;

/* loaded from: classes2.dex */
public class ManifestConfuser extends Confuser {
    public ManifestConfuser(Protector protector) {
        super(protector, "ManifestConfuser: ");
    }

    @Override // com.reandroid.apkeditor.protect.Confuser
    public void confuse() {
        if (getOptions().skipManifest) {
            logMessage("Skip");
            return;
        }
        AndroidManifestBlock androidManifest = getApkModule().getAndroidManifest();
        placeBadChunk(androidManifest);
        confuseAttributes(androidManifest);
        confuseOffset(androidManifest);
        androidManifest.refresh();
    }

    private void confuseAttributes(AndroidManifestBlock androidManifestBlock) {
        List<ResXmlElement> list = CollectionUtil.toList(androidManifestBlock.recursiveElements());
        Random random = new Random();
        for (ResXmlElement resXmlElement : list) {
            resXmlElement.setAttributesUnitSize(random.nextInt(6) + 21, false);
            ResXmlAttribute newAttribute = resXmlElement.newAttribute();
            newAttribute.setName(" >\n  </" + resXmlElement.getName() + ">\n  android:name", 0);
            newAttribute.setValueAsBoolean(false);
        }
        androidManifestBlock.getManifestElement().setAttributesUnitSize(20, false);
    }

    private void confuseOffset(AndroidManifestBlock androidManifestBlock) {
        ResXmlElement manifestElement = androidManifestBlock.getManifestElement();
        Iterator elements = manifestElement.getElements();
        while (elements.hasNext()) {
            confuseOffset((ResXmlElement) elements.next());
        }
        confuseOffset(manifestElement);
    }

    private void confuseOffset(ResXmlElement resXmlElement) {
        ResXmlElementApi resXmlElementApi = new ResXmlElementApi(resXmlElement);
        int countBytes = resXmlElementApi.getAttributeArray().countBytes() + 1;
        ByteArray byteArray = new ByteArray();
        byteArray.setSize(countBytes);
        for (int i = 0; i < countBytes; i += 4) {
            byteArray.putInteger(i, -1);
        }
        resXmlElementApi.getStartElement().getFirstPlaceHolder().setItem(byteArray);
        resXmlElement.refresh();
    }

    private void placeBadChunk(AndroidManifestBlock androidManifestBlock) {
        placeBadChunk(androidManifestBlock, ChunkType.XML_END_NAMESPACE);
        placeBadChunk(androidManifestBlock, ChunkType.PACKAGE);
    }

    private void placeBadChunk(AndroidManifestBlock androidManifestBlock, ChunkType chunkType) {
        UnknownResXmlNode newUnknown = androidManifestBlock.newUnknown();
        try {
            newUnknown.readBytes(new BlockReader(randomStringPool(chunkType)));
        } catch (IOException unused) {
        }
        androidManifestBlock.moveTo(newUnknown, 0);
    }

    private byte[] randomStringPool(ChunkType chunkType) {
        ResXmlStringPool stringPool = new ResXmlDocument().getStringPool();
        int min = NumbersUtil.min(20, new Random().nextInt(21) + 5);
        stringPool.setUtf8(min % 2 == 0);
        for (int i = 0; i < min; i++) {
            stringPool.getOrCreate(randomString()).addReference(new IntegerItem());
        }
        stringPool.refresh();
        stringPool.refresh();
        stringPool.getHeaderBlock().setType(chunkType);
        return stringPool.getBytes();
    }

    private String randomString() {
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        int min = NumbersUtil.min(100, random.nextInt(90) + 15);
        for (int i = 0; i < min; i++) {
            sb.append((char) (random.nextInt(240) + 10));
        }
        return sb.toString();
    }
}
