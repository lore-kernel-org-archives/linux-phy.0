Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFED1606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pUR7+Dw3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwjKvlRa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rd1WDXSDskG6GedGB9N7o9waYkmTMGoqbXx/+47G/mI=; b=pUR7+Dw3d1QPbJMzn1DWhdPxcr
	TvWoiEEZ6qge16ZFJPww199dcANFTsVOSIUbOw9aCsXu9CS1zbN3uH1nHpZsX0lsedas/kvaBtJ67
	bf/qkLGBdMwANgMAPA70ilgpKjDucm9Y+5hHQwR4Ms5gGDqdPpjG/Z90wRS0qRM308i6JzSW4zhhl
	PWEtQeq9AKyGJOAv0/vTjox+b2rT0wdc5/vKGBOK+zSWlJzQiplz3HL9P0og5fEl/5obsnNAvG4q2
	9LxV1Q+EpFiXCQfQ3cJGRXPBY5zBbDxGWi2y8eaYoUq70epAuGMZ9lUoPp5G+qtw/FKaqcdGuBHf0
	iE7Z2Zug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFw6-0000000Brii-1nU1;
	Wed, 09 Dec 2026 11:34:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFw4-0000000Brho-1bGn
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:34:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F85061D20;
	Wed,  9 Dec 2026 11:34:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA311F00936;
	Wed,  9 Dec 2026 11:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816051;
	bh=oyagAdCUKK+bfnsKlOnQ059axaYvp7fiBNPGj5Aixf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mwjKvlRaOg5Q+AOVzCzhzPw3YxMqGWjY9feNhakgEp91G5n0BWhk7jSsenWB3CzQi
	 85S36rQEguZjcnAKIjvIkzt8h3JrgrKbMzwkHTV/saKXa3ozJ6YfPvTbJ+IcaUdmxT
	 pF0JBOqrs5W2y4wBLNHwS4Tz0pfgBG9M/5b7Dj1wLOeHqemC8e9fAKAHxu8tbP6EG7
	 8Y1oa5qnHoo3QWmRRrlgtU+5gVUBAgZKmNs2TM3hT502GbIkFjOuYnSrTHxEXV2eZo
	 zgeW9GT1DFKqzZEAgE9wFOKKgkgJPjNvtp4SPrKFJUqXi4avZ4vNZDaZAdtz/K3TV+
	 AYqtwdYpQ4vAw==
