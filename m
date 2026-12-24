Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA62606A684
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xty27aBZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUhMpgfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C4WSd00ZQ/4gnU3iOER8vbwIWYuSmj22SNMgRo7ea5w=; b=Xty27aBZLmppgKRS2Npf7dTtv/
	LaiIimUlvdY85KMWc9W67BPNHaVf1/vSXbeHHeruXsok9y/YpCFxBW8ubJ97wgLrXFnrIJMqfEsNP
	ArhOfikAUuEqz53xjKKyyBjofF2K/T0kjpwUIs9ubFu55Na0Rx+p0X/WgRS8JRWerlWhPPW8vjVcb
	9GnTJSnRdmCWc0Hbqqz7fwjxQ3LDYpe1nqsuqqxqacUtns84rQ9O0n31e6HWN7saHt2Aa6piIp9GW
	mpMb8H4VYfPS00zkPG5ppEtIuZIv69jhrP/rllDcHIzHf8kBQdpHeVK4/yfJyTB3jZ9jNXXKNX/bd
	PLlrEO+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfMA-0000000EoYS-0kVp;
	Thu, 24 Dec 2026 09:43:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfM8-0000000EoXL-3OmF
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:43:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F21E4345C;
	Thu, 24 Dec 2026 09:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F721F000E8;
	Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105408;
	bh=EmXnxxRC4iPqlPOJWO+nWjkVUIa48NHaNE879/trwwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUhMpgfk9Wmo2iJSqTEZ08AVp4nOkydrE0cBRuz8HP4QGuTG93cUsfj5xViUrrvnt
	 ugvlmALaVXKqSd0+hA3VwR3c5qkkt+mgcqfyf7lHSvelFM0dEiNAbJD/phibYKds4y
	 0cfVfuoX0YUsq/5KI4YUX0AognbuAvulglnM7MPnFCj9POU93RrTs3DbYjUVscNxLL
	 Hny8Hx7En0L2pgg5NVaE1K7vYwojISXO041t1ZP3MIgpZzme4zNtUlZ6wndNuHFaWz
	 UqKuUqtucEAsFNoac0IFNiD1LhmMGK42cLRoBaLLlQeNOwHbPr8lTtPO4MgYY/Adof
	 0Ryy2j+jhC7dg==
