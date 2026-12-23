Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC68606A6BD
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cE7uC+8L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB9X1zE+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VxB7900XeFr8YHlriYX3Hb0+28dh7aDaIUFTM4a5UFo=; b=cE7uC+8LihH5FOZ+zOPMOo2S3x
	clIDMsFEWkVruwNCQ5h64ue7A1qLyr4mHo85OP6PhkiY6gI5rhySRKwyGAKvPwXfCjfhQleMl+KcZ
	qObsQ4A4yI5gKwnzCAoHr8OrJvPupaRfsBE+jsrtLMsZPLwHqvSCfAVownI/MEXDp74BFbSRqf8g/
	NJrGglcBvyUWAMyYKf0D41LxWJ2nAOkD4AAt/sndSu92YnTsmVOagDSGtEcl6Kx89qo0LxfhAFW1J
	MWDDZ+hTOCkMkyiJdVGL/8uxH3CRZFMMtdM6DFl9KO3y8TaF2o1p7A/sDi5yK21KwmMW6YQIjlcR6
	4pDaG39Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMg-0000000DC4M-1pGF;
	Wed, 23 Dec 2026 12:22:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMd-0000000DBvY-1loD;
	Wed, 23 Dec 2026 12:22:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8EB0435BD;
	Wed, 23 Dec 2026 12:22:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC711F000DC;
	Wed, 23 Dec 2026 12:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028558;
	bh=R5MJSD/OdLBZV8OJxzjvx/D0d0GBVCR5BkG/OAcIVf4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dB9X1zE+S/3pTBd1n7piGLJLQLv2jmF9aZqUkPWXHdV8tds5Ahv17XS+VDx/51EVy
	 P4O5S5/WtTL1LRoqXcVRkPFrWtT/eIgJ6MTja0ycqfJFVKeggoSaMbJX8hCbOXHLSV
	 7S3twd37p33oEbe41k2GOnMKfbSqzpAYOYhw8g18J2CtvxZpsi65KzM0Cli1iGdzPb
	 y0Ne7R0cBGw+v8kWcq5fEFkaPQBCTGBrGSXOzfwb1hOjOV8Tofk/Qge8cYe1g93fWj
	 jkqca0APIVg/lC7nvtFKeDCMbbJBbKjqmztcwW6QiujZbtNAGLBrLrOj9jf9e5h/rn
	 Kem6evWKh8usA==
Date: Wed, 23 Dec 2026 17:52:27 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: admin@roadbobek.com
Cc: Bin Liu <b-liu@ti.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, Hans de Goede <hansg@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Maxime Ripard <mripard@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 2/3] phy: sun4i-usb: Assert PHY resets in
 sun4i_usb_phy_probe()
Message-ID: <ayu7qCUQviBKwWhL@debian>
References: <20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com>
 <20261125-usb-sunxi-reset-fix-v3-2-855c43694f78@roadbobek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125-usb-sunxi-reset-fix-v3-2-855c43694f78@roadbobek.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBOb3YgMjUsIDIwMjYgYXQgMDI6MTE6MTdQTSArMDAwMCwgQm9iZWsgQnJ6ZWN6eXN6
