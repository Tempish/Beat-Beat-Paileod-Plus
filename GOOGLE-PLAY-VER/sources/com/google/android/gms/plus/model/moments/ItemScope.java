package com.google.android.gms.plus.model.moments;

import com.google.android.gms.common.data.Freezable;
import com.google.android.gms.internal.gv;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public interface ItemScope extends Freezable<ItemScope> {

    public static class Builder {
        private String AA;
        private String AB;
        private String AC;
        private gv AD;
        private String AE;
        private String AF;
        private String AG;
        private gv AH;
        private String AI;
        private String AJ;
        private String AK;
        private String AL;
        private gv Aa;
        private List<gv> Ab;
        private String Ac;
        private String Ad;
        private gv Ae;
        private String Af;
        private String Ag;
        private String Ah;
        private List<gv> Ai;
        private String Aj;
        private String Ak;
        private String Al;
        private String Am;
        private String An;
        private String Ao;
        private String Ap;
        private String Aq;
        private gv Ar;
        private String As;
        private String At;
        private String Au;
        private gv Av;
        private gv Aw;
        private gv Ax;
        private List<gv> Ay;
        private String Az;
        private String iD;
        private String mName;
        private String pZ;
        private double tC;
        private double tD;
        private String wF;
        private String wJ;
        private final Set<Integer> zQ = new HashSet();
        private gv zR;
        private List<String> zS;
        private gv zT;
        private String zU;
        private String zV;
        private String zW;
        private List<gv> zX;
        private int zY;
        private List<gv> zZ;

        public ItemScope build() {
            return new gv(this.zQ, this.zR, this.zS, this.zT, this.zU, this.zV, this.zW, this.zX, this.zY, this.zZ, this.Aa, this.Ab, this.Ac, this.Ad, this.Ae, this.Af, this.Ag, this.Ah, this.Ai, this.Aj, this.Ak, this.Al, this.pZ, this.Am, this.An, this.Ao, this.Ap, this.Aq, this.Ar, this.As, this.At, this.wJ, this.Au, this.Av, this.tC, this.Aw, this.tD, this.mName, this.Ax, this.Ay, this.Az, this.AA, this.AB, this.AC, this.AD, this.AE, this.AF, this.AG, this.AH, this.AI, this.AJ, this.wF, this.iD, this.AK, this.AL);
        }

        public Builder setAbout(ItemScope about) {
            this.zR = (gv) about;
            this.zQ.add(2);
            return this;
        }

        public Builder setAdditionalName(List<String> additionalName) {
            this.zS = additionalName;
            this.zQ.add(3);
            return this;
        }

        public Builder setAddress(ItemScope address) {
            this.zT = (gv) address;
            this.zQ.add(4);
            return this;
        }

        public Builder setAddressCountry(String addressCountry) {
            this.zU = addressCountry;
            this.zQ.add(5);
            return this;
        }

        public Builder setAddressLocality(String addressLocality) {
            this.zV = addressLocality;
            this.zQ.add(6);
            return this;
        }

        public Builder setAddressRegion(String addressRegion) {
            this.zW = addressRegion;
            this.zQ.add(7);
            return this;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Builder setAssociated_media(List<ItemScope> list) {
            this.zX = list;
            this.zQ.add(8);
            return this;
        }

        public Builder setAttendeeCount(int attendeeCount) {
            this.zY = attendeeCount;
            this.zQ.add(9);
            return this;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Builder setAttendees(List<ItemScope> list) {
            this.zZ = list;
            this.zQ.add(10);
            return this;
        }

        public Builder setAudio(ItemScope audio) {
            this.Aa = (gv) audio;
            this.zQ.add(11);
            return this;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Builder setAuthor(List<ItemScope> list) {
            this.Ab = list;
            this.zQ.add(12);
            return this;
        }

        public Builder setBestRating(String bestRating) {
            this.Ac = bestRating;
            this.zQ.add(13);
            return this;
        }

        public Builder setBirthDate(String birthDate) {
            this.Ad = birthDate;
            this.zQ.add(14);
            return this;
        }

        public Builder setByArtist(ItemScope byArtist) {
            this.Ae = (gv) byArtist;
            this.zQ.add(15);
            return this;
        }

        public Builder setCaption(String caption) {
            this.Af = caption;
            this.zQ.add(16);
            return this;
        }

        public Builder setContentSize(String contentSize) {
            this.Ag = contentSize;
            this.zQ.add(17);
            return this;
        }

        public Builder setContentUrl(String contentUrl) {
            this.Ah = contentUrl;
            this.zQ.add(18);
            return this;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Builder setContributor(List<ItemScope> list) {
            this.Ai = list;
            this.zQ.add(19);
            return this;
        }

        public Builder setDateCreated(String dateCreated) {
            this.Aj = dateCreated;
            this.zQ.add(20);
            return this;
        }

        public Builder setDateModified(String dateModified) {
            this.Ak = dateModified;
            this.zQ.add(21);
            return this;
        }

        public Builder setDatePublished(String datePublished) {
            this.Al = datePublished;
            this.zQ.add(22);
            return this;
        }

        public Builder setDescription(String description) {
            this.pZ = description;
            this.zQ.add(23);
            return this;
        }

        public Builder setDuration(String duration) {
            this.Am = duration;
            this.zQ.add(24);
            return this;
        }

        public Builder setEmbedUrl(String embedUrl) {
            this.An = embedUrl;
            this.zQ.add(25);
            return this;
        }

        public Builder setEndDate(String endDate) {
            this.Ao = endDate;
            this.zQ.add(26);
            return this;
        }

        public Builder setFamilyName(String familyName) {
            this.Ap = familyName;
            this.zQ.add(27);
            return this;
        }

        public Builder setGender(String gender) {
            this.Aq = gender;
            this.zQ.add(28);
            return this;
        }

        public Builder setGeo(ItemScope geo) {
            this.Ar = (gv) geo;
            this.zQ.add(29);
            return this;
        }

        public Builder setGivenName(String givenName) {
            this.As = givenName;
            this.zQ.add(30);
            return this;
        }

        public Builder setHeight(String height) {
            this.At = height;
            this.zQ.add(31);
            return this;
        }

        public Builder setId(String id) {
            this.wJ = id;
            this.zQ.add(32);
            return this;
        }

        public Builder setImage(String image) {
            this.Au = image;
            this.zQ.add(33);
            return this;
        }

        public Builder setInAlbum(ItemScope inAlbum) {
            this.Av = (gv) inAlbum;
            this.zQ.add(34);
            return this;
        }

        public Builder setLatitude(double latitude) {
            this.tC = latitude;
            this.zQ.add(36);
            return this;
        }

        public Builder setLocation(ItemScope location) {
            this.Aw = (gv) location;
            this.zQ.add(37);
            return this;
        }

        public Builder setLongitude(double longitude) {
            this.tD = longitude;
            this.zQ.add(38);
            return this;
        }

        public Builder setName(String name) {
            this.mName = name;
            this.zQ.add(39);
            return this;
        }

        public Builder setPartOfTVSeries(ItemScope partOfTVSeries) {
            this.Ax = (gv) partOfTVSeries;
            this.zQ.add(40);
            return this;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Builder setPerformers(List<ItemScope> list) {
            this.Ay = list;
            this.zQ.add(41);
            return this;
        }

        public Builder setPlayerType(String playerType) {
            this.Az = playerType;
            this.zQ.add(42);
            return this;
        }

        public Builder setPostOfficeBoxNumber(String postOfficeBoxNumber) {
            this.AA = postOfficeBoxNumber;
            this.zQ.add(43);
            return this;
        }

        public Builder setPostalCode(String postalCode) {
            this.AB = postalCode;
            this.zQ.add(44);
            return this;
        }

        public Builder setRatingValue(String ratingValue) {
            this.AC = ratingValue;
            this.zQ.add(45);
            return this;
        }

        public Builder setReviewRating(ItemScope reviewRating) {
            this.AD = (gv) reviewRating;
            this.zQ.add(46);
            return this;
        }

        public Builder setStartDate(String startDate) {
            this.AE = startDate;
            this.zQ.add(47);
            return this;
        }

        public Builder setStreetAddress(String streetAddress) {
            this.AF = streetAddress;
            this.zQ.add(48);
            return this;
        }

        public Builder setText(String text) {
            this.AG = text;
            this.zQ.add(49);
            return this;
        }

        public Builder setThumbnail(ItemScope thumbnail) {
            this.AH = (gv) thumbnail;
            this.zQ.add(50);
            return this;
        }

        public Builder setThumbnailUrl(String thumbnailUrl) {
            this.AI = thumbnailUrl;
            this.zQ.add(51);
            return this;
        }

        public Builder setTickerSymbol(String tickerSymbol) {
            this.AJ = tickerSymbol;
            this.zQ.add(52);
            return this;
        }

        public Builder setType(String type) {
            this.wF = type;
            this.zQ.add(53);
            return this;
        }

        public Builder setUrl(String url) {
            this.iD = url;
            this.zQ.add(54);
            return this;
        }

        public Builder setWidth(String width) {
            this.AK = width;
            this.zQ.add(55);
            return this;
        }

        public Builder setWorstRating(String worstRating) {
            this.AL = worstRating;
            this.zQ.add(56);
            return this;
        }
    }

    ItemScope getAbout();

    List<String> getAdditionalName();

    ItemScope getAddress();

    String getAddressCountry();

    String getAddressLocality();

    String getAddressRegion();

    List<ItemScope> getAssociated_media();

    int getAttendeeCount();

    List<ItemScope> getAttendees();

    ItemScope getAudio();

    List<ItemScope> getAuthor();

    String getBestRating();

    String getBirthDate();

    ItemScope getByArtist();

    String getCaption();

    String getContentSize();

    String getContentUrl();

    List<ItemScope> getContributor();

    String getDateCreated();

    String getDateModified();

    String getDatePublished();

    String getDescription();

    String getDuration();

    String getEmbedUrl();

    String getEndDate();

    String getFamilyName();

    String getGender();

    ItemScope getGeo();

    String getGivenName();

    String getHeight();

    String getId();

    String getImage();

    ItemScope getInAlbum();

    double getLatitude();

    ItemScope getLocation();

    double getLongitude();

    String getName();

    ItemScope getPartOfTVSeries();

    List<ItemScope> getPerformers();

    String getPlayerType();

    String getPostOfficeBoxNumber();

    String getPostalCode();

    String getRatingValue();

    ItemScope getReviewRating();

    String getStartDate();

    String getStreetAddress();

    String getText();

    ItemScope getThumbnail();

    String getThumbnailUrl();

    String getTickerSymbol();

    String getType();

    String getUrl();

    String getWidth();

    String getWorstRating();

    boolean hasAbout();

    boolean hasAdditionalName();

    boolean hasAddress();

    boolean hasAddressCountry();

    boolean hasAddressLocality();

    boolean hasAddressRegion();

    boolean hasAssociated_media();

    boolean hasAttendeeCount();

    boolean hasAttendees();

    boolean hasAudio();

    boolean hasAuthor();

    boolean hasBestRating();

    boolean hasBirthDate();

    boolean hasByArtist();

    boolean hasCaption();

    boolean hasContentSize();

    boolean hasContentUrl();

    boolean hasContributor();

    boolean hasDateCreated();

    boolean hasDateModified();

    boolean hasDatePublished();

    boolean hasDescription();

    boolean hasDuration();

    boolean hasEmbedUrl();

    boolean hasEndDate();

    boolean hasFamilyName();

    boolean hasGender();

    boolean hasGeo();

    boolean hasGivenName();

    boolean hasHeight();

    boolean hasId();

    boolean hasImage();

    boolean hasInAlbum();

    boolean hasLatitude();

    boolean hasLocation();

    boolean hasLongitude();

    boolean hasName();

    boolean hasPartOfTVSeries();

    boolean hasPerformers();

    boolean hasPlayerType();

    boolean hasPostOfficeBoxNumber();

    boolean hasPostalCode();

    boolean hasRatingValue();

    boolean hasReviewRating();

    boolean hasStartDate();

    boolean hasStreetAddress();

    boolean hasText();

    boolean hasThumbnail();

    boolean hasThumbnailUrl();

    boolean hasTickerSymbol();

    boolean hasType();

    boolean hasUrl();

    boolean hasWidth();

    boolean hasWorstRating();
}
