Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3301A606A331
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oYIvzG50;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Yt0V2hss
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XXCxCnuzp4gECxmMrm8EQKH/M9z2+4JPW0tiZfkHrPk=; b=oYIvzG50GZBWl/2f+UEQopsu0K
	Qh/FiKKvMYeJTkJTTpNN1AAZ7YXJ4/xTaurG/ehK5NLoR0StqUqXb+4GhpQaH270UoopDrRqoFuLX
	vVEqhPoQhAjBJXyrAnl13YEQkNzxY0oADaCWqWzNOH6nlNY5pgn9zMaSaFNRKS86vmSnRUbErUHsP
	GWSAJGywDEqk9a9UuiBsSotQ6QVqyqzb7CLSmQRyAnxeIRkef6O0jNDSBhovwRN0LBTGnudVKzkTa
	1R9D/jL070VzbbaMmstFNt1RxoGtcjxnAKVmUEN6L0Sas0AGjB4vAN+DHKHVi16FupTzlc3ViTRTZ
	7S/1RSaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhBA-0000000G0Ln-3Nsy;
	Thu, 10 Dec 2026 16:39:36 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhB7-0000000G0KS-3sph;
	Thu, 10 Dec 2026 16:39:35 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8942920013F;
	Thu, 10 Dec 2026 17:39:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796920767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iUSrvYl0fVHXEVVHc7fx0Gf2XtivroujnZg4ekDwQuo=;
	b=Yt0V2hssflOvmZYCavY433DbRpFDMtZW0YAsPpLOphGcW5zrzwn3H0Xv1Z5abXwDyV4z3C
	sso0rw4o3rmLeLVpTSaB/D1obQ2BiLqv09CK1NsLVv8c9mZ5G13x22pWkfJYYPAxDZs/wf
	ug5V7z0YrMq9X3W0gVZ5JSi/hE4TQ1k7DVRkeuu5+5OR1s/SsF6LKlkyoRXbXNM7Qq8F6C
	aNBntI7QiAh3MwmXm6ansO0VePi9XYsOws6iIspye0LZomrx07x0YgBayc9fe6/pkgoA85
	rHD0KXsnWJwKO/y324tBpiD9iWXPBPK6AAxLtl0WXM9z5CD70WTL34675WWodQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796920767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iUSrvYl0fVHXEVVHc7fx0Gf2XtivroujnZg4ekDwQuo=;
	b=fn9ispQbnNbUnPQlzSIPRscIwHr4/VYbHeUVvpRDm7jkcGdZmIJIvdFVLEOeKOXTYq15zp
	3JelAYs7ILzPQpbw4r3qfm2fbDw1IIcUEPQ/AOscJKjEDRC1iH4/F43Wh321fmuEeubl2Y
	FYYNyyk5EFgtt5g3sFK3xVyl3Us90M30rm77nXeGCfmFhfO0KItdmL6LTz9QfRs1c7Ojyl
	nfIipo0wDSJmJgLNV05o92NxpPnpG4k8Nj+1Oa+I1SbqwzY0+v76/LSYiGP8XlS2OJJ/HX
	cKMXxH1xLU7fpe0mHKq74HbpEXp1VXdSMIlRr8wppoCAAT6QixNhacFE5ENbIQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796920767; a=rsa-sha256;
	cv=none;
	b=fwAnVmzgtSp5tu0owuGXJhpFP5gsPde4YUS6Qvyi+vtr9bOoP77xG3oJwgBtLzB/9da13y
	makcioecb2ezKzMQQtmzAvYue8XnLLugoNNbFSiv22nDFpCFDoufcpBmxNP4GpFeqfg0Lc
	qBq3DQnfSse+CLwnoijtauItXiCbK186cp2U1jYaznIhIPlgkIW3v8KUV5EmT2d2PHVKyB
	LScDmK2DiWeNWJ3z+nh2hoAAZz3D7WgdeNlUhAU3m+Oaw06lII0L+emmDyv0rG22h/WLB9
	dhUeiWdIlw6JOuVQkgphw1lmQ66fEDGbCnN6nMh8DY5Zs+r/TOpWv9WlCnnNTQ==
Message-ID: <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
Subject: Re: [PATCH v3 12/21] phy: cadence-torrent: store clock and reset
 handles only on success
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Benjamin Robin <benjamin.robin@bootlin.com>, Nishanth Menon <nm@ti.com>,
  Vignesh Raghavendra	 <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
 Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli	
 <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, Andrzej Hajda	
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman	 <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli	
 <luca.ceresoli@bootlin.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Vinod Koul	 <vkoul@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Swapnil Jakhade	 <sjakhade@cadence.com>,
 Milind Parab <mparab@cadence.com>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, Thomas
 Richard <thomas.richard@bootlin.com>, Gregory CLEMENT
 <gregory.clement@bootlin.com>,  =?ISO-8859-1?Q?Th=E9o?= Lebrun	
 <theo.lebrun@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-phy@lists.infradead.org
Date: Thu, 10 Dec 2026 17:39:27 +0100
In-Reply-To: <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
	 <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
	 <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
	 <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_083934_125185_8E579646 
