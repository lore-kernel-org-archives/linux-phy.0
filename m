Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA285606A330
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MW5KwX3T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OLv35dtd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GoeVrLkHpaTao46GklxlR+s0oCK23rUSF59t+/ZVN5Y=; b=MW5KwX3T0BxUN6BuY/S6OFi0n/
	pF/9iSR6EQH1ETIYI1KMcjKTB7SlvFt8xMCky+Blm0Quxc+4WRHcCcOvkwIV5chiAiwK3zR1ZX7oP
	pEwVr+dft/txgcQl2i1SV+O5v6ycbW7JxSmHk6Kfo+k4vWK8hzdPJQnaKCr3V2dJ4motw3Nr7+12P
	ZdPyB2t37d8d6BDWg2Wky+DGrsSUh3RRZDXCQYkXEk4P2PJqjZgb7ER08g0eF+WA2+KSgqyHNE3/u
	DQ5Ywos6IyvrjpoarFoWoj1nzsRG/AVfYEHyrEn8SlWfDDWRA+B5pX6M27P4OEBqqlJkenTk+eTWc
	+0mKmzpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrH-0000000Bpfx-1Lyi;
	Wed, 09 Dec 2026 11:29:15 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrB-0000000BpWa-0bd8
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:12 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so67734866b.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815745; x=1797420545; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpyGjLG2XG126kzOeaxKapFG6zqBxVL4urIqQ0qvV18=;
        b=OLv35dtdrZ5PW4t5ZxvR4sWCvGKBsTff9Z5e+v5PVpboWfn1YRkWH7//I++MXC6hZy
         bRpsUb5Pk1xbZishFTCMDHqNOTQUP30Yt90rWn+WRPrG9KN10B7Qa8VB+WwXMNe0mbts
         Zm6kTDAOcOzriY94YosKv5m+WVTeYIvZffCZLverBZOg+nHPgHZi/4zuQNL8t4Rxaod+
         dSufb0rlYJN+0h5rRW3le2Subj+cVjPl5tK8daoOF/uTH/lWUcuLc1YJFiP+evFMIqCt
         F4Glub8ogSpdxhUgRSOy7zqYDXPi1wb0dJaSk/v5voqEY/1IHtigtJsBCQcZ3mkxhn6K
         AHBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815745; x=1797420545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpyGjLG2XG126kzOeaxKapFG6zqBxVL4urIqQ0qvV18=;
        b=A7eJNrpfFeKhI4Y9vnh9PEuDKj5E5IJ33BAOmAlPr0CiLv3sfaBR+dcrZLYQSAnV+N
         0j5sUWH1jRmdntTm82r/rPsoq0kQctei55X94itOJOzucmKMJ7pyKQIfJldsOXBIkUSi
         kvUzgP1cQtLLVaHT7fVOd8bxHGba/gDRUuvsNxJQEgGPU0RBM49T9uRnLPRFUuTGOXfs
         TNrlvbkg1xr2NyGn5ZJHdJVrM25/uoXJOHbSx2zro3loa64z3XbF/hEXNdV/5SUtEdIf
         m0oGlYacXkxuSuczyxN/ooKHECDGsy4RvpiSniBopOY81M+MPl+/XeKpcDhe4RF0epqm
         M5aw==
X-Forwarded-Encrypted: i=1; AL+hErGzGzALYFSSiGswDruks0g0boMjGGEL7ReyMX2bwQM9C0K/GsfvtFIarh9ytdpRdrltrj+KxLKCubk=@lists.infradead.org
X-Gm-Message-State: APuU4Z/yN+XThs1rxf/sYBHnvRLOg2gnYSqRppNGTHM9/morx3FJAt5I
	6D4/Qyj4DSXHgnvdiSwN+j867sjrqKijbGZA+vwgY1Q7PJ8uAshxez6W8qe5vO3D2VUj2e/Ikha
	nCRTlQGc=
