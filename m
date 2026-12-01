Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00394606A32C
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 15:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQPLpMsE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dfHHYceI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GVPivKv0eRNwRfABXGjkZTYOWtXuwH5lW99uaR4avLE=; b=vQPLpMsEeBkE5Jzs6A/Kmjs8qT
	FcaD2Uv0d9wFwvDHoiIHSaj5B3n/vl6yIZPRVRx8XL8TrHrJc93TufM847viU6mkV0xr5OP16L5Ks
	T/Tj5RVVn3EYNb9ny7nPmVMM0w1LHqploHQsRLl/MC2g3GgVaTd015efGdunPurPf04rh/PDwBe30
	UodSjKIT7cs3rpVeE2JfP2C4Bto+uyFsb6Od6sCNFkxpVrVHSMDN3LQ5W8JtemFqa41doj0TcgR+S
	fKg7M1Mou37GcUgGFm032z0zWKxXlm9D8b9nFGGcSY6tRtuSBfEExHpyVP7ygD/rTk18Psrjf54dR
	bj+A2Psw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPls-00000008XvF-2GnA;
	Tue, 01 Dec 2026 15:27:56 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPlq-00000008Xsu-04W4
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 15:27:55 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E1E7F201A9C;
	Tue, 01 Dec 2026 16:27:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796138867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lQZoiBNj3aZqpkys7gC++te5OrUBjf54ahYwXzPup1w=;
	b=dfHHYceIdwlbKf1redegdV5MwdFnnS1uGqMhQlSnPigwoC3t26dC2sezFilGudo0l0hT1g
	fJPVQF9ihgtyS2d+ziK5bcwe2tyO1wOuSh4ajgEz6OVpTOZ4zhQZR/HrmVW7SWeYfEV0W3
	sRfvx51B/m+b1jd1/k63zrFY4s58s25UJvNO8z3VEuv8AzlammJCmvDtHcAO8yZDfU0LE9
	Y8qxjYLOvjpigdYFB0tfI4OYbXGbaCG+8ymJp/Rv/G1qiOFIsLyprdol1yGbko9bXEewIM
	8cXnhjvuGElBB0cpElvBRk2V54i+y7CiYceh4ehBY+/XQo1CTl1qH3Yxn69OYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796138867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lQZoiBNj3aZqpkys7gC++te5OrUBjf54ahYwXzPup1w=;
	b=dFGojdVI/oBase9hioYK/330X8NQPyLM+/sgkyHDn2RqmO9b2YdXvadmJzC4CUi88WntXC
	QEoMNtjvgAOQJe4GYOScAG58UN/uChdAJS+1oTbIeLwSwrPvhH5W1E3PU6Y9WaYF2V2RHL
	dNNQ4HFGot7ShYIph004dGQpjc9a49FD1lj4E5S/IH0+Otk2lt6vDitGr1VPqslXz9tSYZ
	6CGSys4aunVdWATlqS7K9uxzW9hAuTALSbj2AHYvDamUvJofrMJ2JFv3UeWojnL7S3FSfQ
	QSYfVpnnbe9se/gO1x1lTj+Urm9TVeg1S5BwKfRxDn2W8Lba3LWwYzN8Gckhdg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796138867; a=rsa-sha256;
	cv=none;
	b=HHTnka7ei8iECkCVcqXGF3OybBRxAIaB5d4EHYZLmKMVTJcO5DvKs4tcmeWuEHN1sjK5yD
	ui9v9i03+aiAe3FmDLL9x5A4JtHSYyNVqPu51GHHrGRZ5tnfpXbX3q4d37o1m8X1ScUZ5A
	MsZvIHXOkOewjhvqd99RmbJq2Cts2C+W1UBDTLD1kYZDOTIzFwX5ExW7elHNgfdxt0Q0yp
	qrPMwtq0uw7FvTTpvZNLnlleqlXqiU3BCxvI8PpzISfGXo9aSeaWd0BkXeLCREsg0rBkVe
	Ja5MUH+f9K2SC6ZHykb1Ndl4k/rLX1+nGpOZIbJmAihvK34O5f0/Tcojm1cGYA==
Message-ID: <9175cd8f50d4670af16b3937e157e742e51ee8e6.camel@pengutronix.de>
Subject: Re: [PATCH v5 2/2] phy: add a driver for T-Head TH1520 USB PHY
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Wei Fu
 <wefu@redhat.com>,  Drew Fustini <dfustini@tenstorrent.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Drew Fustini
	 <fustini@kernel.org>, Manivannan Sadhasivam
	 <manivannan.sadhasivam@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:27:47 +0100
In-Reply-To: <9f418e1edd7fb5f94d03a94483e6f6f610d47a16.camel@iscas.ac.cn>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
			 <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
		 <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
	 <9f418e1edd7fb5f94d03a94483e6f6f610d47a16.camel@iscas.ac.cn>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072754_215487_8869FC6A 
