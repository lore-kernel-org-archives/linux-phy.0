Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80534606A32C
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cAbNltiK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmkqDBMs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zWDQpih4Tzngrb+89q/E2gNm07vUqsPPoGWg0Q8LeUI=; b=cAbNltiKcbX4NlA8p0sdaBvMFv
	vbKwiS4UTgdN0quMZwUdm4RSP0oHPAiyKZcGdMN9sFjRixmnAGsm83yQm0lWIIpb9XueeAubjmCdX
	WGsnYzNzjIWnly05GqtEEI9xqWSr6zcjIvYjUglvjnyLF3raub//X0Z8P7nrv0RAlC8Y04ykvhhQk
	t9sNVOwxHCN73WBMF0GnqVGrDS6osfrrMoj3yR5QjNc5lhrqJntrypNpoSNat4REX6ZJirA9nB6A0
	/5L1EajIAHZn5bU8T+5gi4CCBW3QBQ/YS4UQgZEkBsXEaB60ONB86/+cd1ko2Y80dQbrI2Wpec/BE
	Tz9DHCGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK4z-0000000GXgh-0EMw;
	Fri, 04 Dec 2026 03:35:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK4w-0000000GXg6-3nAQ
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:35:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5483C6133E;
	Fri,  4 Dec 2026 03:35:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0901F000CE;
	Fri,  4 Dec 2026 03:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355322;
	bh=MYpwXIOqpVV7BiHInREConhNJVDFZu5hOJN302jccXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmkqDBMsm0hvlW7xp1bLXIGH4xm/D5Scw19vP8ulCauM0UIE1jfiXVfu2gPNOkuhz
	 rLovMD/EsE9xSp/4UXTnSTlH9TjmsvCfgK4qC0ESycOF0xZiEDh1OnOy4zRj0N9yyy
	 OLw7Q2s085SsiMmMMbx1RysrCGphzG+ncEEVvk8ISDsG5ifM+zLILaeXoMqh6RO9ew
	 XylWdbdcTyvmuYhEjD+azMFw5SEHJUUIg/HOzw0VOwlQX65BbFA3K3XI6rREB2fer4
	 OMthrlrhb2Ttl5vcy60jFSVC/8gfsqtcrg1wC7tBs93UEQnKJvMEAcdIo5RUFe0vMZ
	 476CSMAmfshJw==
