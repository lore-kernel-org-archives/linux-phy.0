Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1384C606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zP/H/bAP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3OrL8Yc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NHo5yYUnqM+FjOi2+RLpAB+HtM3Xoh19Mg1+Sc5Xa5U=; b=zP/H/bAPrrjwqcTqynhdga4m1f
	GJS0nxq5a/EnRkAT9tPAtW/vR1D54WNLSyolwLn7sKzs4rTgJrZGAGcTCOD+GXGtXGx1yR2HakmS8
	GRkkNnNnw+S/H179zPzPwUHa4HOi/WJtiupMPfSXnk+CwIi3i+Cn5vmwD0jQsq5RMRif5x5Lgejoa
	E2RzpKhNUa4ADvuyvYoCB9+RyjY444JKyj7hegxekgqsKoHMSBmnc3QeUXhZQZvp0oN1WBL0CwedU
	TsCqT8HrpbHadiYnL9OZeNyGIx1SRM9WTO64F8FpehUkAJR88W+qzRUQESeapVB2pK/aWU+B7TQAO
	VP0+EUFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEpm-0000000BY42-3MyO;
	Wed, 09 Dec 2026 10:23:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEpl-0000000BY3j-32T8
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:23:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CCB543839;
	Wed,  9 Dec 2026 10:23:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F121F0092B;
	Wed,  9 Dec 2026 10:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811817;
	bh=Ff35HFZwMLxZ+1p7quc/d8kuYgnv+lwsqsgkHacEq6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X3OrL8YcerwRgrvv2O9gH1ok3YDSFdbe+qUJd3jXQYv5llInNI9GRg3RKxSXqj0/R
	 xw2iuU5njyCkpc/fwcV/NN2NK5u1tJ2RFWAduomDpFJQ/8RkC4nIBTVFKMXRol2hNS
	 IL0Pj8KaO/ItHdI8dRXfb/xIYAYqm8MUKukMszVnbpxDUgi8b2yKRPmKMXLXCbM0vS
	 IhUQvYev3Cw+ALVpVjvwaXOKcGtvKmoDXtCv09rt00rhzWc1ockHw6GSYF0RrRqnQ7
	 WZj2LN7IrCFc1ehlomPovScMsJWfp7Q2BuUqGPouP6x5SDTW5/K593GpfkWdDQJBwQ
	 +Fn37zIBhRnjA==
