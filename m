Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D77606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rYcLJN7J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZsmTJRB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2ldR4v3mD6sz68Du4MoNg/919Kg4OwDvRczpeIlCl70=; b=rYcLJN7JwIypxiKMslr9FB2XcV
	o4vjusruhozPZBZ2jbIdMkdEdP8ZkUGIKjKUy3DSEth2mvCO4/yffSzPiI4ideYq3Sz9uuMWTDuE5
	oyWWZBovAQtcpkbi7ipewxyYfU0wunlbNdLMegt5YPnOlG5tIjOi4+/OPvWIVNMEhU29jz+WYPmTl
	KEJ8JDm/Dpw72GhHp+mEg1xk2VmCRJg3lrheS3ZpPz8eWWx61y7gvM5x4Nv4nNsB9sp2Qmt5+Dhe9
	AgTX8f+WdD414pd8QgUX2w/RBX8OXUnp8maZO9JZ257pwnDLhAnnBoWRu1C3P4doaNeMHLAV1qYt4
	5OdDVmgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcVs-0000000EpBm-0oya;
	Thu, 10 Dec 2026 11:40:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcVq-0000000EpBe-2350
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 11:40:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E2BD612A2;
	Thu, 10 Dec 2026 11:40:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005641F00936;
	Thu, 10 Dec 2026 11:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902837;
	bh=j9ny/QXZW0zxM952TpXrgXL/ASmJxzD/wExJpsjz/6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZsmTJRB2jgH341wMW4LjhburtMJfk65CdXQh3suo//LzWcdS5CX4eAYe/9YKXS6M
	 3AYo2KCzFkKh8tmGxq6MF/IcawWvHI5jStpJir9HjTZVzZe3ylaSwdiMLtNFjs3B97
	 fY1PYdmRq+uiIfLDwPEDyoX3DrKSmwpQf+BiurjT1pc2QgsTayQw8fB7HmuoDJ83Nc
	 0qywF2xn1Gm45FV40j7AEsDj/rolP0cFyH/kbdt8AJ4JBnHh9ZxFxcK85/mNZOKDaO
	 rqNt8AzoZyrUVTCUvhUqaqDmhAlPO8v36P2iQNSMpGR0137QqAdk5/K/81qV5xMu3o
	 +OQN/0lipRugQ==
