package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.xml.XMLUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class ResXmlElementChunk extends FixedBlockContainer {
    private final ResXmlEndElement mEndElement;
    private final ResXmlChunkList<ResXmlEndNamespace> mEndNamespaceList;
    private final ResXmlNodeList mNodeList;
    private final ResXmlStartElement mStartElement;
    private final ResXmlStartNamespaceList mStartNamespaceList;

    public ResXmlElementChunk() {
        super(5);
        ResXmlChunkList<ResXmlEndNamespace> resXmlChunkList = new ResXmlChunkList<>();
        ResXmlStartNamespaceList resXmlStartNamespaceList = new ResXmlStartNamespaceList(resXmlChunkList);
        this.mStartNamespaceList = resXmlStartNamespaceList;
        ResXmlEndElement resXmlEndElement = new ResXmlEndElement();
        ResXmlStartElement resXmlStartElement = new ResXmlStartElement(resXmlEndElement);
        this.mStartElement = resXmlStartElement;
        ResXmlNodeList resXmlNodeList = new ResXmlNodeList();
        this.mNodeList = resXmlNodeList;
        this.mEndElement = resXmlEndElement;
        this.mEndNamespaceList = resXmlChunkList;
        addChild(0, resXmlStartNamespaceList);
        addChild(1, resXmlStartElement);
        addChild(2, resXmlNodeList);
        addChild(3, resXmlEndElement);
        addChild(4, resXmlChunkList);
    }

    public ResXmlNodeList getNodeList() {
        return this.mNodeList;
    }

    ResXmlElement element() {
        return (ResXmlElement) getParentInstance(ResXmlElement.class);
    }

    void onPreRemove() {
        this.mStartNamespaceList.clear();
        this.mEndNamespaceList.clearChildes();
        this.mStartElement.onPreRemove();
    }

    public void setName(String str) {
        ResXmlNamespace orCreateNamespaceForPrefix;
        ResXmlStartElement startElement = getStartElement();
        if (str == null) {
            startElement.setName(null);
            return;
        }
        String splitPrefix = XMLUtil.splitPrefix(str);
        startElement.setName(XMLUtil.splitName(str));
        if (splitPrefix == null || (orCreateNamespaceForPrefix = element().getOrCreateNamespaceForPrefix(splitPrefix)) == null) {
            return;
        }
        startElement.setNamespaceReference(orCreateNamespaceForPrefix.getUriReference());
    }

    ResXmlStartNamespaceList getStartNamespaceList() {
        return this.mStartNamespaceList;
    }

    ResXmlStartElement getStartElement() {
        return this.mStartElement;
    }

    ResXmlEndElement getEndElement() {
        return this.mEndElement;
    }

    void linkStringReferences() {
        this.mStartElement.linkStringReferences();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        new ElementChunkReader(this).read(blockReader);
    }
}
