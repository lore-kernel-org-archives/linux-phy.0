Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C05606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vn+qghD/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIM6GGgk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YNFyRPnSU9TE7hsf8n5+YycEvsiylH0ZrT9RHZ1YOuM=; b=vn+qghD/0pUnZcpaLxmBrKdszC
	A5CL2mAQpB4xHWm/NM/Es34raZNATQKVKUZYcI1uF1x3HcYI2l5ZFFazbX2X0uJXzTkA78Ps+Rvs/
	vQxAcl+0P9vYTb3A2hJ5MqYQGQS2ZHCyRKMcjJ5/xMr1w1GEKzvqWXID4bZkM6M9vqKaZehr21XCR
	nUCZkQi+i4KuBkjXBqEjpItN3qWQW+Hyau/wLU3v29SHTgAuYnF9b7TnJ264nH0isbEGNImPn5+XR
	Rkt++j0J8FcnpgLQdg/OeO5wQXz1Axx4B3pcH3OqQDKXaerPSYtranKXu0v4bvgiD/N9wmt/6Crpz
	N7Qlj1zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNBt-0000000DccZ-2190;
	Wed, 23 Dec 2026 14:19:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNBs-0000000Dcc9-1jrM
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 14:19:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ADEA361874;
	Wed, 23 Dec 2026 14:19:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007081F000D9;
	Wed, 23 Dec 2026 14:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035579;
	bh=19lnaGbaPbdOSsovR1Zt0FHsSm40FyaFlaUbw4xxzns=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OIM6GGgk7ZWml4Stkvrq1b1FGfCiOgyTiP9UH+5+bkBo6tw1lmvm5w47Pjajn3fMK
	 zu1F8EX4FveO9JrBe/pL74jZOeejvTQYiF/piQhv/hhAgKckcFrf/XuzZ+4o6YC6Ho
	 SML98GySIERMHA8HBHSfge+1qcvCXTEgYRM3KvreWBLBtAe4cPA6qd8nZvya80mbgz
	 zver8mKo4xqOQiTVJ5M603XY4KLes0Dyq9dZBG9kAVJi2wYgTWQdUBXKWUBrITgC7K
	 UGeITeC5Nv8YYFzbUASEzf1BsGndi+FoHYjBbCCiuOFkFekxJAUYjbqyIquy22hDf+
	 60vMMsdHVyQ/g==
Date: Wed, 23 Dec 2026 19:49:32 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Cong Nguyen <congnt264@gmail.com>, linux-phy@lists.infradead.org, 
	vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2] phy: mapphone-mdm6600: cancel delayed work on probe
 error
Message-ID: <ayvYV6MLTpCg-Jyq@debian>
References: <20261201041928.3163542-1-congnt264@gmail.com>
 <sashiko-outbox-242503@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-242503@kernel.org>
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

T24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMDQ6Mjc6MzBBTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAtIFtN
ZWRpdW1dIHBoeTogbWFwcGhvbmUtbWRtNjYwMDogZGV2cmVzIGZyZWVzIEdQSU9zIGJlZm9yZSB3
b3JrIGluCj4gICBwaHlfbWRtNjYwMF9wcm9iZSgpCj4gLSBbTWVkaXVtXSBwaHk6IG1hcHBob25l
LW1kbTY2MDA6IGFjdGl2ZSB3b3JrcyByYWNlIHdpdGggY2xlYW51cCBpbgo+ICAgcGh5X21kbTY2
MDBfcHJvYmUoKQoKQm90aCBhcmUgdmFsaWQgaXNzdWVzLiBQbGVhc2UgZml4IHRoZW0uCgotIE1h
bmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u
4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1w
aHkK