Y3p5a2lld2ljeiB2aWEgQjQgUmVsYXkgd3JvdGU6Cj4gRnJvbTogQm9iZWsgQnJ6ZWN6eXN6Y3p5
a2lld2ljeiA8YWRtaW5Acm9hZGJvYmVrLmNvbT4KPiAKPiBXaGVuIGEgYm9vdGxvYWRlciBpbml0
aWFsaXplcyBVU0IgYmVmb3JlIGJvb3RpbmcgTGludXggd2l0aG91dCBmaXJzdAo+IHRlYXJpbmcg
ZG93biB0aGUgY29udHJvbGxlciwgcGh5LT5yZXNldCBtYXkgYWxyZWFkeSBiZSBkZWFzc2VydGVk
IHdoZW4KPiBMaW51eCBwcm9iZXMgdGhlIFVTQiBQSFkgZHJpdmVyLgo+IAo+IEJlY2F1c2UgcmVz
ZXRfY29udHJvbF9kZWFzc2VydCgpIGFsb25lIGlzIGEgbm8tb3Agb24gYW4gYWxyZWFkeQo+IGRl
YXNzZXJ0ZWQgcmVzZXQgbGluZSwgc3RhbGUgVVNCIFBIWSBzdGF0ZSBjYW4gcGVyc2lzdCBhY3Jv
c3MgdGhlCj4gYm9vdGxvYWRlci10by1rZXJuZWwgaGFuZG9mZi4gQXNzZXJ0aW5nIHBoeS0+cmVz
ZXQgaW5zaWRlCj4gc3VuNGlfdXNiX3BoeV9pbml0KCksIGhvd2V2ZXIsIGNvdWxkIGRpc3J1cHQg
YWN0aXZlIFBIWXMgb24gU29DcyB3aXRoCj4gbmVlZHNfcGh5Ml9zaWRkcSAoc3VjaCBhcyB0aGUg
QWxsd2lubmVyIEg2MTYpLCB3aGVyZSBQSFkwLCBQSFkxLCBhbmQKPiBQSFkzIGRlcGVuZCBvbiBQ
SFkyIHJlbWFpbmluZyBvdXQgb2YgcmVzZXQgb25jZSBlbmFibGVkLgo+IAo+IFJlcXVlc3QgZXhj
bHVzaXZlIHJlc2V0IGNvbnRyb2xzIHZpYSBkZXZtX3Jlc2V0X2NvbnRyb2xfZ2V0X2V4Y2x1c2l2
ZSgpCgpXaHk/IGRldm1fcmVzZXRfY29udHJvbF9nZXQoKSBpcyBhbHJlYWR5IGNhbGxpbmcKZGV2
bV9yZXNldF9jb250cm9sX2dldF9leGNsdXNpdmUoKSBpbnRlcm5hbGx5LiBTbyB0aGlzIGNoYW5n
ZSBpcyBtb3N0bHkgYSBuby1vcAphbmQgZG9lc24ndCBiZWxvbmcgdG8gdGhpcyBwYXRjaC4KCj4g
YW5kIGFzc2VydCBhbGwgUEhZIHJlc2V0cyBpbiBzdW40aV91c2JfcGh5X3Byb2JlKCkgYmVmb3Jl
IHJlZ2lzdGVyaW5nCj4gdGhlIFBIWSBwcm92aWRlciBzbyBldmVyeSBQSFkgc3RhcnRzIGZyb20g
YSBjbGVhbiByZXNldCBzdGF0ZSBiZWZvcmUKPiBhbnkgY29uc3VtZXIgY2FsbHMgc3VuNGlfdXNi
X3BoeV9pbml0KCkuCj4gCj4gVGVzdGVkIG9uIGFuIEFsbHdpbm5lciBBMzMgUTggdGFibGV0IChM
YXNlciBNSUQtNzg2KS4KPiAKPiBGaXhlczogYmE0YmRjOWUxZGMwICgiUEhZOiBzdW54aTogQWRk
IGRyaXZlciBmb3Igc3VueGkgdXNiIHBoeSIpCj4gU2lnbmVkLW9mZi1ieTogQm9iZWsgQnJ6ZWN6
eXN6Y3p5a2lld2ljeiA8YWRtaW5Acm9hZGJvYmVrLmNvbT4KPiAtLS0KPiAgZHJpdmVycy9waHkv
YWxsd2lubmVyL3BoeS1zdW40aS11c2IuYyB8IDIxICsrKysrKysrKysrKysrKysrKysrLQo+ICAx
IGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL3BoeS9hbGx3aW5uZXIvcGh5LXN1bjRpLXVzYi5jIGIvZHJpdmVycy9w
aHkvYWxsd2lubmVyL3BoeS1zdW40aS11c2IuYwo+IGluZGV4IGYyNmVlZDBkYjE3ZS4uYTYyNTU4
MTI0ZDJkIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L2FsbHdpbm5lci9waHktc3VuNGktdXNi
LmMKPiArKysgYi9kcml2ZXJzL3BoeS9hbGx3aW5uZXIvcGh5LXN1bjRpLXVzYi5jCj4gQEAgLTc4
Nyw3ICs3ODcsNyBAQCBzdGF0aWMgaW50IHN1bjRpX3VzYl9waHlfcHJvYmUoc3RydWN0IHBsYXRm
b3JtX2RldmljZSAqcGRldikKPiAgCQkJY29udGludWU7Cj4gIAo+ICAJCXNucHJpbnRmKG5hbWUs
IHNpemVvZihuYW1lKSwgInVzYiVkX3Jlc2V0IiwgaSk7Cj4gLQkJcGh5LT5yZXNldCA9IGRldm1f
cmVzZXRfY29udHJvbF9nZXQoZGV2LCBuYW1lKTsKPiArCQlwaHktPnJlc2V0ID0gZGV2bV9yZXNl
dF9jb250cm9sX2dldF9leGNsdXNpdmUoZGV2LCBuYW1lKTsKPiAgCQlpZiAoSVNfRVJSKHBoeS0+
cmVzZXQpKSB7Cj4gIAkJCWlmIChQVFJfRVJSKHBoeS0+cmVzZXQpID09IC1FTk9FTlQpCj4gIAkJ
CQlicmVhazsKPiBAQCAtODU1LDYgKzg1NSwyNSBAQCBzdGF0aWMgaW50IHN1bjRpX3VzYl9waHlf
cHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgCX0KPiAgCWRhdGEtPm51bV9w
aHlzID0gaTsKPiAgCj4gKwkvKgo+ICsJICogQXNzZXJ0IHJlc2V0IG9uIGVhY2ggUEhZIGJlZm9y
ZSB0aGV5IGdldCBkZWFzc2VydGVkIGluCj4gKwkgKiBzdW40aV91c2JfcGh5X2luaXQoKSwgaW4g
Y2FzZSB0aGUgYm9vdGxvYWRlciBsZWZ0IHRoZW0gYWN0aXZlLgo+ICsJICovCj4gKwlmb3IgKGkg
PSAwOyBpIDwgZGF0YS0+bnVtX3BoeXM7IGkrKykgewo+ICsJCXN0cnVjdCBzdW40aV91c2JfcGh5
ICpwaHkgPSBkYXRhLT5waHlzICsgaTsKPiArCj4gKwkJaWYgKGRhdGEtPmNmZy0+bWlzc2luZ19w
aHlzICYgQklUKGkpKQo+ICsJCQljb250aW51ZTsKPiArCj4gKwkJcmV0ID0gcmVzZXRfY29udHJv
bF9hc3NlcnQocGh5LT5yZXNldCk7Cj4gKwkJaWYgKHJldCkgewo+ICsJCQlkZXZfZXJyKGRldiwg
IkVyciBhc3NlcnRpbmcgcmVzZXQgb24gUEhZOiAlZFxuIiwgcmV0KTsKCiJFcnJvciBhc3NlcnRp
bmcgUEhZIHJlc2V0IgoKPiArCQkJcmV0dXJuIHJldDsKPiArCQl9Cj4gKwl9Cj4gKwo+ICsJdXNs
ZWVwX3JhbmdlKDEwLCAyMCk7IC8qIGhvbGQgUEhZIGluIHJlc2V0IGJyaWVmbHkgKi8KCldoeSBk
byB5b3UgbmVlZCB0aGUgZGVsYXkgaGVyZT8KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+Cv
jeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
