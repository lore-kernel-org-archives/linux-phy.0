Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84748606A68A
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbB/cPIU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuZtV65R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aT8m7KaBMa7QD4rk1EQtVamrRt+Z/tMCl3vGF6LE4PY=; b=kbB/cPIUwZqN+kuVayhR2un+vj
	aZuRmPqXbOnGaygCLQPDtBWJ1ofg0rUjknqj2vOcICrPVyakYZDS1+0WH29RBziG923lGF3TaIiAQ
	Dp9kjRjIFDWq8V49o5hxfU83gDSMUminQWB/V7PG1ea2ig6o/fXtZo4YCdHuJaA9wumfkLVlL7FOk
	p+u5yawVoH+jA8YDEl/f5gIuC6c1yHFmhp+tvOxpiDi4kdkq3ddsu54Fk1gWaWC2dlhFylBblIcGP
	gWdibi0+2r46DveZsKZZjNoYmggDpLulgsllx6+K1I177wZaqclP78+zuHF9eMAzD6tFAAe2jfM7C
	1qvd05Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG3a-0000000BtSz-1EiS;
	Wed, 09 Dec 2026 11:41:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG3Z-0000000BtSp-06eb
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:41:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E49661860;
	Wed,  9 Dec 2026 11:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0BC1F0092B;
	Wed,  9 Dec 2026 11:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816516;
	bh=5ir2zQzfSmBubY+HUJtFkC5ijRWJ3TQYO/RWw1MLE6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BuZtV65RrbIYfq/Zp/qHcQF3bDjKNFCZJUcyWCpoEFw/BvFjRJg1WGp1L8q3LQJZE
	 pUpmZQ52LAmiXIJnFZh5DA26xAJ4H+lE43tA2k+wykcRBBxd61fqWoyFCMT4PVP9rS
	 xelz5av9LcUkXFKFsoo1bULzEVFWvgezG8lG1raKqqu/eUGaGKLsvbKbqjkYzzbT6l
	 Yf14BYw3t2/s/oJNh49ZIesN3+BAA0rMQ/p4dBauBrycWDgaR6b1H1kO9OvO4MvZL5
	 i9EW/E7+vZqEvmk/F/D6D4+wIdHUn67HZd8oMtm6YLPEKPU1FIDkxB2jZdooij98Bg
	 XrK0mj8txrU9Q==
Message-ID: <sashiko-outbox-258610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-1-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
 <20261209-gs101-usb-phy-orientation-v3-1-8ab2712ba449@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:41:55 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBleHlub3M1LXVz
