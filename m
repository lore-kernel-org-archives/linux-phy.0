Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EE4606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Dm/yOZc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1ubqNml1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cejF+2RKEwZO3pJnpWCfpc6v4U/ioo1wTctJWEBRL0g=; b=3Dm/yOZcs5IYdZ/PdWhmoSg9Rx
	puP3pXWawsEu+5yKvxcAbP5LM0C3z1VdzyFf47lVXsL//7tY8Vaunjfr+LGuMF1OpnJ2d4rS24FSK
	s4oVW6dzrwIt4d7ClfPE8n1ZpeUkpCiinjJ3Zm8nd2sU1O1GzY+dbi2bBR8AlBYjVC8hcjo+/x5gQ
	UILciU1DFILKO2pgmMVjtWkPqyw0B/rjdfWuO2K4tPvhUBn3fxkUzg2G3t0Lnpohg2pvRfut+7U83
	RkbPt2z3susMNKoIVxcDbUBVCnHfKJ/elipOFNGa+vV4ZmjB6PldBtaSp4Hu9lekI3EufG82Y+7+L
	Wdn8weAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEXo-0000000BUR5-467B;
	Wed, 09 Dec 2026 10:05:04 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEXj-0000000BUNp-3VWA;
	Wed, 09 Dec 2026 10:05:03 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0C4974E41921;
	Wed,  9 Dec 2026 10:04:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CEB53601DE;
	Wed,  9 Dec 2026 10:04:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5263311ED091F;
	Wed, 09 Dec 2026 11:04:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796810695; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=e9RDEW+ZOEzG2p6n3af8kVU+pDu2J4dmymGLSUG2+Kg=;
	b=1ubqNml17J0Ee7srz3TXnRcA0NYEnKN/gWTRcKJO7wDDPCLfJmBV4zuvEHOVU7iy9Df0pI
	xu0G4PGUS0vr9pGP3C710ijBoX82PT6Ti8k1Q7FRFWstI1BZQsU/RlyF09iwCP1GNA64Eq
	SJODRz7/q43zTTLdve2F93YXjxVvucRejNH1T/gD27OGr7OF2iiWlfY1cGlZaJyIH9yFjy
	ujUnU3Y75nCzu/eDxKR/CZeYrgCmQQWPrKwEqKvnUzyd4XGMtGJo1T47s6XZ54LcTNqBXv
	/e0fF3ioQmlIRxbEfnJP+6KINF4bGIyLDuvxL/4yAe9qnhB+hKuhkdONZBqeJg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Andrew Davis <afd@ti.com>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>,
 Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 08/22] phy: cadence-torrent: replace regmap with readw/writew
Date: Wed, 09 Dec 2026 11:04:44 +0100
Message-ID: <TJ9YXe4GQTmYiJkPA9bYMw@bootlin.com>
In-Reply-To: <919e5c25-2075-4f42-8796-18eb0807dfa2@ti.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-8-0b493387347b@bootlin.com>
 <919e5c25-2075-4f42-8796-18eb0807dfa2@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020501_543941_7679352C 
