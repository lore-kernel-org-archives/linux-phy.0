Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E45B606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bilrmcQx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abDsMABU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K29UWsC8P/JQWKze0eLfOSSy9b0g+84UjQoFVsE1Tc8=; b=bilrmcQxxVfy7Qqh5ytIj6pIIp
	lDKTzeKUk0JKamLAvzbFDbPU70jF7KX01oCmS4ZBMVkNP08dKbyymmWWySJjq5waULx8fHtWfX4lS
	h7SgtIRxnPMLleEH7MVN70X54OrGxinqTU/HME57BGZGkVUI9usQN44Nl8Zn00lLjHbn3L8+f31Ut
	Hgn7Jh5+WhhW/CYih/RL0/KMahiSvAxcN27u6GqT1i3G1Oe5IBFcTiDkq5ZWtnDKTBDwpYRkglDsk
	7rHoULmt2lUPiOXsVCaOgfj9pYTOrj2Jyx8Hl4s6fDGyJOsOimS9rd3tuwFnJCHDUW+j2zDMNNRUy
	pZeKRWDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Ov-0000000EIb8-0RVm;
	Thu, 03 Dec 2026 10:50:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Ot-0000000EIX0-1SyI
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:50:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E87943359;
	Thu,  3 Dec 2026 10:50:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FA71F00893;
	Thu,  3 Dec 2026 10:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295054;
	bh=ZREXwA2ZU8S3IjP0eHT+FjWePf13obdhWyJFInwQubw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=abDsMABUr3DtQgX9qVGwjtO9CUaXkdOL2TGIIBRoqBMTzGKiXBvnfz6xGxOjlcUcN
	 oTneuZn2SH91ukMN5RcxzadYLttcZA/i4gF6frx63VU3BRtMiqI5mpxJzhibNl6aGy
	 7eOKjmJzTrZOhCkmE2GWtKa69Web5AF0hBhUXSoV/uelOh1auVXaQkw434pMetxqmK
	 wHLS7z9O7TdkrzP8GPPyUCTYHhj2M72dkci1NPV3sGAkvtdHj1h54y55WQCGS92OXH
	 6+Lptmxy5WtLuCmJ0vy2tmbf2BD/A0IQ+X2eL0JxgR96v9RzaIuUvin0KGYluYc8Mv
	 IGdZi7ZMnqirw==