X-CRM114-Status: GOOD (  19.09  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRG8sIDIwMjYtMTItMTAgYXQgMTY6MzMgKzAxMDAsIEJlbmphbWluIFJvYmluIHdyb3RlOgo+
IE9uIFRodXJzZGF5LCBEZWNlbWJlciAxMCwgMjAyNiBhdCA0OjIw4oCvUE0sIFBoaWxpcHAgWmFi
ZWwgd3JvdGU6Cj4gPiBPbiBEbywgMjAyNi0xMi0xMCBhdCAxNTo1NyArMDEwMCwgQmVuamFtaW4g
Um9iaW4gd3JvdGU6Cj4gPiA+IFJldHJpZXZlIGNsb2NrIGFuZCByZXNldCBoYW5kbGVzIGludG8g
bG9jYWwgdmFyaWFibGVzIGluIHRwX29mX2dldF9jbGsoKQo+ID4gPiBhbmQgdHBfb2ZfZ2V0X3Jl
c2V0KCksIGFuZCBzdG9yZSB0aGVtIGluIHRwX2RhdGEgb25seSBhZnRlciBhIHN1Y2Nlc3NmdWwK
PiA+ID4gbG9va3VwLiBBIGZhaWxlZCBsb29rdXAgdGhlbiBsZWF2ZXMgdGhlIGNvcnJlc3BvbmRp
bmcgemVyby1pbml0aWFsaXplZAo+ID4gPiBmaWVsZCBOVUxMIGluc3RlYWQgb2Ygc3RvcmluZyBh
biBlcnJvciBwb2ludGVyLCBzaW1wbGlmeWluZyBzdWJzZXF1ZW50Cj4gPiA+IGVycm9yIGhhbmRs
aW5nLgo+ID4gPiAKPiA+ID4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UgaW50ZW5kZWQuCj4gPiA+IAo+
ID4gPiBTaWduZWQtb2ZmLWJ5OiBCZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxp
bi5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10
b3JyZW50LmMgfCA0MiArKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tCj4gPiA+ICAxIGZp
bGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwgMTkgZGVsZXRpb25zKC0pCj4gPiA+IAo+ID4g
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMg
Yi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gPiBpbmRleCAw
NWViZWQ4NmM1ZGIuLjYyZmM0N2UxNWRlNyAxMDA2NDQKPiA+ID4gLS0tIGEvZHJpdmVycy9waHkv
Y2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+ID4gKysrIGIvZHJpdmVycy9waHkvY2Fk
ZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+ID4gQEAgLTI0MjIsMzggKzI0MjIsNDIgQEAg
c3RhdGljIGludCB0cF9jbGtfcmVnaXN0ZXIoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEpCj4gPiA+
ICBzdGF0aWMgaW50IHRwX29mX2dldF9yZXNldChzdHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSkKPiA+
ID4gIHsKPiA+ID4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSB0cF9kYXRhLT5kZXY7Cj4gPiA+ICsJ
c3RydWN0IHJlc2V0X2NvbnRyb2wgKnJzdDsKPiA+ID4gIAo+ID4gPiAtCXRwX2RhdGEtPnBoeV9y
c3QgPSBkZXZtX3Jlc2V0X2NvbnRyb2xfZ2V0X2V4Y2x1c2l2ZV9ieV9pbmRleChkZXYsIDApOwo+
ID4gPiAtCWlmIChJU19FUlIodHBfZGF0YS0+cGh5X3JzdCkpIHsKPiA+ID4gLQkJZGV2X2Vycihk
ZXYsICIlczogZmFpbGVkIHRvIGdldCByZXNldFxuIiwKPiA+ID4gLQkJCWRldi0+b2Zfbm9kZS0+
ZnVsbF9uYW1lKTsKPiA+ID4gLQkJcmV0dXJuIFBUUl9FUlIodHBfZGF0YS0+cGh5X3JzdCk7Cj4g
PiA+ICsJcnN0ID0gZGV2bV9yZXNldF9jb250cm9sX2dldF9leGNsdXNpdmVfYnlfaW5kZXgoZGV2
LCAwKTsKPiA+IAo+ID4gSXMgdGhlcmUgYSByZWFzb24gdGhpcyByZXNldCBjb250cm9sIGlzIG5v
dCByZXF1ZXN0ZWQgYnkgaXRzIG5hbWUKPiA+ICJ0b3JyZW50X3Jlc2V0Ij8KPiAKPiBIZWxsbywg
eWVzLCBpdCBpcyBzaW1wbHkgZm9yIGNvbXBhdGliaWxpdHkgcmVhc29ucy4gSW4gbW9zdCBkZXZp
Y2UKPiB0cmVlcywgdGhlIHJlc2V0IGhhcyBubyBuYW1lIHNpbmNlIGl0IGlzIHRoZSBvbmx5IHJl
c2V0LiBPbmx5IHRoZSBkZXZpY2UKPiB0cmVlcyB3aXRoICJ0b3JyZW50X3Jlc2V0IiBhbmQgInRv
cnJlbnRfYXBiIiByZXNldHMgaGF2ZSBuYW1lcyBzcGVjaWZpZWQuCgpNYWtlcyBzZW5zZSwgdGhh
bmtzLiBDb3VsZCB5b3UgcmVwbGFjZSB0aGlzIHdpdGg6CgoJcnN0ID0gZGV2bV9yZXNldF9jb250
cm9sX2dldF9leGNsdXNpdmUoZGV2LCBOVUxMKTsKCj8gSXQgbWFwcyB0byB0aGUgc2FtZSBjYWxs
OgoKCV9fZGV2bV9yZXNldF9jb250cm9sX2dldChkZXYsIE5VTEwsIDAsIFJFU0VUX0NPTlRST0xf
RVhDTFVTSVZFKTsKCkknZCBsaWtlIHRvIHJlbW92ZSB0aGUgX2J5X2luZGV4KCkgQVBJIG9uY2Ug
YWxsIHVzZXJzIGFyZSBtb3ZlZCBhd2F5CmZyb20gaXQuCgpyZWdhcmRzClBoaWxpcHAKCi0tIAps
aW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBz
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