X-CRM114-Status: GOOD (  20.59  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRGksIDIwMjYtMTItMDEgYXQgMjA6NTAgKzA4MDAsIEljZW5vd3kgWmhlbmcgd3JvdGU6Cj4g
5ZyoIDIwMjYtMTItMDHkuoznmoQgMTE6MjIgKzAxMDDvvIxQaGlsaXBwIFphYmVs5YaZ6YGT77ya
Cj4gPiBPbiBNbywgMjAyNi0xMS0zMCBhdCAxNzowNyArMDgwMCwgSWNlbm93eSBaaGVuZyB3cm90
ZToKPiA+ID4gVGhlIFVTQiBQSFkgb24gVC1IZWFkIFRIMTUyMCBTb0MgaXMgYSBTeW5vcHN5cyBV
U0IgMy4wIEZlbXRvUEhZLCB3aXRoCj4gPiA+IHNvbWUgUEhZIHBhcmFtZXRlcnMgZXhwb3J0ZWQg
YXMgYW5vdGhlciBzeXN0ZW0gY29udHJvbGxlciBhbG9uZyB3aXRoIGl0Lgo+ID4gPiAKPiA+ID4g
QSBmZXcgUEhZIHBhcmFtZXRlcnMgaGF2ZSB1bnVzYWJsZSBkZWZhdWx0cy4gQWRkIGEgZHJpdmVy
IHRoYXQgcHJvZ3JhbXMKPiA+ID4gdGhlbSBiZWZvcmUgcmVsZWFzaW5nIHRoZSBQSFkgZnJvbSBy
ZXNldCBpbiBhZGRpdGlvbiB0bwo+ID4gPiBjbG9jay9yZXNldC9yZWd1bGF0b3IgbWFuYWdlbWVu
dC4KPiA+ID4gCj4gPiA+IFJldmlld2VkLWJ5OiBEcmV3IEZ1c3RpbmkgPGZ1c3RpbmlAa2VybmVs
Lm9yZz4KPiA+ID4gUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5h
bi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5jb20+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEljZW5v
d3kgWmhlbmcgPHpoZW5neGluZ2RhQGlzY2FzLmFjLmNuPgo+ID4gPiAtLS0KPiA+ID4gIGRyaXZl
cnMvcGh5L0tjb25maWcgICAgICAgICAgICAgICAgfCAgIDEgKwo+ID4gPiAgZHJpdmVycy9waHkv
TWFrZWZpbGUgICAgICAgICAgICAgICB8ICAgMSArCj4gPiA+ICBkcml2ZXJzL3BoeS90aGVhZC9L
Y29uZmlnICAgICAgICAgIHwgIDEyICsrKwo+ID4gPiAgZHJpdmVycy9waHkvdGhlYWQvTWFrZWZp
bGUgICAgICAgICB8ICAgMiArCj4gPiA+ICBkcml2ZXJzL3BoeS90aGVhZC9waHktdGgxNTIwLXVz
Yi5jIHwgMTc2ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiA+ID4gIDUg
ZmlsZXMgY2hhbmdlZCwgMTkyIGluc2VydGlvbnMoKykKPiA+ID4gCj4gPiBbLi4uXQo+ID4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvdGhlYWQvS2NvbmZpZyBiL2RyaXZlcnMvcGh5L3RoZWFk
L0tjb25maWcKPiA+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiA+ID4gaW5kZXggMDAwMDAwMDAw
MDAwMC4uYmEwY2VhYzU0YzFiMAo+ID4gPiAtLS0gL2Rldi9udWxsCj4gPiA+ICsrKyBiL2RyaXZl
cnMvcGh5L3RoZWFkL0tjb25maWcKPiA+ID4gQEAgLTAsMCArMSwxMiBAQAo+ID4gPiArIyBTUERY
LUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMC1vbmx5Cj4gPiA+ICtjb25maWcgUEhZX1RIMTUy
MF9VU0IKPiA+ID4gKwl0cmlzdGF0ZSAiVVNCIFBIWSBkcml2ZXIgZm9yIFQtSGVhZCBUSDE1MjAg
U29DIgo+ID4gPiArCWRlcGVuZHMgb24gQVJDSF9USEVBRCB8fCBDT01QSUxFX1RFU1QKPiA+ID4g
KwlkZXBlbmRzIG9uIENPTU1PTl9DTEsKPiA+ID4gKwlkZXBlbmRzIG9uIEhBU19JT01FTQo+ID4g
PiArCWRlcGVuZHMgb24gT0YKPiA+ID4gKwlkZXBlbmRzIG9uIFJFU0VUX0NPTlRST0xMRVIKPiA+
IAo+ID4gRHJvcCB0aGlzLCBvbmx5IHJlc2V0IGNvbnRyb2xsZXIgZHJpdmVycyBuZWVkIHRvIGRl
cGVuZCBvbgo+ID4gUkVTRVRfQ09OVFJPTExFUi4KPiAKPiBJIHRoaW5rIHRoaXMgZHJpdmVyIHdv
dWxkIG5vdCBtYWtlIHNlbnNlIGlmIHRoZSByZWFsIHJlc2V0IG9wZXJhdGlvbnMKPiBhcmVuJ3Qg
YXZhaWxhYmxlIChiZWNhdXNlIHRoaXMgZHJpdmVyIHR1bmVzIHNvbWUgTU1JTyBQSFkgcGFyYW1l
dGVycyB3aGlsZQo+IHB1dHRpbmcgdGhlIFBIWSBpbnRvIHJlc2V0KS4KClRoZSBkcml2ZXIgd29u
J3Qgd29yayBpZiB0aGUgcmVzZXQgY29udHJvbGxlciBkcml2ZXIgLSBJIGFzc3VtZQpSRVNFVF9U
SDE1MjAgLSBpcyBtaXNzaW5nLCBlaXRoZXIuCgpJIGRvbid0IHRoaW5rIEtidWlsZCB0aGUgcmln
aHQgdG9vbCB0byBlbmZvcmNlIHN1Y2ggcnVudGltZQpkZXBlbmRlbmNpZXMgcGVyIGRyaXZlci4K
CnJlZ2FyZHMKUGhpbGlwcAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
