package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.xml.BaseXmlChunk;
import com.reandroid.arsc.container.BlockList;

/* loaded from: classes2.dex */
class ResXmlChunkList<T extends BaseXmlChunk> extends BlockList<T> {
    ResXmlChunkList() {
    }

    public void clear() {
        clearChildes();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(T t) {
        super.onPreRemove((ResXmlChunkList<T>) t);
        t.onPreRemove();
    }
}
