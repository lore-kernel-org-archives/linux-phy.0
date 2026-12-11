Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4ED60A262A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 05:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ld9+tOP6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vwye0TNR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ObHpxOxgq8nsXqBD7QKvclkQUClPkJQUaZSCu9HXPyw=; b=ld9+tOP6y4usaPPGcmPSgf31ZG
	4JTi6I1IkMcv1iqKFJov8d2XAjEe71C/moOEGVjJicZ/uGrrVmSs09ibGZDOA099tlAMfIAj0+QIk
	Pq6XwKrYR4HMlk3mTVmy4xYGsIb4uMnH9CIZo6UZq72jF6e3ZynoKxevW4IDNzklvXV0rYqG9WgCV
	UNmsQCzkGGZ8JNootRp5Mt7NMu2XsjKMnDDKLK69rPr+3ZYhZoaKYijgqs1qNN3IGMC6AP4XU9Qfr
	QEzOzmj2ejHO+q7Aps4aOlrBgIw+d7/U7ohWJxasIfVqpaW05BqxahFx7PA6oPw09KptA8bizCMTc
	2IkfoAhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsk2-0000000HJHA-1ma9;
	Fri, 11 Dec 2026 05:00:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsk0-0000000HJGq-2rh8
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 05:00:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A5FA43216;
	Fri, 11 Dec 2026 05:00:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8B31F00A07;
	Fri, 11 Dec 2026 05:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965220;
	bh=0ECxUh71GBFoYcGWqYzCpTp9QFPgPPRAf8JhChtn/u8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vwye0TNRev8uQtsfQoxeG4miDNJ2rpy8X7dGslvXxhj6srlLebw+UZdJeXYReDg/W
	 fqoMigdfyBj1+DFc7depGS+JkP7JRJk4xycP4J2/8cOFjeNkBsZgROOk66autborf5
	 2LQJkh5N5zGbKU+hRHfGVKDpzwpodVLBpWklMa7vvWhxbN/BddaDj2lPEj8gatrOu/
	 isXtltChb64o/dQCBsKvSJCagxn2MPSFzG0WnmuAlnqsmf6wus3gr1YFDd0y5PvrIl
	 kEcx2Jvhjo6pqlXRTG203HQU+/wj4sPINstQJ7va8/sDZ6xnxpWzawV65+OId+qMhu
	 Mv7yFlLIaVrmw==
Message-ID: <sashiko-outbox-262587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom: eusb2-repeater: Enable babble timer on
 SMB2370 Barrington V2
