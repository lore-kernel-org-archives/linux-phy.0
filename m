Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4E3606A686
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4rfMUvWs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+aAhQ8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZMb+TLS1sG0cfX/JA9ZUeUW1FNkVSmKBwNDshNkX5Bk=; b=4rfMUvWsHvzvPTF9xjpwOGTXjH
	1mT9KGtiMWea2N3m9072toKhgTMJKi+cwVMWqskvj31/Am9Pix1WNd8yXRovTGrFfpDDhJ5CB5OLf
	vms10Sqmgm015B09QdT6/TnvDoww/u3TJRJcwZQPhdnxmOQxEJ2a678gGfuz2r1iwSuFBv8y2JKtr
	/YKdblaUfNO9eV83gZNVREsThnDSgQI7N49wJOy92vvQHFLwKH569h/imbhXwqwuKhQnTcDTrkS/e
	r9co7iyOCG6RfQd+l+4bRa3XVXHCe4zNmfkFPL/MoqKhEKo/ZTkbC4qwzxk41dkAQ9ZmYEiOmukle
	7yEmoOLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP5A-0000000DnSU-32K6;
	Wed, 23 Dec 2026 16:20:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP59-0000000DnSN-3F9T
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:20:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F5C0405CD;
	Wed, 23 Dec 2026 16:20:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631381F000DB;
	Wed, 23 Dec 2026 16:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042850;
	bh=c4iAB3Co3vblHFzpyz7HM7aSWRyUKE9K6g8hcTtNetw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B+aAhQ8dkKP/RCtdporMJFScRjkqW6/P/3yyvHS4k6KMgGTy3XQkKyBferPSPNnST
	 L4iL9IJpz8pYxgD5qtqbiZIpvk9yc0ntcZQWCyD3uxMMByWGfgquINpFzwezPJQFWC
	 0radcWJczpwRUUdSOMisK4QMs+sVXVOohcjm2ZXkAs72qv/J6C+jXwwebn3wrMzCIg
	 4pF05ZbxTJRo2mNIQhQdYKJiIOq3Z+CAFkWyYqL3IukcAZzRK+J4RX8TIzOYDwUm1F
	 3yQRmdVRdt1KYTKKKWawrHg6ZU9eHiR3VHEy6q89Ccj18N6ts7Ky8J/f/k3eVnJbZb
	 hAjnvXPODE+8w==
Date: Wed, 23 Dec 2026 21:50:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] phy: berlin-sata: count available child nodes
Message-ID: <ayv0wq-FrayAS4FI@debian>
References: <179619853724.28192.10295220010402583530@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179619853724.28192.10295220010402583530@mail.zgclab.edu.cn>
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

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDQ6MDI6MTdQTSArMDgwMCwgSGFvcmFuIFdhbmcgd3Jv
dGU6Cj4gcGh5X2Jlcmxpbl9zYXRhX3Byb2JlKCkgc2l6ZXMgcHJpdi0+bnBoeXMgd2l0aCBvZl9n
ZXRfY2hpbGRfY291bnQoKSwgd2hpY2gKPiBjb3VudHMgZXZlcnkgY2hpbGQsIGJ1dCBmaWxscyBw
cml2LT5waHlzW10gb25seSBmcm9tIGF2YWlsYWJsZSBjaGlsZHJlbi4gQQo+IGRpc2FibGVkIGNo
aWxkIHRoZXJlZm9yZSBsZWF2ZXMgdHJhaWxpbmcgTlVMTCBlbnRyaWVzLCBhbmQKPiBwaHlfYmVy
bGluX3NhdGFfcGh5X3hsYXRlKCkgZGVyZWZlcmVuY2VzIHByaXYtPnBoeXNbaV0tPmluZGV4IGZv
ciB0aGVtLiBBCj4gZGV2aWNlIHRyZWUgdGhhdCBkaXNhYmxlcyBhIFBIWSBidXQgc3RpbGwgcG9p
bnRzIGEgY29uc3VtZXIgYXQgaXQgY3Jhc2hlcwo+IHdpdGggYSBOVUxMIGRlcmVmZXJlbmNlIGlu
IHRoZSBnZW5lcmljIGFoY2lfcGxhdGZvcm0gcGF0aCBkdXJpbmcgcHJvYmUuCj4gCj4gQ291bnQg
YXZhaWxhYmxlIGNoaWxkcmVuIGluc3RlYWQgc28gcHJpdi0+cGh5c1tdIGhhcyBubyB0cmFpbGlu
ZyBOVUxMCj4gZW50cmllcywgYW5kIGJvdW5kLWNoZWNrIHRoZSBQSFkgaW5kZXggaW4gcGh5X2Jl
cmxpbl9zYXRhX3BoeV94bGF0ZSgpCj4gYWdhaW5zdCBBUlJBWV9TSVpFKHBoeV9iZXJsaW5fcG93
ZXJfZG93bl9iaXRzKSByYXRoZXIgdGhhbiBwcml2LT5ucGh5czoKPiB0aGUgaW5kZXggaXMgdGhl
IGhhcmR3YXJlIFBIWSBudW1iZXIgZnJvbSB0aGUgcmVnIHByb3BlcnR5IGFuZCBuZWVkIG5vdCBi
ZQo+IGNvbnRpZ3VvdXMgd2hlbiBhIGxvd2VyLW51bWJlcmVkIFBIWSBpcyBkaXNhYmxlZC4KPiAK
PiBGaXhlczogOTQyYTMxYjUyMTkxICgicGh5OiBhZGQgYSBkcml2ZXIgZm9yIHRoZSBCZXJsaW4g
U0FUQSBQSFkiKQo+IFNpZ25lZC1vZmYtYnk6IEhhb3JhbiBXYW5nIDx3YW5naHIyMDI2QG1haWwu
emdjbGFiLmVkdS5jbj4KClJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2
YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/
4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
