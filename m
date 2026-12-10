Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBE9606A335
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yFmx0AQT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAEcpkXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lgnCEE371EdlrJbwDS3ONyzqne9ZbMWuoIiF6wlGONw=; b=yFmx0AQT3qEf5j8EZdRGHKQgqU
	ASgxnhx+6t39iUB2ZKNd5q2D3q8gWWttMOKqJoomebrqNnkfeflZTXRCIZ9FUzmpbgH7LVmZZ8rK0
	+LdgY4myp25TebWoTm2DzXUEMaoYuqaRKRhl61obY/GOCrzgWLPSjOX0KdHMbgzw1rA+SCrIEcO3H
	Ltd37/FFLSCkjgQ2Al493u6sUZAPfGMJ1FfXe/E88imN0hzyK+tubMO6PuY1mIjENF6q67SXixtaH
	YNtHObD6CvtnEdTJK+afaeXBwfT+ZHkY/Z2EBx6W/8mQ+/i6ptzhkAjSlFLNr2OGGoXmtyeWozgp7
	DycNAxIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgks-0000000FuhF-2PQx;
	Thu, 10 Dec 2026 16:12:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgkr-0000000Fuh8-0EGo
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:12:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBBC9457CE;
	Thu, 10 Dec 2026 16:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779311F00A06;
	Thu, 10 Dec 2026 16:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919144;
	bh=S1d0clrphyjjg4Sdu3eODPsrdfazbA5xnKFo7ZEK/Pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZAEcpkXFXXbDzsplx9UiMI0S15ZExoeh/WTtzvBJNIAKc2yprAZnqlZh/6nO1ZWv6
	 PHInDm9v7mnySY11xGLUwyHDxDrC5bT8DO0aQCE/iM914E6cxKDiBHCCMCUvyFg2Vo
	 czEkiQeQgqmtZQthEWaDG4UDaW3OCT0TluUuZhwoHCiC+H72Ou/pdtkgbMUTtnvdXL
	 bpigBsNxykflrUUeeunL8doafwBGcIDQznnx8PTElalE7UBPP39lxb3tDklvRNDGYK
	 F3Q2IuUFGMm2jKacFzwNFW1IBSJaAV0qMICioNTnkNiJFqdPDBwoWd184rmuKbwwe3
	 yOct2Tt2LGmjw==
