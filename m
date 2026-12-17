Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA706606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rgZsV8/P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTiP9ao0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cgqrOMYVBiQqqrJIlAhkIVFMQh1GMQJmOYsiBYFK0mk=; b=rgZsV8/Pk0bYrDRyxYA7n4+deV
	D5SAutXKds/HAOg7H+Tdqncj/dRogigToRfPzt6ieymKMiYxK5vGtZJgGIoPrWTCoS5chqBdOBFYm
	FTvdvol1mKsZt36jMRvEzQ2Rti3b8crb5YodVgUd55USMm6kGtB0okmJuiTJDSdQ6l2tfx8HwfLT6
	AC43WkIP4S6M5+4Slaa6otatPGkc5ndRkrtkjZJGaSwl7nyHndqhpYiOv9BJP7r3S588oYdlgQIPl
	aYi4LFeHG7QDvawKkhengbQvfibGuOOkqc4NnrkymZ28W870Gajv2HelA0IMYlfXxZdsZAGPzUeEB
	lL7+jayQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBOK-0000000GrDg-1V87;
	Thu, 17 Dec 2026 13:19:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBOJ-0000000GrDa-11J4
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:19:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9695F61FB7;
	Thu, 17 Dec 2026 13:19:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BDC11F00936;
	Thu, 17 Dec 2026 13:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513566;
	bh=PzMWa9Lafan94CzZEJoZohF6PZRMl9yTHiKEqtkxsgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QTiP9ao0dtkGSyxDRT1bN76MBua2PrXYn6mWQvC3E/vxtqtP1cioFs0LQ1jjS+/mF
	 b10iNB7NmgqN3uEd+pn8myPkw1XLseME2NN7TYSRAUAhKBq9c6mMganEa3Fwxiczs3
	 NfMDLXKmMqe/J7xuZIlh3x59iD0zYY5z/BTEZKj1vviefEYkfPpHJhR984u5o5SLPQ
	 u6gbbw32L4ujk0/5VNLjutwJFhYR56eVAG/LzbLiqdvRIhbIUCB3JTFS0yGRC0yCZt
	 eDa10+nFgMWz+u96xIDq/qJXq+7ddPfOC1mT5WTHC4sYzyEqlMX9KgJsgsUbVLzAbE
	 eXXjOHd9ubXlg==
