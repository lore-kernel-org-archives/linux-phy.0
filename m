Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB53A606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 15:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kK+eJyOc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQuGfQOS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mc76hLHVjCHgWND/MHvEQ5LKsDYVI0YLJ7wbDXD7oCA=; b=kK+eJyOcqpulqENKoVfOCiaxmt
	qA1+ZmRMxm+3+uoB2ODwSfwQDwhb/n0pQmCGzfUpCLfrzTsDra6nMBWMuDH3LGYdhcve+6HRlQ662
	i4rG8A+146T4yEyh28RzFEhzku0KgyO/Lcmn7j/CSuhjKOhdwgXhKsMK4GkJiYCDMJWqY14ysyPXB
	EKDkHXFGHo5M4dU0LHfchPNwuxPYNIkCF8lr+Sql5FjQxMFl6GjrZ6oLbITjbbX8yTcEtZ5J4ODTs
	E1l6tQpJM+f62ogMS+9z2UivsxLWMIhItcvmEww2aZUnFEuXP0F+rXIEBM7sGATKkpwPmsKTyx5au
	309DPMlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiD3C-00000002XEB-2CQy;
	Mon, 28 Dec 2026 15:54:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiD3B-00000002XE5-12Jh
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 15:54:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83AB760E4F;
	Mon, 28 Dec 2026 15:54:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3E51F000D9;
	Mon, 28 Dec 2026 15:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473256;
	bh=xYEQ1W8fNLRD0UvEgF/NyAprndmNBaAejPaIc2mZAI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OQuGfQOSpm3Xe9fWTGZubqBWjsbpnq2/PhvIdY/Yxh2Ojt1LmWaTI7ymDQs1O0uH8
	 JRTJ8yuHM7/P90I6dk8BUsYB9ogfrCXoN/lC6XaF49XG1fCm6+ECYHgHwiSPbECGl7
	 n1pesm1H6Bl1Nh/zFTu1+UQBI7hilwi6hmjHUzWJiNj9qtVY9UvzBnFohYqFURtF/p
	 oWPb2QWbx4PqQbePDvG5qRbEqY1iWCkASpdixh75aMTsyfNgTKjmAdDpYgtyr7Eb/g
	 ycA11PVV65kMSXr8CH9R5UJgsjanYQXj4qdeXW6jxhumSH43rrWVvckw1etd5lAUuu
	 iIJ8Esb6jBBWA==
Message-ID: <sashiko-outbox-290591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-pcie: Fix the second lane PCS writes of
 the SDX65
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-qmp-pcie-sdx65-lane1-v1-1-979e4642cf00@gmail.com>
References: <20261228-qmp-pcie-sdx65-lane1-v1-1-979e4642cf00@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 15:54:15 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tOiBxbXAtcGNp
ZTogc3dpdGNoIFNEWDY1IHRvIHY1XzIwIG9mZnNldHMgaW5zdGVhZCBvZgogIGVkaXRpbmcgdjZf
MjAKLS0KCmNvbW1pdCA3MDIyNmNiN2Q2YzU4NTgxZDVhZDNlOWRiNWMyYzU0ODMyZTIzMDU3CkF1
dGhvcjogQ2hyaXN0b3BoZXIgR3JpZmZpbiA8Y2hyaXN0b3BoZXJncmlmZmluMDVAZ21haWwuY29t
PgoKcGh5OiBxY29tOiBxbXAtcGNpZTogRml4IHRoZSBzZWNvbmQgbGFuZSBQQ1Mgd3JpdGVzIG9m
IHRoZSBTRFg2NQoKVGhpcyBjb21taXQgYWRkcyB0aGUgLnBjc19sYW5lMSBvZmZzZXQgdG8gcW1w
X3BjaWVfb2Zmc2V0c192Nl8yMCBzbyB0aGF0CnRoZSBTRFg2NSBQSFkgd3JpdGVzIGl0cyBzZWNv
bmQtbGFuZSBQQ1MgcmVnaXN0ZXJzIGF0IDB4MWUyNCBhbmQgMHgxZTI4Cmluc3RlYWQgb2YgMHgy
NCBhbmQgMHgyOC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29t
LXFtcC1wY2llLmMgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtcGNpZS5jCj4g
aW5kZXggODVjMDRjNTA2NzQzOS4uMDg5YmM0OGY4YTY0ZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJz
L3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtcGNpZS5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVh
bGNvbW0vcGh5LXFjb20tcW1wLXBjaWUuYwo+IEBAIC00MjMxLDYgKzQyMzEsNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IHFtcF9wY2llX29mZnNldHMgcW1wX3BjaWVfb2Zmc2V0c192Nl8yMCA9IHsK
PiAgCS5zZXJkZXMJCT0gMHgxMDAwLAo+ICAJLnBjcwkJPSAweDEyMDAsCj4gIAkucGNzX21pc2MJ
PSAweDE0MDAsCj4gKwkucGNzX2xhbmUxCT0gMHgxZTAwLAo+ICAJLnR4CQk9IDB4MDAwMCwKPiAg
CS5yeAkJPSAweDAyMDAsCj4gIAkudHgyCQk9IDB4MDgwMCwKCltTZXZlcml0eTogTG93XQpTaG91
bGQgc2R4NjVfcW1wX3BjaWVwaHlfY2ZnIHN3aXRjaCBpdHMgLm9mZnNldHMgZmllbGQgdG8KJnFt
cF9wY2llX29mZnNldHNfdjVfMjAgaW5zdGVhZCBvZiBhZGRpbmcgLnBjc19sYW5lMSB0bwpxbXBf
cGNpZV9vZmZzZXRzX3Y2XzIwPwoKU0RYNjUgdXNlcyBhIFFNUCB2NS4yMCBQSFksIGFuZCBxbXBf
cGNpZV9vZmZzZXRzX3Y1XzIwIGFscmVhZHkgZGVmaW5lcwoucGNzX2xhbmUxID0gMHgxZTAwIGFs
b25nIHdpdGggaWRlbnRpY2FsIG9mZnNldHMgZm9yIGV2ZXJ5IG90aGVyIGJsb2NrLgpOb25lIG9m
IHRoZSBRTVAgdjYuMjAgUEhZcyBkZWZpbmUgYSBwY3NfbGFuZTEgdGFibGUgb3IgcmVnaXN0ZXIK
ZGVmaW5pdGlvbnMgaW4gcGh5LXFjb20tcW1wLXBjcy1wY2llLXY2XzIwLmguCgpCZWNhdXNlIHBj
c19sYW5lMSBvZmZzZXRzIHZhcnkgYWNyb3NzIFFNUCB2ZXJzaW9ucyAoMHgxNDAwIG9uIHY1IHZl
cnN1cwoweDFlMDAgb24gdjUuMjApLCBhZGRpbmcgYW4gdW52ZXJpZmllZCAweDFlMDAgdG8gcW1w
X3BjaWVfb2Zmc2V0c192Nl8yMApkdXBsaWNhdGVzIHFtcF9wY2llX29mZnNldHNfdjVfMjAgYW5k
IHJpc2tzIG1pc3Byb2dyYW1taW5nIGlmIGEgZnV0dXJlClFNUCB2Ni4yMCBQSFkgYWRkcyBhIHBj
c19sYW5lMSB0YWJsZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjgtcW1wLXBjaWUtc2R4NjUtbGFuZTEtdjEtMS05NzllNDY0
MmNmMDBAZ21haWwuY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgt
cGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcGh5Cg==