Message-ID: <sashiko-outbox-247613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 10:50:53 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21zbS9kcHU6IGluYWNj
dXJhdGUgY29tbWl0IG1lc3NhZ2UgZmFpbHVyZSBtb2RlIGFuZCBvbWl0dGVkCiAgZW51bSB1cGRh
dGUKLS0KCmNvbW1pdCAxY2VkYmFjYzVhMTgzY2JjN2E0ODE5ZWZhMjU2ODBjOTQ4YzVhZDhiCkF1
dGhvcjogTmFiaWdlIEFhbGEgPG5hYmlnZS5hYWxhQG9zcy5xdWFsY29tbS5jb20+Cgo+IGRybS9t
c20vZHB1OiBBZGQgbWlzc2luZyBJTlRGXzkvSU5URl8xMCBpbnRlcnJ1cHRzCj4KPiBOb3JkIHJl
cXVpcmVzIElOVEZfOSBhbmQgSU5URl8xMC4gSG93ZXZlciwgZW51bSBkcHVfaHdfaW50cl9yZWcg
cmVsaWVzCj4gb24gYWxsIE1EUF9JTlRGbl9JTlRSIGVudHJpZXMgYmVpbmcgc2VxdWVudGlhbCDi
gJQgTURQX0lOVEZuX0lOVFIoKSBtYWNybwo+IGNvbXB1dGVzIHRoZSBpbnRlcnJ1cHQgaW5kZXgg
YXMgTURQX0lOVEYwX0lOVFIgKyAoaW50ZiAtIElOVEZfMCkuCj4gQXBwZW5kaW5nIElOVEZfOSBh
bmQgSU5URl8xMCBhZnRlciB0aGUgdGVhciBlbnRyaWVzIHdvdWxkIGJyZWFrIHRoaXMKPiBhc3N1
bXB0aW9uLCBjYXVzaW5nIERTSSB0ZWFyIGludGVycnVwdHMgb24gZXhpc3RpbmcgcGxhdGZvcm1z
IHRvIG1hcCB0bwo+IHdyb25nIGludGVycnVwdCByZWdpc3RlcnMuCj4KPiBGaXggdGhpcyBieSBp
bnNlcnRpbmcgTURQX0lOVEY5X0lOVFIgYW5kIE1EUF9JTlRGMTBfSU5UUiBiZWZvcmUKPiBNRFBf
SU5URjFfVEVBUl9JTlRSIGFuZCBNRFBfSU5URjJfVEVBUl9JTlRSLCBrZWVwaW5nIHRoZSBzZXF1
ZW50aWFsCj4gYmxvY2sgaW50YWN0LiBBZGQgdGhlIGNvcnJlc3BvbmRpbmcgcmVnaXN0ZXIgZW50
cmllcyB0bwo+IGRwdV9pbnRyX3NldF83eHh4IGFuZCBkcHVfaW50cl9zZXRfMTN4eC4KPgo+IFNp
Z25lZC1vZmYtYnk6IE1haGFkZXZhbiBQIDxtYWhhZGV2YW4ucEBvc3MucXVhbGNvbW0uY29tPgo+
IFNpZ25lZC1vZmYtYnk6IE5hYmlnZSBBYWxhIDxuYWJpZ2UuYWFsYUBvc3MucXVhbGNvbW0uY29t
PgoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSBjb21taXQgbWVzc2FnZSBhY2N1cmF0ZSBhYm91dCB3
aGF0IGJyZWFrcyBpZiBNRFBfSU5URjlfSU5UUiBhbmQKTURQX0lOVEYxMF9JTlRSIGFyZSBwbGFj
ZWQgYWZ0ZXIgdGhlIHRlYXIgZW50cmllcz8KCkV4aXN0aW5nIHBsYXRmb3JtcyBkbyBub3QgZGVj
bGFyZSBJTlRGXzkgb3IgSU5URl8xMCwgYW5kIHRoZSBpbnRlcnJ1cHQKdGFibGVzIHVzZSBkZXNp
Z25hdGVkIGluaXRpYWxpemVycyBrZXllZCBieSBlbnVtIGRwdV9od19pbnRyX3JlZyB2YWx1ZXMs
CnNvIGV4aXN0aW5nIERTSSB0ZWFyIGludGVycnVwdHMgd291bGQgc3RpbGwgbWFwIHRvIHRoZSBz
YW1lIHJlZ2lzdGVycy4KCkluc3RlYWQsIHBsYXRmb3JtcyB1c2luZyBJTlRGXzkgb3IgSU5URl8x
MCB3b3VsZCBicmVhaywgYmVjYXVzZQpNRFBfSU5URm5fSU5UUigpIHdvdWxkIHJlc29sdmUgdGhv
c2UgaW50ZXJmYWNlcyB0byBNRFBfSU5URjFfVEVBUl9JTlRSCmFuZCBNRFBfSU5URjJfVEVBUl9J
TlRSIGluIGRwdV9od19pbnRyX2luaXQoKS4KCkZyYW1pbmcgdGhpcyBhcyAiRml4IHRoaXMiIGZv
ciBleGlzdGluZyBwbGF0Zm9ybXMgYWxzbyByZWFkcyBsaWtlIGEKcmVncmVzc2lvbiBmaXggcmF0
aGVyIHRoYW4gbmV3LWhhcmR3YXJlIGVuYWJsZW1lbnQsIGFuZCB0aGUgY2hhbmdlbG9nCm9taXRz
IHRoZSBhZGRpdGlvbiBvZiBJTlRGXzkgYW5kIElOVEZfMTAgdG8gZW51bSBkcHVfaW50ZiBpbgpk
cml2ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVfaHdfbWRzcy5oLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMy1ub3Jk
LWRydi1kdC12NC0wLWE4OTlkMjNhZjA3YUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NQoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
