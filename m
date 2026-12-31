Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97D4606A683
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U/yQa/Vb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nln0m40B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MBXzmB3Jr9jYkb1SsUdryuS21+OZHCNcmispGv621hs=; b=U/yQa/Vb80NH+NqHAEojncxtvY
	cnFpuPDRgTBHmPloIuqctHheLKFzd87BqLjMg2pyjGLW/U80tjSK81hO9DR/Ve3SJ+9I1tUPHe5Hp
	1uHrHI3p9Z78vhWMjYcvhnmoBk91QFXPVmRlmqIYP2NXBRv1tvBTUWmTRmyl3S1NANFmA8hInYLij
	JK4fuiTcRAT4WbGR8kdsRsloAgC7jteECI51QhQx+3x1GL/dq3YP562VNM4bjW1YJUeD7Kj11YXSZ
	yjyMkzyPhu63hQd6jaJPoaie7qSJlYiPZAu0NxIBULbI89Ll9ZylWtmzWEWVHGFHCOBPBhgMDBn9C
	Mt72TEgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjI5v-00000000Fdv-19R2;
	Thu, 31 Dec 2026 15:29:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjI5u-00000000Fdo-0jrj
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:29:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8CA2340285;
	Thu, 31 Dec 2026 15:29:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F7F1F000C4;
	Thu, 31 Dec 2026 15:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730973;
	bh=LjHeVQWvKXtR1a/fvCc94RDEe2ayi5hT31aOrFvnSVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nln0m40BYNo0pVT7epE4f0crcIF/aY1sZmQVQtBMaIe1aJPYa8/D9sT/wDoNbmTb/
	 EwD7jzBRkaBsm/JyXdrKdXtBD8Ztj40clVEqPO/PSZk3zxXPm0ZVHn0ascsMKhecGl
	 NF/rpOlqWm2bY99ujiz8BzOUoVchx40KRZN+1Cb//qdGk91xMAsjvTCk1Cr7dLwb2W
	 6jdzdLJeUpH9fp3at4FsI+RmkoGIDAOnzecJtj0UW+fO+RVaXte4qvmS6TSRPnXOk6
	 U9W5PRsD66QZq1x2Lhu5NhnI6GBEhQFCFRPE/9ZiL5qv837NCRJDei9qrpY2VBBL0i
	 a+EGVBhE7Bm3g==
Message-ID: <sashiko-outbox-294063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
 <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 15:29:32 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gQVJNOiBkdHM6IHFjb206IG1p
c3NpbmcgYmlhcy1kaXNhYmxlIGluIGhzaWNfaHViX3JzdF9kZWZhdWx0Ci0tCgpjb21taXQgMjQ2
MzU0M2RhMTQ1OWI3ZWQxNDBkZWJkMjEzNDZlNGRhODFmNmY2YQpBdXRob3I6IERtaXRyeSBCYXJ5
c2hrb3YgPGRtaXRyeS5iYXJ5c2hrb3ZAb3NzLnF1YWxjb21tLmNvbT4KCkFSTTogZHRzOiBxY29t
OiBhcHE4MDc0LWRyYWdvbmJvYXJkOiBlbmFibGUgdGhlIEhTSUMgaG9zdAoKVGhpcyBjb21taXQg
ZW5hYmxlcyB0aGUgSFNJQyBob3N0IGNvbnRyb2xsZXIgb24gdGhlIEFQUTgwNzQgRHJhZ29uQm9h
cmQKYW5kIGRlc2NyaWJlcyB0aGUgb25ib2FyZCBTTVNDIFVTQjQ2MDQgaHViIGFsb25nIHdpdGgg
aXRzIFBNODk0MSByZXNldApHUElPIHBpbmN0cmwgc3RhdGUgYW5kIHBvd2VyIHN1cHBsaWVzLgoK
PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLWFwcTgwNzQtZHJhZ29u
Ym9hcmQuZHRzIGIvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLWFwcTgwNzQtZHJhZ29uYm9h
cmQuZHRzCj4gaW5kZXggOTZkOGY3ZWI2ZTg2Mi4uYWNmMWJjYTgxOGY2ZSAxMDA2NDQKPiAtLS0g
YS9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5kdHMKPiAr
KysgYi9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5kdHMK
PiBAQCAtMjA4LDYgKzIwOCwxNCBAQCAmbWRzcyB7Cj4gIH07Cj4gIAo+ICAmcG04OTQxX2dwaW9z
IHsKPiArCWhzaWNfaHViX3JzdF9kZWZhdWx0OiBoc2ljLWh1Yi1yc3Qtc3RhdGUgewo+ICsJCXBp
bnMgPSAiZ3BpbzgiOwo+ICsJCWZ1bmN0aW9uID0gIm5vcm1hbCI7Cj4gKwkJZHJpdmUtcHVzaC1w
dWxsOwo+ICsJCXFjb20sZHJpdmUtc3RyZW5ndGggPSA8UE1JQ19HUElPX1NUUkVOR1RIX01FRD47
Cj4gKwkJcG93ZXItc291cmNlID0gPFBNODk0MV9HUElPX1ZQSD47Cj4gKwl9OwoKW1NldmVyaXR5
OiBMb3ddClNob3VsZCBoc2ljX2h1Yl9yc3RfZGVmYXVsdCBhbHNvIHNldCBiaWFzLWRpc2FibGUs
IGxpa2UKdXNiM19kZXZfcmVzZXRfZGVmYXVsdCBpbiB0aGUgc2FtZSBwbTg5NDFfZ3Bpb3Mgbm9k
ZT8KCldpdGhvdXQgYSBiaWFzIHByb3BlcnR5LCBwbWljX2dwaW9fY29uZmlnX3NldCgpIGtlZXBz
IHdoYXRldmVyIHB1bGwKcG1pY19ncGlvX3BvcHVsYXRlKCkgcmVhZCBmcm9tIGhhcmR3YXJlLCBh
bmQgcG1pY19ncGlvX2RpcmVjdGlvbl9vdXRwdXQoKQpkb2VzIG5vdCBjbGVhciBpdC4gIElmIHRo
ZSBib290bG9hZGVyIGxlYXZlcyBhIHB1bGwgZW5hYmxlZCBvbiBncGlvOCwgdGhlCnB1c2gtcHVs
bCBvdXRwdXQgZmlnaHRzIGl0LCBjYXVzaW5nIHN0YXRpYyBsZWFrYWdlLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIzMS1tc204
OTc0LXVzYi1oc2ljLXYzLTAtZDQ4ZGJkZWRiNDVkQG9zcy5xdWFsY29tbS5jb20/cGFydD03Cgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
