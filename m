Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57165606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MweCFU7L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SU74pRFA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DzNdMGWMwydYbs+mCVtMEkZaKRaHm88n39ZDfjty8hA=; b=MweCFU7LnuwzrEkcjh+cGK9ubi
	Wo6FS6WgFbD/ZNhfk16rMGxSd8sU+XBLT/bWJTo/fPz1MnK1XzGeTyF7Uyg5QZcDqj9Vx2586AD9z
	1ELvVEFKpOzkc10snRVQc7MqpkncviGo/Q5s1HNE1uyJnwBsc0TMW5WXZCrrriStPg1u8a7B05lPR
	A/H009qIyNDOE0kUfjiIJzWOInV2ZIsbjAUgcqgvYV7X/vWvKjgclGloIN+9gekxRFhBLPv2BpOxr
	eakfTaax9wKnnvOdOX1CJihliTiLlvewCkI5s8dbqho9xSOFy0UEKiJagUH4F0371Uxvr4sYvt/bv
	cJ00p1dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5SY-0000000Ftgi-2NpD;
	Thu, 17 Dec 2026 06:59:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5SX-0000000FtgK-0lr5
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:59:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4DC3060F97;
	Thu, 17 Dec 2026 06:59:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAABD1F00936;
	Thu, 17 Dec 2026 06:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490764;
	bh=jxHCAMHYNL0sq+Wfk7rYuOn5TpeQ7CCnfnR9gz7CvOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SU74pRFA/NIK7HEQZJRk8DI1aTItB1a5hyIG4ff6eREF1EVYDSFPQ78CzCltGmFGt
	 1OdE8OSCD7Ik/21OjuWdo8GXwOyH2QLNQucp5l2UjNhq/6pp3M8r3v2Xea6mtA2V04
	 LR7pS7EbQiDxeGjQlx715li7B8qzWnKAiOJqMsqYmNE7XUf2asJ/BQ6otGfwlDzEUk
	 bFf1YBdv/3mXUFsu+WO3mT8zvD66Ezo59lfoIMv1zRqs9oYQ5tg4nAeR+xU4CCNZbZ
	 BEqzT+ZOH8MdDlziq/JuFcs3ZBfkEYzks/Z6G8t7/0VYN3HiqjQ6mGUXuZtGhzy380
	 CUlqFX3i0yMOQ==