To: "Tapas Rana" <tapas.rana@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
References: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 05:00:19 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbTogZXVz
YjJfcmVwZWF0ZXJfZXhpdCgpIGxlYXZlcyBiYWJibGUgdGltZXIgZW5hYmxlZAogIGluIGhhcmR3
YXJlCi0gW0xvd10gcGh5OiBxY29tOiBtaXNzaW5nIHJvbGxiYWNrIG9uIGVycm9yIGluCiAgZXVz
YjJfcmVwZWF0ZXJfc2V0X21vZGUoKQotLQoKY29tbWl0IGUyY2Q0YzdmMGI3NDI1ZGQ1MmM1MWFj
ZWMzOGJhZTBhYjE3YmM2NDIKQXV0aG9yOiBUYXBhcyBSYW5hIDx0YXBhcy5yYW5hQG9zcy5xdWFs
Y29tbS5jb20+CgpwaHk6IHFjb206IGV1c2IyLXJlcGVhdGVyOiBFbmFibGUgYmFiYmxlIHRpbWVy
IG9uIFNNQjIzNzAgQmFycmluZ3RvbiBWMgoKVGhpcyBjb21taXQgZGV0ZWN0cyBCYXJyaW5ndG9u
IFYyIHNpbGljb24gb24gU01CMjM3MCBlVVNCMiByZXBlYXRlcnMgYW5kCnByb2dyYW1zIHRoZSBi
YWJibGUgdGltZXIgcGVyIFVTQiByb2xlLCBlbmFibGluZyBpdCB3aXRoIGFuIDgwMHVzIHRpbWVv
dXQKYW5kIExTL0ZTIGRldGVjdGlvbiBpbiBob3N0IG1vZGUgYW5kIGRpc2FibGluZyBpdCBpbiBv
dGhlciBtb2Rlcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29t
LWV1c2IyLXJlcGVhdGVyLmMgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1ldXNiMi1y
ZXBlYXRlci5jCj4gaW5kZXggNjA3YjVhNWExNzEzZS4uMWEyYTYyYzM5YTU1YSAxMDA2NDQKPiAt
LS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1ldXNiMi1yZXBlYXRlci5jCj4gKysr
IGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tZXVzYjItcmVwZWF0ZXIuYwoKWyAuLi4g
XQoKPiBAQCAtMjA2LDggKzI0OSwyMCBAQCBzdGF0aWMgaW50IGV1c2IyX3JlcGVhdGVyX3NldF9t
b2RlKHN0cnVjdCBwaHkgKnBoeSwKPiAgCQkgKi8KPiAgCQlyZWdtYXBfd3JpdGUocmVnbWFwLCBF
VVNCMl9GT1JDRV9FTl81LCBGX0NMS18xOVAyTV9FTik7Cj4gIAkJcmVnbWFwX3dyaXRlKHJlZ21h
cCwgRVVTQjJfRk9SQ0VfVkFMXzUsIFZfQ0xLXzE5UDJNX0VOKTsKPiArCj4gKwkJcmV0ID0gZXVz
YjJfcmVwZWF0ZXJfc2V0X2JhYmJsZV90bXIocnB0ciwgbW9kZSk7Cj4gKwkJaWYgKHJldCkKPiAr
CQkJcmV0dXJuIHJldDsKPiAgCQlicmVhazsKCltTZXZlcml0eTogTG93XQpJZiBldXNiMl9yZXBl
YXRlcl9zZXRfYmFiYmxlX3RtcigpIGZhaWxzIGhlcmUsIGRvZXMgdGhpcyBsZWF2ZQpFVVNCMl9G
T1JDRV9FTl81IGFuZCBFVVNCMl9GT1JDRV9WQUxfNSBwcm9ncmFtbWVkIGZvciBob3N0IG1vZGUg
d2hpbGUKcnB0ci0+bW9kZSBhbmQgcGh5LT5hdHRycy5tb2RlIHN0YXkgYXQgdGhlIHByZXZpb3Vz
IG1vZGU/CgpXaGVuIHVzYl9hZGRfaGNkKCkgc2VlcyB0aGUgZXJyb3IsIGl0IGFib3J0cyBob3N0
IHNldHVwIGFuZCB0ZWFycyBkb3duIHZpYQpldXNiMl9yZXBlYXRlcl9leGl0KCksIHdoaWNoIGRv
ZXMgbm90IGNsZWFyIHRob3NlIHJlZ2lzdGVycy4gIEJlY2F1c2UKZGlzYWJsaW5nIHRoZSByZXBl
YXRlciBkb2VzIG5vdCByZXNldCB0aGVtLCBob3N0LW1vZGUgY2xvY2sgZm9yY2luZyByZW1haW5z
CmFjdGl2ZSBpbiBoYXJkd2FyZS4KCkNhbGxpbmcgZXVzYjJfcmVwZWF0ZXJfc2V0X2JhYmJsZV90
bXIoKSBiZWZvcmUgd3JpdGluZyB0aGUgZm9yY2UgcmVnaXN0ZXJzCihpZiBvcmRlcmluZyBhbGxv
d3MpLCBvciByb2xsaW5nIHRoZW0gYmFjayBvbiBlcnJvciB3aGVuIHRoZSBwcmlvciBtb2RlIHdh
cwpub3QgUEhZX01PREVfVVNCX0hPU1QsIHdvdWxkIGtlZXAgaGFyZHdhcmUgYW5kIHNvZnR3YXJl
IHN0YXRlIGNvbnNpc3RlbnQuCgo+ICAJY2FzZSBQSFlfTU9ERV9VU0JfREVWSUNFOgo+ICsJCS8q
Cj4gKwkJICogTFMvRlMgYmFiYmxlIGRldGVjdGlvbiBtdXN0IG5vdCBiZSBlbmFibGVkIGluIEhT
IHBlcmlwaGVyYWwKPiArCQkgKiBtb2RlOyBkaXNhYmxlIGl0IGJlZm9yZSBhcHBseWluZyB0aGUg
ZGV2aWNlIG1vZGUgd29ya2Fyb3VuZC4KPiArCQkgKi8KPiArCQlyZXQgPSBldXNiMl9yZXBlYXRl
cl9zZXRfYmFiYmxlX3RtcihycHRyLCBtb2RlKTsKPiArCQlpZiAocmV0KQo+ICsJCQlyZXR1cm4g
cmV0Owo+ICsKPiAgCQkvKgo+ICAJCSAqIEluIGRldmljZSBtb2RlIGNsZWFyIGhvc3QgbW9kZSBy
ZWxhdGVkIHdvcmthcm91bmQgYXMgdGhlcmUKPiAgCQkgKiBpcyBubyByZXBlYXRlciByZXNldCBh
dmFpbGFibGUsIGFuZCBlbmFibGUvZGlzYWJsZSBvZgoKW1NldmVyaXR5OiBNZWRpdW1dClNob3Vs
ZCBldXNiMl9yZXBlYXRlcl9leGl0KCkgYWxzbyBkaXNhYmxlIEVVU0IyX0JBQkJMRV9UTVIgd2hl
biB0ZWFyaW5nCmRvd24gdGhlIHJlcGVhdGVyPwoKT24gc2h1dGRvd24gb3Igd2FybSByZWJvb3Qg
ZnJvbSBob3N0IG1vZGUsIGR3YzNfcWNvbV9yZW1vdmUoKSAtPgpkd2MzX2NvcmVfcmVtb3ZlKCkg
ZXhpdHMgdGhlIFBIWSB2aWEgZXVzYjJfcmVwZWF0ZXJfZXhpdCgpIHdpdGhvdXQgc2V0dGluZwpQ
SFlfTU9ERV9VU0JfREVWSUNFLiAgQmVjYXVzZSB0aGUgc3VwcGxpZXMgYXJlIHNoYXJlZCBvciBh
bHdheXMtb24sCmRpc2FibGluZyBFVVNCMl9FTl9DVEwxIGFuZCB0aGUgcmVndWxhdG9ycyBsZWF2
ZXMgRVVTQjJfQkFCQkxFX1RNUiBsYXRjaGVkLgoKVGhhdCBsZWF2ZXMgQkFCQkxFX1RNUl9MU0ZT
X0VOIGVuYWJsZWQgYWNyb3NzIHRlYXJkb3duLCBzbyBhIHdhcm0gcmVib290CmludG8gYm9vdGxv
YWRlciBvciBVU0IgZG93bmxvYWQgbW9kZSB0aGF0IGRvZXMgbm90IGNsZWFyIEVVU0IyX0JBQkJM
RV9UTVIKY291bGQgZW50ZXIgSFMgcGVyaXBoZXJhbCBtb2RlIHdpdGggTFMvRlMgYmFiYmxlIGRl
dGVjdGlvbiBhY3RpdmUgYW5kIGZhaWwKSFMgZW51bWVyYXRpb24uCgpDYWxsaW5nIGV1c2IyX3Jl
cGVhdGVyX3NldF9iYWJibGVfdG1yKHJwdHIsIFBIWV9NT0RFX0lOVkFMSUQpIGluCmV1c2IyX3Jl
cGVhdGVyX2V4aXQoKSBiZWZvcmUgY2xlYXJpbmcgRVVTQjJfRU5fQ1RMMSB3b3VsZCBkaXNhYmxl
IGl0IG9uCnRlYXJkb3duLCB3aGlsZSBldXNiMl9yZXBlYXRlcl9pbml0KCkgYWxyZWFkeSByZXBy
b2dyYW1zIGl0IGZyb20gcnB0ci0+bW9kZQpvbiByZS1pbml0LgoKLS0gClNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMTA0NDU0MS40NzM3
NzYtMS10YXBhcy5yYW5hQG9zcy5xdWFsY29tbS5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1h
aWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
