Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5715B606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 13:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EXCJDYaR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JMNzdtfL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j3vNgidSMk3H5ThWOYUWdCTd0lENodTO0x6uefR5aS0=; b=EXCJDYaRDVQ+ovzhMKplI20GR8
	zAm/w2CV6i5z3UxcbnYShdNz4JD6360PW8kEYm/M70nW2mWYDScrxzBgyE8JT03mBVZQ/i5761/al
	hRYJu02Sh/HLMNqkGESt52OCnZLSMDGwt78GVkqcchE4YUwTKKvTHKxatwH8pslEQdzRqxfpwRHDc
	8doX4Hqptb+5E20Jd6T72cOAvY2oWD0w3bwglNM6RuqbFd6Wh7GcTLeqq9jpezerP3iA9Fr1C4W98
	B1oJ3du++ZIh6nhyKPnVT1UWZc1mXBqJJyWEiophXSqtOS2az1qdHtJUCwYyf/rDoyuC3FUVor6tc
	dTNvKh9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Lf-0000000EqpI-3dow;
	Thu, 03 Dec 2026 13:59:47 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ld-0000000Eqon-0lRj
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 13:59:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1A4EA4E41861;
	Thu,  3 Dec 2026 13:59:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E2252604ED;
	Thu,  3 Dec 2026 13:59:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2117411EA0CD5;
	Thu, 03 Dec 2026 14:59:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796306382; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VeyqKw3jKmCvvtbDPqhbtfIOpRIAj2U4Gn7JlpomjFY=;
	b=JMNzdtfLZuUA46KyGHH0Bqzxe2vl19nF42mnwXe++gd8A42wlHIXh+jQD5TqIxtIs0K3Lj
	ztMZVoX8pa2jSdlvAFGCElvjOedgIXXtw8+GqKCXiQLtvQMmbKFidtGJ9aV6l+rwqG3QDX
	lKHH81oYIgN2dLH9G798VLFGQSZeCemgOilIgd73dc9hRojjLgLx83ZbPVXPgq7vuPLke7
	fw5hZpP/iGPM/flJTbxu85kvGP0Gmo+gBtWhaEHzNPI94vpWBREpXJ7TN2pGQyKcF0+o58
	L36wD3EM4ToqtxAyGoHvf3+GlVP62EFQT21EnRq5eZTUG9ZU9RZXY5bwXwqLxA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2 01/22] arm64: dts: ti: k3-j7200: Fix QSGMII overlay by adding
 SERDES PHY
Date: Thu, 03 Dec 2026 14:59:39 +0100
Message-ID: <Kco9_Vv-QRmL0LJaArVdXA@bootlin.com>
In-Reply-To: <sashiko-outbox-246086@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-1-0b493387347b@bootlin.com>
 <sashiko-outbox-246086@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055945_388188_FB7DB62A 