Message-ID: <sashiko-outbox-260930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset
 on A733
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:40:36 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHBoeTogc3VuNGktdXNiOiBt
aXNzaW5nIHJlYWRiYWNrIGZsdXNoIGluCiAgc3VuNGlfdXNiX3BoeV9jbGVhcl9oY2lfcGh5X2N0
bCgpCi0gW0xvd10gcGh5OiBzdW40aS11c2I6IGR1cGxpY2F0ZWQgUkVHX0hDSV9QSFlfQ1RMIGNs
ZWFyIGluCiAgc3VuNGlfdXNiX3BoeV9pbml0KCkKLS0KCmNvbW1pdCBmMmI1NDExZTdmMzQyOTc1
NjVmYjAxN2RkMDAwZTA0ZmIzMjM4MjQxCkF1dGhvcjogVmluaWNpdXMgUGVkcm9zYSA8dmluaWNp
dXMuZWR1YXJkby5wZWRyb3NhQGdtYWlsLmNvbT4KCnBoeTogc3VuNGktdXNiOiBjbGVhciBTSURE
USBiZWZvcmUgdGhlIFBIWSByZXNldCBvbiBBNzMzCgpUaGlzIGNvbW1pdCBleHRyYWN0cyB0aGUg
UkVHX0hDSV9QSFlfQ1RMIGNsZWFyaW5nIGxvZ2ljIGludG8gYSBoZWxwZXIKYW5kIGFkZHMgYSBz
aWRkcV9iZWZvcmVfcmVzZXQgZmxhZyBmb3IgdGhlIEE3MzMgc28gU0lERFEgaXMgY2xlYXJlZApi
ZWZvcmUgZGVhc3NlcnRpbmcgdGhlIFBIWSByZXNldC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
cGh5L2FsbHdpbm5lci9waHktc3VuNGktdXNiLmMgYi9kcml2ZXJzL3BoeS9hbGx3aW5uZXIvcGh5
LXN1bjRpLXVzYi5jCj4gaW5kZXggZTJmYmY4Y2NmOTllMS4uYzkxODA4NWE5MjgxNiAxMDA2NDQK
PiAtLS0gYS9kcml2ZXJzL3BoeS9hbGx3aW5uZXIvcGh5LXN1bjRpLXVzYi5jCj4gKysrIGIvZHJp
dmVycy9waHkvYWxsd2lubmVyL3BoeS1zdW40aS11c2IuYwoKWyAuLi4gXQoKPiBAQCAtMjUzLDYg
KzI1NCwxOSBAQCBzdGF0aWMgdm9pZCBzdW40aV91c2JfcGh5X3Bhc3NieShzdHJ1Y3Qgc3VuNGlf
dXNiX3BoeSAqcGh5LCBpbnQgZW5hYmxlKQo+ICAJd3JpdGVsKHJlZ192YWx1ZSwgcGh5LT5wbXUp
Owo+ICB9Cj4gIAo+ICtzdGF0aWMgdm9pZCBzdW40aV91c2JfcGh5X2NsZWFyX2hjaV9waHlfY3Rs
KHN0cnVjdCBzdW40aV91c2JfcGh5ICpwaHkpCj4gK3sKPiArCXN0cnVjdCBzdW40aV91c2JfcGh5
X2RhdGEgKmRhdGEgPSB0b19zdW40aV91c2JfcGh5X2RhdGEocGh5KTsKPiArCXUzMiB2YWw7Cj4g
Kwo+ICsJaWYgKCFwaHktPnBtdSB8fCAhZGF0YS0+Y2ZnLT5oY2lfcGh5X2N0bF9jbGVhcikKPiAr
CQlyZXR1cm47Cj4gKwo+ICsJdmFsID0gcmVhZGwocGh5LT5wbXUgKyBSRUdfSENJX1BIWV9DVEwp
Owo+ICsJdmFsICY9IH5kYXRhLT5jZmctPmhjaV9waHlfY3RsX2NsZWFyOwo+ICsJd3JpdGVsKHZh
bCwgcGh5LT5wbXUgKyBSRUdfSENJX1BIWV9DVEwpOwo+ICt9Cj4gKwo+ICBzdGF0aWMgaW50IHN1
bjRpX3VzYl9waHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5KQo+ICB7Cj4gIAlzdHJ1Y3Qgc3VuNGlf
dXNiX3BoeSAqcGh5ID0gcGh5X2dldF9kcnZkYXRhKF9waHkpOwo+IEBAIC0yNzAsNiArMjg0LDEw
IEBAIHN0YXRpYyBpbnQgc3VuNGlfdXNiX3BoeV9pbml0KHN0cnVjdCBwaHkgKl9waHkpCj4gIAkJ
cmV0dXJuIHJldDsKPiAgCX0KPiAgCj4gKwkvKiBTb21lIFNvQ3Mgd2FudCBTSUREUSBjbGVhcmVk
IHdoaWxlIHRoZSBQSFkgaXMgc3RpbGwgaW4gcmVzZXQuICovCj4gKwlpZiAoZGF0YS0+Y2ZnLT5z
aWRkcV9iZWZvcmVfcmVzZXQpCj4gKwkJc3VuNGlfdXNiX3BoeV9jbGVhcl9oY2lfcGh5X2N0bChw
aHkpOwo+ICsKPiAgCXJldCA9IHJlc2V0X2NvbnRyb2xfZGVhc3NlcnQocGh5LT5yZXNldCk7Cj4g
IAlpZiAocmV0KSB7Cj4gIAkJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKHBoeS0+Y2xrMik7CgpbU2V2
ZXJpdHk6IExvd10KU2hvdWxkIHN1bjRpX3VzYl9waHlfY2xlYXJfaGNpX3BoeV9jdGwoKSByZWFk
IGJhY2sgUkVHX0hDSV9QSFlfQ1RMIGFmdGVyCnRoZSB3cml0ZWwoKSB0byBmbHVzaCB0aGUgcG9z
dGVkIHdyaXRlPwoKcGh5LT5wbXUgdXNlcyBhIHBvc3RlZCBEZXZpY2UtbkduUkUgbWFwcGluZyBv
biBhcm02NCwgd2hpbGUKcmVzZXRfY29udHJvbF9kZWFzc2VydCgpIHdyaXRlcyB0byB0aGUgc2Vw
YXJhdGUgQ0NVIHBlcmlwaGVyYWwuICBXaXRob3V0CmEgcmVhZGJhY2ssIHRoZSBDQ1UgcmVzZXQg
cmVsZWFzZSBpcyBub3Qgb3JkZXJlZCBhZnRlciB0aGUgU0lERFEgY2xlYXIsCndoaWNoIGNhbiBk
ZWZlYXQgdGhlIG9yZGVyaW5nIHNpZGRxX2JlZm9yZV9yZXNldCBpcyBtZWFudCB0byBlbmZvcmNl
LgoKWyAuLi4gXQoKPiBAQCAtMzIxLDExICszMzksOCBAQCBzdGF0aWMgaW50IHN1bjRpX3VzYl9w
aHlfaW5pdChzdHJ1Y3QgcGh5ICpfcGh5KQo+ICAJCWNsa19kaXNhYmxlX3VucHJlcGFyZShwaHkt
PmNsazIpOwo+ICAJfQo+ICAKPiAtCWlmIChwaHktPnBtdSAmJiBkYXRhLT5jZmctPmhjaV9waHlf
Y3RsX2NsZWFyKSB7Cj4gLQkJdmFsID0gcmVhZGwocGh5LT5wbXUgKyBSRUdfSENJX1BIWV9DVEwp
Owo+IC0JCXZhbCAmPSB+ZGF0YS0+Y2ZnLT5oY2lfcGh5X2N0bF9jbGVhcjsKPiAtCQl3cml0ZWwo
dmFsLCBwaHktPnBtdSArIFJFR19IQ0lfUEhZX0NUTCk7Cj4gLQl9Cj4gKwlpZiAoIWRhdGEtPmNm
Zy0+c2lkZHFfYmVmb3JlX3Jlc2V0KQo+ICsJCXN1bjRpX3VzYl9waHlfY2xlYXJfaGNpX3BoeV9j
dGwocGh5KTsKPiAgCj4gIAlpZiAoZGF0YS0+Y2ZnLT5zaWRkcV9pbl9iYXNlKSB7Cj4gIAkJaWYg
KHBoeS0+aW5kZXggPT0gMCkgewoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGUgbmVlZHNfcGh5Ml9z
aWRkcSBibG9jayBqdXN0IGFib3ZlIHRoaXMgaW4gc3VuNGlfdXNiX3BoeV9pbml0KCkKYWxzbyBj
YWxsIHN1bjRpX3VzYl9waHlfY2xlYXJfaGNpX3BoeV9jdGwocGh5Mik/ICBJdCBvcGVuLWNvZGVz
IHRoZSBzYW1lClJFR19IQ0lfUEhZX0NUTCByZWFkLW1vZGlmeS13cml0ZSwgc28gcmV1c2luZyB0
aGUgaGVscGVyIHdvdWxkIGtlZXAgYm90aApzaXRlcyBpbiBzeW5jIGlmIHRoZSBoZWxwZXIgY2hh
bmdlcyAoZm9yIGV4YW1wbGUsIHRvIGFkZCBhIHJlYWRiYWNrKS4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAxMTI1NTcuMzY5
NjAtMS12aW5pY2l1cy5lZHVhcmRvLnBlZHJvc2FAZ21haWwuY29tP3BhcnQ9MgoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
