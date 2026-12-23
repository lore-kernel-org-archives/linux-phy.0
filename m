Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB0D606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RK6sFzHZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgxescIK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eZL4kXzw/SQx2UfriHWcMQ5nJ+XD0GDeywmYc+O9+uc=; b=RK6sFzHZSe1ASQryjXLBCl3wQs
	eciJNvu/WZEek/0g6Rc/Ghp/86gb2af60T5tRuDfjuGnqs/jUlbBQemZSNfZt6TY9o3ZraKZlm0kF
	eBjqoXzVZibdtJVwcqZ+HZOttr6nJqHEItheLekRehSaiwo0P7GAvli99K55NDP/ByAFVgiwAlio4
	jpm+vQFp9dmZxJw4YpxaZYYf8xzRqMZ3nRHwu60Chs1R8OsWPzsFuND+aUFeh+FUxMNv1TtGqJq/a
	KcGV0mfo6qxwn7AnzbpKXBQxxSxyqzKboYeqWzcPWTtiVV8Jafy8XFD4E5htk5SeoDMOzPTAhKqwm
	8KDo0icQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPLK-0000000DpX7-0MVJ;
	Wed, 23 Dec 2026 16:37:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPL6-0000000DpTb-0wzD;
	Wed, 23 Dec 2026 16:37:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8EDE9612AD;
	Wed, 23 Dec 2026 16:37:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0211F000DB;
	Wed, 23 Dec 2026 16:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043839;
	bh=u2VehmI78DNYQyIh4SZAqPZQwI6DqBpUilW+OwzNhMc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FgxescIKtaV9kHcpcBeH97AEFttKuCYOTj+dc6ewP4TDZwURS7KTN5yTCZn/kZox+
	 NNA+RkZfecEtX+FFQuyDDfYNSfwcFp88SkOx2OW+TcU8kiqjutvKIcg1tk+LtVvwoO
	 c8iDWjNu24nioJEPu3pWKPqd45S2wqsC43EuSLZn9/MtMFqx8UxPUDPo+R1euzDhlf
	 crNCCzihsLCSAf1AMTlK1AaIbnX1SNwKWX1/PXj4BKh6px5O0zrBC0wj7Nnw9AEgA9
	 L7Lx1mzkPYYbWYwkOa0ZqfW/lYkFlXE4VtvaVXNPcsW1t0C8rQthdwCbxS+JE5B4Vf
	 Kgy+rRHyz2utw==
Date: Wed, 23 Dec 2026 22:07:09 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
Message-ID: <ayv4pzEear0r5y7f@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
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

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NTZBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBTaW5jZSB0aGUgcmVzZXQgY29udHJvbHMgb2J0YWluZWQgaW4gdGhlIERDLVBIWSBkcml2
ZXIgYXJlIGV4Y2x1c2l2ZWx5Cj4gdXNlZCBieSB0aGUgREMtUEhZLCB1c2UgZXhjbHVzaXZlIHJl
c2V0IGNvbnRyb2wgcmVxdWVzdCBBUEkgY2FsbHMuCj4gCj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2Ug
aW50ZW5kZWQuCj4gCj4gU3VnZ2VzdGVkLWJ5OiBQaGlsaXBwIFphYmVsIDxwLnphYmVsQHBlbmd1
dHJvbml4LmRlPgo+IFNpZ25lZC1vZmYtYnk6IEphc29uIFlhbmcgPGphc29uOTgxNjZAZ21haWwu
Y29tPgoKUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRo
YXNpdmFtQG9zcy5xdWFsY29tbS5jb20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43g
rqPgrqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcg
bGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