X-Gm-Gg: AZFdTZdPY833rjpsBWU9ewXHR6s7TjwrRKvYW7zWdpnUmuq/pbvEqM7OqsOy1AaRrgL
	TwpyJ/KCQe8/2jqDtiVg3lVDS/zJpmibsFqbZ315PwfR38BjugmfMrk6/Y6yU6LIDtm9BhHH22W
	J9VxYGj4s1uXgdL2DL88Nhw8QB3RfJzbZsgSeaKZ26/UQbDMjBEUKHPhKsgjhSl+tLdpFo/qhIH
	IeTM1JP34UpLE7cxPUViP3YLqHMH0KnPWpyWW9zb5dJTh1Kh5ZaoGCZ+7R0rTqhKLkSQ8WhkRIX
	BLv0vA39bFjwhL/YI7SYXdvIUl5wJV1fVJ71cMflXu1DQ5u5UDMJW0Xv83MtWVDOIEwj2Fkqf1O
	lhER00CNrDqgqYdpl2ud7ODiblHbp0vne7xfhj4+rNOh1F6W9LA5dn+ebOdp7kO5/seYvQtBFkI
	06wjTYKRFdr6F32Ut/YsbkWYRZERNtr8fCu4w0RDkjW2n9uqb8BmcCKUpUI08RaNIjunYGkHLMp
	n94EJ1i1raFPlR1ERUiIW4tWL+1AysrzF2FIc/gTRaboX9/u9oCd6WH657ltEl7V6PByArro+NR
	9rtWoL5+x8iM4LEDKfv+p5idmrUABDyO/oF5A4hczkArM0NcBcYoiNtcCcf1BPWtoa0cdG11DWC
	lxxzW9kddT5QM10ficg==
