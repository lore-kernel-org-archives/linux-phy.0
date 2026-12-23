Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93E6606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPzvaO63;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTB/VXWB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H35+Q0deaIrQKpC1RLX3TLVhfvqCsNyozyUzBiM0sT0=; b=LPzvaO63UGUUDttWraKL0g+Usr
	EQGcYRm9mnNthIm8JEDZHGo1gK/kQa/6YpuYUJyHp+PKwNUTbTvgmD89Ung8vTCryfY8JHTbXTD8y
	r5E6mz3oA/6fx9RaVYTPS3KfXWJRQbkMbxm76SVYB5nUh/7tybxk6aOfyYQwke19wq0BbKz88gcoW
	/RdvTISTRMxv7ABE364jBbTtLnBPxVcnR7Os7ruLDzsVUv7RwXlcUXpZvjPXtb13YHX3SFOvJL1Kh
	zMAVCUtOVFIovyEr9FRP9Nz6B5FRXr6aUjSkb6HszdnO5yX6DU76KyepMsXFG2I5+88Y+XZPfElix
	zs7fSFag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPcR-0000000DrZw-3bEE;
	Wed, 23 Dec 2026 16:55:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPcP-0000000DrZZ-3Ij7;
	Wed, 23 Dec 2026 16:55:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E82060DDF;
	Wed, 23 Dec 2026 16:55:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7E61F000D9;
	Wed, 23 Dec 2026 16:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044912;
	bh=yuAhpLPzXxmSjJDlQ9rCV5z9xy9aeZ/oqYOEKxRqIwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dTB/VXWBM4cPobI6GCKLxr6E9Z6BHYohB7Y+hvvFOsCi38GaK0uz87Lj2ZV9nY2nL
	 gp87JZFucy9AkBYreaCted7OyF0jCn8cFJweyfyq+n5GYbV5P85gy5AlMff/HkYl8k
	 Y9x0DGjBL8lifqqCT1JdI5IAxlLbphJ0RxbK/JXEcQp8FoeOXg+tdEiByUDD+tYg2Z
	 OgZEd1hBkv+1y1SdmGeNiYIAmBLzgOvwNjrRcBfawujRcE2ymMDyPl9+xPzgBaegWm
	 9k8jj8hXS7igDxeAEmpfKRGU95rG5CyV7CrzpLdzt50/WcQJQwPbQp81o0ypbZF37A
	 dX7meUvAEvEcA==
Date: Wed, 23 Dec 2026 22:25:05 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	=?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>, Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH] phy: sun4i-usb: Avoid polling just for ID pin without
 OTG mode
Message-ID: <ayv8ntuV5F2ZOPjn@debian>
References: <20261206043129.1383610-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206043129.1383610-1-wens@kernel.org>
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

T24gU3VuLCBEZWMgMDYsIDIwMjYgYXQgMTI6MzE6MjhQTSArMDgwMCwgQ2hlbi1ZdSBUc2FpIHdy
b3RlOgo+IE9uIHNvbWUgZGV2aWNlcyBvbmx5IHRoZSBJRCBwaW4gaXMgaG9va2VkIHVwLCBhbmQg
dGhlcmUgaXMgbm8gVkJVUwo+IHNlbnNpbmcgb3IgY29udHJvbCwgd2l0aCBWQlVTIGRpcmVjdGx5
IHRpZWQgdG8gc3lzdGVtIDVWLiBPbiB0aGVzZQo+IGRldmljZXMgd2UgdHlwaWNhbGx5IGp1c3Qg
Zm9yY2UgdGhlIE9URyBjb250cm9sbGVyIHRvIGhvc3QgbW9kZSBvbmx5Lgo+IAo+IFRoZXJlIGlz
IG5vIHBvaW50IGluIHBvbGxpbmcganVzdCB0aGUgSUQgcGluIGlmIHRoZSByZXN1bHQgaXMgbmV2
ZXIKPiBnb2luZyB0byBiZSB1c2VkLiBTbyBza2lwIHBvbGxpbmcgaWYgdGhlIG1vZGUgaXMgbm90
IE9URyBhbmQgdGhlIElEIHBpbgo+IGlzIHRoZSBvbmx5IHRoaW5nIHRoYXQgbmVlZHMgdG8gYmUg
cG9sbGVkLgo+IAo+IFNpZ25lZC1vZmYtYnk6IENoZW4tWXUgVHNhaSA8d2Vuc0BrZXJuZWwub3Jn
PgoKUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNp
dmFtQG9zcy5xdWFsY29tbS5jb20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPg
rqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
