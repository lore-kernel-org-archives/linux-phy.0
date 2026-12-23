Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D667260A2612
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MC+5nWMT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5J2uLYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZeGupWVkXBT7RbkYfpH9IDSL9LO1g4bEWU29lNRHP2g=; b=MC+5nWMT/QdYn1XZA0BT+yv3ds
	a28CkxsAW6o1+WFL8NCFPjcO3yN2doIW3YqD1JLG/tBFqJZI4AVO6dmUxRyKgsrO+ZNdMvQteAv3s
	FuQEbJlGEkK6HLLc6DmDXvo9cFlUYXleLyqcg0KbKIJ1lb60rQhKBRMKkva1YZyrLMvMpRAfpottU
	lv653aKaqBOJTWaCJ8SzxgdfM9KYJR8BT7QxuNgt8Bdg6NDtzKWa7id/oF74F0U4HEUn57kIU23Vc
	yfgT5ku/7fIlYJPZv9RnkRDJpb02bFG51Gj9eRdjR02/vi7/YfGJCkNZIKCHS8l1OmtIUSD/dvn/u
	Gok/xyYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMr-0000000DTt6-1A5l;
	Wed, 23 Dec 2026 13:26:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMo-0000000DThp-0Lnu
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A58E62035;
	Wed, 23 Dec 2026 13:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEEB1F00AC4;
	Wed, 23 Dec 2026 13:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032412;
	bh=xdA/84VT6dKm4xOy6PHJ/syqOKeiqyWVgoGpBBy/YLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f5J2uLYgDyec6pyipBKcaB9yZYDB/eHgcUssLQ63D3RDKIYfQCx3T5eMCNe8e7hGR
	 SDMPeDB9vUHPhmAQ8V0sX1+UkZYFo4B+fgMu6xgMTTezSAq6Cmck5vXf5t9s26JjSs
	 vz2GjpWwQ6CoSzy62URsO1k1M12uZD5atYPUQ9swxnc3DRNUMLcPqofGiV4k6upNww
	 ShUEtYzT9CIPfZVyJEZuD4u0uo0477icZAaZbiOfOVeoNiEg+/s+7LFJwohO48v4xe
	 S+qJTs1v1Fq1X0Gtvt1kt7S1f2Wm6/QCCkJeBc4eJ5fhorvzrZN7uWN5lbW1To8Ibp
	 fGjk/5MWQR+KA==
Date: Wed, 23 Dec 2026 18:56:46 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, raviteja.garimella@broadcom.com, kishon@kernel.org, 
	neil.armstrong@linaro.org, linux-phy@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] phy: broadcom: ns2-usbdrd: Cancel extcon work on teardown
Message-ID: <ayvMA6p-axL_ZC5S@debian>
References: <20261128110237.875444-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261128110237.875444-1-202300460064@mail.sdu.edu.cn>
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

T24gU2F0LCBOb3YgMjgsIDIwMjYgYXQgMDc6MDI6MzdQTSArMDgwMCwgVGlhbiBYdWVjaGVuIHdy
b3RlOgo+IEZyb206IFRpYW4gWHVlY2hlbiA8MjAyMzAwNDYwMDY0QG1haWwuc2R1LmVkdS5jbj4K
PiAKPiBUaGUgR1BJTyBpbnRlcnJ1cHRzIHF1ZXVlIGRlbGF5ZWQgd29yayB0aGF0IHVzZXMgdGhl
IGV4dGNvbiBkZXZpY2UuCj4gUmVnaXN0ZXIgYSBtYW5hZ2VkIGNhbmNlbGxhdGlvbiBiZWZvcmUg
cmVxdWVzdGluZyB0aGUgaW50ZXJydXB0cyBzbwo+IHRlYXJkb3duIHJlbGVhc2VzIHRoZSBJUlFz
IGFuZCBkcmFpbnMgdGhlIHdvcmsgYmVmb3JlIGV4dGNvbiBjbGVhbnVwLgo+IAo+IFRoaXMgaXNz
dWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMgYW5hbHlzaXMgdG9vbCB1bmRlciBkZXZlbG9wbWVu
dC4KPiAKPiBGaXhlczogNzg3ZjI0NTQzYzRhICgicGh5OiBwaHktYmNtLW5zMi11c2JkcmQ6IEJy
b2FkY29tIFVTQiBEUkQgUEhZIGRyaXZlciBmb3IgTm9ydGhzdGFyMiIpCj4gU2lnbmVkLW9mZi1i
eTogVGlhbiBYdWVjaGVuIDwyMDIzMDA0NjAwNjRAbWFpbC5zZHUuZWR1LmNuPgoKUmV2aWV3ZWQt
Ynk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFs
Y29tbS5jb20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k
4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1waHkK