X-CRM114-Status: GOOD (  14.14  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkbmVzZGF5LCBEZWNlbWJlciAyLCAyMDI2IGF0IDQ6MjTigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gYXJtNjQ6IGR0czogdGk6IG1pc3NpbmcgU0VSREVTIFBIWSBvbiBjcHN3MF9wb3J0
Mi4uNCBpbiBKNzIwMAo+ICAgUVNHTUlJIG92ZXJsYXkKPiAtLQo+IAo+IGNvbW1pdCA5MzA4YWFj
Y2YwZWM2NGM2NjY2N2UwOTNiZDhmOGYwYzNkN2Q4NTcxCj4gQXV0aG9yOiBDaGludGFuIFZhbmth
ciA8Yy12YW5rYXJAdGkuY29tPgo+IAo+IGFybTY0OiBkdHM6IHRpOiBrMy1qNzIwMDogRml4IFFT
R01JSSBvdmVybGF5IGJ5IGFkZGluZyBTRVJERVMgUEhZCj4gCj4gVGhpcyBjb21taXQgYWRkcyB0
aGUgc2VyZGVzMF9xc2dtaWlfbGluayBQSFkgcGhhbmRsZSBhbmQgcGh5LW5hbWVzIHRvCj4gY3Bz
dzBfcG9ydDEgaW4gdGhlIEo3MjAwIFFTR01JSSBxdWFkLXBvcnQgRXRoZXJuZXQgZXhwYW5zaW9u
IG92ZXJsYXkuCj4gCj4gPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy90aS9rMy1q
NzIwMC1ldm0tcXVhZC1wb3J0LWV0aC1leHAuZHRzbyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvdGkv
azMtajcyMDAtZXZtLXF1YWQtcG9ydC1ldGgtZXhwLmR0c28KPiA+IGluZGV4IDY0MzJjYTA4ZWU4
ZTQuLjQ4MjRkNTNjOTViYjMgMTAwNjQ0Cj4gPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Rp
L2szLWo3MjAwLWV2bS1xdWFkLXBvcnQtZXRoLWV4cC5kdHNvCj4gPiArKysgYi9hcmNoL2FybTY0
L2Jvb3QvZHRzL3RpL2szLWo3MjAwLWV2bS1xdWFkLXBvcnQtZXRoLWV4cC5kdHNvCj4gPiBAQCAt
MzIsNyArMzIsOCBAQCAmY3BzdzBfcG9ydDEgewo+ID4gIAlwaHktaGFuZGxlID0gPCZjcHN3NWdf
cGh5MD47Cj4gPiAgCXBoeS1tb2RlID0gInFzZ21paSI7Cj4gPiAgCW1hYy1hZGRyZXNzID0gWzAw
IDAwIDAwIDAwIDAwIDAwXTsKPiA+IC0JcGh5cyA9IDwmY3BzdzBfcGh5X2dtaWlfc2VsIDE+Owo+
ID4gKwlwaHlzID0gPCZjcHN3MF9waHlfZ21paV9zZWwgMT4sIDwmc2VyZGVzMF9xc2dtaWlfbGlu
az47Cj4gPiArCXBoeS1uYW1lcyA9ICJtYWMiLCAic2VyZGVzIjsKPiA+ICB9Owo+ID4gIAo+ID4g
ICZjcHN3MF9wb3J0MiB7Cj4gCj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gU2hvdWxkIGNwc3cwX3Bv
cnQyLCBjcHN3MF9wb3J0MywgYW5kIGNwc3cwX3BvcnQ0IGFsc28gcmVmZXJlbmNlCj4gPCZzZXJk
ZXMwX3FzZ21paV9saW5rPiB3aXRoIHBoeS1uYW1lcyA9ICJtYWMiLCAic2VyZGVzIj8KPiAKPiBh
bTY1X2Nwc3dfbnVzc19pbml0X3NsYXZlX3BvcnRzKCkgc2tpcHMgZGlzYWJsZWQgcG9ydHMgYW5k
IGNhbGxzCj4gYW02NV9jcHN3X2luaXRfc2VyZGVzX3BoeSgpIG9uIGVhY2ggZW5hYmxlZCBwb3J0
LiAgSWYgY3BzdzBfcG9ydDEgaXMKPiBkaXNhYmxlZCB3aGlsZSBhbnkgb2YgY3BzdzBfcG9ydDIu
LjQgcmVtYWluIGVuYWJsZWQsIHNlcmRlczBfcXNnbWlpX2xpbmsKPiBpcyBuZXZlciBpbml0aWFs
aXplZCBvciBwb3dlcmVkIG9uIGFuZCBRU0dNSUkgbGluayBmYWlscyBvbiB0aGUgcmVtYWluaW5n
Cj4gcG9ydHMuICBJbiBrMy1qNzg0czQtZXZtLXF1YWQtcG9ydC1ldGgtZXhwMS5kdHNvLCBhbGwg
Zm91ciBRU0dNSUkgcG9ydHMKPiBzcGVjaWZ5IGJvdGggdGhlIGdtaWlfc2VsIFBIWSBhbmQgdGhl
IHNoYXJlZCBRU0dNSUkgU0VSREVTIGxpbmsgUEhZLgoKSW5kZWVkIHRoaXMgY291bGQgYmUgYW4g
aXNzdWUgaWYgdGhlIGZpcnN0IHBvcnQgaXMgZGlzYWJsZWQsIHRoaXMgd2lsbApiZSBmaXhlZCBp
biB2My4KCi0tIApCZW5qYW1pbiBSb2JpbiwgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQgS2Vy
bmVsIGVuZ2luZWVyaW5nCmh0dHBzOi8vYm9vdGxpbi5jb20KCgoKCi0tIApsaW51eC1waHkgbWFp
bGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
