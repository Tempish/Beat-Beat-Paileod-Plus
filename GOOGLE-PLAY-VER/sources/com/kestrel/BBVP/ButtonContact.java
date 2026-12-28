package com.kestrel.BBVP;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public class ButtonContact implements Serializable {
    private int Delay;
    private int id0;
    private int id1;
    private int id2;
    private int id3;
    private int matter1;
    private int matter2;
    private int matter3;
    private int matter4;

    public ButtonContact() {
    }

    public ButtonContact(int delay, int matter1, int matter2, int matter3, int matter4, int id0, int id1, int id2, int id3) {
        this.Delay = delay;
        this.matter1 = matter1;
        this.matter2 = matter2;
        this.matter3 = matter3;
        this.matter4 = matter4;
        this.id0 = id0;
        this.id1 = id1;
        this.id2 = id2;
        this.id3 = id3;
    }

    public int getdelay() {
        return this.Delay;
    }

    public void setdelay(int delay) {
        this.Delay = delay;
    }

    public int getid0() {
        return this.id0;
    }

    public void setid0(int id0) {
        this.id0 = id0;
    }

    public int getmatter1() {
        return this.matter1;
    }

    public void setmatter1(int matter1) {
        this.matter1 = matter1;
    }

    public int getid1() {
        return this.id1;
    }

    public void setid1(int id1) {
        this.id1 = id1;
    }

    public int getmatter2() {
        return this.matter2;
    }

    public void setmatter2(int matter2) {
        this.matter2 = matter2;
    }

    public int getid2() {
        return this.id2;
    }

    public void setid2(int id2) {
        this.id2 = id2;
    }

    public int getmatter3() {
        return this.matter3;
    }

    public void setmatter3(int matter3) {
        this.matter3 = matter3;
    }

    public int getid3() {
        return this.id3;
    }

    public void setid3(int id3) {
        this.id3 = id3;
    }

    public int getmatter4() {
        return this.matter4;
    }

    public void setmatter4(int matter4) {
        this.matter4 = matter4;
    }
}
