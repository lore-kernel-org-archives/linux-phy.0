Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2299606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NJXNUO1E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBuuwoX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jDYeAiMP3EGqX+F9YsfsRzTCrFoexct7fbFVE+N02bo=; b=NJXNUO1Ei6DfVN3zmrHRWW9Tka
	xumKmfqVOqTyHp39MlgHvPNrTU+pZ7vO32+XYr667aHHYqHe8g4UHp0f+8f2nRH40157FJJ6kNR33
	1SXDqPxcN5ClKtkGdI4dJeB60vGCetcqeNcLGbWkwp49zbf25EfTI6ihG5GvoDkYiBoS8EYIay5hW
	9Wde3pJr4nKGptwT3tJZhz+y/nN+eKQQKVxwF9Dj7LKEoHQsoXvYT53xSdXjtkATA4lWFalAfyLun
	ADsPbyEK7MaxhCiph+TVoR+bM9kvCNi945oQV73k11362hLlQ58d3UnFgjglbE4lbxGP55h2wP46h
	VqnD7YvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfIk-0000000Eo79-26KG;
	Thu, 24 Dec 2026 09:39:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfIj-0000000Eo6p-0PzK
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:39:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3534161130;
	Thu, 24 Dec 2026 09:39:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9276E1F000D9;
	Thu, 24 Dec 2026 09:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105195;
	bh=uqA+6rei56kpugzik2dln5gMNSlGLX+kFvBcZeVR6oc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBuuwoX1ghwbKt3UYE/KCncMVc/WDgmnGBjDr6+W4S+Tm2n26uZoqZH5buBQiXFT8
	 p7kHp1TyWDMj+0Z1nY1ke1HbW0AI80+tBY3J6fCobNOZQJ2WIO80t4vUcxhbXCSFk1
	 sSsgzHofuR9isdCgtlBtE4wQpVFdh5TBntg6EO4lWttHiC6Pt7cXsx5/bmFEvQ365J
	 qEV0rGYr/oMtQuYtXtwQ9p8zqxF7k1FNPlaM5r5y1UW2UMoUFDcrBeXgWtDgF2RR+k
	 ewAbyxtFcnc1G/LsOGjTqUIIaQmb0TTn3e/9PqvPX6BSFJwpLOmd3zSNfK7PBpbxX+
	 NdC2BbPRVzH2A==
