Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C64A606A337
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VsVujhKO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Foc2R4Ij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Ggox/yCkHt/rBnhnyKBnQPUO4rDFVvRO4kzG3J3VCQ=; b=VsVujhKOu+HbDZRvROSZu2uE8j
	QQyp1TdaTSL9u4kEb4cmHeYz4oNNdDXcyevZqtBkP4MvhKq5KmkOJ0AXyoBOroFbloKQfUyC3mQ/y
	JjWXAt454CwDAIJ4zISrP9jFQ2OjVxDrRPp1ouJOrsBVAmv70RyJem+7ny8FUfyI6CF1gDYynAO7R
	9xywkIlX1g7juyms5WCo3VLDfIe0q1jMWkUbetAx+7PrhurOWxXxH2GRqvotTBZfJo7hDG2g7XVp/
	va/X83l60tJZOdCr97n63TkYnKt1WGGraXbpmV2B4IoDGCMahrJKIZO8CC/meRVkgyvf6o4fPEVzO
	Q8ckHjXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN2O-0000000DasA-0wDT;
	Wed, 23 Dec 2026 14:09:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN2M-0000000Das2-3XEs
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 14:09:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EC4B429D7;
	Wed, 23 Dec 2026 14:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68A81F000D9;
	Wed, 23 Dec 2026 14:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034990;
	bh=CDS0tvK/CUhpCa22S0s8tHP9y//WeUnlsKWoiI0NT3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Foc2R4Ij4zXqS+9vo+b5TXQ9cet6+M+uX/AlZfTo4trqLruqjHweiF5SgIWKzmp8p
	 pFqYgaf8IkQAdFhbk11i8apyXYp1/JKMibDmMiOurheaj89QNJKUBOAcqLT8fx7jfH
	 hTAzmBAVslp6gRV108oWXzbKasZAq0t1UF837GFEqhB9Nfn5QFFgKHqxPnRdhaL62h
	 F7bzXv/8/DWzQRTFiQahB+4+wpYLRj86Kg8urxcpxYVaC8Yz+VGYytPUaA+seCS0aD
	 6Iip1ieQaCZwc1QwJBVfeBOMCNxwaNEekAsP2HJvMczaQVbI6HF4mWFPG3udKq70Yf
	 TACQe47PKYs3Q==
Date: Wed, 23 Dec 2026 19:39:43 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: Vinod Koul <vkoul@kernel.org>, linux-phy@lists.infradead.org, 
	Thierry Reding <thierry.reding@gmail.com>, linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] phy: tegra: xusb: fix OF node leak on lane probe
 failure
Message-ID: <ayvV3TQQtrPDr5Nv@debian>
References: <20261109074711.1751-1-zhaofeng2@cmss.chinamobile.com>
 <20261130021449.537-1-zhaofeng2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130021449.537-1-zhaofeng2@cmss.chinamobile.com>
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMTA6MTQ6NDhBTSArMDgwMCwgemhhb2ZlbmcyIHdyb3Rl
Ogo+IEZyb206IFpoYW8gRmVuZyA8emhhb2ZlbmcyQGNtc3MuY2hpbmFtb2JpbGUuY29tPgo+IAo+
IHRlZ3JhX3h1c2JfcGFkX3JlZ2lzdGVyKCkgb2J0YWlucyBhIHJlZmVyZW5jZSB0byBlYWNoIGxh
bmUgbm9kZSB2aWEKPiB0ZWdyYV94dXNiX3BhZF9maW5kX3BoeV9ub2RlKCkuICBPbiBzdWNjZXNz
IHRoZSByZWZlcmVuY2UgaXMKPiB0cmFuc2ZlcnJlZCBpbnRvIHRoZSBsYW5lIChsYW5lLT5ucCks
IGFuZCB0aGUgZGlzYWJsZWQtbGFuZSBhbmQKPiBwaHlfY3JlYXRlKCkgZmFpbHVyZSBwYXRocyBk
cm9wIGl0LCBidXQgdGhlIHBhZC0+b3BzLT5wcm9iZSgpCj4gZmFpbHVyZSBwYXRoIChlLmcuIHRl
Z3JhX3h1c2JfbGFuZV9wYXJzZV9kdCgpIHJlamVjdGluZyB0aGUKPiAibnZpZGlhLGZ1bmN0aW9u
IiBwcm9wZXJ0eSkganVtcHMgdG8gcmVtb3ZlIHdpdGhvdXQgZHJvcHBpbmcgaXQsCj4gbGVha2lu
ZyBvbmUgbm9kZSByZWZlcmVuY2UgcGVyIGZhaWxlZCBsYW5lLgo+IAo+IERyb3AgdGhlIHJlZmVy
ZW5jZSBvbiB0aGF0IHBhdGgsIG1pcnJvcmluZyB0aGUgcGh5X2NyZWF0ZSgpIGZhaWx1cmUKPiBw
YXRoIHJpZ2h0IGFib3ZlLgo+IAo+IEZpeGVzOiA1M2QyYTcxNWMyNDAgKCJwaHk6IEFkZCBUZWdy
YSBYVVNCIHBhZCBjb250cm9sbGVyIHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6IFpoYW8gRmVu
ZyA8emhhb2ZlbmcyQGNtc3MuY2hpbmFtb2JpbGUuY29tPgo+IFJldmlld2VkLWJ5OiBNYW5pdmFu
bmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoK
VGhpcyBvbmUgc2VlbXMgbGlrZSBhIGJldHRlciBmaXg6Cmh0dHBzOi8vcGF0Y2h3b3JrLmtlcm5l
bC5vcmcvcHJvamVjdC9saW51eC1waHkvcGF0Y2gvcmMtYjEtMjAyNjExMjYtdmMtMTY2LWY5NGM2
NjkzNDUzYUBnbWFpbC5jb20vCgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqng
r40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdAps
aW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
