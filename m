Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2941606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 17:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdF1WWW5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztub/b5W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GUOen66+BeBWE2ZUXgVP43OvNf/LdG3Nl/coCWZz5YQ=; b=zdF1WWW5RR9uZ4jCO/gak2QXEZ
	ef9IV96vF3TkVzlFb1a1b5MXM3BQTKA91sePObfKwXJR90CxY45U7TIpYmrNAwSBr/hvRsem7uA/N
	9a4zv1B8/iYafD9nRwzz0qZtNbrZSy4uIv3o+kggy9+QJN3q/NIgmDN3pYUN4ozqGy9Odd8CNkri8
	Qlq76/GPvFCChL6gHWU8UDUT+MBQMhvK8YQNlg2XLhdpaNE3XJEtXpVWiFUC4ULehXu2CHHJH+iaI
	sNy5MfeO/+/m6N4WiSkUemjbzCSkoqoJv8oE8vdJOA6NKIE4Zp9ZIX6IdDrHFg8zhD7ZIEhlmyV4v
	XVpW1xNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPnY-0000000DsQQ-1tvf;
	Wed, 23 Dec 2026 17:06:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPnX-0000000DsQ0-0ojm
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 17:06:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5919E61CE2;
	Wed, 23 Dec 2026 17:06:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB611F000D9;
	Wed, 23 Dec 2026 17:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045601;
	bh=vCeMsfLRfH4/zCwX+Mbm5kRECOVWkinByhya8LkI7ww=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ztub/b5W0Jw2qPhwH6ZXWoe+GZu9hNT9D0ie6nJTCK4h4VfbsHhQ3rxUF0dksF57w
	 QMxU/qbvnlxEMsJJtPjxOJn7uVDr7kAVjogKsicVfQq3OalHxWWX/RPwBVfVpTAh1R
	 HVeB9+ZMAdAO78z5isoEXlf1jtcPfjX1E6Pc42cblh0fTL3wk5R+qh9d2b76aB/pbu
	 Ovcd+sf6/2Vx4NZe0MLSJqnUUabA/QD5KImP03eWo0nmr+Y3yBcMPO1jBzKXZb5Vvt
	 XhXiTHpxUZDDIVv0IgTgQQa00SO26Q4+EckXJD84/yHEyxwHJY17+Xylb+AT0JMWN0
	 tPuFVWIJF4F7g==
Date: Wed, 23 Dec 2026 22:36:33 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: intel: lgm-combo: check device_node_to_regmap()
 return values
Message-ID: <ayv_ViQrDT9w0s1w@debian>
References: <20261208144035.2157559-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208144035.2157559-1-zihengw03@163.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMDgsIDIwMjYgYXQgMTA6NDA6MzVQTSArMDgwMCwgWmloZW5nIFdlaSB3cm90
ZToKPiBpbnRlbF9jYnBoeV9md25vZGVfcGFyc2UoKSBzdG9yZXMgdGhlIHJldHVybiB2YWx1ZXMg
b2YKPiBkZXZpY2Vfbm9kZV90b19yZWdtYXAoKSBpbnRvIGNicGh5LT5zeXNjZmcgYW5kIGNicGh5
LT5oc2lvY2ZnIHdpdGhvdXQKPiBjaGVja2luZyBJU19FUlIoKS4gIE9uIGZhaWx1cmUsIHRoZSBF
UlJfUFRSIHZhbHVlcyBhcmUgbGF0ZXIgZGVyZWZlcmVuY2VkCj4gYnkgcmVnbWFwX3dyaXRlKCkg
YW5kIHJlZ21hcF91cGRhdGVfYml0cygpIGluIGludGVsX2NicGh5X2luaXQoKSBhbmQKPiBpbnRl
bF9jYnBoeV9leGl0KCkuCj4gCj4gQ2hlY2sgSVNfRVJSKCkgb24gYm90aCByZWdtYXBzIGFuZCBy
ZXR1cm4gdGhlIGVycm9yIGNvZGUuCj4gCj4gRm91bmQgYnkgTExNLWFzc2lzdGVkIHN0YXRpYyBh
bmFseXNpcy4gQ29tcGlsZS10ZXN0ZWQgb24geDg2XzY0Lgo+IAo+IEZpeGVzOiBhYzBhOTVhM2Vh
NzggKCJwaHk6IGludGVsOiBBZGQgZHJpdmVyIHN1cHBvcnQgZm9yIENvbWJvUGh5IikKPiBDYzog
c3RhYmxlQHZnZXIua2VybmVsLm9yZwoKUGxlYXNlIGRyb3AgdGhlIHN0YWJsZSB0YWcuIFRoaXMg
aXMgbm90IGEgY3JpdGljYWwgZml4IHRvIGJhY2twb3J0LgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/
4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