Message-ID: <sashiko-outbox-287145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:39:55 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiByb2NrY2hpcC1z
YW1zdW5nLWRjcGh5OiBQTExfQ09OMyBhbmQgU1NDR19FTiBub3QgY2xlYXJlZAogIGJlbG93IDIu
NSBHYnBzCi0tCgpjb21taXQgMDEyMGI2OTI4M2FmYzkwYzBiMzgwZDliMDQ1OTE2ZTA3Y2E1MjFj
OApBdXRob3I6IEphc29uIFlhbmcgPGphc29uOTgxNjZAZ21haWwuY29tPgoKcGh5OiByb2NrY2hp
cC1zYW1zdW5nLWRjcGh5OiBBbHdheXMgd3JpdGUgdGhlIHJhdGUtZGVwZW5kZW50IHJlZ2lzdGVy
cwoKVGhpcyBjb21taXQgdXBkYXRlcyB0aGUgTUlQSSBELVBIWSBjbG9jayBhbmQgZGF0YSBsYW5l
IHRpbWluZyBpbml0IGZ1bmN0aW9ucwp0byBleHBsaWNpdGx5IHdyaXRlIHplcm8gdG8gRFBIWV9N
Q19BTkFfQ09OMSwgdGhlIGRhdGEgbGFuZSBBTkFfQ09OMQpyZWdpc3RlcnMsIGFuZCBEUEhZX01D
X0RFU0tFV19DT04wIGJlbG93IHRoZWlyIHJhdGUgdGhyZXNob2xkcyBpbnN0ZWFkIG9mCnJlbHlp
bmcgb24gdGhlIEFQQiByZXNldC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3JvY2tjaGlw
L3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRjcGh5LmMgYi9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHkt
cm9ja2NoaXAtc2Ftc3VuZy1kY3BoeS5jCj4gaW5kZXggY2UxYmM2MjQ5N2M1MC4uN2EwMDlkODdh
NjY1NiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc2Ft
c3VuZy1kY3BoeS5jCj4gKysrIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNh
bXN1bmctZGNwaHkuYwo+IEBAIC0xMjI4LDcgKzEyMjgsMTAgQEAgc2Ftc3VuZ19taXBpX2RwaHlf
Y2xrX2xhbmVfdGltaW5nX2luaXQoc3RydWN0IHNhbXN1bmdfbWlwaV9kY3BoeSAqc2Ftc3VuZykK
PiAgCXJlZ21hcF93cml0ZShzYW1zdW5nLT5yZWdtYXAsIERQSFlfTUNfQU5BX0NPTjAsIHZhbCk7
Cj4gIAo+ICAJaWYgKGxhbmVfaHNfcmF0ZSA+PSA0NTAwKQo+IC0JCXJlZ21hcF93cml0ZShzYW1z
dW5nLT5yZWdtYXAsIERQSFlfTUNfQU5BX0NPTjEsIDB4MDAwMSk7Cj4gKwkJdmFsID0gMHgwMDAx
Owo+ICsJZWxzZQo+ICsJCXZhbCA9IDA7Cj4gKwlyZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFw
LCBEUEhZX01DX0FOQV9DT04xLCB2YWwpOwo+ICAKPiAgCXZhbCA9IDA7Cj4gIAkvKgo+IEBAIC0x
MjU5LDcgKzEyNjIsMTAgQEAgc2Ftc3VuZ19taXBpX2RwaHlfY2xrX2xhbmVfdGltaW5nX2luaXQo
c3RydWN0IHNhbXN1bmdfbWlwaV9kY3BoeSAqc2Ftc3VuZykKPiAgCSAqIHVuZGVyIDEuNUdicHMg
b3IgZXF1YWwgdG8gMS41R2Jwcy4KPiAgCSAqLwo+ICAJaWYgKGxhbmVfaHNfcmF0ZSA+IDE1MDAp
Cj4gLQkJcmVnbWFwX3dyaXRlKHNhbXN1bmctPnJlZ21hcCwgRFBIWV9NQ19ERVNLRVdfQ09OMCwg
MHg5Y2IxKTsKPiArCQl2YWwgPSAweDljYjE7Cj4gKwllbHNlCj4gKwkJdmFsID0gMDsKPiArCXJl
Z21hcF93cml0ZShzYW1zdW5nLT5yZWdtYXAsIERQSFlfTUNfREVTS0VXX0NPTjAsIHZhbCk7Cj4g
IH0KPiAgCj4gIHN0YXRpYyB2b2lkCj4gQEAgLTEyODQsMTIgKzEyOTAsMTQgQEAgc2Ftc3VuZ19t
aXBpX2RwaHlfZGF0YV9sYW5lX3RpbWluZ19pbml0KHN0cnVjdCBzYW1zdW5nX21pcGlfZGNwaHkg
KnNhbXN1bmcpCj4gIAlyZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFwLCBDT01CT19NRDJfQU5B
X0NPTjAsIHZhbCk7Cj4gIAlyZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFwLCBEUEhZX01EM19B
TkFfQ09OMCwgdmFsKTsKPiAgCj4gLQlpZiAobGFuZV9oc19yYXRlID49IDQ1MDApIHsKPiAtCQly
ZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFwLCBDT01CT19NRDBfQU5BX0NPTjEsIDB4MDAwMSk7
Cj4gLQkJcmVnbWFwX3dyaXRlKHNhbXN1bmctPnJlZ21hcCwgQ09NQk9fTUQxX0FOQV9DT04xLCAw
eDAwMDEpOwo+IC0JCXJlZ21hcF93cml0ZShzYW1zdW5nLT5yZWdtYXAsIENPTUJPX01EMl9BTkFf
Q09OMSwgMHgwMDAxKTsKPiAtCQlyZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFwLCBEUEhZX01E
M19BTkFfQ09OMSwgMHgwMDAxKTsKPiAtCX0KPiArCWlmIChsYW5lX2hzX3JhdGUgPj0gNDUwMCkK
PiArCQl2YWwgPSAweDAwMDE7Cj4gKwllbHNlCj4gKwkJdmFsID0gMDsKPiArCXJlZ21hcF93cml0
ZShzYW1zdW5nLT5yZWdtYXAsIENPTUJPX01EMF9BTkFfQ09OMSwgdmFsKTsKPiArCXJlZ21hcF93
cml0ZShzYW1zdW5nLT5yZWdtYXAsIENPTUJPX01EMV9BTkFfQ09OMSwgdmFsKTsKPiArCXJlZ21h
cF93cml0ZShzYW1zdW5nLT5yZWdtYXAsIENPTUJPX01EMl9BTkFfQ09OMSwgdmFsKTsKPiArCXJl
Z21hcF93cml0ZShzYW1zdW5nLT5yZWdtYXAsIERQSFlfTUQzX0FOQV9DT04xLCB2YWwpOwo+ICAK
PiAgCXZhbCA9IDA7Cj4gIAkvKgoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBzYW1zdW5nX21p
cGlfZGNwaHlfcGxsX2NvbmZpZ3VyZSgpIGFsc28gY2xlYXIgUExMX0NPTjMgYW5kIFNTQ0dfRU4g
aW4KUExMX0NPTjQgd2hlbiBzcHJlYWQtc3BlY3RydW0gY2xvY2tpbmcgaXMgZGlzYWJsZWQ/Cgpz
YW1zdW5nX21pcGlfZHBoeV9wb3dlcl9vbigpIGNhbGxzIHNhbXN1bmdfbWlwaV9kY3BoeV9wbGxf
Y29uZmlndXJlKCkgcmlnaHQKYmVmb3JlIHRoZSBsYW5lIHRpbWluZyBpbml0IGZ1bmN0aW9ucywg
YW5kIGl0IG9ubHkgd3JpdGVzIHRob3NlIHJlZ2lzdGVycwp3aGVuIHNhbXN1bmctPnBsbC5zc2Nf
ZW4gaXMgc2V0OgoKZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctZGNw
aHkuYzpzYW1zdW5nX21pcGlfZGNwaHlfcGxsX2NvbmZpZ3VyZSgpIHsKCS4uLgoJaWYgKHNhbXN1
bmctPnBsbC5zc2NfZW4pIHsKCQlyZWdtYXBfd3JpdGUoc2Ftc3VuZy0+cmVnbWFwLCBQTExfQ09O
MywKCQkJICAgICBNUlIoc2Ftc3VuZy0+cGxsLm1ycikgfCBNRlIoc2Ftc3VuZy0+cGxsLm1mcikp
OwoJCXJlZ21hcF91cGRhdGVfYml0cyhzYW1zdW5nLT5yZWdtYXAsIFBMTF9DT040LCBTU0NHX0VO
LCBTU0NHX0VOKTsKCX0KCS4uLgp9CgpPbmNlIHRoZSBBUEIgcmVzZXQgbW92ZXMgdG8gcnVudGlt
ZSByZXN1bWUsIHN3aXRjaGluZyBhbiBSSzM1ODggdHJhbnNtaXR0ZXIKZnJvbSBhYm92ZSAyLjUg
R2JwcyBkb3duIHRvIDIuNSBHYnBzIG9yIGxvd2VyIHdoaWxlIHJ1bnRpbWUgUE0gc3RheXMgYWN0
aXZlCihzdWNoIGFzIGluIGR3X21pcGlfZHNpMl9waHlfcG93ZXJfb24oKSkgbGVhdmVzIFNTQ0df
RU4gbGF0Y2hlZCBpbiBQTExfQ09ONAp3aXRoIHN0YWxlIFBMTF9DT04zIHZhbHVlcywgcmlza2lu
ZyB1bmludGVuZGVkIFNTQyBvciBEU0kgbGluayBpbnN0YWJpbGl0eS4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjQtZGNwaHkt
cngtdjEtdjEwLTAtY2JlYzIzODQ2NGU4QGdtYWlsLmNvbT9wYXJ0PTQKCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