Message-ID: <sashiko-outbox-287154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:43:22 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHBoeTogcm9ja2NoaXAtc2Ft
c3VuZy1kY3BoeTogc3RpY2t5IGxlZ2FjeSBtaXNtYXRjaCBsYXRjaCBpbgogIHhsYXRlKCkKLSBb
TG93XSBwaHk6IHJvY2tjaGlwLXNhbXN1bmctZGNwaHk6IGRhdGEgcmFjZSBvbgogIGxlZ2FjeV9k
dF9waHlzX21pc21hdGNoCi0tCgpjb21taXQgN2UzZDM2MDRmZDM1NDJiMGQzOWMxZjg3NDBiNWEw
ZDMzYzM4NDdiNgpBdXRob3I6IEphc29uIFlhbmcgPGphc29uOTgxNjZAZ21haWwuY29tPgoKcGh5
OiByb2NrY2hpcC1zYW1zdW5nLWRjcGh5OiBTdXBwb3J0IHRoZSBuZXcgcGh5LXR5cGUgYW5kIGRp
cmVjdGlvbiBiaW5kaW5nCgpUaGlzIGNvbW1pdCByZWFkcyB0aGUgcGh5LXR5cGUgcHJvcGVydHkg
ZHVyaW5nIHByb2JlLCBhY2NlcHRzClBIWV9ESVJFQ1RJT05fVFggaW4gc2Ftc3VuZ19taXBpX2Rj
cGh5X3hsYXRlKCksIGFuZCByZWplY3RzIHRyYW5zbWl0dGVyCnBvd2VyLW9uIHdoZW4gYSBkZXBy
ZWNhdGVkIGNlbGwgdmFsdWUgbWlzbWF0Y2hlcyBwaHktdHlwZS4KCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRjcGh5LmMgYi9kcml2ZXJz
L3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jCj4gaW5kZXggNzUxN2Nm
NGQ0MDY4Ny4uMDFiMmM4MWE3OGE0NCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9yb2NrY2hp
cC9waHktcm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jCj4gKysrIGIvZHJpdmVycy9waHkvcm9ja2No
aXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctZGNwaHkuYwoKWyAuLi4gXQoKPiBAQCAtMTM4NCw2ICsx
Mzg1LDkgQEAgc3RhdGljIGludCBzYW1zdW5nX21pcGlfZGNwaHlfdHhfcG93ZXJfb24oc3RydWN0
IHBoeSAqcGh5KQo+ICB7Cj4gIAlzdHJ1Y3Qgc2Ftc3VuZ19taXBpX2RjcGh5ICpzYW1zdW5nID0g
cGh5X2dldF9kcnZkYXRhKHBoeSk7Cj4gIAo+ICsJaWYgKHNhbXN1bmctPmxlZ2FjeV9kdF9waHlz
X21pc21hdGNoKQo+ICsJCXJldHVybiAtRU9QTk9UU1VQUDsKPiArCj4gIAlzd2l0Y2ggKHNhbXN1
bmctPnR5cGUpIHsKPiAgCWNhc2UgUEhZX1RZUEVfRFBIWToKPiAgCQlyZXR1cm4gc2Ftc3VuZ19t
aXBpX2RwaHlfdHhfcG93ZXJfb24oc2Ftc3VuZyk7CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHNhbXN1
bmctPmxlZ2FjeV9kdF9waHlzX21pc21hdGNoIHJhY2UgYmV0d2VlbgpzYW1zdW5nX21pcGlfZGNw
aHlfdHhfcG93ZXJfb24oKSBhbmQgc2Ftc3VuZ19taXBpX2RjcGh5X3hsYXRlKCk/CgpwaHlfcG93
ZXJfb24oKSBob2xkcyBwaHktPm11dGV4IHdoaWxlIF9vZl9waHlfZ2V0X3dpdGhfYXJncygpIGhv
bGRzCnBoeV9wcm92aWRlcl9tdXRleCwgc28gdGhlIHJlYWQgYW5kIHdyaXRlIHNoYXJlIG5vIGNv
bW1vbiBsb2NrOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BVMQpwaHlf
cG93ZXJfb24oKSAgICAgICAgICAgICAgICAgICAgICBfb2ZfcGh5X2dldF93aXRoX2FyZ3MoKQog
IG11dGV4X2xvY2soJnBoeS0+bXV0ZXgpICAgICAgICAgICAgIC8qIGhvbGRzIHBoeV9wcm92aWRl
cl9tdXRleCAqLwogIHNhbXN1bmdfbWlwaV9kY3BoeV90eF9wb3dlcl9vbigpICAgIHNhbXN1bmdf
bWlwaV9kY3BoeV94bGF0ZSgpCiAgICByZWFkIGxlZ2FjeV9kdF9waHlzX21pc21hdGNoICAgICAg
ICBsZWdhY3lfZHRfcGh5c19taXNtYXRjaCA9IHRydWUKICAgICAgPC0tIGRhdGEgcmFjZQoKQSBj
b25jdXJyZW50IGxvb2t1cCB3aXRoIGEgbWlzbWF0Y2hlZCBkZXByZWNhdGVkIGNlbGwgd2hpbGUg
YW5vdGhlcgpjb25zdW1lciBpcyBwb3dlcmluZyBvbiB0aGUgdHJhbnNtaXR0ZXIgdHJpZ2dlcnMg
YSBkYXRhIHJhY2UuICBVc2luZwpSRUFEX09OQ0UoKS9XUklURV9PTkNFKCksIG9yIGF2b2lkaW5n
IG11dGF0aW5nIHNoYXJlZCBzdGF0ZSBpbgpvZl94bGF0ZSgpLCB3b3VsZCBhdm9pZCB0aGlzLgoK
PiBAQCAtMTU1NywxMyArMTU2MSwyMSBAQCBzdGF0aWMgc3RydWN0IHBoeSAqc2Ftc3VuZ19taXBp
X2RjcGh5X3hsYXRlKHN0cnVjdCBkZXZpY2UgKmRldiwKPiAgCQlyZXR1cm4gRVJSX1BUUigtRUlO
VkFMKTsKPiAgCX0KPiAgCj4gLQlpZiAoc2Ftc3VuZy0+dHlwZSAhPSBQSFlfTk9ORSAmJiBzYW1z
dW5nLT50eXBlICE9IGFyZ3MtPmFyZ3NbMF0pCj4gLQkJZGV2X3dhcm4oZGV2LCAicGh5IHR5cGUg
c2VsZWN0ICVkIG92ZXJ3cml0aW5nIHR5cGUgJWRcbiIsCj4gLQkJCSBhcmdzLT5hcmdzWzBdLCBz
YW1zdW5nLT50eXBlKTsKPiAtCj4gLQlzYW1zdW5nLT50eXBlID0gYXJncy0+YXJnc1swXTsKPiAt
Cj4gLQlyZXR1cm4gc2Ftc3VuZy0+dHgucGh5Owo+ICsJc3dpdGNoIChhcmdzLT5hcmdzWzBdKSB7
Cj4gKwljYXNlIFBIWV9ESVJFQ1RJT05fVFg6Cj4gKwkJcmV0dXJuIHNhbXN1bmctPnR4LnBoeTsK
PiArCWNhc2UgUEhZX1RZUEVfRFBIWToKPiArCWNhc2UgUEhZX1RZUEVfQ1BIWToKPiArCQlpZiAo
YXJncy0+YXJnc1swXSAhPSBzYW1zdW5nLT50eXBlKSB7Cj4gKwkJCWRldl93YXJuKGRldiwgInVu
c3VwcG9ydGVkIHBoeSBjZWxsICV1IHdpdGggcGh5LXR5cGUgJXVcbiIsCj4gKwkJCQkgYXJncy0+
YXJnc1swXSwgc2Ftc3VuZy0+dHlwZSk7Cj4gKwkJCXNhbXN1bmctPmxlZ2FjeV9kdF9waHlzX21p
c21hdGNoID0gdHJ1ZTsKPiArCQl9Cj4gKwkJcmV0dXJuIHNhbXN1bmctPnR4LnBoeTsKPiArCWRl
ZmF1bHQ6Cj4gKwkJZGV2X2VycihkZXYsICJpbnZhbGlkIHBoeSBjZWxsICV1XG4iLCBhcmdzLT5h
cmdzWzBdKTsKPiArCQlyZXR1cm4gRVJSX1BUUigtRUlOVkFMKTsKPiArCX0KPiAgfQoKW1NldmVy
aXR5OiBMb3ddClNob3VsZCBzYW1zdW5nLT5sZWdhY3lfZHRfcGh5c19taXNtYXRjaCBiZSBjbGVh
cmVkIG9uIHZhbGlkIGxvb2t1cHMsCmluc3RlYWQgb2Ygc3RheWluZyBsYXRjaGVkIHBlcm1hbmVu
dGx5PwoKT25jZSBhIG1pc21hdGNoZWQgZGVwcmVjYXRlZCBjZWxsIHNldHMgbGVnYWN5X2R0X3Bo
eXNfbWlzbWF0Y2gsIG5laXRoZXIKUEhZX0RJUkVDVElPTl9UWCBub3IgYSBtYXRjaGluZyBsZWdh
Y3kgY2VsbCBjbGVhcnMgaXQuICBPbmUgbWlzbWF0Y2hlZApsb29rdXAgdGhlcmVmb3JlIG1ha2Vz
IHNhbXN1bmdfbWlwaV9kY3BoeV90eF9wb3dlcl9vbigpIHJldHVybgotRU9QTk9UU1VQUCBmb3Ig
YWxsIGxhdGVyIHZhbGlkIFRYIGNvbnN1bWVycyB1bnRpbCB0aGUgUEhZIGlzIHJlcHJvYmVkLgoK
QWxzbywgd2hlbiBwaHktdHlwZSBpcyBvbWl0dGVkLCBzYW1zdW5nX21pcGlfZGNwaHlfcHJvYmUo
KSBkZWZhdWx0cwpzYW1zdW5nLT50eXBlIHRvIFBIWV9UWVBFX0RQSFkuICBBIGxlZ2FjeSBEVCB3
aXRoIFBIWV9UWVBFX0NQSFkgdGhlbgp3YXJucyBhbmQgbGF0Y2hlcyBhIG1pc21hdGNoLCBjb250
cmFkaWN0aW5nIHJvY2tjaGlwLHJrMzU4OC1taXBpLWRjcGh5LnlhbWwsCndoaWNoIHNheXMgZGVw
cmVjYXRlZCBQSFlfVFlQRV9DUEhZIGltcGxpZXMgcGh5LXR5cGUgPSA8UEhZX1RZUEVfQ1BIWT4u
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjI0LWRjcGh5LXJ4LXYxLXYxMC0wLWNiZWMyMzg0NjRlOEBnbWFpbC5jb20/cGFydD04
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