Message-ID: <sashiko-outbox-274643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v8-10-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-10-404b959b4d03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:59:23 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBwaHk6IHFjb20tcW1wLWNv
bWJvOiBzd2FwcGVkIHY0NTYvY29tbW9uIGNhbGxzIGluCiAgY29uZmlndXJlX2RwX3BoeSgpCi0g
W0xvd10gcGh5OiBxY29tLXFtcC1jb21ibzogY29tbWl0IG1lc3NhZ2UgaW52ZXJ0cyBQRF9DVEwg
bGFuZSBiaXQKICBwb2xhcml0eQotLQoKY29tbWl0IDRlYTBlZGFlNmIzOWNiYzIxZTcyYTg3NWVj
M2ZmZDEyMjEwNTlkYjYKQXV0aG9yOiBSaXRlc2ggS3VtYXIgPHJpdGVzaC5rdW1hckBvc3MucXVh
bGNvbW0uY29tPgoKcGh5OiBxdWFsY29tbTogcW1wLWNvbWJvOiBGaXggR2x5bXVyIHY4IERQIFBI
WSBpbml0IGFuZCBjb25maWd1cmUgc2VxdWVuY2VzCgpUaGlzIGNvbW1pdCB1cGRhdGVzIHFtcF92
OF9kcF9hdXhfaW5pdCgpIGFuZCBxbXBfdjhfY29uZmlndXJlX2RwX3BoeSgpCndpdGggcmV2aXNl
ZCByZWdpc3RlciBwcm9ncmFtbWluZyBhbmQgc3RhdHVzIHBvbGxpbmcgZm9yIHRoZSBHbHltdXIg
djgKRGlzcGxheVBvcnQgUEhZLgoKPiAtIFJlcGxhY2UgUFNSX1BXUkROIHdpdGggTEFORV8wXzFf
UFdSRE4gYW5kIExBTkVfMl8zX1BXUkROIGluIFBEX0NUTAo+ICAgdG8gY29ycmVjdGx5IHBvd2Vy
IGRvd24gdGhlIGRhdGEgbGFuZXMKCltTZXZlcml0eTogTG93XQpJcyB0aGUgcG9sYXJpdHkgaGVy
ZSBiYWNrd2FyZHM/ICBUaGUgUFdSRE4gYml0cyBpbiBRU0VSREVTX0RQX1BIWV9QRF9DVEwKYXJl
IGFjdGl2ZS1sb3cgKGFzIHNlZW4gaW4gcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9tb2RlKCkgYW5k
CnFtcF9jb21ib19kcF9wb3dlcl9vZmYoKSksIHNvIHNldHRpbmcgTEFORV8wXzFfUFdSRE4gYW5k
IExBTkVfMl8zX1BXUkROCnBvd2VycyB1cCB0aGUgZGF0YSBsYW5lcyByYXRoZXIgdGhhbiBwb3dl
cmluZyB0aGVtIGRvd24uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHkt
cWNvbS1xbXAtY29tYm8uYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21i
by5jCj4gaW5kZXggMmM1Yzk0YTFiNTRjMy4uOTFiMjI0MmIxNTkwNyAxMDA2NDQKPiAtLS0gYS9k
cml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+ICsrKyBiL2RyaXZlcnMv
cGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCgpbIC4uLiBdCgo+IEBAIC00MTUxLDM5
ICs0MTU0LDUyIEBAIHN0YXRpYyBpbnQgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHkoc3RydWN0IHFt
cF9jb21ibyAqcW1wKQoKWyAuLi4gXQoKPiAtCWlmIChyZWFkbF9wb2xsX3RpbWVvdXQocW1wLT5k
cF9kcF9waHkgKyBjZmctPnJlZ3NbUVBIWV9EUF9QSFlfU1RBVFVTXSwKPiArCXJldCA9IHJlYWRs
X3BvbGxfdGltZW91dChxbXAtPmRwX2RwX3BoeSArIGNmZy0+cmVnc1tRUEhZX0RQX1BIWV9TVEFU
VVNdLAo+ICAJCQlzdGF0dXMsCj4gLQkJCSgoc3RhdHVzICYgQklUKDEpKSA+IDApLAo+ICsJCQko
KHN0YXR1cyAmIEJJVCgwKSkgPiAwKSwKPiAgCQkJNTAwLAo+IC0JCQkxMDAwMCkpCj4gLQkJcmV0
dXJuIC1FVElNRURPVVQ7Cj4gKwkJCTEwMDAwKTsKPiArCWlmIChyZXQpCj4gKwkJcmV0dXJuIHJl
dDsKCltTZXZlcml0eTogSGlnaF0KQ2FuIHFtcF92OF9jb25maWd1cmVfZHBfcGh5KCkgYWN0dWFs
bHkgcmVhY2ggdGhpcyBCSVQoMCkgcG9sbCB3aGVuIGl0CnN0aWxsIGNhbGxzIHFtcF92NDU2X2Nv
bmZpZ3VyZV9kcF9waHkoKSBhdCBlbnRyeT8KCkVhcmxpZXIgaW4gdGhpcyBzZXJpZXMsIGNvbW1p
dCAicGh5OiBxdWFsY29tbTogcW1wLWNvbWJvOiBFeHRyYWN0IGNvbW1vbgpEUCBQSFkgaW5pdCBz
ZXF1ZW5jZSIgY2hhbmdlZCBxbXBfdjRfY29uZmlndXJlX2RwX3BoeSgpIHRvIGNhbGwKcW1wX2Nv
bWJvX2NvbmZpZ3VyZV9kcF9waHlfY29tbW9uKCksIHdoaWxlIGxlYXZpbmcKcW1wX3Y4X2NvbmZp
Z3VyZV9kcF9waHkoKSBjYWxsaW5nIHFtcF92NDU2X2NvbmZpZ3VyZV9kcF9waHkoKS4KCk9uIEds
eW11ciB2OCwgcW1wX3Y0NTZfY29uZmlndXJlX2RwX3BoeSgpIHdyaXRlcyAweDE5IHRvClFTRVJE
RVNfRFBfUEhZX0NGRyBhbmQgcG9sbHMgUVBIWV9EUF9QSFlfU1RBVFVTIGZvciBCSVQoMSksIHRp
bWluZyBvdXQKd2l0aCAtRVRJTUVET1VUIGJlZm9yZSB0aGUgdXBkYXRlZCB2OCBzZXF1ZW5jZSBy
dW5zLiAgTWVhbndoaWxlLCB0aGUKcGxhdGZvcm1zIHVzaW5nIHFtcF92NF9jb25maWd1cmVfZHBf
cGh5KCkgc2tpcCB0aGF0IDB4MTkgd3JpdGUgYW5kIGJvdGgKc3RhdHVzIHBvbGxzLgoKU3dhcHBp
bmcgdGhlIHR3byBjYWxscyBzbyBxbXBfdjRfY29uZmlndXJlX2RwX3BoeSgpIGNhbGxzCnFtcF92
NDU2X2NvbmZpZ3VyZV9kcF9waHkoKSBhbmQgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHkoKSBjYWxs
cwpxbXBfY29tYm9fY29uZmlndXJlX2RwX3BoeV9jb21tb24oKSB3b3VsZCBmaXggYm90aCBwYXRo
cy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvMjAyNjEyMTctZ2x5bXVyLXBoeS12My12OC0wLTQwNGI5NTliNGQwM0Bvc3MucXVhbGNvbW0u
Y29tP3BhcnQ9MTAKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
