Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F97606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 14:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ha+gygY7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfV4vtD4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GI0wBxNPkWV0Vn4WqJ/XuUIjBDQ3a/4rh6CQBoaewqw=; b=ha+gygY7JR91TBMlDj0Vq7h/CT
	ulgGx0aR90jjyh/y5wlf3fD8oZH4aeJ1OkhbfemfN+YIualhbP2B+MEjZVvM0MRSI6rjOqmbSABQg
	epkHqb6Uz3rF8lJsahhGoEbfjtvMnrJuShL4DIxdgrdZ5eD5u2XeOiE1gIGutcInpywPkmqWPVaRR
	OkSFSkIta+1ogYvXKCXRIT+2s2hUzNfjuISQ3y/knSDieUjPW4gd0x+z8fAIQTTsuyBOXXXwLacS1
	mGXcoLieaXn11IBnDYzB+tHajV0wKfuGrKS/85Z4vEQbdmcVBLNTIvrilriQc2hTXKnUZXBToRTDp
	VVm8SNow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHcE-00000000EC1-2c3j;
	Thu, 31 Dec 2026 14:58:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHcC-00000000EBZ-3e4e
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 14:58:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 525DE407A9;
	Thu, 31 Dec 2026 14:58:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0157F1F000DB;
	Thu, 31 Dec 2026 14:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729132;
	bh=uJm4qC3TZHtLa+6SbaFjrMF5wEx2Ab6K+51PLJJ/ksA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nfV4vtD4cw+J1rmNHyTnZnp8LgVtp0L+c7QlnEKalJ6LW4cIFfqOwnyT4kgzTp1ez
	 /QXkl3kWviMQBXpONaandJpHTLRItnY0H5ZVs1LGYwYxkQapOMoFr2pPcCISw2KHbX
	 lVtRTSFWg1KUnXKCUa85NlvmbCBcWnAIxFdZVhh5J7tZz9NGgxWw/AoqRO+iGiRjiL
	 RiS62QrsJzJq3G3Rkux5oSb+h6uGiM1GgkKa8Y643+KLvwb4PhoA65fWvSvBYKc0WK
	 HqJZ29xu9n6L6RVgsU9BZD00ftbMWnROrsax+DcAbnYVPeLq/gMqKC5JtcAPPwZzD0
	 jowCxkz/qVYXg==
Message-ID: <sashiko-outbox-294033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] phy: exynos5-usbdrd: return the Exynos2200
 high-speed phy init error
To: "Soheyb Boulaa" <commits@soheyb.dev>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-phy-exynos2200-init-v4-2-c70b649173f1@soheyb.dev>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
 <20261231-phy-exynos2200-init-v4-2-c70b649173f1@soheyb.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 14:58:51 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBleHlub3M1LXVz
