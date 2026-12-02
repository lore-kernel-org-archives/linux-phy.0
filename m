Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887EE606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 04:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lyk8ZUGf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2Xr5ktw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YSsayIgb86M7RFt4s2r/Em1GkPtDUOoK1RSFePCPFTk=; b=lyk8ZUGfsqpdyTkm3xjqZFwhH6
	T9e8fPH53WqImnJLQHD1yQRL8m0WT96mbxcTOITP2yjtaiSb9mfqw+E873nzr3zYAUzP7ud06UZD9
	PCIx7Sf60JWqqkYbS50wvbWsvhlzh+ZfW8Sn8jSLOQEo8FuTOGVkpsed3RDPii0AcVr5pWfOvl+qJ
	7ugloiGBoLhfcNVeanLCF4HPXHUHlYYwe5IF2VT0lEqtHcGicPkbCV69BdqcEMb5HpyY5mFA3iCK9
	Juhol8rZP8dJSpjghr2aYBjDT07ZqDGf3Bcf7n8Dm1ouhzGdXF+nhkgdYyfpvVVI3rHfWorj0rY08
	pz8zrrHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcKv-0000000ADWQ-0wa9;
	Wed, 02 Dec 2026 04:52:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcKt-0000000ADVu-3OAC
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 04:52:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E902C62023;
	Wed,  2 Dec 2026 04:52:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719E11F000C1;
	Wed,  2 Dec 2026 04:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796187174;
	bh=U1mrH34ATU9QGdPGmdm9dTTGUZbU6t57Qn4tGVBkJkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G2Xr5ktwNzdwpWj6/5SxFJOIeTAljshbCeFpsgG4z8FDxcfilbWYwdln3ZKau42+h
	 PGcdwslA6EqEZGElezm/F4Xfxq0kW+3mjduuA1DUKy4fnwdsC6Gl0mxMpyP7jAxEql
	 XrqEA19g7dA5pjHc/vQn2SYQHqlJ+4HYsm1j34812EHUSlAs/FlcuSfrv9qEGK6aoC
	 d72XYwC8O1+3HECbXvPiQRKLRxWojnFC+yLXW8tZm1ZCDN9y0hIXtrmvkZFER0E1Mn
	 szG7ucqitoVx6hsXyYPZHf7rYuN6i3w/ANrkrv4Bll87uVK5JJMKFP6bYRmyfkcgrf
	 5rHPczeqpLB3A==
Message-ID: <sashiko-outbox-244865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence
 check
