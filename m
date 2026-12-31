Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB3C606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QU+ulUXC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBxbs/o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rTWAubl9PMWvNeA++xiAWHsgJElPhI26lLAI9yO7YgM=; b=QU+ulUXCKXtjC72iTdAeLQlXPW
	3+dMjbKK7Y6bnR2KqEkZ6jN3Ri/fUCE9DStLstGW66Rf9iZ2IMDcQnaBbLoxyaK/uZ52q9NE8Kkuo
	HnHkJ1nlkvnAwlFdXHYhCs6iVR5XnDKp/rP0iGRRx+4WEWO/69CnswgnewplzUubRdXCAVkWIooa6
	S9eO9hynAQP9IVgckb5nAKlKL5zAe5czamEJ3PnI7YC6sfQI8jBwm2aAEjpI+94yD3wSNB6dsduss
	+LjVgidfZ2DdnHemg/nVPTzYu/o/WZ3uI2HOv0JYrMJ2vT4ZNwEFplVpGNknZE/J+rz5zoD5DyS3Y
	YprRhhZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCo7-000000079yY-0Uz8;
	Thu, 31 Dec 2026 09:50:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCo6-000000079yC-0OZ1
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:50:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8F2741AFD;
	Thu, 31 Dec 2026 09:50:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D551F000DA;
	Thu, 31 Dec 2026 09:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710649;
	bh=s+dwZWNZTBI2BUM+rwHCjoKt9HwiTIwusKF/IgGF+mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XGBxbs/ox2/MM2e7AXK1UKIuVEIYPjsRHwIpiVfL08YXxVDHhMoBSrPgGaRDQQXqB
	 1UuCNnXTG5P2P23dG8uFNaK6AkrOAMaG+yAcEApXwmpbay/DneehuoRJQ7sttdTVBD
	 UH2pCcJh2WYzDyd/inBSeV4woYMP09ro/Vm2OApH1Qd6ItCQxvcaSLx89w3Potxg/L
	 cwOk/dJpfKswouE/mcHL6ixii2aTgkzM0AVKfSM9AEgByRAn6MVtnrr2eVA2ydkCNw
	 95zQJMjxg07epNoKUI/dvkmG0JmOQJGuWh10K55ll8jyDWs593ur65GYJ2FqHNX4u6
	 0Ep9ai9NX38hw==
