Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E727606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 13:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R0qBJ/TY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWLS9pOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cx2Qmn8Bo7a5ERvBq32AkvD/giDdnwD1wqdcvRKrOSU=; b=R0qBJ/TYpqqDFQMtkQ53diq7f9
	ccgWm8IqAOzw3/IqyUHLVQm3rQ4SpzC7DWSIJKts64hCPq640tLYLqFM7xXy4MRoPbO7N9Cc2Lu59
	/kfxwy1M0yGimXHX01yqs/89MnSl+0f/5i2fNsqMxsodNzn9hd460k3++zkhSgWNUk7ECqxalSURz
	HJbS5yMXupEs5FxUZRpKqw9esx5WsVqKoIffLT5OBc6m86NwwOukqUsBll9oYGInU5nC5JVYbAuEU
	wBP+LsrHhHT2SeiYB0kZ/zZxWnGvnQDapQfQxeAcOcF3A0xYPVSpWB956qf4kn3Oi+FbnKI+2hmqH
	NFcZCZWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMEK-0000000DSFt-3Ny6;
	Wed, 23 Dec 2026 13:18:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMEK-0000000DSFg-1Ib3
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 13:18:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0F9D60115;
	Wed, 23 Dec 2026 13:18:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF311F000D9;
	Wed, 23 Dec 2026 13:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031887;
	bh=ymIsMPepDg84VbOdyxK5CoCN5ZuEYHKELtIV4DLmXQk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IWLS9pOTls/Vi447FS0l29s2QXQxYEWsj4bXGzAwINsow3tVA0Wno3ljZ5gCHszE6
	 cY8PeghBuXgi57ZukjdwluAxqC2KqlErdt7jZXwBqwkDw+SJcdB6Hay31qSwk4Wqec
	 Fm/siM2Fbiq5EbNL48KNcs41kFXAIzmgNIRBpF89AbkJgciKxZamyntO7fmr9OgB7l
	 +S9XVnEFzVNvJzq8kwMYchLDUTB7XLIwmZmdlccTSKycxwzsByJYye7oXbjJwPvhnU
	 eHExMU/ZgL19O/Rg2PHhDxihGD+l4f+H7uFJAcbcvZPsSsDqvHeuiJa2FS9EVbJrkr
	 mT22XeC6+lNNA==
Date: Wed, 23 Dec 2026 18:47:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document
 the QMP UFS PHY for Seca
Message-ID: <ayvKAduhuFcMewVt@debian>
References: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMTI6NDQ6MjVQTSArMDEwMCwgQmFydG9zeiBHb2xhc3pl
d3NraSB3cm90ZToKPiBEb2N1bWVudCB0aGUgUU1QIFVGUyBQSFkgZm9yIFNlY2EgU29DLiBUaGlz
IGlzIHRoZSBzYW1lIElQIGFzIE5vcmQuCj4gCj4gU2lnbmVkLW9mZi1ieTogQmFydG9zeiBHb2xh
c3pld3NraSA8YmFydG9zei5nb2xhc3pld3NraUBvc3MucXVhbGNvbW0uY29tPgoKQWNrZWQtYnk6
IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFsY29t
bS5jb20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+
4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
