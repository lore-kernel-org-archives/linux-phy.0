Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F19606A6A7
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eHqG4odI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWaNuAx1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LmCwdI6k8vs1ADYye5kBLgXEhCKKdL0JbL/VENHovjk=; b=eHqG4odIEiwUKMbFNXHmMnzlY/
	7WyV6oHb+Bty74RWzauuseJ0MRSlWyELR8YEgZ/B4/5W3gBndiRUM+Wlim5jtobm7QBCd9xcFHWmG
	nZ14+Y1t3c7aCHEsoh57GMYeBZ91xWa3jP+Qs5epLsjy6qnursBuKzXRDNpwUN5/OpWtcW2lF+gya
	Xf5o3yRLqb1xawWHn0tw9JteJomMP0NcO7lX9PWyAiDVNIpZ5LJhKrIjAdJw3KAY9WtNTn7e4lKQM
	IDuixtPqrG50B2PVheDRipkc4tlPtYtF3oEyGvJpT+kZ0cq/sf6dQpcPk4pnH9dkvk8JNjSQCXwM/
	k93ABDcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR7k-00000004eSo-0RrG;
	Mon, 07 Dec 2026 05:18:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR7j-00000004eRo-13ap
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:18:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADAFE43971;
	Mon,  7 Dec 2026 05:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C50F1F00A10;
	Mon,  7 Dec 2026 05:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620730;
	bh=ZnmJy9KAd23rqoidl83XabMQkev7s+Y18qhERCb2LGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWaNuAx1UaQk0Wmnuks3oyKOWLMMmYoBhk3X53Q+Ws+Yy7c6YlSNPhSUZabgByf97
	 yZ+ItmbVyJXLJUXTXmqlHxRPiTbb+DdBNB6ksqgF6iwWGdxlIoQfqaXZDU9iZy8hbn
	 fr912sPxnwr4Et2hO0Wl6wSgnMrbE14xwRu1aC2OruDQu5vjq9cMW/+rt0jDcTTVYV
	 sYjCSbj2jtqq4bK7jldCWVU4z9heOgwDJ3L3SUZdUuV/DApZPefJNiOQeFVXQf5EkR
	 1FFFilMXOjDJSJEDzrtq7HToXmBRGkxgP3GnOFTaFAMZPxEFFiqOXQTETHRJeia2in
	 kLmD3SuQpCDfg==
