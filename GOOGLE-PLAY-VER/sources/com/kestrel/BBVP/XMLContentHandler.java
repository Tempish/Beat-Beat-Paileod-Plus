package com.kestrel.BBVP;

import java.util.ArrayList;
import java.util.List;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;
import org.xml.sax.Attributes;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes.dex */
public class XMLContentHandler extends DefaultHandler {
    private ButtonContact buttoncontact;
    private List<ButtonContact> buttoncontacts;
    private String preTag;
    private String temp = "";

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void startDocument() throws SAXException {
        this.buttoncontacts = new ArrayList();
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void characters(char[] ch, int start, int length) throws SAXException {
        if (this.buttoncontact != null) {
            String date = new String(ch, start, length);
            if ("m1".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("m2".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("m3".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("m4".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("beat".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("ttb".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("start".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("delay".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("soundname".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("l0".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("l1".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
                return;
            }
            if ("l2".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
            } else if ("l3".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
            } else if ("l4".equals(this.preTag)) {
                this.temp = String.valueOf(this.temp) + date;
            }
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void startElement(String uri, String localName, String name, Attributes attributes) throws SAXException {
        if ("postion".equals(localName) || "information".equals(localName) || "lianxian".equals(localName)) {
            this.buttoncontact = new ButtonContact();
            if ("postion".equals(localName)) {
                this.buttoncontact.setdelay(Integer.parseInt(attributes.getValue(TMXConstants.TAG_TILE_ATTRIBUTE_ID)));
            }
            if ("lianxian".equals(localName)) {
                PublicData.lianxiannum.add(Integer.valueOf(Integer.parseInt(attributes.getValue("num"))));
            }
        } else if ("m1".equals(localName)) {
            this.buttoncontact.setid0(Integer.parseInt(attributes.getValue(TMXConstants.TAG_TILE_ATTRIBUTE_ID)));
        } else if ("m2".equals(localName)) {
            this.buttoncontact.setid1(Integer.parseInt(attributes.getValue(TMXConstants.TAG_TILE_ATTRIBUTE_ID)));
        } else if ("m3".equals(localName)) {
            this.buttoncontact.setid2(Integer.parseInt(attributes.getValue(TMXConstants.TAG_TILE_ATTRIBUTE_ID)));
        } else if ("m4".equals(localName)) {
            this.buttoncontact.setid3(Integer.parseInt(attributes.getValue(TMXConstants.TAG_TILE_ATTRIBUTE_ID)));
        }
        this.preTag = localName;
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void endElement(String uri, String localName, String name) throws SAXException {
        if (this.buttoncontact != null && "beat".equals(localName)) {
            PublicData.beat = Float.parseFloat(this.temp);
            this.temp = "";
        } else if (this.buttoncontact != null && "ttb".equals(localName)) {
            PublicData.ttb = Integer.parseInt(this.temp);
            this.temp = "";
        } else if (this.buttoncontact != null && "start".equals(localName)) {
            PublicData.start = Integer.parseInt(this.temp);
            this.temp = "";
        } else if (this.buttoncontact != null && "delay".equals(localName)) {
            PublicData.delay = Integer.parseInt(this.temp);
            this.temp = "";
        } else if (this.buttoncontact != null && "soundname".equals(localName)) {
            System.out.println(this.temp);
            PublicData.soundname = this.temp;
            this.temp = "";
        } else if (this.buttoncontact != null && "m1".equals(localName)) {
            this.buttoncontact.setmatter1(Integer.parseInt(this.temp));
            this.temp = "";
        } else if (this.buttoncontact != null && "m2".equals(localName)) {
            this.buttoncontact.setmatter2(Integer.parseInt(this.temp));
            this.temp = "";
        } else if (this.buttoncontact != null && "m3".equals(localName)) {
            this.buttoncontact.setmatter3(Integer.parseInt(this.temp));
            this.temp = "";
        } else if (this.buttoncontact != null && "m4".equals(localName)) {
            this.buttoncontact.setmatter4(Integer.parseInt(this.temp));
            this.temp = "";
        } else if (this.buttoncontact != null && "l0".equals(localName)) {
            PublicData.lianxian.add(Integer.valueOf(Integer.parseInt(this.temp)));
            this.temp = "";
        } else if (this.buttoncontact != null && "l1".equals(localName)) {
            PublicData.lianxian.add(Integer.valueOf(Integer.parseInt(this.temp)));
            this.temp = "";
        } else if (this.buttoncontact != null && "postion".equals(localName)) {
            this.buttoncontacts.add(this.buttoncontact);
            this.buttoncontact = null;
        } else if (this.buttoncontact != null && ("information".equals(localName) || "lianxian".equals(localName))) {
            this.buttoncontact = null;
        }
        this.preTag = null;
    }

    public List<ButtonContact> getPersons() {
        return this.buttoncontacts;
    }
}
