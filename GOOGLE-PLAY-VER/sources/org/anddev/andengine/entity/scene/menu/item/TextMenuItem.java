package org.anddev.andengine.entity.scene.menu.item;

import org.anddev.andengine.entity.text.Text;
import org.anddev.andengine.opengl.font.Font;

/* JADX INFO: loaded from: classes.dex */
public class TextMenuItem extends Text implements IMenuItem {
    private final int mID;

    public TextMenuItem(int pID, Font pFont, String pText) {
        super(0.0f, 0.0f, pFont, pText);
        this.mID = pID;
    }

    @Override // org.anddev.andengine.entity.scene.menu.item.IMenuItem
    public int getID() {
        return this.mID;
    }

    @Override // org.anddev.andengine.entity.scene.menu.item.IMenuItem
    public void onSelected() {
    }

    @Override // org.anddev.andengine.entity.scene.menu.item.IMenuItem
    public void onUnselected() {
    }
}