Message-ID: <sashiko-outbox-261565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/21] phy: cadence-torrent: replace regmap with
 readw/writew
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:12:23 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHBoeTogY2FkZW5jZS10b3Jy
ZW50OiBkZXZfZGJnKCkgaW4gdHBfcmVnX3JlYWQoKSBmbG9vZHMgcG9sbGluZwogIGxvb3BzCi0g
W0xvd10gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGNvbW1pdCBtZXNzYWdlIGNvbnRyYWRpY3RzIHBv
bGxpbmcgYW5kCiAgZGV2X2RiZyBkaWZmCi0tCgpjb21taXQgMjJjYjk5M2RmOGZhMzhhMGVmODcz
MjQzNTM0YTFkY2QzMmQyZDQzNQpBdXRob3I6IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2Jp
bkBib290bGluLmNvbT4KCnBoeTogY2FkZW5jZS10b3JyZW50OiByZXBsYWNlIHJlZ21hcCB3aXRo
IHJlYWR3L3dyaXRldwoKVGhpcyBjb21taXQgcmVwbGFjZXMgdGhlIHJlZ21hcCBhbmQgcmVnbWFw
X2ZpZWxkIHJlZ2lzdGVyIGFjY2VzcyBsYXllciBpbgp0aGUgQ2FkZW5jZSBUb3JyZW50IFBIWSBk
cml2ZXIgd2l0aCBkaXJlY3QgcmVhZHcvd3JpdGV3IGFuZCByZWFkbC93cml0ZWwKaGVscGVycywg
YWRkcyBwZXItYWNjZXNzIGRldl9kYmcoKSB0cmFjaW5nLCBhbmQgZW1iZWRzIHRoZSByZWZjbGsg
c3RydWN0cwppbiBzdHJ1Y3QgdHBfZGF0YS4KCj4gdXNlIHJlYWRsKCkvd3JpdGVsKCkgZm9yIHRo
ZSAzMi1iaXQgRGlzcGxheVBvcnQgcmVnaXN0ZXJzLiBSZWdtYXAtYmFzZWQKPiBwb2xsaW5nIChy
ZWdtYXBfZmllbGRfcmVhZF9wb2xsX3RpbWVvdXQpIGlzIHJlcGxhY2VkIGJ5Cj4gcmVhZGxfcG9s
bF90aW1lb3V0KCkuCj4KPiBFYWNoIGFjY2VzcyBpcyB0cmFjZWQgd2l0aCBkZXZfZGJnIHRvIGFp
ZCB2YWxpZGF0aW9uIG9mIHRoZSBkcml2ZXIuCgpbU2V2ZXJpdHk6IExvd10KRG9lcyB0aGlzIGRl
c2NyaXB0aW9uIG1hdGNoIHRoZSBkaWZmPyAgVGhlIHJlZ21hcF9maWVsZF9yZWFkX3BvbGxfdGlt
ZW91dCgpCmNhbGxzIG9uIDE2LWJpdCBDREIgcmVnaXN0ZXJzIGluIHRwX2RwX2NvbmZpZ3VyZV9y
YXRlKCkgYW5kIHRwX3BoeV9vbigpIGFyZQpyZXBsYWNlZCBieSByZWFkX3BvbGxfdGltZW91dCh0
cF9yZWdfcmVhZCwgLi4uKSwgd2hpbGUgcmVhZGxfcG9sbF90aW1lb3V0KCkKb25seSByZXBsYWNl
cyByZWdtYXBfcmVhZF9wb2xsX3RpbWVvdXQoKSBvbiAzMi1iaXQgRFBUWCByZWdpc3RlcnMuCgpC
ZWNhdXNlIHRoZSBmb3VyIERQVFggcG9sbGluZyBsb29wcyBjYWxsIHJlYWRsX3BvbGxfdGltZW91
dCgpIGRpcmVjdGx5Cmluc3RlYWQgb2YgdHBfcmVnX2RwdHhfcmVhZCgpLCB0aG9zZSByZWFkcyBh
cmUgYWxzbyBub3QgdHJhY2VkIHdpdGgKZGV2X2RiZygpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9kcml2ZXJzL3BoeS9jYWRlbmNl
L3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+IGluZGV4IDZmNGEzNTc5YjA1NjcuLjNhYWYwMjhlODUz
ODkgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50
LmMKPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwoKWyAu
Li4gXQoKPiBAQCAtNjkzLDYgKzUxOSwxMDkgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBjb2VmZmlj
aWVudHMgdmx0Z19jb2VmZls0XVs0XSA9IHsKClsgLi4uIF0KCj4gK3N0YXRpYyB2b2lkIHRwX3Jl
Z193cml0ZShjb25zdCBzdHJ1Y3QgdHBfcmVnX2Jhc2UgKmN0eCwgdTMyIHJlZywgdTE2IHZhbCkK
PiArewo+ICsJdTMyIG9mZnNldCA9IHJlZyA8PCBjdHgtPnJlZ19vZmZzZXRfc2hpZnQ7Cj4gKwo+
ICsJd3JpdGV3KHZhbCwgY3R4LT5iYXNlICsgb2Zmc2V0KTsKPiArCWRldl9kYmcoY3R4LT5kZXYs
ICJ3cml0ZTogMHglMDhYID0gMHglMDRYIiwgY3R4LT5ibG9ja19vZmYgKyBvZmZzZXQsIHZhbCk7
Cj4gK30KPiArCj4gK3N0YXRpYyB1MTYgdHBfcmVnX3JlYWQoY29uc3Qgc3RydWN0IHRwX3JlZ19i
YXNlICpjdHgsIHUzMiByZWcpCj4gK3sKPiArCXUzMiBvZmZzZXQgPSByZWcgPDwgY3R4LT5yZWdf
b2Zmc2V0X3NoaWZ0Owo+ICsJdTE2IHZhbCA9IHJlYWR3KGN0eC0+YmFzZSArIG9mZnNldCk7Cj4g
Kwo+ICsJZGV2X2RiZyhjdHgtPmRldiwgInJlYWQ6IDB4JTA4WCA9IDB4JTA0WCIsIGN0eC0+Ymxv
Y2tfb2ZmICsgb2Zmc2V0LCB2YWwpOwo+ICsJcmV0dXJuIHZhbDsKPiArfQoKWyAuLi4gXQoKPiAr
c3RhdGljIHZvaWQgdHBfcmVnX2RwdHhfd3JpdGUoY29uc3Qgc3RydWN0IHRwX2RhdGEgKnRwX2Rh
dGEsIHUzMiByZWcsIHUzMiB2YWwpCj4gK3sKPiArCXdyaXRlbCh2YWwsIHRwX2RhdGEtPmJhc2Ug
KyByZWcpOwo+ICsJZGV2X2RiZyh0cF9kYXRhLT5kZXYsICJ3cml0ZSAoZHB0eCk6IDB4JTA4WCA9
IDB4JTA0WCIsIHJlZywgdmFsKTsKPiArfQo+ICsKPiArc3RhdGljIHUzMiB0cF9yZWdfZHB0eF9y
ZWFkKGNvbnN0IHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhLCB1MzIgcmVnKQo+ICt7Cj4gKwl1MzIg
dmFsID0gcmVhZGwodHBfZGF0YS0+YmFzZSArIHJlZyk7Cj4gKwo+ICsJZGV2X2RiZyh0cF9kYXRh
LT5kZXYsICJyZWFkIChkcHR4KTogMHglMDhYID0gMHglMDRYIiwgcmVnLCB2YWwpOwo+ICsJcmV0
dXJuIHZhbDsKPiArfQoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGUgZGV2X2RiZygpIGNhbGwgaW4g
dHBfcmVnX3JlYWQoKSBmbG9vZCB0aGUgbG9nIGR1cmluZyBwb2xsaW5nPwp0cF9kcF9jb25maWd1
cmVfcmF0ZSgpIHBhc3NlcyB0cF9yZWdfcmVhZCB0byBmb3VyIHplcm8tc2xlZXAKcmVhZF9wb2xs
X3RpbWVvdXQoKSBsb29wcyAodXAgdG8gNSBtcyBlYWNoKSwgYW5kIHRwX3BoeV9vbigpIHBhc3Nl
cyBpdCB0bwp0d28gbW9yZS4KCldpdGggZHluYW1pYyBkZWJ1ZyBvciBERUJVRyBlbmFibGVkLCB0
aG9zZSB0aWdodCBsb29wcyBlbWl0IGFuIHVudGhyb3R0bGVkCmJ1cnN0IG9mIG1lc3NhZ2VzIHRo
YXQgY2FuIGV2aWN0IGVhcmxpZXIgdHJhY2VkIHdyaXRlcyBhbmQgZGlzdG9ydCB0aW1pbmcKaW50
byBzcHVyaW91cyAtRVRJTUVET1VUIGZhaWx1cmVzIGR1cmluZyBEaXNwbGF5UG9ydCByYXRlIGNo
YW5nZXMuCgpBbGwgc2l4IGRldl9kYmcoKSBmb3JtYXQgc3RyaW5ncyBhbHNvIG9taXQgYSB0cmFp
bGluZyBuZXdsaW5lLCBhbmQKdHBfcmVnX2RwdHhfd3JpdGUoKS90cF9yZWdfZHB0eF9yZWFkKCkg
Zm9ybWF0IDMyLWJpdCB1MzIgdmFsdWVzIHdpdGgKMHglMDRYIGluc3RlYWQgb2YgMHglMDhYLgoK
U2luY2UgcmVhZHcoKS93cml0ZXcoKS9yZWFkbCgpL3dyaXRlbCgpIGFscmVhZHkgcHJvdmlkZSBy
d21taW9fcmVhZCBhbmQKcndtbWlvX3dyaXRlIHRyYWNlcG9pbnRzLCBkcm9wcGluZyB0aGVzZSBk
ZXZfZGJnKCkgY2FsbHMgd291bGQgYWxzbyBhbGxvdwpyZW1vdmluZyB0aGUgZGV2IGFuZCBibG9j
a19vZmYvcmVnX29mZiBmaWVsZHMgZnJvbSBzdHJ1Y3QgdHBfcmVnX2Jhc2UgYW5kCnN0cnVjdCB0
cF9yZWdfZmllbGQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjEwLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjMtMC0yY2NkZDRi
ZTQ1ZGRAYm9vdGxpbi5jb20/cGFydD02CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51
eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1waHkK
