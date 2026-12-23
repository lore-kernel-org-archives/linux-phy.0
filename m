Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C3F606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 12:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dBa6pFnq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2OnMjRZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gQ7H2JnIK9ml8U9yPLSy2E2LA9mwr+chhWNLJqrZGLU=; b=dBa6pFnqnFTmRLCOwZjHMTVdGq
	rYI8/+SmYBxfhIFaZfnCOG5sSg7r97qkmZk9AfMmDeW4B/cPoLIci/1+UMLbWzHrubyl7WgmwOJEM
	8gk2lzdtUwZcLhbjnQ1qqb4RrgRDTEGQwEGztttxjkId87oMRWlKTiNWRnNzk7eYJAVyjK6i+L4Y9
	LvA4Ca1khYsTa8ilgMTGQ3E15BBh6UNMS+ls84XttWGdZP3igA7yzvGPUeIQLzfDy28dqOwh2VOsr
	NyWMjlm3QyRiE8xgKvBBuoW9V7hxMd7VX9RE9fD58cN+d/WpZ03Wywfufgt6xo/pEg9OWn40WZD3Q
	ASU2dwfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLkE-0000000DMaS-0Gmy;
	Wed, 23 Dec 2026 12:47:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLkA-0000000DMZb-1SaI
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 12:46:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 798B760CF5;
	Wed, 23 Dec 2026 12:46:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C8F1F000D9;
	Wed, 23 Dec 2026 12:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030017;
	bh=dBWI6t1yc51z1syIDP72kKaSz39nJiaMvzMPYPT06nw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O2OnMjRZHLSXGzpyzdXhgGQlfPdHdXmYWUYRFI7XXjdD76HP+X14OyS4xYMZluz55
	 d8H860QFEa1QwiATVqIn/N2wAx6zQv2ralryUeZ8oAZWur9OeBKus7fTX2mfnNj/Gc
	 FQdhrn1cxZkJqp/04DU2SbsZXoz7u3LpRYGZZRtstwWluw9EK7zQZwXoaCMtY18u/q
	 P8CDKMR0B33kASW7MUrJAX6WYGjzr3o96ghcJB9JmSZD5VmpGROR8HNGRWjqu3pCvh
	 RELvb/gryOuCGvZnFhA/D7PqHbOOuWfosJWjrn4VBCVOEvZpFL8RzwD1f6C/Y4mm8j
	 NW0crD6X37q1g==
Date: Wed, 23 Dec 2026 18:16:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: JC Kuo <jckuo@nvidia.com>, Vinod Koul <vkoul@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-phy@lists.infradead.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: tegra: xusb: Fix OF node reference leaks in enabled
 pad setup
Message-ID: <ayvCfbVfMOZa7bGD@debian>
References: <rc-b1-20261126-vc-166-f94c6693453a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <rc-b1-20261126-vc-166-f94c6693453a@gmail.com>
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

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMTE6NTk6MDdQTSArMDgwMCwgWWlnZSBKaWFuZyB3cm90
ZToKPiB0ZWdyYV94dXNiX3BhZF9jcmVhdGUoKSBsb29rcyB1cCB0aGUgbm9kZSBmb3IgYW4gZW5h
YmxlZCBwYWQgYW5kIHBhc3Nlcwo+IGl0IHRvIHRoZSBTb0MgcHJvYmUuIFRoZSBwYWQgZGV2aWNl
IHN0b3JlcyB0aGF0IHBvaW50ZXIgaW4gZGV2Lm9mX25vZGUuCj4gTmVpdGhlciB0aGUgcHJvYmUg
Y2FsbGVyIG5vciB0aGUgcGFkIHJlbGVhc2UgY2FsbGJhY2sgZHJvcHMgdGhlIGxvb2t1cAo+IHJl
ZmVyZW5jZS4KPiAKPiBHaXZlIHRoZSBwYWQgZGV2aWNlIGl0cyBvd24gbm9kZSByZWZlcmVuY2Ug
YmVmb3JlIGRldmljZV9hZGQoKSBhbmQgZHJvcAo+IGl0IGluIHRlZ3JhX3h1c2JfcGFkX3JlbGVh
c2UoKS4gVGhlIGNhbGxlciBjYW4gdGhlbiBwdXQgaXRzIGxvb2t1cAo+IHJlZmVyZW5jZSBhcyBz
b29uIGFzIHRoZSBTb0MgcHJvYmUgcmV0dXJucywgaW5jbHVkaW5nIG9uIGVycm9yLgo+IAo+IHRl
Z3JhX3h1c2JfcGFkX3JlZ2lzdGVyKCkgYWxzbyBsb29rcyB1cCB0aGUgImxhbmVzIiBjaGlsZC4g
VGhlIFBIWQo+IHByb3ZpZGVyIHRha2VzIGl0cyBvd24gcmVmZXJlbmNlIHRvIHRoYXQgbm9kZS4g
RHJvcCB0aGUgbG9jYWwgcmVmZXJlbmNlCj4gYWZ0ZXIgc3VjY2Vzc2Z1bCByZWdpc3RyYXRpb24s
IGFzIHRoZSBlcnJvciBwYXRocyBhbHJlYWR5IGRvLgo+IAo+IEkgdXNlZCBhbiBBSSBjb2Rpbmcg
YXNzaXN0YW50IHRvIHRyYWNlIHRoZSBub2RlIHJlZmVyZW5jZXMgYW5kIHByZXBhcmUKPiB0aGUg
ZGlmZiBhbmQgY29tbWl0IG1lc3NhZ2UuCj4gCgpUaGlzIHNlbnRlbmNlIGJlbG9uZ3MgdG8gdGhl
IGNvbW1lbnQgc2VjdGlvbiAoYWZ0ZXIgLS0tKS4KCj4gRml4ZXM6IDUzZDJhNzE1YzI0MCAoInBo
eTogQWRkIFRlZ3JhIFhVU0IgcGFkIGNvbnRyb2xsZXIgc3VwcG9ydCIpCj4gU2lnbmVkLW9mZi1i
eTogWWlnZSBKaWFuZyA8eWlnZWppYW5nODZAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IE1hbml2
YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5jb20+
CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a4K6/
4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1waHkK
