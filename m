Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BA9606A337
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 12:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3nAlB3Ny;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQAYhLkz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TJ7GZkfhivbXsuCqpnrcFPnGivYi/1HRXOgdx3OLH6A=; b=3nAlB3NyWfL2wrfCUfjzh47Q4t
	/mOmhzvnWz8C6QI7UGIaE+0aibuoJpMKXO79RcjQfRuHN8KsIOjiAEpbgIIR9rqkSgrpZpg80N3XW
	0eUFVPblpPOJ2a2RkQ2qucLznoLZOY3LMFfHNRxWJif/gOxby7sUeGG5Dhjbtkwg237nXfDemNSjc
	P/a5Y9qzwfFy1IjE7YzqdC6SWl13JGg0q0Ec/oToj/E5zZ77DzPDl2PQjgxUDybdvyJLVvTfxAzXF
	tixi8yvIgBeWVRG/3jXV9vXjxmJLpsKPcbINw/uJH9bNQLNeDrALRGeh/g3/j2t5FCRBO5b3DgBsk
	gQ2trbEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLZu-0000000DI5k-2VAr;
	Wed, 23 Dec 2026 12:36:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLZt-0000000DI5Q-04TT
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 12:36:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 622834446F;
	Wed, 23 Dec 2026 12:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F77E1F000D9;
	Wed, 23 Dec 2026 12:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029380;
	bh=4cT4IFzjlwa5wsGgjz1WiqPHMSwMoc/MwldF8TeeN4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WQAYhLkzIteENVQDWOVPjXJUJaVK5d5QTlPqiRkc7jen5IcJI8cA8aNyg5oWG8ODv
	 Jo+fxOdUHupRyWjgMg9f4qJZfhITnE/ofzeZ0OSs28APLEp9dcjIaVk+dINnrqG7HF
	 0pCXuHtlicNK1mQetBNsTJI4swq4LmP1Eztp61rFBGl6/uyeu2e5/Vn2YLCIv7xC1W
	 fc7xtllifHXKuMc2+RaRssL5guPE/bl9wO8DQeZTfIjrF2C67loz7QrfsLpNPG3j9D
	 zT6rXB2jrFYueW8qYGSNdWfKDDoSoqHNrDYvMp6poz7ffd8n3oipFO0OuEAB3VVJ29
	 qPn+pmHg2O6hw==
Date: Wed, 23 Dec 2026 18:06:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Yufeng Gao <yufeng.gao@canonical.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon <daniel.machon@microchip.com>, 
	UNGLinuxDriver@microchip.com, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] phy: microchip: build both SerDes drivers when they
 share a config value
Message-ID: <ayu_uZaYCzemlR5z@debian>
References: <20261126140521.237240-1-yufeng.gao@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126140521.237240-1-yufeng.gao@canonical.com>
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMTI6MDU6MjFBTSArMTAwMCwgWXVmZW5nIEdhbyB3cm90
ZToKPiBUaGUgTWFrZWZpbGUgYWRkcyB0aGUgdHdvIGRyaXZlcnMgd2l0aCAiOj0iIGluc3RlYWQg
b2YgIis9IjoKPiAKPiAgIG9iai0kKENPTkZJR19QSFlfU1BBUlg1X1NFUkRFUykgOj0gc3Bhcng1
X3NlcmRlcy5vCj4gICBvYmotJChDT05GSUdfUEhZX0xBTjk2NlhfU0VSREVTKSA6PSBsYW45NjZ4
X3NlcmRlcy5vCj4gCj4gV2hlbiBQSFlfU1BBUlg1X1NFUkRFUyBhbmQgUEhZX0xBTjk2NlhfU0VS
REVTIGFyZSBib3RoICd5JyBvciAnbScsCj4gYm90aCBsaW5lcyBhc3NpZ24gdGhlIHNhbWUgdmFy
aWFibGUgYW5kIHRoZSBzZWNvbmQgcmVwbGFjZXMgdGhlIGZpcnN0Ogo+IAo+ICAgb2JqLXkgOj0g
c3Bhcng1X3NlcmRlcy5vCj4gICBvYmoteSA6PSBsYW45NjZ4X3NlcmRlcy5vCj4gCj4gSW4gdGhp
cyBjYXNlLCBzcGFyeDVfc2VyZGVzIGlzIHNpbGVudGx5IG5vdCBidWlsdCBkZXNwaXRlIGVuYWJs
ZWQuIFRvCj4gZml4IHRoaXMsIHVzZSAiKz0iIChmb3IgYm90aCBkcml2ZXJzKS4KPiAKPiBGaXhl
czogMzA1NTI0OTAyYTAwICgicGh5OiBBZGQgbGFuOTY2eCBldGhlcm5ldCBzZXJkZXMgUEhZIGRy
aXZlciIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBZdWZl
bmcgR2FvIDx5dWZlbmcuZ2FvQGNhbm9uaWNhbC5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5h
biBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0g
TWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXg
rq7gr40KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