YmRyZDogZmFpbGVkIFBJUEUzIHJlLWluaXQgcHJldmVudHMgcmV0cnkgb24KICByZXBsdWcKLS0K
CmNvbW1pdCBlMmMxMmNjODI1ZWNlNjRlNzMyYzcwY2I5ZTk4NTUxNTdjMTdjZmY4CkF1dGhvcjog
QW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KCnBoeTogZXh5bm9zNS11
c2JkcmQ6IGdzMTAxOiByZS1pbml0IFBJUEUzIG9uIG9yaWVudGF0aW9uIGNoYW5nZQoKVGhpcyBj
b21taXQgcmUtcnVucyB0aGUgZ3MxMDEgUElQRTMgaW5pdGlhbGl6YXRpb24gZnJvbQpleHlub3M1
X3VzYmRyZF9vcmllbl9zd19zZXQoKSB3aGVuIHRoZSBUeXBlLUMgb3JpZW50YXRpb24gY2hhbmdl
cyB3aGlsZQp0aGUgUElQRTMgUEhZIGlzIGFscmVhZHkgaW5pdGlhbGl6ZWQsIGFuZCBzdG9wcyBz
dG9yaW5nClRZUEVDX09SSUVOVEFUSU9OX05PTkUgb24gdW5wbHVnLgoKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZXh5bm9zNS11c2JkcmQuYyBiL2RyaXZlcnMvcGh5L3Nh
bXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKPiBpbmRleCAyMTg2Yjc0NWQ1OGYxLi5jY2FmMGYy
N2M0Yzg5IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNi
ZHJkLmMKPiArKysgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jCgpb
IC4uLiBdCgo+IEBAIC0xODgwLDggKzE4OTcsNDggQEAgc3RhdGljIGludCBleHlub3M1X3VzYmRy
ZF9vcmllbl9zd19zZXQoc3RydWN0IHR5cGVjX3N3aXRjaF9kZXYgKnN3LAoKWyAuLi4gXQoKPiAr
CQlpZiAob3JpZW50YXRpb24gIT0gVFlQRUNfT1JJRU5UQVRJT05fTk9ORSkgewo+ICsJCQlib29s
IHdhc19ub3JtYWwgPSAocGh5X2RyZC0+b3JpZW50YXRpb24gPT0KPiArCQkJCQkgICBUWVBFQ19P
UklFTlRBVElPTl9OT1JNQUwpOwo+ICsJCQlib29sIGlzX25vcm1hbCA9IChvcmllbnRhdGlvbiA9
PQo+ICsJCQkJCSAgVFlQRUNfT1JJRU5UQVRJT05fTk9STUFMKTsKPiArCj4gKwkJCXJlaW5pdF9w
aXBlMyA9IChwaHlfZHJkLT5waXBlM19pbml0aWFsaXplZCAmJgo+ICsJCQkJCWlzX25vcm1hbCAh
PSB3YXNfbm9ybWFsKTsKPiArCQkJcGh5X2RyZC0+b3JpZW50YXRpb24gPSBvcmllbnRhdGlvbjsK
PiArCQl9Cj4gKwo+ICsJCWlmIChyZWluaXRfcGlwZTMpIHsKPiArCQkJY29uc3Qgc3RydWN0IGV4
eW5vczVfdXNiZHJkX3BoeV9jb25maWcgKmNmZyA9Cj4gKwkJCQlwaHlfZHJkLT5waHlzW0VYWU5P
UzVfRFJEUEhZX1BJUEUzXS5waHlfY2ZnOwo+ICsKPiArCQkJcmV0ID0gY2ZnLT5waHlfaW5pdChw
aHlfZHJkKTsKPiArCQkJaWYgKHJldCkKPiArCQkJCWRldl93YXJuKHBoeV9kcmQtPmRldiwKPiAr
CQkJCQkgIkZhaWxlZCB0byByZWNvbmZpZ3VyZSBTUyBsYW5lczogJWRcbiIsCj4gKwkJCQkJIHJl
dCk7Cj4gKwkJfQoKW1NldmVyaXR5OiBNZWRpdW1dCklmIGNmZy0+cGh5X2luaXQoKSBmYWlscyBo
ZXJlLCBkb2VzIG92ZXJ3cml0aW5nIHBoeV9kcmQtPm9yaWVudGF0aW9uCnByZXZlbnQgUElQRTMg
cmUtaW5pdGlhbGl6YXRpb24gZnJvbSBiZWluZyByZXRyaWVkIG9uIGEgbGF0ZXIgcmVwbHVnPwoK
SWYgZXh5bm9zNV91c2JkcmRfZ3MxMDFfcGlwZTNfaW5pdCgpIHJlc2V0cyB0aGUgUE1BIGFuZCB0
aGVuIHRpbWVzIG91dAp3YWl0aW5nIGZvciBQTEwgb3IgQ0RSIGxvY2ssIGl0IHJldHVybnMgYW4g
ZXJyb3Igd2hpbGUgbGVhdmluZwpwaHlfZHJkLT5waXBlM19pbml0aWFsaXplZCB0cnVlIGFuZCBw
aHlfZHJkLT5vcmllbnRhdGlvbiBhbHJlYWR5IHNldCB0bwp0aGUgbmV3IG9yaWVudGF0aW9uLgoK
QmVjYXVzZSBUWVBFQ19PUklFTlRBVElPTl9OT05FIGlzIG5vdCBzdG9yZWQgb24gdW5wbHVnLCBy
ZXBsdWdnaW5nIGluCnRoZSBzYW1lIG9yaWVudGF0aW9uIHdoaWxlIERXQzMgc3RheXMgYWN0aXZl
IHNlZXMgaXNfbm9ybWFsID09IHdhc19ub3JtYWwKYW5kIHNraXBzIGNmZy0+cGh5X2luaXQoKSwg
bGVhdmluZyBTdXBlclNwZWVkIGJyb2tlbiB1bnRpbCB0aGUgY2FibGUgaXMKZmxpcHBlZCBvciBE
V0MzIGN5Y2xlcyBwaHlfZXhpdCgpIGFuZCBwaHlfaW5pdCgpLgoKVHJhY2tpbmcgdGhlIGxhc3Qg
c3VjY2Vzc2Z1bGx5IGxvY2tlZCBvcmllbnRhdGlvbiBzZXBhcmF0ZWx5IChvcgpyZWNvcmRpbmcg
YSByZS1pbml0IGZhaWx1cmUgZmxhZykgc28gdGhlIG5leHQgY2FibGUgYXR0YWNoIHJldHJpZXMK
Y2ZnLT5waHlfaW5pdCgpIGluIGVpdGhlciBvcmllbnRhdGlvbiB3b3VsZCBhdm9pZCBnZXR0aW5n
IHN0dWNrLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIwOS1nczEwMS11c2ItcGh5LW9yaWVudGF0aW9uLXYzLTAtOGFiMjcxMmJh
NDQ5QGxpbmFyby5vcmc/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
