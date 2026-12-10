Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70BA606A32E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G2prz0cE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UTvYWL83
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jwFEWWVnG6gxbnx7BPacPA3PwAB98i+ZErbRBGAa88c=; b=G2prz0cE+90UYKjYEdDTrZpf7P
	74UOYqMIg2j01F+EsEHZX6eYe9K+yv709bTCeJDMmkc3/fIpCRuq2TxIFM4BUYGy0JX9o5IVsrzDa
	Yc3J7LiAjJBPABnAh70FmQ5U6hMlbJK8qDmBoivYSuqTx2i/l2cELGIB9TfpzGwmAHBK2j777jHhq
	dlKqcDj+JkhX69A6vAGd2AtUb5ZRNaVx+6LLwOynXdP7DtuZoFoakIAx3yeOzHSPUBtLyIlQJ259J
	6uqFyRw4mXcrs5e8EVIcy0MYczOK3Yt+5dhtyvQ0KRu0BmNiMpyPCNl5bXT3zupsDYnGn/gYdEaK+
	/dtctWCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgQh-0000000Fppv-24dG;
	Thu, 10 Dec 2026 15:51:35 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgQe-0000000Fpou-0TIz
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 15:51:33 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F0568C026DF;
	Thu, 10 Dec 2026 15:51:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3F01E60861;
	Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E314911ED1308;
	Thu, 10 Dec 2026 16:51:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796917884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dLX+9yNCwFxvLg5EgVhNLrdPUslQy08/B2FcMmb78DM=;
	b=UTvYWL83ut6M+0qHxIiVpuQqNqED48mXNnRJrUx7LrSAhjFs+yxaD2rWM3VhxVskX4Xiyf
	iZBG1qJu8dUPsHLcpjpooPj6/Wzd/vjHSh4wUm4+m1Dla/a3DDz/JSO9cDywXC6/KJVMtn
	sUlL5nNkGYh/kOXwvCvtMjvKSQnmCp94LGAfQ9F/qQDmyeSSDEqlsk03ks91ZSYRLcG4j/
	bBEljf7He9uoaZDYzukH8CBuNUJJYBFiOCOvC7A1GIGn7txmc1/2FHCiHqYIvvaseOSqCk
	9yWE1qBmF1Vw3QzFHCbJjuVd6nE0QSGYBD+UUdVUhMjh4ZfMwW2EvNUmPEklbg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes optional again