Message-ID: <sashiko-outbox-258503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/11] phy: qualcomm: qmp-combo: Add v8 PCS-level
 drive level tables for Glymur
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-6-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-6-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:23:36 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXFtcC1jb21i
bzogZHVwbGljYXRlIHN3aW5nIHRhYmxlcyBhbmQgcmVkdW5kYW50CiAgbG5fZHJ2X2x2bCBmaWVs
ZHMKLS0KCmNvbW1pdCAzODAzN2ZkYTQ4OTU1ZTRiNTBjMmU4MTYxNjkzOTkxMTI5NDIwMzQ5CkF1
dGhvcjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTog
cXVhbGNvbW06IHFtcC1jb21ibzogQWRkIHY4IFBDUy1sZXZlbCBkcml2ZSBsZXZlbCB0YWJsZXMg
Zm9yIEdseW11cgoKVGhpcyBjb21taXQgYWRkcyB2OCBQQ1MtbGV2ZWwgZHJpdmUgbGV2ZWwgdGFi
bGVzIGFuZCBhbiB1cGRhdGVkIEhCUi9SQlIKcHJlLWVtcGhhc2lzIHRhYmxlIGZvciBHbHltdXIs
IGludHJvZHVjZXMgbG5fZHJ2X2x2bF9oYnJfcmJyIGFuZApsbl9kcnZfbHZsX2hicjNfaGJyMiBm
aWVsZHMgaW4gc3RydWN0IHFtcF9waHlfY2ZnLCBhbmQgd2lyZXMgdGhlbSBpbnRvCmdseW11cl91
c2IzZHBwaHlfY2ZnLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFj
b20tcW1wLWNvbWJvLmMgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8u
Ywo+IGluZGV4IDU2YzVhNzAyMmJjMDEuLjJlMTA5YjU5ZjAwOTQgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiArKysgYi9kcml2ZXJzL3Bo
eS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+IEBAIC0yNDgxLDYgKzI0ODEsMjcgQEAg
c3RhdGljIGNvbnN0IHU4IHFtcF9kcF92Nl9wcmVfZW1waGFzaXNfaGJyX3Jicls0XVs0XSA9IHsK
PiAgCXsgMHgyMiwgMHhmZiwgMHhmZiwgMHhmZiB9Cj4gIH07Cj4gIAo+ICtzdGF0aWMgY29uc3Qg
dTggcW1wX2RwX3Y4X2xuX2Rydl9sdmxfaGJyM19oYnIyWzRdWzRdID0gewo+ICsJeyAweDAyLCAw
eDEyLCAweDE2LCAweDFhIH0sCj4gKwl7IDB4MDksIDB4MTksIDB4MWYsIDB4ZmYgfSwKPiArCXsg
MHgxMCwgMHgxZiwgMHhmZiwgMHhmZiB9LAo+ICsJeyAweDFmLCAweGZmLCAweGZmLCAweGZmIH0K
PiArfTsKPiArCj4gK3N0YXRpYyBjb25zdCB1OCBxbXBfZHBfdjhfbG5fZHJ2X2x2bF9oYnJfcmJy
WzRdWzRdID0gewo+ICsJeyAweDA3LCAweDBmLCAweDE2LCAweDFmIH0sCj4gKwl7IDB4MTEsIDB4
MWUsIDB4MWYsIDB4ZmYgfSwKPiArCXsgMHgxNiwgMHgxZiwgMHhmZiwgMHhmZiB9LAo+ICsJeyAw
eDFmLCAweGZmLCAweGZmLCAweGZmIH0KPiArfTsKClsgLi4uIF0KCj4gQEAgLTI1NjksNiArMjU5
MCwxMCBAQCBzdHJ1Y3QgcW1wX3BoeV9jZmcgewo+ICAJY29uc3QgdTggKCpwcmVfZW1waGFzaXNf
aGJyX3JicilbNF1bNF07Cj4gIAljb25zdCB1OCAoKnByZV9lbXBoYXNpc19oYnIzX2hicjIpWzRd
WzRdOwo+ICAKPiArCS8qIFBDUy1sZXZlbCBkcml2ZSBsZXZlbCB0YWJsZXMgKHY4IC8gR2x5bXVy
KSAqLwo+ICsJY29uc3QgdTggKCpsbl9kcnZfbHZsX2hicl9yYnIpWzRdWzRdOwo+ICsJY29uc3Qg
dTggKCpsbl9kcnZfbHZsX2hicjNfaGJyMilbNF1bNF07Cj4gKwoKW1NldmVyaXR5OiBMb3ddCkFz
IHJlcG9ydGVkIGJ5IEtvbnJhZCBEeWJjaW8gb24gdjUgWzFdLCBjYW4gdGhpcyByZXVzZSB0aGUg
ZXhpc3RpbmcKc3dpbmdfaGJyX3JiciBhbmQgc3dpbmdfaGJyM19oYnIyIGZpZWxkcyBpbnN0ZWFk
IG9mIGFkZGluZyB0d28gbmV3IHRhYmxlcwphbmQgdHdvIEdseW11ci1vbmx5IHBvaW50ZXJzIHRv
IHN0cnVjdCBxbXBfcGh5X2NmZz8KCnFtcF9kcF92OF9sbl9kcnZfbHZsX2hicjNfaGJyMiBpcyBi
eXRlLWZvci1ieXRlIGlkZW50aWNhbCB0bwpxbXBfZHBfdjNfdm9sdGFnZV9zd2luZ19oYnIzX2hi
cjIsIGFuZCBldmVyeSB2YWxpZCBlbnRyeSBpbiBib3RoIG5ldwp0YWJsZXMgZXF1YWxzIHRoZSBj
b3JyZXNwb25kaW5nIGVudHJ5IGluIHFtcF9kcF92Nl92b2x0YWdlX3N3aW5nX2hicl9yYnIKb3Ig
cW1wX2RwX3Y1X3ZvbHRhZ2Vfc3dpbmdfaGJyM19oYnIyIG1hc2tlZCB3aXRoCkRQX1BIWV9UWG5f
VFhfRFJWX0xWTF9NQVNLICgweDFmKS4KCnFtcF9jb21ib19jb25maWd1cmVfZHBfc3dpbmcoKSBh
bHJlYWR5IHNldHMgRFBfUEhZX1RYbl9UWF9EUlZfTFZMX01VWF9FTgp1bmNvbmRpdGlvbmFsbHkg
d2hlbiByZWFkaW5nIHN3aW5nX2hicl9yYnIgYW5kIHN3aW5nX2hicjNfaGJyMiwgc28KcW1wX3Y4
X2NvbmZpZ3VyZV9kcF9jbG9ja3MoKSBjb3VsZCByZXVzZSB0aG9zZSBleGlzdGluZyBmaWVsZHMg
ZGlyZWN0bHkKYnkgbWFza2luZyB3aXRoIERQX1BIWV9UWG5fVFhfRFJWX0xWTF9NQVNLLgoKWzFd
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMDg1MDNiZTQtZDQwZi00NWIyLTlmNzgtMjdmNDkx
MjU5MDljQG9zcy5xdWFsY29tbS5jb20KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDktZ2x5bXVyLXBoeS12My12Ny0wLWY0ZmJk
ZTg3NTVhMEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
