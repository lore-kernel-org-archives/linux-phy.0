Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00020606A33D
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vErg4bbQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC31KYJv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5nIEb/oiN35MbMw4lxBMfO5NiolldnPqTV/xH3+FZkY=; b=vErg4bbQBaf79i+WPNvYrXeXps
	PUuEJctcuPI8foBFNJSHgZv/ogOrTFG2nE/N4ufz3mR0IrZiernYq7VxXKKy3CKnH74ZrJP6OJ8IU
	gg+Tu6pR+I3w15RUQVTfvjsQWzeKFWHbROKDgob3SF+00asl19u/snb68iJQQ56dHO/4lc6wJNfsi
	pmDckh1TBgkM0sLxnGJYWJ4fd5P9MpW6SrxyGfEYsiYRR+GTaWyaRGg4XQ6B+yLaTX06pdnOBjG+G
	+4r2f14xBUc6DmpVRfve4C016fWYDpZ2M5DyOqdvJnvo9MJRuPr16XB/nZsqvmWLuLQtZmy3YOSih
	4mvfs00w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Lg-0000000BSZK-31qA;
	Tue, 22 Dec 2026 20:20:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Lf-0000000BSZ8-2dQ7
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:20:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F3AD61F60;
	Tue, 22 Dec 2026 20:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5F81F000E4;
	Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970838;
	bh=whHWcRyMIcGCOY0+hzRvYlekoPliiJhEYAVb/F6YNDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BC31KYJveXpKcq4/zaL7VoZGa3B0wF9aMIKoXdGYHZhWSZv3L+pfHv7ucAZXBwMN5
	 wpq9K5c+hav8X6PQgDi779PKvuoBqrnAIRLXP9jjvrld8EsS/TZT9qwCCOFTpe0ivO
	 nfy8XLEcs7I4OjaXwU8U9W+c1Ca7uZ+HiBY2jZNCGm6gkHm5mHz+drF+FWEdC1vkxc
	 FxaRbbN7Ox2z8K+K9jvKVUcQ6hcFkhk21MrsUUWUv5+lljBuKiOGgsXvjIEOinjIcu
	 aN2n+I/QxJVnwV+fNomNidxDbpyrqIjcIJhtRO3Cgw3p+88sThMs83xhYtZ0N3YjAh
	 LMm9gFZzW43Qg==
Message-ID: <sashiko-outbox-284920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
 <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:20:38 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBwaHktZ29vZ2xl