Date: Thu, 10 Dec 2026 16:51:20 +0100
Message-ID: <Oqh6ETkOTXio9kf5qDUYcw@bootlin.com>
In-Reply-To: <sashiko-outbox-261493@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261493@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_075132_293223_4D57D64E 
X-CRM114-Status: GOOD (  15.14  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDQ6NDTigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGRlZmF1bHQgbGFuZSBjb3VudCBtaXNtYXRj
aCB3aXRoCj4gICBwaHktajcyMWUtd2l6Cj4gLS0KPiAKPiBjb21taXQgMzQ1ZGM1NGI1YzNiODQ2
ZmQ4NmE4OWI0MjQ3MTI3NGVmNTgyNTA2NQo+IEF1dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmph
bWluLnJvYmluQGJvb3RsaW4uY29tPgo+IAo+IHBoeTogY2FkZW5jZS10b3JyZW50OiBtYWtlIGNk
bnMsbnVtLWxhbmVzIG9wdGlvbmFsIGFnYWluCj4gCj4gVGhpcyBjb21taXQgcmVzdG9yZXMgdGhl
IGRlZmF1bHQgb2YgNCBsYW5lcyB3aGVuIGEgVG9ycmVudCBQSFkgY2hpbGQgbm9kZQo+IG9taXRz
IHRoZSBjZG5zLG51bS1sYW5lcyBwcm9wZXJ0eSwgaW5zdGVhZCBvZiBmYWlsaW5nIHByb2JlIHdp
dGggLUVJTlZBTC4KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1j
YWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVu
dC5jCj4gPiBpbmRleCAxZTE3OGFhMmZmZDc2Li40MmQ2MDEwMmMwZjhjIDEwMDY0NAo+ID4gLS0t
IGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+ICsrKyBiL2Ry
aXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gCj4gWyAuLi4gXQo+IAo+
ID4gQEAgLTMwMzMsMTMgKzMwMzQsOCBAQCBzdGF0aWMgaW50IGNkbnNfdG9ycmVudF9waHlfcHJv
YmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiA+ICAJCQlnb3RvIHB1dF9jaGlsZDsK
PiA+ICAJCX0KPiA+ICAKPiA+IC0JCWlmIChvZl9wcm9wZXJ0eV9yZWFkX3UzMihjaGlsZCwgImNk
bnMsbnVtLWxhbmVzIiwKPiA+IC0JCQkJCSAmY2Ruc19waHktPnBoeXNbbm9kZV0ubnVtX2xhbmVz
KSkgewo+ID4gLQkJCWRldl9lcnIoZGV2LCAiJXM6IE5vIFwiY2RucyxudW0tbGFuZXNcIi1wcm9w
ZXJ0eS5cbiIsCj4gPiAtCQkJCWNoaWxkLT5mdWxsX25hbWUpOwo+ID4gLQkJCXJldCA9IC1FSU5W
QUw7Cj4gPiAtCQkJZ290byBwdXRfY2hpbGQ7Cj4gPiAtCQl9Cj4gPiArCQljZG5zX3BoeS0+cGh5
c1tub2RlXS5udW1fbGFuZXMgPSBERUZBVUxUX05VTV9MQU5FUzsKPiA+ICsJCW9mX3Byb3BlcnR5
X3JlYWRfdTMyKGNoaWxkLCAiY2RucyxudW0tbGFuZXMiLCAmY2Ruc19waHktPnBoeXNbbm9kZV0u
bnVtX2xhbmVzKTsKPiA+ICAKPiA+ICAJCXRvdGFsX251bV9sYW5lcyArPSBjZG5zX3BoeS0+cGh5
c1tub2RlXS5udW1fbGFuZXM7Cj4gCj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gRG9lcyByZXN0b3Jp
bmcgdGhlIDQtbGFuZSBkZWZhdWx0IGhlcmUgbGVhdmUgYSBtaXNtYXRjaCB3aXRoCj4gd2l6X2dl
dF9sYW5lX3BoeV90eXBlcygpIGluIGRyaXZlcnMvcGh5L3RpL3BoeS1qNzIxZS13aXouYz8KPiAK
PiBPbiBUSSBLMyBwbGF0Zm9ybXMgdXNpbmcgdGksajcyMWUtc2VyZGVzLTEwZyBvciB0aSxqNzIw
MC1zZXJkZXMtMTBnIHdyYXBwZWQKPiBieSBwaHktajcyMWUtd2l6LCB3aXpfZ2V0X2xhbmVfcGh5
X3R5cGVzKCkgcmVhZHMgdGhlIHNhbWUgY2RucyxudW0tbGFuZXMKPiBwcm9wZXJ0eSBvbiB0aGUg
Y2hpbGQgc2VyZGVzIHN1Ym5vZGUgYnV0IGRlZmF1bHRzIG51bV9sYW5lcyB0byAxOgo+IAo+IGRy
aXZlcnMvcGh5L3RpL3BoeS1qNzIxZS13aXouYzp3aXpfZ2V0X2xhbmVfcGh5X3R5cGVzKCkgewo+
IAkuLi4KPiAJZm9yX2VhY2hfY2hpbGRfb2Zfbm9kZV9zY29wZWQoc2VyZGVzLCBzdWJub2RlKSB7
Cj4gCQl1MzIgcmVnLCBudW1fbGFuZXMgPSAxLCBwaHlfdHlwZSA9IFBIWV9OT05FOwo+IAkJLi4u
Cj4gCQlvZl9wcm9wZXJ0eV9yZWFkX3UzMihzdWJub2RlLCAiY2RucyxudW0tbGFuZXMiLCAmbnVt
X2xhbmVzKTsKPiAJCS4uLgo+IAkJZm9yIChpID0gcmVnOyBpIDwgcmVnICsgbnVtX2xhbmVzOyBp
KyspIHsKPiAJCQl3aXotPm1hc3Rlcl9sYW5lX251bVtpXSA9IHJlZzsKPiAJCQl3aXotPmxhbmVf
cGh5X3R5cGVbaV0gPSBwaHlfdHlwZTsKPiAJCX0KPiAJfQo+IH0KPiAKPiBXaGVuIGEgZGV2aWNl
IHRyZWUgb21pdHMgY2RucyxudW0tbGFuZXMgb24gYSA0LWxhbmUgVG9ycmVudCBzdWJub2RlLAo+
IGNkbnNfdG9ycmVudF9waHlfcHJvYmUoKSBjb25maWd1cmVzIGFsbCA0IGxhbmVzIHdoaWxlCj4g
d2l6LT5sYW5lX3BoeV90eXBlWzEuLjNdIHN0YXkgUEhZX05PTkUuICBBcyBhIHJlc3VsdCwgd2l6
X21vZGVfc2VsZWN0KCkKPiBhbmQgd2l6X3BoeV9yZXNldF9kZWFzc2VydCgpIG1pc2NvbmZpZ3Vy
ZSBsYW5lcyAxLi4zLCBicmVha2luZyBtdWx0aS1sYW5lLgoKSSBhZ3JlZSB0aGF0IDEgbGFuZSAo
aW5zdGVhZCBvZiA0IGxhbmVzKSB3b3VsZCBiZSBhIGJldHRlciBkZWZhdWx0LgpIb3dldmVyLCBJ
IGNhbm5vdCBicmVhayBjb21wYXRpYmlsaXR5OiBiZWZvcmUgdjUuOSwgdGhlIGRlZmF1bHQgdmFs
dWUKd2FzIDQgbGFuZXMuIElmIHNvbWVvbmUgaGFzIGFuICJvbGQiIGRldmljZSB0cmVlIHRoYXQg
aXMgbWlzc2luZwpgY2RucyxudW0tbGFuZXNgLCB0aGV5IGV4cGVjdCBpdCB0byBkZWZhdWx0IHRv
IDQgbGFuZXMuCgpUaGlzIGNvbW1pdCBqdXN0IHJlc3RvcmUgdGhlIGJlaGF2aW9yIHByZS12NS45
CgotLSAKQmVuamFtaW4gUm9iaW4sIEJvb3RsaW4KRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBl
bmdpbmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgoKCgotLSAKbGludXgtcGh5IG1haWxpbmcg
bGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