Message-ID: <sashiko-outbox-253340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 05:18:49 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGRybS9tc20vaGRtaTog
bGVhayBPUFAgdm90ZSBvbiBlcnJvciBpbgogIG1zbV9oZG1pX2Nsa19wcmVwYXJlKCkKLSBbTWVk
aXVtXSBkcm0vbXNtL2hkbWk6IGlnbm9yZWQgZGV2X3BtX29wcF9zZXRfcmF0ZSgpIGVycm9yIGlu
CiAgbXNtX2hkbWlfY2xrX3ByZXBhcmUoKQotIFtNZWRpdW1dIGRybS9tc20vaGRtaTogdW5iYWxh
bmNlZCBjbGtfZGlzYWJsZV91bnByZXBhcmUoKSBpbgogIGF0b21pY19wb3N0X2Rpc2FibGUoKQot
LQoKY29tbWl0IDk0NDlkYmI1YjE0OGJhMTkwODY3NTI3NWFmZTE1NjlmYWRiYWYzYWEKQXV0aG9y
OiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnp5c3p0b2Yua296bG93c2tpQG9zcy5xdWFsY29tbS5j
b20+Cgpkcm0vbXNtL2hkbWk6IEFkZCBzdXBwb3J0IGZvciBQTSBPUFAgdGFibGUKClRoaXMgY29t
bWl0IHdpcmVzIHVwIFBNIE9QUCB0YWJsZSBzdXBwb3J0IGZvciB0aGUgTVNNIEhETUkgZHJpdmVy
IHVzaW5nCnRoZSAiZXh0cCIgY2xvY2ssIHJlcGxhY2luZyBjbGtfc2V0X3JhdGUoKSB3aXRoIGRl
dl9wbV9vcHBfc2V0X3JhdGUoKSBpbgptc21faGRtaV9jbGtfcHJlcGFyZSgpIGFuZCBkcm9wcGlu
ZyB0aGUgT1BQIHZvdGUgaW4KbXNtX2hkbWlfY2xrX3VucHJlcGFyZSgpLgoKPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ncHUvZHJtL21zbS9oZG1pL2hkbWlfYnJpZGdlLmMgYi9kcml2ZXJzL2dwdS9k
cm0vbXNtL2hkbWkvaGRtaV9icmlkZ2UuYwo+IGluZGV4IDc2MGQ0NzIxYjIwMTUuLjY1NWNhMDU5
OGVlYTkgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL21zbS9oZG1pL2hkbWlfYnJpZGdl
LmMKPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vbXNtL2hkbWkvaGRtaV9icmlkZ2UuYwoKWyAuLi4g
XQoKPiBAQCAtMzAsOSArMzEsMTAgQEAgc3RhdGljIGludCBtc21faGRtaV9jbGtfcHJlcGFyZShz
dHJ1Y3QgZHJtX2JyaWRnZSAqYnJpZGdlKQo+ICAKPiAgCWlmIChoZG1pLT5leHRwX2Nsaykgewo+
ICAJCURCRygicGl4Y2xvY2s6ICVsdSIsIGhkbWktPnBpeGNsb2NrKTsKPiAtCQlyZXQgPSBjbGtf
c2V0X3JhdGUoaGRtaS0+ZXh0cF9jbGssIGhkbWktPnBpeGNsb2NrKTsKPiArCj4gKwkJcmV0ID0g
ZGV2X3BtX29wcF9zZXRfcmF0ZSgmaGRtaS0+cGRldi0+ZGV2LCBoZG1pLT5waXhjbG9jayk7Cj4g
IAkJaWYgKHJldCkKPiAtCQkJRFJNX0RFVl9FUlJPUihkZXYtPmRldiwgImZhaWxlZCB0byBzZXQg
ZXh0cCBjbGsgcmF0ZTogJWRcbiIsIHJldCk7Cj4gKwkJCURSTV9ERVZfRVJST1IoZGV2LT5kZXYs
ICJmYWlsZWQgdG8gc2V0IE9QUCByYXRlOiAlZFxuIiwgcmV0KTsKCltTZXZlcml0eTogTWVkaXVt
XQpTaG91bGQgbXNtX2hkbWlfY2xrX3ByZXBhcmUoKSByZXR1cm4gcmV0IGhlcmUgaW5zdGVhZCBv
ZiBmYWxsaW5nIHRocm91Z2gKd2hlbiBkZXZfcG1fb3BwX3NldF9yYXRlKCkgZmFpbHM/CgpJZiBP
UFAgbG9va3VwIG9yIHJlcXVpcmVkLW9wcHMgc2NhbGluZyBmYWlscywgcmV0IGlzIG92ZXJ3cml0
dGVuIGJ5CmNsa19wcmVwYXJlX2VuYWJsZSgpIGFuZCBtc21faGRtaV9icmlkZ2VfYXRvbWljX3By
ZV9lbmFibGUoKSBwcm9jZWVkcyB0bwpwb3dlciB1cCB0aGUgSERNSSBQSFkgYW5kIGVuYWJsZSBI
RE1JIFRYIHdpdGhvdXQgdGhlIHJlcXVpcmVkIGRvbWFpbgp2b2x0YWdlIGNvcm5lciBvciBwaXhl
bCBjbG9jayByYXRlLgoKPiAgCj4gIAkJcmV0ID0gY2xrX3ByZXBhcmVfZW5hYmxlKGhkbWktPmV4
dHBfY2xrKTsKPiAgCQlpZiAocmV0KSB7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyB0aGUgZXJy
b3IgcGF0aCBmb3IgY2xrX3ByZXBhcmVfZW5hYmxlKCkgbGVhayB0aGUgT1BQIHZvdGUgc2V0IGJ5
CmRldl9wbV9vcHBfc2V0X3JhdGUoKT8KCldoZW4gY2xrX3ByZXBhcmVfZW5hYmxlKCkgZmFpbHMs
IG1zbV9oZG1pX2Nsa19wcmVwYXJlKCkgcmV0dXJucyB3aXRob3V0CmNhbGxpbmcgZGV2X3BtX29w
cF9zZXRfb3BwKCZoZG1pLT5wZGV2LT5kZXYsIE5VTEwpLCBhbmQgdGhlCmVycl9jbGtfcHJlcGFy
ZSBwYXRoIGluIG1zbV9oZG1pX2JyaWRnZV9hdG9taWNfcHJlX2VuYWJsZSgpIGRvZXMgbm90IGNh
bGwKbXNtX2hkbWlfY2xrX3VucHJlcGFyZSgpLgoKQmVjYXVzZSBIUEQgaG9sZHMgYSBydW50aW1l
IFBNIHJlZmVyZW5jZSAoYW5kIGdlbnBkIHJlc3RvcmVzIGNhY2hlZApwZXJmb3JtYW5jZSBzdGF0
ZXMgb24gcnVudGltZSByZXN1bWUgYW55d2F5KSwgdGhlIHNoYXJlZCBkb21haW4gcmFpbCBzdGF5
cwpwaW5uZWQgYXQgYW4gZWxldmF0ZWQgdm9sdGFnZSBjb3JuZXIgd2hpbGUgSERNSSBpcyBvZmYu
Cgo+IEBAIC02Miw4ICs2NCwxMCBAQCBzdGF0aWMgdm9pZCBtc21faGRtaV9jbGtfdW5wcmVwYXJl
KHN0cnVjdCBkcm1fYnJpZGdlICpicmlkZ2UpCj4gIAlzdHJ1Y3QgaGRtaV9icmlkZ2UgKmhkbWlf
YnJpZGdlID0gdG9faGRtaV9icmlkZ2UoYnJpZGdlKTsKPiAgCXN0cnVjdCBoZG1pICpoZG1pID0g
aGRtaV9icmlkZ2UtPmhkbWk7Cj4gIAo+IC0JaWYgKGhkbWktPmV4dHBfY2xrKQo+ICsJaWYgKGhk
bWktPmV4dHBfY2xrKSB7Cj4gIAkJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKGhkbWktPmV4dHBfY2xr
KTsKPiArCQlkZXZfcG1fb3BwX3NldF9vcHAoJmhkbWktPnBkZXYtPmRldiwgTlVMTCk7Cj4gKwl9
Cj4gIH0KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gdGhpcyB0cmlnZ2VyIGFuIHVuYmFsYW5jZWQg
Y2xrX2Rpc2FibGVfdW5wcmVwYXJlKCkgb24gaGRtaS0+ZXh0cF9jbGs/Cgptc21faGRtaV9icmlk
Z2VfYXRvbWljX3Bvc3RfZGlzYWJsZSgpIGNhbGxzIG1zbV9oZG1pX2Nsa191bnByZXBhcmUoKQpv
dXRzaWRlIGl0cyBpZiAoaGRtaS0+cG93ZXJfb24pIGNoZWNrOgoKZHJpdmVycy9ncHUvZHJtL21z
bS9oZG1pL2hkbWlfYnJpZGdlLmM6bXNtX2hkbWlfYnJpZGdlX2F0b21pY19wb3N0X2Rpc2FibGUo
KSB7CiAgICAuLi4KCW1zbV9oZG1pX3BoeV9wb3dlcmRvd24ocGh5KTsKCW1zbV9oZG1pX2Nsa191
bnByZXBhcmUoYnJpZGdlKTsKCW1zbV9oZG1pX3BoeV9kZWluaXQocGh5KTsKCglpZiAoaGRtaS0+
cG93ZXJfb24pIHsKICAgIC4uLgp9CgpJZiBtc21faGRtaV9icmlkZ2VfYXRvbWljX3ByZV9lbmFi
bGUoKSBmYWlscyBiZWZvcmUgZW5hYmxpbmcgZXh0cF9jbGsKKGZvciBpbnN0YW5jZSBpbiBtc21f
aGRtaV9wb3dlcl9vbigpIG9yIG1zbV9oZG1pX2Nsa19wcmVwYXJlKCkpLCBEUk0gc3RpbGwKdHJl
YXRzIHRoZSBicmlkZ2UgYXMgZW5hYmxlZCBhbmQgbGF0ZXIgcnVucyBhdG9taWNfcG9zdF9kaXNh
YmxlKCksIGNhdXNpbmcKYSBjbG9jayBlbmFibGUvcHJlcGFyZSBjb3VudCB1bmRlcmZsb3cgd2Fy
bmluZy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0
Y2hzZXQvMjAyNjEyMDctZHJtLW1zbS1oZG1pLWVsaXphLXYyLTAtODQ0ZmFkM2Q5NThkQG9zcy5x
dWFsY29tbS5jb20/cGFydD00CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1waHkK