X-CRM114-Status: GOOD (  27.48  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlc2RheSwgRGVjZW1iZXIgOCwgMjAyNiBhdCA3OjEx4oCvUE0sIEFuZHJldyBEYXZpcyB3
cm90ZToKPiBPbiAxMi8yLzI2IDk6MDggQU0sIEJlbmphbWluIFJvYmluIHdyb3RlOgo+ID4gRHJv
cCB0aGUgcmVnbWFwIGFuZCByZWdtYXBfZmllbGQgYWJzdHJhY3Rpb25zIGluIGZhdm91ciBvZiBk
aXJlY3QKPiA+IG1lbW9yeS1tYXBwZWQgYWNjZXNzIHRvIHRoZSBQSFkgcmVnaXN0ZXJzLiBUaGUg
MTYtYml0IENEQiByZWdpc3Rlcgo+ID4gYmxvY2tzIGFuZCB0aGUgMzItYml0IERpc3BsYXlQb3J0
IFBIWSByZWdpc3RlcnMgYXJlIGFsbCBwbGFjZWQgYXQgZml4ZWQKPiA+IG9mZnNldHMgKGluaXRp
YWxpemVkIGZyb20gY29tcGF0aWJsZSBjb25maWd1cmF0aW9uKSwgc28gdGhlIHJlZ21hcCBsYXll
ciwKPiA+IGl0cyBjb25maWd1cmF0aW9uIHRhYmxlcyBhbmQgdGhlIGN1c3RvbSByZWFkL3dyaXRl
IGNhbGxiYWNrcyBvbmx5IGFkZAo+ID4gdW5uZWNlc3NhcnkgaW5kaXJlY3Rpb24uCj4gPiAKPiAK
PiBXaGlsZSBJIHdlbGNvbWUgYSBnb29kIHBoaWxvc29waGljYWwgZGViYXRlIG9uIHRoZSBsaW5l
IGJldHdlZW4KPiAidXNlZnVsIGFic3RyYWN0aW9uIiBhbmQgInVubmVjZXNzYXJ5IGluZGlyZWN0
aW9uIiwgcmVnbWFwIGlzIHdlbGwKPiBlc3RhYmxpc2hlZCB0byBiZSBpbiB0aGUgZm9ybWVyLgo+
IAo+IFlvdSBtYXkgc2F2ZSBhIGZldyBsaW5lcyBieSByZS1pbXBsZW1lbnRpbmcgYWxsIHRoZSBz
YW1lIGhlbHBlcnMKPiBhbmQgZG9pbmcgcmF3IHJlYWQvd3JpdGVzIGRpcmVjdGx5LCBidXQgeW91
IGxvc2Ugc3RhbmRhcmRpemF0aW9uLgo+IFJlZ21hcCBjYW4gaGFuZGxlIHRoZSBmaXhlZCBvZmZz
ZXRzIHlvdSBtZW50aW9uIGp1c3QgdGhlIHNhbWUuCgpIZWxsbywKSSBhZ3JlZSB0aGF0IHJlZ21h
cCBwcm92aWRlcyBhIHN0YW5kYXJkIGludGVyZmFjZTsgaG93ZXZlciwgaXQgaXMgcmVhbGx5Cm5v
dCBjb252ZW5pZW50IHRvIHVzZSBpbiB0aGlzIGNhc2UsIGZvciB0aGUgZm9sbG93aW5nIHJlYXNv
bnM6CiAtIHJlZ21hcF9yZWFkKCkgcmV0dXJucyBhbiB1bnNpZ25lZCBpbnQgYnkgdmFsdWUsIHdo
ZXJlYXMgaW4gb3VyIGNhc2UKICAgd2Ugd2FudCBhIHUxNi4gU28gd2UgY2Fubm90IHVzZSBkaXJl
Y3RseSB0aGUgcmVnbWFwIGFwaSB0byBhc3NpZ24gdGhlCiAgIHJlYWQgdmFsdWUgdG8gYW4gdTE2
LCBhIHdyYXBwZXIgaXMgbmVjZXNzYXJ5LgogLSBXZSBuZWVkIHRvIGFsbG9jYXRlIHRoZSByZWdt
YXAgc3RydWN0dXJlcywgd2hpY2ggYWRkcyB1bm5lY2Vzc2FyeQogICBhbGxvY2F0aW9ucyAocm91
Z2hseSA2MzIgYnl0ZXMgYnkgcmVnbWFwKSBhbmQgY29tcGxleGl0eSBiZWhpbmQgdGhlCiAgIHNj
ZW5lLgoKU28sIHRvIHNvbHZlIHRoZSBmaXJzdCAiaXNzdWUiLCB3ZSB3b3VsZCBzdGlsbCBuZWVk
IGEgdXRpbGl0eQpmdW5jdGlvbiB0aGF0IHdyYXBzIHRoZSByZWdtYXAgcmVhZCwgYXMgd2FzIGFs
cmVhZHkgdGhlIGNhc2UgaW4gdGhlCm9yaWdpbmFsIGRyaXZlci4KClRoZSBvbGQgZHJpdmVyIGFs
cmVhZHkgaGFzIHRoZSBmb2xsb3dpbmcgd3JhcHBlcnM6IGNkbnNfdG9ycmVudF9waHlfd3JpdGUs
CmNkbnNfdG9ycmVudF9waHlfcmVhZCwgY2Ruc190b3JyZW50X2RwX3dyaXRlLCBhbmQgY2Ruc190
b3JyZW50X2RwX3JlYWQuCgpGb3IgZXhhbXBsZSwgdGhlIGNkbnNfdG9ycmVudF9waHlfcmVhZCgp
IGZ1bmN0aW9uIHdoZW4gY2FsbGVkIGV4ZWN1dGU6CgpjZG5zX3RvcnJlbnRfcGh5X3JlYWQoKQog
XC0tIHJlZ21hcF9yZWFkKCkKICAgICBcLS0gX3JlZ21hcF9yZWFkKCkgd2l0aCBsb2NrIHRha2Vu
CiAgICAgICAgIFwtLSAuLi4KICAgICAgICAgICAgIFwtLSBjZG5zX3JlZ21hcF9yZWFkKCkKICAg
ICAgICAgICAgICAgICBcLS0gcmVhZHcoKQoKVGhpcyB3YXMgc2ltcGxpZmllZCB0bzoKCmNkbnNf
dG9ycmVudF9waHlfcmVhZCgpCiBcLS0gcmVhZHcoKQoKTm90ZTogSW4gb3VyIGNhc2Ugd2UgZG9u
J3QgbmVlZCB0byB0YWtlIGEgbG9jayBmb3IgZWFjaCBhY2Nlc3Mgc2luY2UKdGhlcmUgaXMgYWxy
ZWFkeSBhIGxvY2sgdGFrZW4gYXQgZGV2aWNlIGFuZCBwaHkgbGV2ZWwuCgpCZWNhdXNlIG9mIHRo
ZSB2YXJpb3VzIGluZGlyZWN0aW9uIHdpdGggcmVnbWFwLCBpdCB3YXMgaGFyZGVyIGZvciBteSBw
b2ludApvZiB2aWV3IHRvIHJlYWQgYW5kIHVuZGVyc3RhbmQgd2hhdCB3YXMgdGhlIGRyaXZlciBk
b2luZy4KCk92ZXJhbGwsIGZyb20gbXkgcG9pbnQgb2YgdmlldywgdGhlIHVzYWdlIG9mIHJlZ21h
cCBkb2VzIG5vdCBzaW1wbGlmeSB0aGUKZHJpdmVyLiBBIHNpbXBsZSByZWFkdygpIG9yIHJlYWRs
KCkgaXMgZmFyIHNpbXBsZXIgYW5kIGVhc2llciB0byB1bmRlcnN0YW5kLgpBbmQgYXMgeW91IHNh
aWQgaXQgYWxzbyBzYXZlIGEgZmV3IGxpbmVzIG9mIGNvZGUuCiAKPiA+IEludHJvZHVjZSB0d28g
aGVscGVycyB0byBkZXNjcmliZSB0aGUgcmVnaXN0ZXIgbWFwOgo+ID4gCj4gPiAtIHN0cnVjdCB0
cF9yZWdfYmFzZSwgZGVzY3JpYmluZyBhIHJlZ2lzdGVyIGJsb2NrIChpdHMgX19pb21lbSBiYXNl
LAo+ID4gICAgdGhlIHJlZ2lzdGVyLW9mZnNldCBzaGlmdCBhbmQgdGhlIGJsb2NrIG9mZnNldCks
IHVzZWQgZm9yIHdob2xlCj4gPiAgICByZWdpc3RlciBhY2Nlc3NlczsKPiA+IC0gc3RydWN0IHRw
X3JlZ19maWVsZCwgZGVzY3JpYmluZyBhIHNpbmdsZSByZWdpc3RlciBiaXQtZmllbGQgKGl0cwo+
ID4gICAgYWRkcmVzcyBhbmQgbWFzayksIHVzZWQgZm9yIHRoZSByZWFkLW1vZGlmeS13cml0ZSBm
aWVsZCBhY2Nlc3Nlcy4KPiA+IAo+ID4gQWRkIHRoZSBtYXRjaGluZyBsb3ctbGV2ZWwgaGVscGVy
cyB0cF9yZWdfcmVhZCgpL3RwX3JlZ193cml0ZSgpLAo+ID4gdHBfcmVnX3NldF9iaXRzKCkvdHBf
cmVnX2NsZWFyX2JpdHMoKSwgdHBfcmVnX2ZpZWxkX3JlYWQoKS8KPiA+IHRwX3JlZ19maWVsZF93
cml0ZSgpIGFuZCB0cF9yZWdfZHB0eF9yZWFkKCkvdHBfcmVnX2RwdHhfd3JpdGUoKSwgd2hpY2gK
PiA+IHVzZSByZWFkbCgpL3dyaXRlbCgpIGZvciB0aGUgMzItYml0IERpc3BsYXlQb3J0IHJlZ2lz
dGVycy4gUmVnbWFwLWJhc2VkCj4gPiBwb2xsaW5nIChyZWdtYXBfZmllbGRfcmVhZF9wb2xsX3Rp
bWVvdXQpIGlzIHJlcGxhY2VkIGJ5Cj4gPiByZWFkbF9wb2xsX3RpbWVvdXQoKS4KPiA+IAo+ID4g
RWFjaCBhY2Nlc3MgaXMgdHJhY2VkIHdpdGggZGV2X2RiZyB0byBhaWQgdmFsaWRhdGlvbiBvZiB0
aGUgZHJpdmVyLgo+ID4gCj4gPiBTZXQgdXAgdGhlIGJsb2NrcyBhbmQgZmllbGRzIGluIHRwX3Jl
Z19iYXNlc19pbml0KCkgYW5kCj4gPiB0cF9yZWdfZmllbGRzX2luaXQoKSwgcmVwbGFjaW5nIHRo
ZSBwcmV2aW91cyBkZXZtX3JlZ21hcF8qIGFuZAo+ID4gcmVnbWFwX2ZpZWxkX2FsbG9jKCkgY2Fs
bHMuIFRoZSByZWZjbGsgY2xvY2sgc3RydWN0dXJlcyBhcmUgbm93IGVtYmVkZGVkCj4gPiBpbiBz
dHJ1Y3QgdHBfZGF0YSwgcmVtb3ZpbmcgdGhlIG5lZWQgdG8gYWxsb2NhdGUgcmVnbWFwIHN0cnVj
dHVyZXMuCj4gPiAKPiA+IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLgo+ID4gCj4gPiBT
aWduZWQtb2ZmLWJ5OiBCZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+
Cj4gPiAtLS0KPiAKCgotLSAKQmVuamFtaW4gUm9iaW4sIEJvb3RsaW4KRW1iZWRkZWQgTGludXgg
YW5kIEtlcm5lbCBlbmdpbmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgoKCgotLSAKbGludXgt
cGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