Message-ID: <sashiko-outbox-293812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add
 support for USB3 PHY on IPQ5018
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-8-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-8-487dc1ef1241@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:50:48 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tOiBxY29t
X3VuaXBoeV91c2JfbXV4X3NlbGVjdCgpIGNhbGxlZCBhZnRlciBQSFkKICByZWdpc3RyYXRpb24K
LS0KCmNvbW1pdCBkYzRjMzE0ZjdmMzI0MTRlMjc4YTYzNzc4YTZjZWMwNDVjMzAxNTA1CkF1dGhv
cjogR2VvcmdlIE1vdXNzYWxlbSA8Z2VvcmdlLm1vdXNzYWxlbUBvdXRsb29rLmNvbT4KCnBoeTog
cXVhbGNvbW06IHFjb20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwOiBBZGQgc3VwcG9ydCBmb3IgVVNC
MyBQSFkgb24gSVBRNTAxOAoKVGhpcyBjb21taXQgYWRkcyBJUFE1MDE4IFVTQjMgUEhZIHN1cHBv
cnQgdG8gdGhlIFF1YWxjb21tIDI4bm0gTFAgVU5JUEhZCmRyaXZlciwgaW5jbHVkaW5nIHRoZSBV
U0IzIHJlZ2lzdGVyIGluaXRpYWxpemF0aW9uIHNlcXVlbmNlLCBwb3dlciBvbi9vZmYKb3BzLCBy
ZWd1bGF0b3IgYW5kIFRDU1IgVVNCIG11eCBoYW5kbGluZywgYW5kIGEgMjUwTUh6IFBJUEUgY2xv
Y2suIEl0IGFsc28KcmVwbGFjZXMgdGhlIGxvY2FsIHFjb21fdW5pcGh5X3R5cGUgZW51bSB3aXRo
IHN0YW5kYXJkIFBIWV9UWVBFXyogbWFjcm9zLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkv
cXVhbGNvbW0vcGh5LXFjb20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwLmMgYi9kcml2ZXJzL3BoeS9x
dWFsY29tbS9waHktcWNvbS11bmlwaHktcGNpZS11c2IzLTI4bHAuYwo+IGluZGV4IDQ5Y2ZjOGZi
ZmE2N2YuLmE1ZTc1MDQzMGRhZmEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvcXVhbGNvbW0v
cGh5LXFjb20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwLmMKPiArKysgYi9kcml2ZXJzL3BoeS9xdWFs
Y29tbS9waHktcWNvbS11bmlwaHktcGNpZS11c2IzLTI4bHAuYwoKWyAuLi4gXQoKPiBAQCAtMzA1
LDYgKzQyOCwxOCBAQCBzdGF0aWMgaW50IHFjb21fdW5pcGh5X3BjaWVfdXNiM19wcm9iZShzdHJ1
Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICAJaWYgKElTX0VSUihwaHlfcHJvdmlkZXIpKQo+
ICAJCXJldHVybiBQVFJfRVJSKHBoeV9wcm92aWRlcik7Cj4gIAo+ICsJLyoKPiArCSAqIFNlbGVj
dCBVU0IgbXV4IGJlZm9yZSB0aGUgY29udHJvbGxlciBjb21lcyBvdXQgb2YgcmVzZXQuIFNlbGVj
dGluZyBpdAo+ICsJICogbGF0ZXIgaW4gLnBvd2VyX29uIGxlYXZlcyB0aGUgU3VwZXJTcGVlZCBw
YWRzIG11eGVkIGF3YXkgd2hpbGUgdGhlCj4gKwkgKiBjb250cm9sbGVyIHJlc2V0cywgYW5kIHRo
ZSBTUyBsaW5rIHRyYWluaW5nIHJlbWFpbnMgaW4gUnguRGV0ZWN0Cj4gKwkgKi8KPiArCWlmIChQ
SFlfSVNfVVNCMyhwaHkpKSB7Cj4gKwkJcmV0ID0gcWNvbV91bmlwaHlfdXNiX211eF9zZWxlY3Qo
cGh5LCB0cnVlKTsKPiArCQlpZiAocmV0KQo+ICsJCQlyZXR1cm4gZGV2X2Vycl9wcm9iZSgmcGRl
di0+ZGV2LCByZXQsCj4gKwkJCQkJICAgICAiZmFpbGVkIHRvIHNlbGVjdCB1c2IgbXV4XG4iKTsK
PiArCX0KPiArCj4gIAlyZXR1cm4gMDsKPiAgfQoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBx
Y29tX3VuaXBoeV91c2JfbXV4X3NlbGVjdCgpIHJ1biBiZWZvcmUgcGh5X3BpcGVfY2xrX3JlZ2lz
dGVyKCkgYW5kCmRldm1fb2ZfcGh5X3Byb3ZpZGVyX3JlZ2lzdGVyKCk/CgpQdWJsaXNoaW5nIHRo
ZSBwaXBlIGNsb2NrIGFuZCBQSFkgcHJvdmlkZXJzIGJlZm9yZSBzZXR0aW5nIFRDU1JfVVNCX01V
WF9TRUwKbGV0cyBhIGNvbmN1cnJlbnRseSBwcm9iaW5nIGNvbnN1bWVyIHN1Y2ggYXMgZHdjM19x
Y29tX3Byb2JlKCkgcmVzb2x2ZSB0aGVtCmFuZCBkZWFzc2VydCBjb250cm9sbGVyIHJlc2V0IHdo
aWxlIHRoZSBTdXBlclNwZWVkIHBhZHMgYXJlIHN0aWxsIG11eGVkCmF3YXksIGxlYXZpbmcgU1Mg
bGluayB0cmFpbmluZyBzdHVjayBpbiBSeC5EZXRlY3QuCgpJbiBhZGRpdGlvbiwgaWYgYSBjb25z
dW1lciBhY3F1aXJlcyBnZW5lcmljX3BoeSBpbiB0aGF0IHdpbmRvdyBhbmQKcWNvbV91bmlwaHlf
dXNiX211eF9zZWxlY3QoKSBmYWlscywgcHJvYmUgdGVhcmRvd24gZnJlZXMgc3RydWN0IHFjb21f
dW5pcGh5CndpdGhvdXQgd2FpdGluZyBmb3IgY29uc3VtZXIgcmVmZXJlbmNlcyB0byBkcm9wLCBz
aW5jZSBwaHlfZ2V0KCkgb25seSBob2xkcwphIHJlZmVyZW5jZSBvbiBnZW5lcmljX3BoeS0+ZGV2
IGFuZCBhIHN0YXRlbGVzcyBkZXZpY2UgbGluazoKCkNQVTAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBDUFUxCnFjb21fdW5pcGh5X3BjaWVfdXNiM19wcm9iZSgpCiAgZGV2bV9v
Zl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoLi4uKQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZHdjM19xY29tX3Byb2JlKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgcGh5X2dldCguLi4pCiAgcWNvbV91bmlwaHlfdXNiX211eF9zZWxlY3Qo
Li4uKSBmYWlscwogIGRldnJlc19yZWxlYXNlX2FsbCgpCiAgICBwaHlfZGVzdHJveShnZW5lcmlj
X3BoeSkKICAgIGtmcmVlKHBoeSkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHBoeV9wb3dlcl9vbihnZW5lcmljX3BoeSkKICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgcWNvbV91bmlwaHlfdXNiM19wb3dlcl9vbigpCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVndWxhdG9yX2VuYWJsZShwaHktPnZyZWcp
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8LS0gdXNlLWFm
dGVyLWZyZWUKCk1vdmluZyBxY29tX3VuaXBoeV91c2JfbXV4X3NlbGVjdCgpIGFoZWFkIG9mIHBo
eV9waXBlX2Nsa19yZWdpc3RlcigpIGFuZApkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3Rlcigp
IGF2b2lkcyBib3RoIHRoZSBtdXggcmFjZSBhbmQgdGhlCnVzZS1hZnRlci1mcmVlLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIz
MS1pcHE1MDE4LXVzYjMtdjUtMC00ODdkYzFlZjEyNDFAb3V0bG9vay5jb20/cGFydD04CgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