To: "Elson Serrao" <elson.serrao@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 04:52:54 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
bm8gbmV3IGlzc3VlcwppbiB0aGlzIHBhdGNoLCBidXQgbm90aWNlZCAxIHJlbGF0ZWQgcHJlLWV4
aXN0aW5nIGlzc3VlIGl0IGRvZXMgbm90CmludHJvZHVjZToKLSBbSGlnaF0gcGh5OiBxY29tLXFt
cC1jb21ibzogcmVmZXJlbmNlIGNvdW50IGNvcnJ1cHRpb24gaW4KICBxbXBfY29tYm9fY29tX2lu
aXQoKSBbMV0KLS0KCmNvbW1pdCBkY2NmNDQ3ZTFlNjI1NzhmMDllZmQ4MjI3NjcxYTJmODkyMmNh
Yjk5CkF1dGhvcjogRWxzb24gU2VycmFvIDxlbHNvbi5zZXJyYW9Ab3NzLnF1YWxjb21tLmNvbT4K
CnBoeTogcWNvbTogcW1wLWNvbWJvOiBGaXggQU9OIHRvZ2dsZSByZWdpc3RlciBwcmVzZW5jZSBj
aGVjawoKVGhpcyBjb21taXQgYWRkcyBhIGhhc19hb25fdG9nZ2xlIGZsYWcgdG8gc3RydWN0IHFt
cF9waHlfY2ZnIHRvIGluZGljYXRlCnRoZSBwcmVzZW5jZSBvZiBBT04gdG9nZ2xlIHJlZ2lzdGVy
cyBpbnN0ZWFkIG9mIGNoZWNraW5nIHRoZSByZWdpc3RlcgpvZmZzZXQsIHdoaWNoIGNhbiBiZSAw
eDAwIG9uIFYxMCBQSFlzLCBhbmQgcmVuYW1lcyB0aGUgYW9uX3RvZ2dsZSBtYXBwaW5nCnRvIGNv
bV9hb24uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAt
Y29tYm8uYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gaW5k
ZXggM2FjZjI4YzdkN2IyMS4uMzVmY2Y4NjgxYzYyNyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3Bo
eS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxj
b21tL3BoeS1xY29tLXFtcC1jb21iby5jCgpbIC4uLiBdCgo+IEBAIC00MDk1LDE3ICs0MDk4LDE3
IEBAIHN0YXRpYyBpbnQgcW1wX2NvbWJvX2NvbV9pbml0KHN0cnVjdCBxbXBfY29tYm8gKnFtcCwg
Ym9vbCBmb3JjZSkKPiAgCXZvaWQgX19pb21lbSAqcGNzX2FvbiA9IHFtcC0+cGNzX2FvbjsKPiAg
CXZvaWQgX19pb21lbSAqcGNzID0gcW1wLT5wY3M7Cj4gIAl2b2lkIF9faW9tZW0gKmNvbSA9IHFt
cC0+Y29tOwo+IC0Jdm9pZCBfX2lvbWVtICphb25fdG9nZ2xlOwo+ICsJdm9pZCBfX2lvbWVtICph
b25fYmFzZTsKPiAgCWludCByZXQ7Cj4gIAl1MzIgdmFsOwo+ICAKPiAgCWlmICghZm9yY2UgJiYg
cW1wLT5pbml0X2NvdW50KyspCj4gIAkJcmV0dXJuIDA7CgpbU2V2ZXJpdHk6IEhpZ2hdClRoaXMg
cHJvYmxlbSB3YXNuJ3QgaW50cm9kdWNlZCBieSB0aGlzIHBhdGNoLCBidXQgY2FuIHFtcC0+aW5p
dF9jb3VudApiZWNvbWUgdW5iYWxhbmNlZCBpbiBxbXBfY29tYm9fY29tX2luaXQoKSBbMV0gd2hl
biBmb3JjZSBpcyB0cnVlPwoKV2hlbiBmb3JjZSBpcyB0cnVlLCBxbXAtPmluaXRfY291bnQrKyBp
cyBza2lwcGVkIG9uIGVudHJ5LCBidXQgaWYKcmVndWxhdG9yX2J1bGtfZW5hYmxlKCksIHJlc2V0
IGNvbnRyb2wsIG9yIGNsb2NrIGVuYWJsaW5nIGZhaWxzLCB0aGUKZXJyX2RlY3JlbWVudF9jb3Vu
dCBwYXRoIHVuY29uZGl0aW9uYWxseSBkZWNyZW1lbnRzIHFtcC0+aW5pdF9jb3VudDoKCmRyaXZl
cnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jOnFtcF9jb21ib19jb21faW5pdCgp
IHsKCS4uLgoJcmV0ID0gcmVndWxhdG9yX2J1bGtfZW5hYmxlKGNmZy0+bnVtX3ZyZWdzLCBxbXAt
PnZyZWdzKTsKCWlmIChyZXQpIHsKCQlkZXZfZXJyKHFtcC0+ZGV2LCAiZmFpbGVkIHRvIGVuYWJs
ZSByZWd1bGF0b3JzLCBlcnI9JWRcbiIsIHJldCk7CgkJZ290byBlcnJfZGVjcmVtZW50X2NvdW50
OwoJfQoJLi4uCmVycl9kZWNyZW1lbnRfY291bnQ6CglxbXAtPmluaXRfY291bnQtLTsKCglyZXR1
cm4gcmV0Owp9CgpMYXRlciBjYWxscyB0byBxbXBfY29tYm9fY29tX2V4aXQoKSBjYW4gdGhlbiBz
ZWUgYSBjb3JydXB0ZWQgaW5pdF9jb3VudAphbmQgZGlzYWJsZSByZWd1bGF0b3JzIGFuZCBjbG9j
a3MgdGhhdCBhcmUgYWxyZWFkeSBkaXNhYmxlZC4KClsxXSBodHRwczovL3Nhc2hpa28uZGV2LyMv
YnVnL2xpbnV4LTEwZDZjNTA3LTEzOTAtNGZlNS04ZmQ1LTY1MGFlYTZmNGU2OQoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMjA0
NDgzMS4zNTI4NDA1LTEtZWxzb24uc2VycmFvQG9zcy5xdWFsY29tbS5jb20/cGFydD0xCgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