Message-ID: <sashiko-outbox-258592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/11] phy: qualcomm: qmp-combo: Fix error
 propagation in qmp_combo_dp_power_on()
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-11-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-11-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:34:10 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBwaHk6IHFjb20tcW1wLWNv
bWJvOiBlcnJvciByZXR1cm4gdW5kZXJmbG93cyBwaHktPnBvd2VyX2NvdW50CiAgaW4gZHBfY3Ry
bAotIFtIaWdoXSBwaHk6IHFjb20tcW1wLWNvbWJvOiBzd2FwcGVkIGluaXQgaGVscGVyIGluCiAg
cW1wX3Y0L3Y4X2NvbmZpZ3VyZV9kcF9waHkoKQotIFtMb3ddIHBoeTogcWNvbS1xbXAtY29tYm86
IEZpeGVzIHRyYWlsZXIgY2l0ZXMgcmVmYWN0b3IgM2FkZTNlZGU1N2EwMAotLQoKY29tbWl0IGEx
ZTNjNWRlNTRlYTc4YWViNzQyYjM1ZTdiZWQzZWYwYjExZGUyMDAKQXV0aG9yOiBOYWJpZ2UgQWFs
YSA8bmFiaWdlLmFhbGFAb3NzLnF1YWxjb21tLmNvbT4KCj4gcGh5OiBxdWFsY29tbTogcW1wLWNv
bWJvOiBGaXggZXJyb3IgcHJvcGFnYXRpb24gaW4gcW1wX2NvbWJvX2RwX3Bvd2VyX29uKCkKPgo+
IFRoZSBjb25maWd1cmVfZHBfcGh5KCkgY2FsbGJhY2sgY2FuIHJldHVybiBhbiBlcnJvciAoZS5n
LiAtRVRJTUVET1VUIG9uCj4gUExMIGxvY2sgZmFpbHVyZSksIGJ1dCBxbXBfY29tYm9fZHBfcG93
ZXJfb24oKSB3YXMgaWdub3JpbmcgdGhlIHJldHVybgo+IHZhbHVlIGFuZCBhbHdheXMgcmV0dXJu
aW5nIDAuCj4KPiBDYXB0dXJlIHRoZSByZXR1cm4gdmFsdWUsIHNraXAgc2V0dGluZyBkcF9wb3dl
cmVkX29uIG9uIGZhaWx1cmUsIGFuZAo+IHByb3BhZ2F0ZSB0aGUgZXJyb3IgdG8gdGhlIGNhbGxl
ci4KPgo+IEZpeGVzOiAzYWRlM2VkZTU3YTAwICgicGh5OiBxY29tLXFtcC1jb21ibzogc2VwYXJh
dGUgVVNCIGFuZCBEUCBwb3dlci1vbiBvcHMiKQo+IFNpZ25lZC1vZmYtYnk6IFJpdGVzaCBLdW1h
ciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFsY29tbS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTWFoYWRl
dmFuIFAgPG1haGFkZXZhbi5wQG9zcy5xdWFsY29tbS5jb20+Cj4gVGVzdGVkLWJ5OiBKZWZmIFJv
YWNoIDxqZWZmLnJvYWNoMEBnbWFpbC5jb20+ICMgSFAgT21uaUJvb2sgWCAxNiAoTWFodWEpCj4g
VGVzdGVkLWJ5OiBMdWtlIE1hY2tlbiA8bHVrZUBwaG9yZXgub3JnPgo+IFNpZ25lZC1vZmYtYnk6
IE5hYmlnZSBBYWxhIDxuYWJpZ2UuYWFsYUBvc3MucXVhbGNvbW0uY29tPgoKW1NldmVyaXR5OiBM
b3ddClNob3VsZCB0aGUgRml4ZXMgdGFnIGNpdGUgNTJlMDEzZDBiZmZhICgicGh5OiBxY29tLXFt
cDogQWRkIHN1cHBvcnQgZm9yIERQCmluIFVTQjMrRFAgY29tYm8gcGh5IikgaW5zdGVhZD8gIENv
bW1pdCAzYWRlM2VkZTU3YTAgKCJwaHk6IHFjb20tcW1wLWNvbWJvOgpzZXBhcmF0ZSBVU0IgYW5k
IERQIHBvd2VyLW9uIG9wcyIpIG9ubHkgc3BsaXQgcW1wX2NvbWJvX3Bvd2VyX29uKCksIHdoZXJl
CmNvbmZpZ3VyZV9kcF9waHkoKSdzIHJldHVybiB2YWx1ZSB3YXMgYWxyZWFkeSBpZ25vcmVkLCBh
bmQgdGhlIGN1cnJlbnQgdGFnCnVzZXMgYSAxMy1jaGFyYWN0ZXIgU0hBIGluc3RlYWQgb2YgMTIu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8u
YyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gaW5kZXggYzNl
YTVmNTVlOTQ0ZC4uMGZmZDdjYzc0ZTU4NyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFs
Y29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3Bo
eS1xY29tLXFtcC1jb21iby5jCgpbIC4uLiBdCgo+IEBAIC00NDMzLDEyICs0NDM0LDE0IEBAIHN0
YXRpYyBpbnQgcW1wX2NvbWJvX2RwX3Bvd2VyX29uKHN0cnVjdCBwaHkgKnBoeSkKPiAgCWNmZy0+
Y29uZmlndXJlX2RwX3R4KHFtcCk7Cj4gIAo+ICAJLyogQ29uZmlndXJlIGxpbmsgcmF0ZSwgc3dp
bmcsIGV0Yy4gKi8KPiAtCWNmZy0+Y29uZmlndXJlX2RwX3BoeShxbXApOwo+ICsJcmV0ID0gY2Zn
LT5jb25maWd1cmVfZHBfcGh5KHFtcCk7Cj4gKwlpZiAocmV0KSB7Cj4gKwkJZGV2X2VycihxbXAt
PmRldiwgIkRQIFBIWSBjb25maWd1cmF0aW9uIGZhaWxlZDogJWRcbiIsIHJldCk7Cj4gKwkJcmV0
dXJuIHJldDsKPiArCX0KPiAgCj4gIAlxbXAtPmRwX3Bvd2VyZWRfb24gPSB0cnVlOwoKW1NldmVy
aXR5OiBIaWdoXQpDYW4gcHJvcGFnYXRpbmcgZXJyb3JzIGhlcmUgdW5kZXJmbG93IHBoeS0+cG93
ZXJfY291bnQgaW4gdGhlIG1zbSBEUApkcml2ZXI/CgpXaGVuIHFtcF9jb21ib19kcF9wb3dlcl9v
bigpIGZhaWxzLCBwaHlfcG93ZXJfb24oKSBsZWF2ZXMgcGh5LT5wb3dlcl9jb3VudAphdCAwIGFu
ZCBkcm9wcyBpdHMgcnVudGltZSBQTSByZWZlcmVuY2UuICBJbiBkcF9jdHJsLmMsCm1zbV9kcF9j
dHJsX2VuYWJsZV9tYWlubGlua19jbG9ja3MoKSBpZ25vcmVzIHRoZSBlcnJvciwgYW5kCm1zbV9k
cF9jdHJsX2RlaW5pdGlhbGl6ZV9tYWlubGluaygpIHN0aWxsIGNhbGxzIHBoeV9wb3dlcl9vZmYo
KS4KCnBoeV9wb3dlcl9vZmYoKSB0aGVuIGRlY3JlbWVudHMgcGh5LT5wb3dlcl9jb3VudCB0byAt
MSB3aXRoIGFuIHVuYmFsYW5jZWQKcGh5X3BtX3J1bnRpbWVfcHV0KCkuICBCZWNhdXNlIHBoeV9w
b3dlcl9vbigpIG9ubHkgaW52b2tlcyBvcHMtPnBvd2VyX29uKCkKd2hlbiBwaHktPnBvd2VyX2Nv
dW50ID09IDAsIGFsbCBsYXRlciBwaHlfcG93ZXJfb24oKSBjYWxscyBza2lwCnFtcF9jb21ib19k
cF9wb3dlcl9vbigpLCBicmVha2luZyBEaXNwbGF5UG9ydCB1bnRpbCByZWJvb3QuCgpTaG91bGQg
ZHBfY3RybC5jIGNoZWNrIHRoZSByZXR1cm4gdmFsdWUgb2YgcGh5X3Bvd2VyX29uKCkgYmVmb3Jl
IG9yCmFsb25nc2lkZSB0aGlzIGNoYW5nZT8KCltTZXZlcml0eTogSGlnaF0KRG9lcyBwcm9wYWdh
dGluZyBjb25maWd1cmVfZHBfcGh5KCkgZXJyb3JzIG5vdyBicmVhayBHbHltdXIgdjggRFAgcG93
ZXItb24KZHVlIHRvIHRoZSBzd2FwcGVkIGhlbHBlciBpbiBjb21taXQgInBoeTogcXVhbGNvbW06
IHFtcC1jb21ibzogRXh0cmFjdApjb21tb24gRFAgUEhZIGluaXQgc2VxdWVuY2UiPwoKVGhhdCBw
YXRjaCBjaGFuZ2VkIHFtcF92NF9jb25maWd1cmVfZHBfcGh5KCkgdG8gY2FsbApxbXBfY29tYm9f
Y29uZmlndXJlX2RwX3BoeV9jb21tb24oKSB3aGlsZSBsZWF2aW5nCnFtcF92OF9jb25maWd1cmVf
ZHBfcGh5KCkgY2FsbGluZyBxbXBfdjQ1Nl9jb25maWd1cmVfZHBfcGh5KCkuCgpPbiBHbHltdXIg
djgsIHFtcF92NDU2X2NvbmZpZ3VyZV9kcF9waHkoKSBwb2xscyBCSVQoMSkgb2YKUVBIWV9EUF9Q
SFlfU1RBVFVTIGFuZCByZXR1cm5zIC1FVElNRURPVVQgYmVjYXVzZSB2OCB1c2VzIEJJVCgwKSwg
c28KcW1wX2NvbWJvX2RwX3Bvd2VyX29uKCkgbm93IGZhaWxzIGFuZCBza2lwcyBzZXR0aW5nIGRw
X3Bvd2VyZWRfb24uCgpDb252ZXJzZWx5LCB2NC92NS92NiBwbGF0Zm9ybXMgdXNpbmcgcW1wX3Y0
X2NvbmZpZ3VyZV9kcF9waHkoKSBieXBhc3MKcW1wX3Y0NTZfY29uZmlndXJlX2RwX3BoeSgpLCBz
a2lwcGluZyB0aGUgUVNFUkRFU19EUF9QSFlfQ0ZHIHdyaXRlIGFuZApRUEhZX0RQX1BIWV9TVEFU
VVMgcG9sbHMgYmVmb3JlIFRYIGNvbmZpZ3VyYXRpb24uCgotLSAKU2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA5LWdseW11ci1waHktdjMt
djctMC1mNGZiZGU4NzU1YTBAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTExCgotLSAKbGludXgtcGh5
IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