X-Received: by 2002:a17:907:3f23:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c5596065e82mr176064066b.12.1796815745432;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:03 +0000
Subject: [PATCH v3 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-gs101-usb-phy-orientation-v3-1-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032909_528720_503E3F8B 
X-CRM114-Status: GOOD (  19.79  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFNTIGxhbmUgbXV4IG9uIGdzMTAxIGlzIHByb2dyYW1tZWQgb25seSB3aGVuIHRoZSBQSVBF
MyBwaHkgaXMKaW5pdGlhbGl6ZWQsIGJhc2VkIG9uIHRoZSBUeXBlLUMgb3JpZW50YXRpb24ga25v
d24gYXQgdGhhdCB0aW1lLgpUaGUgb3JpZW50YXRpb24gc3dpdGNoIGNhbGxiYWNrIGp1c3Qgc3Rv
cmVzIHRoZSBuZXcgb3JpZW50YXRpb24gYW5kCnJlbGllcyBvbiB0aGUgVVNCIGNvbnRyb2xsZXIg
dG8gZXhpdCBhbmQgcmUtaW5pdGlhbGl6ZSB0aGUgcGh5LCB3aGljaApvbmx5IGhhcHBlbnMgaWYg
RFdDMyBlbnRlcnMgcnVudGltZSBzdXNwZW5kLgoKSWYgYSBjYWJsZSBpcyBjb25uZWN0ZWQgZHVy
aW5nIGJvb3QsIHRoZSBwaHkgaXMgaW5pdGlhbGl6ZWQgYmVmb3JlIHRoZQpUQ1BDIHJlcG9ydHMg
dGhlIG9yaWVudGF0aW9uIChlLmcuIH40LjBzIHZzLiB+NS4zcyBvbiBQaXhlbCA2KSwgc28gdGhl
CmxhbmVzIGFyZSBwcm9ncmFtbWVkIGZvciBUWVBFQ19PUklFTlRBVElPTl9OT05FLCBpLmUuIGFz
IGlmIHJldmVyc2VkLgpEV0MzIGRvZXNuJ3QgcnVudGltZSBzdXNwZW5kIHdoaWxlIHRoZSBjYWJs
ZSBzdGF5cyBjb25uZWN0ZWQgKGFuZApydW50aW1lIFBNIGlzIGZvcmJpZGRlbiBieSBkZWZhdWx0
IGFueXdheSksIHNvIHRoZSBwaHkgaXMgbmV2ZXIKcmUtaW5pdGlhbGl6ZWQgYW5kIHRoZSBsaW5r
IGNvbWVzIHVwIGluIGhpZ2gtc3BlZWQgb25seS4KClJlLXJ1biB0aGUgUElQRTMgaW5pdCBmcm9t
IHRoZSBvcmllbnRhdGlvbiBzd2l0Y2ggY2FsbGJhY2sgaWYgdGhlClBJUEUzIHBoeSBpcyBpbml0
aWFsaXplZCBhbmQgaXRzIGxhbmVzIGFyZSBwcm9ncmFtbWVkIGZvciB0aGUgb3RoZXIKb3JpZW50
YXRpb24uIFJld3JpdGluZyB0aGUgbGFuZSBtdXggcmVnaXN0ZXJzIGFsb25lIGlzbid0IHN1ZmZp
Y2llbnQsCnRoZSBsaW5rIHN0aWxsIGNvbWVzIHVwIGluIGhpZ2gtc3BlZWQgb25seSB3aXRoIHRo
YXQuIFJlLWluaXRpYWxpemUKYmVmb3JlIHNpZ25hbGxpbmcgVkJVUyB2YWxpZCwgc28gdGhhdCBE
V0MzIG9ubHkgc2VlcyBWQlVTIG9uY2UgdGhlCmxhbmVzIGFyZSByaWdodC4gQSBmYWlsdXJlIGlz
IG9ubHkgbG9nZ2VkLCBzbyB0aGF0IHRoZSBUQ1BNIHN0aWxsCmNvbmZpZ3VyZXMgdGhlIFVTQiBy
b2xlLgoKTWFyayB0aGUgUElQRTMgcGh5IGFzIGluaXRpYWxpemVkIGluIHRoZSBzYW1lIGNyaXRp
Y2FsIHNlY3Rpb24gdGhhdApwcm9ncmFtcyB0aGUgbGFuZXMsIHNvIHRoYXQgYW4gb3JpZW50YXRp
b24gY2hhbmdlIGNhbid0IGdldCBsb3N0IGluCmJldHdlZW4uCgpBbHNvIHN0b3Agc3RvcmluZyBU
WVBFQ19PUklFTlRBVElPTl9OT05FIG9uIHVucGx1Zywgc28gdGhhdCB0aGUgc3RvcmVkCm9yaWVu
dGF0aW9uIGFsd2F5cyBkZXNjcmliZXMgdGhlIGxhbmVzOiB3aGlsZSB0aGUgUElQRTMgcGh5IGlz
CmluaXRpYWxpemVkLCB0aGV5IHN0YXkgcHJvZ3JhbW1lZCBmb3IgaXQsIGFuZCB3aGVuIHRoZSBw
aHkgaXMKaW5pdGlhbGl6ZWQgYWdhaW4gYWZ0ZXIgcGh5X2V4aXQoKSwgd2hpY2ggZ2F0ZXMgaXRz
IHBvd2VyLCB0aGV5IGFyZQpwcm9ncmFtbWVkIGZyb20gaXQuIFRoaXMgYXZvaWRzIHJlLWluaXRp
YWxpemluZyB0aGUgUElQRTMgcGh5IHdoZW4gYQpjYWJsZSBpcyBwbHVnZ2VkIGluIGFnYWluIGlu
IHRoZSBzYW1lIG9yaWVudGF0aW9uIGFuZCB0aGUgcGh5IHN0YXllZAppbml0aWFsaXplZC4KCkNj
OiBzdGFibGVAdmdlci5rZXJuZWwub3JnICMgNi4xNS54OiAyZWYxZTc4ZWY3MjI6IHBoeTogc2Ft
c3VuZzogdXNiZHJkOiBwcm9wYWdhdGUgR1MxMDEgUElQRTMgbG9jayBmYWlsdXJlcwpDYzogc3Rh
YmxlQHZnZXIua2VybmVsLm9yZyAjIDYuMTUueApGaXhlczogMDlkYzY3NDI5NWEzICgicGh5OiBl
eHlub3M1LXVzYmRyZDogc3Vic2NyaWJlIHRvIG9yaWVudGF0aW9uIG5vdGlmaWVyIGlmIHJlcXVp
cmVkIikKUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRo
YXNpdmFtQG9zcy5xdWFsY29tbS5jb20+ClJldmlld2VkLWJ5OiBQZXRlciBHcmlmZmluIDxwZXRl
ci5ncmlmZmluQGxpbmFyby5vcmc+ClNpZ25lZC1vZmYtYnk6IEFuZHLDqSBEcmFzemlrIDxhbmRy
ZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQogZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZXh5bm9z
NS11c2JkcmQuYyB8IDYxICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tCiAxIGZpbGUg
Y2hhbmdlZCwgNTggaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jIGIvZHJpdmVycy9waHkvc2Ft
c3VuZy9waHktZXh5bm9zNS11c2JkcmQuYwppbmRleCAyMTg2Yjc0NWQ1OGYuLmNjYWYwZjI3YzRj
OCAxMDA2NDQKLS0tIGEvZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZXh5bm9zNS11c2JkcmQuYwor
KysgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jCkBAIC01MDksNiAr
NTA5LDcgQEAgc3RydWN0IGV4eW5vczVfdXNiZHJkX3BoeV9kcnZkYXRhIHsKICAqIEByZWd1bGF0
b3JzOiByZWd1bGF0b3JzIGZvciBwaHkKICAqIEBzdzogVHlwZUMgb3JpZW50YXRpb24gc3dpdGNo
IGhhbmRsZQogICogQG9yaWVudGF0aW9uOiBUeXBlQyBjb25uZWN0b3Igb3JpZW50YXRpb24gLSBu
b3JtYWwgb3IgZmxpcHBlZAorICogQHBpcGUzX2luaXRpYWxpemVkOiBnczEwMSBQSVBFMyBwaHkg
aXMgaW5pdGlhbGl6ZWQgKGFuZCBub3QgaXNvbGF0ZWQpCiAgKi8KIHN0cnVjdCBleHlub3M1X3Vz
YmRyZF9waHkgewogCXN0cnVjdCBkZXZpY2UgKmRldjsKQEAgLTUzMiw2ICs1MzMsNyBAQCBzdHJ1
Y3QgZXh5bm9zNV91c2JkcmRfcGh5IHsKIAogCXN0cnVjdCB0eXBlY19zd2l0Y2hfZGV2ICpzdzsK
IAllbnVtIHR5cGVjX29yaWVudGF0aW9uIG9yaWVudGF0aW9uOworCWJvb2wgcGlwZTNfaW5pdGlh
bGl6ZWQ7CiB9OwogCiBzdGF0aWMgaW5saW5lCkBAIC0xNzEzLDYgKzE3MTUsOCBAQCBzdGF0aWMg
aW50IGV4eW5vczVfdXNiZHJkX2dzMTAxX3BpcGUzX2luaXQoc3RydWN0IGV4eW5vczVfdXNiZHJk
X3BoeSAqcGh5X2RyZCkKIAl1MzIgcmVnOwogCWludCByZXQ7CiAKKwlsb2NrZGVwX2Fzc2VydF9o
ZWxkKCZwaHlfZHJkLT5waHlfbXV0ZXgpOworCiAJZXh5bm9zNV91c2JkcmRfdXNiZHBfZzJfdjRf
Y3RybF9wbWFfcmVhZHkocGh5X2RyZCk7CiAKIAkvKiBmb3JjZSBhdXggb2ZmICovCkBAIC0xNzM3
LDcgKzE3NDEsMTcgQEAgc3RhdGljIGludCBleHlub3M1X3VzYmRyZF9nczEwMV9waXBlM19pbml0
KHN0cnVjdCBleHlub3M1X3VzYmRyZF9waHkgKnBoeV9kcmQpCiAJaWYgKHJldCkKIAkJcmV0dXJu
IHJldDsKIAotCXJldHVybiBleHlub3M1X3VzYmRyZF91c2JkcF9nMl92NF9wbWFfY2hlY2tfY2Ry
X2xvY2socGh5X2RyZCk7CisJcmV0ID0gZXh5bm9zNV91c2JkcmRfdXNiZHBfZzJfdjRfcG1hX2No
ZWNrX2Nkcl9sb2NrKHBoeV9kcmQpOworCWlmIChyZXQpCisJCXJldHVybiByZXQ7CisKKwkvKgor
CSAqIFNldCB0aGlzIHdoaWxlIHN0aWxsIGhvbGRpbmcgcGh5X211dGV4LCBzbyB0aGF0IHRoZSBv
cmllbnRhdGlvbgorCSAqIHN3aXRjaCBjYWxsYmFjayBjYW4ndCBtaXNzIGFuIG9yaWVudGF0aW9u
IGNoYW5nZS4KKwkgKi8KKwlwaHlfZHJkLT5waXBlM19pbml0aWFsaXplZCA9IHRydWU7CisKKwly
ZXR1cm4gMDsKIH0KIAogc3RhdGljIGludCBleHlub3M1X3VzYmRyZF9nczEwMV9waHlfaW5pdChz
dHJ1Y3QgcGh5ICpwaHkpCkBAIC0xNzgzLDYgKzE3OTcsOSBAQCBzdGF0aWMgaW50IGV4eW5vczVf
dXNiZHJkX2dzMTAxX3BoeV9leGl0KHN0cnVjdCBwaHkgKnBoeSkKIAkJcmV0ID0gZXh5bm9zODUw
X3VzYmRyZF9waHlfZXhpdChwaHkpOwogCQlpZiAocmV0KQogCQkJcmV0dXJuIHJldDsKKwl9IGVs
c2UgeworCQlzY29wZWRfZ3VhcmQobXV0ZXgsICZwaHlfZHJkLT5waHlfbXV0ZXgpCisJCQlwaHlf
ZHJkLT5waXBlM19pbml0aWFsaXplZCA9IGZhbHNlOwogCX0KIAogCWV4eW5vczVfdXNiZHJkX3Bo
eV9pc29sKGluc3QsIHRydWUpOwpAQCAtMTg4MCw4ICsxODk3LDQ4IEBAIHN0YXRpYyBpbnQgZXh5
bm9zNV91c2JkcmRfb3JpZW5fc3dfc2V0KHN0cnVjdCB0eXBlY19zd2l0Y2hfZGV2ICpzdywKIAog
CXNjb3BlZF9ndWFyZChtdXRleCwgJnBoeV9kcmQtPnBoeV9tdXRleCkgewogCQl2b2lkIF9faW9t
ZW0gKiBjb25zdCByZWdzX2Jhc2UgPSBwaHlfZHJkLT5yZWdfcGh5OworCQlib29sIHJlaW5pdF9w
aXBlMyA9IGZhbHNlOwogCQl1bnNpZ25lZCBpbnQgcmVnOwogCisJCS8qCisJCSAqIFRoZSBTUyBs
YW5lcyBhcmUgY29uZmlndXJlZCBkdXJpbmcgUElQRTMgaW5pdCwgZm9yCisJCSAqIFRZUEVDX09S
SUVOVEFUSU9OX05PUk1BTCBvciBlbHNlIGFzIHJldmVyc2VkLiBJZiB0aGUgUElQRTMKKwkJICog
cGh5IGlzIGluaXRpYWxpemVkIGFscmVhZHkgKGUuZy4gdGhlIG9yaWVudGF0aW9uIGlzIG9ubHkK
KwkJICoga25vd24gYWZ0ZXIgdGhlIFVTQiBjb250cm9sbGVyIHByb2JlZCkgYW5kIHRoZSBsYW5l
cyBoYXZlCisJCSAqIHRvIGNoYW5nZSwgaW5pdGlhbGl6ZSBpdCBhZ2FpbiwgYmVmb3JlIHNpZ25h
bGxpbmcgVkJVUyB2YWxpZAorCQkgKiB0byB0aGUgY29udHJvbGxlci4gUmV3cml0aW5nIHRoZSBs
YW5lIG11eCBhbG9uZSBpc24ndCBlbm91Z2gKKwkJICogZm9yIHRoZSBTUyBsaW5rIHRvIGNvbWUg
dXAuCisJCSAqCisJCSAqIFRZUEVDX09SSUVOVEFUSU9OX05PTkUgKHVucGx1ZykgaXNuJ3Qgc3Rv
cmVkOiB3aGlsZSB0aGUgUElQRTMKKwkJICogcGh5IGlzIGluaXRpYWxpemVkLCBwaHlfZHJkLT5v
cmllbnRhdGlvbiBpcyB3aGF0IHRoZSBsYW5lcyBhcmUKKwkJICogcHJvZ3JhbW1lZCBmb3IsIG90
aGVyd2lzZSBpdCBpcyB3aGF0IHRoZSBuZXh0IFBJUEUzIGluaXQgd2lsbAorCQkgKiBwcm9ncmFt
LgorCQkgKgorCQkgKiBEb24ndCByZXR1cm4gYW4gZXJyb3IsIHNvIHRoYXQgdGhlIFR5cGUtQyBw
b3J0IG1hbmFnZXIgc3RpbGwKKwkJICogY29uZmlndXJlcyB0aGUgVVNCIHJvbGUuCisJCSAqLwor
CQlpZiAob3JpZW50YXRpb24gIT0gVFlQRUNfT1JJRU5UQVRJT05fTk9ORSkgeworCQkJYm9vbCB3
YXNfbm9ybWFsID0gKHBoeV9kcmQtPm9yaWVudGF0aW9uID09CisJCQkJCSAgIFRZUEVDX09SSUVO
VEFUSU9OX05PUk1BTCk7CisJCQlib29sIGlzX25vcm1hbCA9IChvcmllbnRhdGlvbiA9PQorCQkJ
CQkgIFRZUEVDX09SSUVOVEFUSU9OX05PUk1BTCk7CisKKwkJCXJlaW5pdF9waXBlMyA9IChwaHlf
ZHJkLT5waXBlM19pbml0aWFsaXplZCAmJgorCQkJCQlpc19ub3JtYWwgIT0gd2FzX25vcm1hbCk7
CisJCQlwaHlfZHJkLT5vcmllbnRhdGlvbiA9IG9yaWVudGF0aW9uOworCQl9CisKKwkJaWYgKHJl
aW5pdF9waXBlMykgeworCQkJY29uc3Qgc3RydWN0IGV4eW5vczVfdXNiZHJkX3BoeV9jb25maWcg
KmNmZyA9CisJCQkJcGh5X2RyZC0+cGh5c1tFWFlOT1M1X0RSRFBIWV9QSVBFM10ucGh5X2NmZzsK
KworCQkJcmV0ID0gY2ZnLT5waHlfaW5pdChwaHlfZHJkKTsKKwkJCWlmIChyZXQpCisJCQkJZGV2
X3dhcm4ocGh5X2RyZC0+ZGV2LAorCQkJCQkgIkZhaWxlZCB0byByZWNvbmZpZ3VyZSBTUyBsYW5l
czogJWRcbiIsCisJCQkJCSByZXQpOworCQl9CisKIAkJaWYgKG9yaWVudGF0aW9uID09IFRZUEVD
X09SSUVOVEFUSU9OX05PTkUpIHsKIAkJCXJlZyA9IHJlYWRsKHJlZ3NfYmFzZSArIEVYWU5PUzg1
MF9EUkRfVVRNSSk7CiAJCQlyZWcgJj0gfihVVE1JX0ZPUkNFX1ZCVVNWQUxJRCB8IFVUTUlfRk9S
Q0VfQlZBTElEKTsKQEAgLTE5MDAsOCArMTk1Nyw2IEBAIHN0YXRpYyBpbnQgZXh5bm9zNV91c2Jk
cmRfb3JpZW5fc3dfc2V0KHN0cnVjdCB0eXBlY19zd2l0Y2hfZGV2ICpzdywKIAkJCXJlZyB8PSBI
U1BfVkJVU1ZMREVYVFNFTCB8IEhTUF9WQlVTVkxERVhUOwogCQkJd3JpdGVsKHJlZywgcmVnc19i
YXNlICsgRVhZTk9TODUwX0RSRF9IU1ApOwogCQl9Ci0KLQkJcGh5X2RyZC0+b3JpZW50YXRpb24g
PSBvcmllbnRhdGlvbjsKIAl9CiAKIAljbGtfYnVsa19kaXNhYmxlX3VucHJlcGFyZShwaHlfZHJk
LT5kcnZfZGF0YS0+bl9jbGtzLCBwaHlfZHJkLT5jbGtzKTsKCi0tIAoyLjU2LjEuOTg3LmcyZWMw
YWI0MjYwLWdvb2cKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1waHkK