Message-ID: <sashiko-outbox-249061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/10] phy: rockchip-samsung-dcphy: Add MIPI D-PHY
 receiver support
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
Date: Fri, 04 Dec 2026 03:35:21 +0000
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiByb2NrY2hpcC1z
YW1zdW5nLWRjcGh5OiBSWCBpbml0L2V4aXQgb3BzIHBpbiBydW50aW1lIFBNCiAgd2hpbGUgQ1NJ
LTIgYm91bmQKLS0KCmNvbW1pdCBkOTRiZDQ5YmIwN2M2NDc3OWU3OTNlZDQ0ODE3N2NmNjU5ZTVi
ODYzCkF1dGhvcjogSmFzb24gWWFuZyA8amFzb245ODE2NkBnbWFpbC5jb20+CgpwaHk6IHJvY2tj
aGlwLXNhbXN1bmctZGNwaHk6IEFkZCBNSVBJIEQtUEhZIHJlY2VpdmVyIHN1cHBvcnQKClRoaXMg
Y29tbWl0IGFkZHMgTUlQSSBELVBIWSByZWNlaXZlciBzdXBwb3J0IHRvIHRoZSBSb2NrY2hpcCBT
YW1zdW5nCkRDLVBIWSBkcml2ZXIsIHJlZ2lzdGVyaW5nIGFuIFJYIFBIWSBhbG9uZ3NpZGUgdGhl
IGV4aXN0aW5nIFRYIFBIWSBzbwphIE1JUEkgQ1NJLTIgY2FtZXJhIGNhbiBzaGFyZSB0aGUgYmxv
Y2sgb24gUkszNTg4LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJv
Y2tjaGlwLXNhbXN1bmctZGNwaHkuYyBiL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hp
cC1zYW1zdW5nLWRjcGh5LmMKPiBpbmRleCBlZTFjOGY1MjE5YWUxLi40NzJhOGZjNjJjNGU3IDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRj
cGh5LmMKPiArKysgYi9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1k
Y3BoeS5jCgpbIC4uLiBdCgo+IEBAIC0xNTQzLDYgKzE5MTksMTUgQEAgc3RhdGljIGNvbnN0IHN0
cnVjdCBwaHlfb3BzIHNhbXN1bmdfbWlwaV9kY3BoeV90eF9vcHMgPSB7Cj4gIAkub3duZXIJICAg
PSBUSElTX01PRFVMRSwKPiAgfTsKPiAgCj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgcGh5X29wcyBz
YW1zdW5nX21pcGlfZGNwaHlfcnhfb3BzID0gewo+ICsJLmNvbmZpZ3VyZSA9IHNhbXN1bmdfbWlw
aV9kY3BoeV9yeF9jb25maWd1cmUsCj4gKwkucG93ZXJfb24gPSBzYW1zdW5nX21pcGlfZGNwaHlf
cnhfcG93ZXJfb24sCj4gKwkucG93ZXJfb2ZmID0gc2Ftc3VuZ19taXBpX2RjcGh5X3J4X3Bvd2Vy
X29mZiwKPiArCS5pbml0ID0gc2Ftc3VuZ19taXBpX2RjcGh5X2luaXQsCj4gKwkuZXhpdCA9IHNh
bXN1bmdfbWlwaV9kY3BoeV9leGl0LAo+ICsJLm93bmVyID0gVEhJU19NT0RVTEUsCj4gK307Cj4g
KwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgd2lyaW5nIHNhbXN1bmdfbWlwaV9kY3BoeV9pbml0
KCkgYW5kIHNhbXN1bmdfbWlwaV9kY3BoeV9leGl0KCkgaW50bwpzYW1zdW5nX21pcGlfZGNwaHlf
cnhfb3BzIHBpbiBydW50aW1lIFBNIG9uIHNhbXN1bmctPmRldiB3aGlsZSBhIENTSS0yCnJlY2Vp
dmVyIGlzIGJvdW5kPwoKZHdfbWlwaV9jc2kycnhfcHJvYmUoKSBjYWxscyBwaHlfaW5pdCgpIGF0
IHByb2JlIGFuZCBvbmx5IGNhbGxzIHBoeV9leGl0KCkKb24gcmVtb3ZlLiAgQmVjYXVzZSBzYW1z
dW5nX21pcGlfZGNwaHlfaW5pdCgpIGhvbGRzIGEgcnVudGltZSBQTSByZWZlcmVuY2UKb24gc2Ft
c3VuZy0+ZGV2IHVudGlsIGV4aXQsIHNhbXN1bmctPmRldiBjYW4gbmV2ZXIgcnVudGltZS1zdXNw
ZW5kLCBrZWVwaW5nCnBjbGssIHJlZl9jbGssIGFuZCB0aGUgQklBUyBibG9jayBwb3dlcmVkIHdo
ZW4gYm90aCBjYW1lcmEgYW5kIERTSSBhcmUgaWRsZS4KCnNhbXN1bmdfbWlwaV9kY3BoeV9wcm9i
ZSgpIGVuYWJsZXMgcnVudGltZSBQTSBiZWZvcmUgZGV2bV9waHlfY3JlYXRlKCksIHNvCnRoZSBQ
SFkgY29yZSBhbHJlYWR5IG1hbmFnZXMgc2Ftc3VuZy0+ZGV2IGFjcm9zcyBwaHlfcG93ZXJfb24o
KSBhbmQKcGh5X3Bvd2VyX29mZigpLiAgU2luY2Ugc2Ftc3VuZ19taXBpX2RjcGh5X3J4X2NvbmZp
Z3VyZSgpIGRvZXMgbm8gcmVnaXN0ZXIKSS9PLCBvbWl0dGluZyAuaW5pdCBhbmQgLmV4aXQgZnJv
bSBzYW1zdW5nX21pcGlfZGNwaHlfcnhfb3BzIGF2b2lkcyB0aGlzLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNC1kY3BoeS1y
eC12MS12OS0wLWZhZDFjZmU3ZjUzNkBnbWFpbC5jb20/cGFydD05CgotLSAKbGludXgtcGh5IG1h
aWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
