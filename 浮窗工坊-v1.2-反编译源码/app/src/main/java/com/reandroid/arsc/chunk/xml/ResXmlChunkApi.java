package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.chunk.Chunk;
import com.reandroid.arsc.header.XmlNodeHeader;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import java.io.OutputStream;

/* loaded from: classes2.dex */
public class ResXmlChunkApi implements BlockRefresh {
    private final BaseXmlChunk chunk;

    public ResXmlChunkApi(Chunk<XmlNodeHeader> chunk) {
        this.chunk = (BaseXmlChunk) chunk;
    }

    public int getLineNumber() {
        return this.chunk.getLineNumber();
    }

    public void setLineNumber(int i) {
        this.chunk.setLineNumber(i);
    }

    public String getComment() {
        return this.chunk.getComment();
    }

    public void setComment(String str) {
        this.chunk.setComment(str);
    }

    public int getCommentReference() {
        return this.chunk.getCommentReference();
    }

    public void setCommentReference(int i) {
        this.chunk.setCommentReference(i);
    }

    public String getNamespace() {
        return this.chunk.getString(getNamespaceReference());
    }

    public void setNamespace(String str) {
        setNamespaceReference(this.chunk.getOrCreateStringReference(str));
    }

    public int getNamespaceReference() {
        return this.chunk.getNamespaceReference();
    }

    public void setNamespaceReference(int i) {
        this.chunk.setNamespaceReference(i);
    }

    public String getName() {
        return this.chunk.getName();
    }

    public void setName(String str) {
        this.chunk.setString(str);
    }

    public String getString() {
        return this.chunk.getString(getStringReference());
    }

    public void setString(String str) {
        this.chunk.setString(str);
    }

    public int getStringReference() {
        return this.chunk.getStringReference();
    }

    public void setStringReference(int i) {
        this.chunk.setStringReference(i);
    }

    public XmlNodeHeader getHeader() {
        return this.chunk.getHeaderBlock();
    }

    public int getIndex() {
        return this.chunk.getIndex();
    }

    public void setIndex(int i) {
        this.chunk.setIndex(i);
    }

    public Block getParent() {
        return this.chunk.getParent();
    }

    public void setParent(Block block) {
        this.chunk.setParent(block);
    }

    public <T> T getParent(Class<T> cls) {
        return (T) this.chunk.getParent(cls);
    }

    public <T> T getParentInstance(Class<T> cls) {
        return (T) this.chunk.getParentInstance(cls);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        this.chunk.refresh();
    }

    public byte[] getBytes() {
        return this.chunk.getBytes();
    }

    public int countBytes() {
        return this.chunk.countBytes();
    }

    public void readBytes(BlockReader blockReader) throws IOException {
        this.chunk.readBytes(blockReader);
    }

    public int writeBytes(OutputStream outputStream) throws IOException {
        return this.chunk.writeBytes(outputStream);
    }

    public Chunk<XmlNodeHeader> getChunk() {
        return this.chunk;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return ObjectsUtil.equals(this.chunk, ((ResXmlChunkApi) obj).chunk);
    }

    public int hashCode() {
        return ObjectsUtil.hash(this.chunk);
    }

    public String toString() {
        return this.chunk.toString();
    }
}