LXVzYjogcHJvYmUtZmFpbHVyZSBVQUYvTU1JTyByYWNlIHZpYQogIHR5cGVjX3N3aXRjaF9yZWdp
c3RlcigpCi0tCgpjb21taXQgNTBkNmY0OWJiOTQ4ZjJmYzlkMGFkODEyNzNiNjgyYzc5MjFiMGJi
ZApBdXRob3I6IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+CgpwaHk6
IHBoeS1nb29nbGUtdXNiOiBmaXggcnVudGltZSBQTSBlbmFibGUgb3JkZXIKClRoaXMgY29tbWl0
IG1vdmVzIGNsb2NrL3Jlc2V0IHBhcnNpbmcgYW5kIHJ1bnRpbWUgUE0gYWN0aXZhdGlvbiBhaGVh
ZCBvZgpkZXZtX3BoeV9jcmVhdGUoKSBpbiBnb29nbGVfdXNiX3BoeV9wcm9iZSgpIHNvIHRoZSBj
aGlsZCBQSFlzIGluaGVyaXQgcnVudGltZQpQTSBmcm9tIHRoZSBwYXJlbnQgYW5kIGdwaHktPmRl
diBzdGFydHMgYWN0aXZlLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcGh5LWdvb2dsZS11
c2IuYyBiL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMKPiBpbmRleCAxMDIzODJhOWJkMTM0
Li5jMjhkNmYwODA4NDBkIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNi
LmMKPiArKysgYi9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCj4gQEAgLTU4Nyw2ICs1ODcs
MTkgQEAgc3RhdGljIGludCBnb29nbGVfdXNiX3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2
aWNlICpwZGV2KQo+ICAJaWYgKCFncGh5LT5pbnN0cykKPiAgCQlyZXR1cm4gLUVOT01FTTsKPiAg
Cj4gKwlyZXQgPSBnb29nbGVfdXNiX3BoeV9wYXJzZV9jbG9ja3MoZ3BoeSk7Cj4gKwlpZiAocmV0
KQo+ICsJCXJldHVybiByZXQ7Cj4gKwo+ICsJcmV0ID0gZ29vZ2xlX3VzYl9waHlfcGFyc2VfcmVz
ZXRzKGdwaHkpOwo+ICsJaWYgKHJldCkKPiArCQlyZXR1cm4gcmV0Owo+ICsKPiArCWd1YXJkKHBt
X3J1bnRpbWVfbm9yZXN1bWUpKGRldik7Cj4gKwlyZXQgPSBkZXZtX3BtX3J1bnRpbWVfc2V0X2Fj
dGl2ZV9lbmFibGVkKGRldik7Cj4gKwlpZiAocmV0KQo+ICsJCXJldHVybiByZXQ7CgpbU2V2ZXJp
dHk6IE1lZGl1bV0KQ2FuIGFjdGl2YXRpbmcgcnVudGltZSBQTSBoZXJlIG9wZW4gYSB1c2UtYWZ0
ZXItZnJlZSBvbiBncGh5IGFuZCBhbiB1bm1hcHBlZApNTUlPIGFjY2VzcyBpZiBnb29nbGVfdXNi
X3BoeV9wcm9iZSgpIGZhaWxzIGFmdGVyIHR5cGVjX3N3aXRjaF9yZWdpc3RlcigpPwoKV2l0aCBm
d19kZXZsaW5rPW9mZiBvciBmd19kZXZsaW5rPXBlcm1pc3NpdmUsIGEgY29uY3VycmVudGx5IHBy
b2JpbmcgVHlwZS1DCmNvbnN1bWVyIGNhbiBsb29rIHVwIHRoZSBzd2l0Y2ggcmlnaHQgYWZ0ZXIg
dHlwZWNfc3dpdGNoX3JlZ2lzdGVyKCkgYW5kIGNhbGwKZ29vZ2xlX3VzYl9zZXRfb3JpZW50YXRp
b24oKS4gIEJlY2F1c2UgZ3BoeS0+ZGV2IGlzIG5vdyBhbHJlYWR5IFJQTV9BQ1RJVkUsCnBtX3J1
bnRpbWVfZ2V0X2lmX2FjdGl2ZSgpIHN1Y2NlZWRzIGFuZCB0aGUgY2FsbGJhY2sgZW50ZXJzIHNl
dF92YnVzX3ZhbGlkKCkuCgpDUFUwICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBDUFUx
Cmdvb2dsZV91c2JfcGh5X3Byb2JlKCkKICBkZXZtX3BtX3J1bnRpbWVfc2V0X2FjdGl2ZV9lbmFi
bGVkKCkKICB0eXBlY19zd2l0Y2hfcmVnaXN0ZXIoKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBmd25vZGVfdHlwZWNfc3dpdGNoX2dldCgpCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHR5cGVjX3N3aXRjaF9zZXQoKQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGdvb2dsZV91c2Jfc2V0X29yaWVudGF0aW9uKCkKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBtX3J1bnRpbWVfZ2V0X2lmX2FjdGl2ZSgpIC0+
IDEKICBkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3RlcigpCiAgICAtPiAtRU5PTUVNCiAgZGV2
cmVzX3JlbGVhc2VfYWxsKCkKICAgIHR5cGVjX3N3aXRjaF91bnJlZ2lzdGVyKCkKICAgIGlvdW5t
YXAodXNiZHBfdG9wX2Jhc2UpCiAgICBrZnJlZShncGh5KQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgc2V0X3ZidXNfdmFsaWQoZ3BoeSkKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgPC0tIHVzZS1hZnRlci1mcmVlIC8gYmFkIE1NSU8KCnR5
cGVjX3N3aXRjaF91bnJlZ2lzdGVyKCkgY2FsbHMgZGV2aWNlX3VucmVnaXN0ZXIoKSB3aXRob3V0
IHdhaXRpbmcgZm9yCmV4aXN0aW5nIHN3aXRjaCBob2xkZXJzIG9yIGluLWZsaWdodCBjYWxsYmFj
a3MsIHNvIGEgZmFpbHVyZSBpbgpkZXZtX2FkZF9hY3Rpb25fb3JfcmVzZXQoKSBvciBkZXZtX29m
X3BoeV9wcm92aWRlcl9yZWdpc3RlcigpIHVubWFwcwp1c2JkcF90b3BfYmFzZSBhbmQgZnJlZXMg
Z3BoeSB3aGlsZSBnb29nbGVfdXNiX3NldF9vcmllbnRhdGlvbigpIGlzIHJ1bm5pbmcuCgpBIHN1
YnNlcXVlbnQgdHlwZWNfc3dpdGNoX3B1dCgpIGJ5IHRoYXQgY29uc3VtZXIgY2FuIGFsc28gZGVy
ZWZlcmVuY2UgYSBOVUxMCnBhcmVudCBkcml2ZXIgcG9pbnRlciBhZnRlciBwcm9iZSBmYWlsdXJl
IGNsZWFycyBkZXYtPmRyaXZlci4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItbGdhLXVzYnBoeS1ycG0tdjEtMC1lOTRmMWVh
ODE3ZDVAbGluYXJvLm9yZz9wYXJ0PTMKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4
LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
