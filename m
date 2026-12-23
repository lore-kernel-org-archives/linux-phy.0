Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBBE606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dGBnuUyf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3aqNgKJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/rGcwhkXwqrXE/QJPSrdjNHvyAe4/9PfUH770f4YN+0=; b=dGBnuUyfT1GpMUgEd+eMJI2rq0
	1vTkNOVEKgslLPtiJkzpXh/pgSL+jQssF9SK7qxotRtVeoiidnfTV7KQzGQM3FZPgwuS2sYVZk6GX
	T1gnR87sdRFo7ST/E1Ju2panif/v2C78JUQVPv4ZFIfEQpOTP52YgbTwuf43xUmNfSAz/DuLCqOP9
	BkmgUhKHRBa8enNDS8lAp61icG2OZrnp5bqy8rqeeTysLuyuxYYxuyR+DFcpSVdeO1IKLwj5mqPj+
	PeTMMRZ8ZAi22T9Wa1HZkYFMSuiAGVdAzlr803v2Xz+IJrpLbIZ4dBJUosZkEVWA2UF3sWFb/rHJ9
	kf/5f9nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN92-0000000Dc5k-1rAW;
	Wed, 23 Dec 2026 14:16:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN90-0000000Dc5d-2cDM
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 14:16:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E37543E41;
	Wed, 23 Dec 2026 14:16:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035CA1F000D9;
	Wed, 23 Dec 2026 14:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035401;
	bh=Mx1L4zuIUOvz4K/CrXWr8Oyp3FviYa4PZAo/+T6kMoE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3aqNgKJfFzxbEi3nxDtPr/Q5NsUnTi2zAe1sTUXHNVnCTPwZmuNesDt1ILiVddUq
	 LG7VBFyDz0ed7WEgDdb5r0qckao7sbx9KqtIrrpb/Yefs/mA00ACYCsYSOon3pPMYa
	 ryhFNfqSMJ7M7mgtqfmjVii1HUrRDm8e6fko2/giWIXRP31jTZGrDViQ0DUcmBHMUJ
	 6hP1HRfRabC+OVjH+7PQhjtysRK5lnR0byGhmBy/Hccf7gBCFAF9Lz0GNG2c/k4vsk
	 j25LfT0yyoq8GIvLWUrejPntBXfFEnZSiUSWwns1bNXPvf50EQhdmfXW6su0IJoXs7
	 2b6r7Ih4mohdw==
Date: Wed, 23 Dec 2026 19:46:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: eswin: eic7700-sata: select REGMAP_MMIO
Message-ID: <ayvXvFMTiNhmoNxS@debian>
References: <20261130130935.80028-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130130935.80028-1-hppiscas@163.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDk6MDk6MzVQTSArMDgwMCwgUGVuZ3BlbmcgSG91IHdy
b3RlOgo+IHBoeS1laWM3NzAwLXNhdGEuYyBpbml0aWFsaXplcyBhbiBNTUlPIHJlZ21hcCB1c2lu
Zwo+IGRldm1fcmVnbWFwX2luaXRfbW1pbygpLCBidXQgUEhZX0VJQzc3MDBfU0FUQSBkb2VzIG5v
dCBzZWxlY3QKPiBSRUdNQVBfTU1JTy4gVGhlIGRyaXZlciBjYW4gdGhlcmVmb3JlIGJlIGVuYWJs
ZWQgd2l0aG91dCB0aGUKPiByZXF1aXJlZCByZWdpc3Rlci10cmFuc3BvcnQgaW1wbGVtZW50YXRp
b24gYW5kIGZhaWwgdG8gYnVpbGQuCj4gCj4gU2VsZWN0IFJFR01BUF9NTUlPIHNvIHRoZSBiYWNr
ZW5kIGlzIGVuYWJsZWQgYXQgdGhlIGxpbmthZ2UgbGV2ZWwKPiByZXF1aXJlZCBieSB0aGlzIGNv
bnN1bWVyLCByYXRoZXIgdGhhbiByZWx5aW5nIG9uIGFub3RoZXIgZHJpdmVyIHRvCj4gcHVsbCBp
dCBpbi4KPiAKPiBUaGUgaXNzdWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMtYW5hbHlzaXMgdG9v
bCBhbmQgbWFudWFsbHkgcmV2aWV3ZWQuCj4gCj4gRml4ZXM6IDY3ZWU5Y2NhYTM0YSAoInBoeTog
ZXN3aW46IENyZWF0ZSBlc3dpbiBkaXJlY3RvcnkgYW5kIGFkZCBFSUM3NzAwIFNBVEEgUEhZIGRy
aXZlciIpCj4gU2lnbmVkLW9mZi1ieTogUGVuZ3BlbmcgSG91IDxocHBpc2Nhc0AxNjMuY29tPgoK
UmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFt
QG9zcy5xdWFsY29tbS5jb20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqng
r40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdAps
aW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
