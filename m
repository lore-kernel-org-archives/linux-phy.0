Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C656606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SswrNeBy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoH00BGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IHA/eGURNOU05A4TBkAmePEWrJZN6T1mI5WhPq28L6s=; b=SswrNeBytxdHXCRj3/d57vDCuK
	TKSa3wPocrbyANFvo0Jbu6ZX0vZM8ry1xEaZcqhNtuXytn5wVuTj1bTnfB9l17uqahLKS/O0x1JOs
	Wkth40Z+Q1fTmos5Fun1xf5797NNd8qxa9QMBvPF+DJt94CtFRrAeCGyBhQDeB6GVmesytcr2N3Wy
	UeQJcD08FX6CGwox5B+7Iw8jIQiabrkWuy12UtfET1O6fZUuaaHP05n8veEaehn2oGG/8NhV8lCRp
	aXASgb+fyGQMT3dDBK2MtUAoXxKzfQO2T3Ay0R6aH+euDQrAH7a3h6sj2c6BZ3FrGgMLS5iP8otHZ
	j6XidskA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP8M-0000000Dneg-0sKW;
	Wed, 23 Dec 2026 16:24:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP8K-0000000DneO-3yay
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:24:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75F1F4120A;
	Wed, 23 Dec 2026 16:24:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523931F000D9;
	Wed, 23 Dec 2026 16:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043048;
	bh=pZ2fDL62Cd9+DeVUoW3H68+lgPYu+p9Vtq/dHpOimj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QoH00BGrPx7iE6kaQ+LcYAj3E5e3oIyVuQZ2AnjwfC/glpArnVKQsBqwZ1uT1TOpB
	 4EriURwie0L9aqIsECFPp4l1Yg8UFjYeyumdcN3Ps24vlizI5EVEmJ0dOJiNwr2U65
	 r723J9VjWNDNmMN0UA/288FUSceCAGh/neRfGN8G0pJjcswcI9NHMpJf9hohoWYc1G
	 7dbND9GykH9NQ5mNZrGCcoW/yLcxGXfONYpCrXw2jFxjbom5aq7LFWAZgOg+zvdijV
	 hCo6UeyV526o4lWByQZxl1+n+c0ajtAJeqtY3zHRwogBhMDxfjHhogMO+vxOYDsloo
	 /oYzTGODauZxA==
Date: Wed, 23 Dec 2026 21:54:01 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, JC Kuo <jckuo@nvidia.com>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-tegra@vger.kernel.org, linux-phy@lists.infradead.org, Wayne Chang <waynec@nvidia.com>
Subject: Re: [PATCH v2 0/2] Update USB PHY fuse calibration for Tegra264
Message-ID: <ayv1jPiKUkmijigB@debian>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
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

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDI6NTI6MTZQTSArMDAwMCwgSm9uIEh1bnRlciB3cm90
ZToKPiBUaGlzIHNlcmllcyBhZGRzIGFkZGl0aW9uYWwgZnVzZSBjYWxpYnJhdGlvbiBmb3IgdGhl
IFVTQiBQSFkgb24KPiBUZWdyYTI2NC4gVGhlIGZpcnN0IHBhdGNoIHNpbXBseSBhZGRzIHRoZSBk
ZWZpbml0aW9ucyBmb3IgdGhlCj4gYWRkaXRpb25hbCBmdXNlIHJlZ2lzdGVycyBhbmQgdGhlIHNl
Y29uZCBwYXRjaCB1cGRhdGVzIHRoZSBUZWdyYSBVU0IgUEhZCj4gZHJpdmVyIHRvIHVzZSB0aGVz
ZSByZWdpc3RlcnMuIEdpdmVuIHRoYXQgdGhlIGZpcnN0IHBhdGNoIGlzIHRyaXZpYWwgYW5kCj4g
dGhlcmUgYXJlIG11bHRpcGxlIHN1YnN5c3RlbXMgdG91Y2hlZCBieSB0aGlzIHNlcmllcywgaXQg
aXMgcHJvYmFibHkKPiBzaW1wbGVyIHRvIG1lcmdlIGJvdGggdmlhIHRoZSBQSFkgc3Vic3lzdGVt
IHdpdGggVGhpZXJyeSdzIEFDSy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBKb24gSHVudGVyIDxqb25h
dGhhbmhAbnZpZGlhLmNvbT4KClJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1h
bml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBNYW5pCgotLSAK4K6u4K6j
4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