Message-ID: <sashiko-outbox-275328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v9-10-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-10-d3562462dfc1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:19:25 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogcWNvbS1xbXAtY29t
Ym86IHN3YXBwZWQgdjQ1Ni9jb21tb24gY2FsbHMgaW4KICBjb25maWd1cmVfZHBfcGh5KCkKLS0K
CmNvbW1pdCBkMWQ4ZTJkMmZmODk0M2E4NDdjYjk3NmExMzg4ZmIwYTk5MzQ5ODRiCkF1dGhvcjog
Uml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTogcXVhbGNv
bW06IHFtcC1jb21ibzogRml4IEdseW11ciB2OCBEUCBQSFkgaW5pdCBhbmQgY29uZmlndXJlIHNl
cXVlbmNlcwoKVGhpcyBjb21taXQgdXBkYXRlcyB0aGUgR2x5bXVyIHY4IERpc3BsYXlQb3J0IFBI
WSBBVVggaW5pdGlhbGl6YXRpb24gYW5kCmNvbmZpZ3VyYXRpb24gc2VxdWVuY2VzLCBpbmNsdWRp
bmcgbGFuZSBwb3dlci1kb3duLCBiaWFzLCBkcml2ZXIgZW5hYmxlLApUU1lOQyBvdmVycmlkZSwg
YW5kIFBIWSBzdGF0dXMgcG9sbGluZy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxj
b21tL3BoeS1xY29tLXFtcC1jb21iby5jIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20t
cW1wLWNvbWJvLmMKPiBpbmRleCBmMDBlZjJkYjIzNzAzLi5lNjA5ODE1MDE5ZGNjIDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gKysrIGIv
ZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKClsgLi4uIF0KCj4gQEAg
LTQxNDUsMzkgKzQxNDgsNTIgQEAgc3RhdGljIGludCBxbXBfdjhfY29uZmlndXJlX2RwX3BoeShz
dHJ1Y3QgcW1wX2NvbWJvICpxbXApCgpbIC4uLiBdCgo+IC0JaWYgKHJlYWRsX3BvbGxfdGltZW91
dChxbXAtPmRwX2RwX3BoeSArIGNmZy0+cmVnc1tRUEhZX0RQX1BIWV9TVEFUVVNdLAo+ICsJcmV0
ID0gcmVhZGxfcG9sbF90aW1lb3V0KHFtcC0+ZHBfZHBfcGh5ICsgY2ZnLT5yZWdzW1FQSFlfRFBf
UEhZX1NUQVRVU10sCj4gIAkJCXN0YXR1cywKPiAtCQkJKChzdGF0dXMgJiBCSVQoMSkpID4gMCks
Cj4gKwkJCSgoc3RhdHVzICYgQklUKDApKSA+IDApLAo+ICAJCQk1MDAsCj4gLQkJCTEwMDAwKSkK
PiAtCQlyZXR1cm4gLUVUSU1FRE9VVDsKPiArCQkJMTAwMDApOwo+ICsJaWYgKHJldCkKPiArCQly
ZXR1cm4gcmV0OwoKW1NldmVyaXR5OiBIaWdoXQpDYW4gcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHko
KSByZWFjaCB0aGlzIHVwZGF0ZWQgc2VxdWVuY2Ugd2hpbGUgaXQgc3RpbGwKY2FsbHMgcW1wX3Y0
NTZfY29uZmlndXJlX2RwX3BoeSgpPwoKRWFybGllciBpbiB0aGlzIHNlcmllcywgY29tbWl0ICJw
aHk6IHF1YWxjb21tOiBxbXAtY29tYm86IEV4dHJhY3QgY29tbW9uCkRQIFBIWSBpbml0IHNlcXVl
bmNlIiBjaGFuZ2VkIHFtcF92NF9jb25maWd1cmVfZHBfcGh5KCkgdG8gY2FsbApxbXBfY29tYm9f
Y29uZmlndXJlX2RwX3BoeV9jb21tb24oKSBpbnN0ZWFkIG9mIHVwZGF0aW5nCnFtcF92OF9jb25m
aWd1cmVfZHBfcGh5KCkuCgpPbiBHbHltdXIgdjgsIHFtcF92NDU2X2NvbmZpZ3VyZV9kcF9waHko
KSB3cml0ZXMgMHgxOSB0bwpRU0VSREVTX0RQX1BIWV9DRkcgYW5kIHBvbGxzIFFQSFlfRFBfUEhZ
X1NUQVRVUyBmb3IgQklUKDEpLCB3aGljaCB0aW1lcwpvdXQgd2l0aCAtRVRJTUVET1VUIGFuZCBh
Ym9ydHMgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHkoKSBiZWZvcmUgdGhlIG5ldwp2OCBwcm9ncmFt
bWluZyBvciB0aGlzIEJJVCgwKSBwb2xsIGNhbiBydW4uCgpBdCB0aGUgc2FtZSB0aW1lLCBwbGF0
Zm9ybXMgdXNpbmcgcW1wX3Y0X2NvbmZpZ3VyZV9kcF9waHkoKSBza2lwIHRoYXQKMHgxOSB3cml0
ZSBhbmQgYm90aCBpbml0aWFsIFFQSFlfRFBfUEhZX1NUQVRVUyBwb2xscy4KClNob3VsZCBxbXBf
djhfY29uZmlndXJlX2RwX3BoeSgpIGNhbGwgcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9waHlfY29t
bW9uKCkKYW5kIHFtcF92NF9jb25maWd1cmVfZHBfcGh5KCkgY2FsbCBxbXBfdjQ1Nl9jb25maWd1
cmVfZHBfcGh5KCk/CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjE3LWdseW11ci1waHktdjMtdjktMC1kMzU2MjQ2MmRmYzFAb3Nz
LnF1YWxjb21tLmNvbT9wYXJ0PTEwCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