YmRyZDogaW5jb21wbGV0ZSBsaW5rIHVud2luZCBpbgogIGV4eW5vczIyMDBfdXNiZHJkX3BoeV9p
bml0KCkKLS0KCmNvbW1pdCBlODFjYWIxZjFkZGRlNGMzMjdjYmI2MGIxOTc2ZjVhZGZiOWZkMDdm
CkF1dGhvcjogU29oZXliIEJvdWxhYSA8Y29tbWl0c0Bzb2hleWIuZGV2PgoKcGh5OiBleHlub3M1
LXVzYmRyZDogcmV0dXJuIHRoZSBFeHlub3MyMjAwIGhpZ2gtc3BlZWQgcGh5IGluaXQgZXJyb3IK
ClRoaXMgcGF0Y2ggcmV0dXJucyB0aGUgcGh5X2luaXQoKSBlcnJvciBmcm9tIGV4eW5vczIyMDBf
dXNiZHJkX3V0bWlfaW5pdCgpCmFuZCBwb3dlcnMgdGhlIFBIWSBkb3duIGluIGV4eW5vczIyMDBf
dXNiZHJkX3BoeV9pbml0KCkgd2hlbgppbnN0LT5waHlfY2ZnLT5waHlfaW5pdCgpIGZhaWxzLgoK
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZXh5bm9zNS11c2JkcmQuYyBi
L2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKPiBpbmRleCA2NDdiZjNm
ZTFhNDI1Li4yZWZlMjE4MTFmMzFjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3NhbXN1bmcv
cGh5LWV4eW5vczUtdXNiZHJkLmMKPiArKysgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlu
b3M1LXVzYmRyZC5jCgpbIC4uLiBdCgo+IEBAIC0xNDc2LDcgKzE0NzQsMTAgQEAgc3RhdGljIGlu
dCBleHlub3MyMjAwX3VzYmRyZF9waHlfaW5pdChzdHJ1Y3QgcGh5ICpwaHkpCj4gIAo+ICAJY2xr
X2J1bGtfZGlzYWJsZV91bnByZXBhcmUocGh5X2RyZC0+ZHJ2X2RhdGEtPm5fY2xrcywgcGh5X2Ry
ZC0+Y2xrcyk7Cj4gIAo+IC0JcmV0dXJuIHJldDsKPiArCWlmIChyZXQpCj4gKwkJZ290byBwb3dl
cl9kb3duOwo+ICsKPiArCXJldHVybiAwOwo+ICAKPiAgcG93ZXJfZG93bjoKPiAgCWV4eW5vczVf
dXNiZHJkX3BoeV9pc29sKGluc3QsIHRydWUpOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgdGhp
cyBlcnJvciBwYXRoIGxlYXZlIHRoZSBsaW5rIGNvbnRyb2xsZXIgb3V0IG9mIHJlc2V0IHdoZW4K
aW5zdC0+cGh5X2NmZy0+cGh5X2luaXQoKSBmYWlscz8KCmV4eW5vczIyMDBfdXNiZHJkX2xpbmtf
aW5pdCgpIGhhcyBhbHJlYWR5IGRlLWFzc2VydGVkIENMS1JTVF9MSU5LX1NXX1JTVAphbmQgc2V0
IExJTktDVFJMX0ZPUkNFX1FBQ1QsIEVYWU5PUzIyMDBfVVRNSV9GT1JDRV9CVkFMSUQsIGFuZApF
WFlOT1MyMjAwX1VUTUlfRk9SQ0VfVkJVU1ZBTElELiAgSWYgcGh5X2luaXQocGh5X2RyZC0+aHNf
cGh5KSBmYWlscywKanVtcGluZyB0byBwb3dlcl9kb3duIGFmdGVyIGNsa19idWxrX2Rpc2FibGVf
dW5wcmVwYXJlKCkgc2tpcHMgdW5kb2luZyBpdC4KCkJlY2F1c2UgcGh5X2luaXQoKSBkb2VzIG5v
dCBpbmNyZW1lbnQgcGh5LT5pbml0X2NvdW50IG9uIGVycm9yLApleHlub3MyMjAwX3VzYmRyZF9w
aHlfZXhpdCgpIHdpbGwgbmV2ZXIgcnVuIHRvIGNsZWFyIHRob3NlIGJpdHMuICBDbGVhcmluZwp0
aGUgZm9yY2VkIFZCVVMvQlZBTElEIGJpdHMgYW5kIHJlLWFzc2VydGluZyBDTEtSU1RfTElOS19T
V19SU1QgYmVmb3JlCmRpc2FibGluZyBjbG9ja3Mgd291bGQgbWF0Y2ggZXh5bm9zMjIwMF91c2Jk
cmRfcGh5X2V4aXQoKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMzEtcGh5LWV4eW5vczIyMDAtaW5pdC12NC0wLWM3MGI2NDkx
NzNmMUBzb2hleWIuZGV2P3BhcnQ9MgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgt
cGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcGh5Cg==
