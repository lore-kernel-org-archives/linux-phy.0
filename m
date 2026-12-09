Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F76606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ONrdcHNA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfTfpDcX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=es/gufYJtKBYlJrFGIc3IfRQmmawRiT3H1czXD2N7+g=; b=ONrdcHNActNrJ1N03/VHo3JvpQ
	782tU2maizpQgC+G478EwLHT7I3bJvO/5WtEr+4omrF05Bumop5p3xQXApilxxZrFDZ/iJgniEGtU
	/D+mmV5lcm7QhtG/ZRQ2uiTSk7Hys5fITFxEEssFRBr7HKFRkQgAR9dbCr8LsUJnYWD0tpVpXrRKf
	b/uqbLz7fyNjUIwxtNc/MxGUPma0KAEtN+GxQocd5ANbY8MhdsNojZ//ghW4VU5oUa5lW+Zdes7YT
	7P5HQH+9C/8kwgkj1mGfKa1IeZEfNy1nxtt+DxaR+++OmP46gqjFTDHT6ewQ/Bv1mZY1ZIS96otAK
	0+fnd/Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF0U-0000000BaVB-3BQE;
	Wed, 09 Dec 2026 10:34:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF0T-0000000BaTt-1DaA
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:34:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E8BD40222;
	Wed,  9 Dec 2026 10:34:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FB21F0092B;
	Wed,  9 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812480;
	bh=C9mcSHgdGNV1GNa00BK+dkBMA7riZkRBwRO7QLmA8fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YfTfpDcXbda9+klyE4n6N0deMTBgyaimiYV2lDtQU8iTurq8g6hk/UCbH8lSHHveE
	 nfqZeKcI+YZR5rkUQ5UYBNLSLb/sgWMVoEF+0bqod3m8RqhNJxELIS9KqCm35HnR+0
	 QKYfUxf4/bMm94T4Rrg9r9oTLvrMR/K4tUlBEY60JGYV06VN+sJiJ1cdPcT9Vz+kSP
	 LcmnqZ3pZmrVoj6goFN6DCxM6kDywzs4kjd/ZavlKzP+GwDBdc8MSd+Vrb+/nZYa61
	 y4pSo6OVhU8QlJfkjO3jv0po5NzmQvSwSq/zI1kgmin1mVTygVONWY9+TZp14QdIC4
	 QbKSvjmejE+bA==
Message-ID: <sashiko-outbox-258520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/11] phy: qualcomm: qmp-combo: Extract common DP
 PHY init sequence
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-7-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-7-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:34:36 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogcXVhbGNvbW06IHFt
cC1jb21ibzogd3JvbmcgY2FsbGVyIHVwZGF0ZWQgaW4KICBxbXBfdjRfY29uZmlndXJlX2RwX3Bo
eSgpCi0tCgpjb21taXQgMzEyMDQ4NjMzOTZiMzk5MmM4OGU1MzhmYzg0ZjZjZDdkMzQ4MjEyZgpB
dXRob3I6IFJpdGVzaCBLdW1hciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6
IHF1YWxjb21tOiBxbXAtY29tYm86IEV4dHJhY3QgY29tbW9uIERQIFBIWSBpbml0IHNlcXVlbmNl
CgpUaGlzIGNvbW1pdCBleHRyYWN0cyB0aGUgc2hhcmVkIERpc3BsYXlQb3J0IFBIWSBpbml0aWFs
aXphdGlvbiBzZXF1ZW5jZQppbnRvIHFtcF9jb21ib19jb25maWd1cmVfZHBfcGh5X2NvbW1vbigp
IGFuZCByZWZhY3RvcnMKcW1wX3Y0NTZfY29uZmlndXJlX2RwX3BoeSgpIHRvIGNhbGwgaXQuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYyBi
L2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gaW5kZXggMmUxMDli
NTlmMDA5NC4uOGQ2ZDFmNmExNDQwZCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29t
bS9waHktcWNvbS1xbXAtY29tYm8uYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1x
Y29tLXFtcC1jb21iby5jCgpbIC4uLiBdCgo+IEBAIC00MDE5LDcgKzQwMzcsNyBAQCBzdGF0aWMg
aW50IHFtcF92NF9jb25maWd1cmVfZHBfcGh5KHN0cnVjdCBxbXBfY29tYm8gKnFtcCkKPiAgCXUz
MiBzdGF0dXM7Cj4gIAlpbnQgcmV0Owo+ICAKPiAtCXJldCA9IHFtcF92NDU2X2NvbmZpZ3VyZV9k
cF9waHkocW1wKTsKPiArCXJldCA9IHFtcF9jb21ib19jb25maWd1cmVfZHBfcGh5X2NvbW1vbihx
bXApOwo+ICAJaWYgKHJldCA8IDApCj4gIAkJcmV0dXJuIHJldDsKCltTZXZlcml0eTogSGlnaF0K
V2FzIHRoaXMgY2hhbmdlIG1lYW50IGZvciBxbXBfdjhfY29uZmlndXJlX2RwX3BoeSgpIGluc3Rl
YWQgb2YKcW1wX3Y0X2NvbmZpZ3VyZV9kcF9waHkoKT8KCkNhbGxpbmcgcW1wX2NvbWJvX2NvbmZp
Z3VyZV9kcF9waHlfY29tbW9uKCkgaGVyZSBza2lwcwpxbXBfdjQ1Nl9jb25maWd1cmVfZHBfcGh5
KCksIHNvIHY0L3Y1L3Y2IHBsYXRmb3JtcyBubyBsb25nZXIgd3JpdGUgMHgxOQp0byBRU0VSREVT
X0RQX1BIWV9DRkcgb3IgcG9sbCBRUEhZX0RQX1BIWV9TVEFUVVMgQklUKDApIGFuZCBCSVQoMSkK
YmVmb3JlIGNvbmZpZ3VyaW5nIHRoZSBUWCBkcml2ZXIgYW5kIGJpYXMgcmVnaXN0ZXJzLgoKTWVh
bndoaWxlLCBxbXBfdjhfY29uZmlndXJlX2RwX3BoeSgpIHN0aWxsIGNhbGxzCnFtcF92NDU2X2Nv
bmZpZ3VyZV9kcF9waHkoKSwgbGVhdmluZyB2OCBwbGF0Zm9ybXMgZXhlY3V0aW5nIHRoZQp2NC92
NS92Ni1zcGVjaWZpYyB3cml0ZSBhbmQgc3RhdHVzIHBvbGxzIGluc3RlYWQgb2YgY2FsbGluZwpx
bXBfY29tYm9fY29uZmlndXJlX2RwX3BoeV9jb21tb24oKSBkaXJlY3RseS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDktZ2x5
bXVyLXBoeS12My12Ny0wLWY0ZmJkZTg3NTVhMEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NwoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
