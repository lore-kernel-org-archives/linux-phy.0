Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA00B606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 21:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mr6vRQpm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GscMEPfS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4cj8xtRB+gyx9Ip0pEEVtUIa9k8xoEm6L09XVz/Dw5M=; b=mr6vRQpmxbwbouqn+FagIFZd8D
	O3nehGQZuLHSPavu/4Nz6cyTguCj3ddNabH6++GRO6HoF4Q+nXvY7AmqeH7vYFRUEMGfOu3OaMpgg
	8lpdv3P0IFUW6qlobciA6MJJa12pO8RQ8hValq0bMP0geQCIc40Ndb1qnR4qPRN/fm7YvK3r9IyU+
	a4vq2BE3SrcHX0+2P2CPBa4XDx1h9KSZHlUKzonD2FjCCK7n7Be4cCZUE/B/jiaXFOB5PZzi7In8K
	E6h0yVrOVb6xFsz4j2lCYZL4j9nAS1PjO/6YDQKd4XhIlzWqnDdx4IpqDL0U9v5xnUWep6FK9LUKB
	aEGZwdEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflNZ-00000009H1s-2HAD;
	Mon, 21 Dec 2026 21:57:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflNX-00000009H1m-1t4o
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 21:57:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3DF740E2E;
	Mon, 21 Dec 2026 21:57:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7600A1F000D9;
	Mon, 21 Dec 2026 21:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890230;
	bh=kIwPO5oD8JyiFsMVAq6Xius2pqXjoL3wLdrxAo/6YNg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GscMEPfSdNpkE+QCspYNriWjywZU7rZbp4ZFLqoKLHpzhFCPMJDCCplARedJ+GXDw
	 PtKC0xaZ6vAvQ+uW2Iej8RAWknQzTAROxjoHTxOjwAPhUPhoPtV3VL01Ry/aQJZ66E
	 ylsuOq/op8Hd0SsjfGt08c8O7JeNKgJ6GdePnqqwlEo5Y7FUqJgGzeEZtAl4NfAVkJ
	 PmlqQInYKrugLFeoHxnBwUb9CeVBTuOqNj8UbhIrpnGwU9qal1hjRzvGCLs3kfTWMA
	 1Vk4N4CaV8zDRVI7M4u5I5h8NRXGH78e7wtWWsKDYQpj0CWUSG4jmqikbJXOr2DFPb
	 gsmswB/EbX+rw==
Message-ID: <sashiko-outbox-283369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host
 driver
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:57:04 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbWZkOiB6eDI5NzUyMHYzOiBN
RkQgdXNlZCBmb3Igc2luZ2xlLWZ1bmN0aW9uIFRZUEVfU09DU1lTIGRldmljZQotLQoKY29tbWl0
IDNkNzk4ZjRjY2QxYTY1NDg1NmRlNGI3ZTlkM2E5NmVkZTUzZWRmNmEKQXV0aG9yOiBTdGVmYW4g
RMO2c2luZ2VyIDxzdGVmYW5kb2VzaW5nZXJAZ21haWwuY29tPgoKbWZkOiB6eDI5NzUyMHYzOiBB
ZGQgc29jc3lzIHRvIHRoZSBtZmQgaG9zdCBkcml2ZXIKClRoaXMgY29tbWl0IGFkZHMgdGhlIHp0
ZSx6eDI5NzUyMHYzLXNvY3N5cyBjb21wYXRpYmxlIHN0cmluZyB0byB0aGUKengyOTc1MjB2MyBD
Uk0gTUZEIGRyaXZlciBhbmQgcmVnaXN0ZXJzIGEgc2luZ2xlIHp4Mjk3NTIwdjMtc29jc3lzLXBv
d2VyCmNoaWxkIGNlbGwgZm9yIGl0LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZmQvenRlLXp4
Mjk3NTIwdjMtY3JtLmMgYi9kcml2ZXJzL21mZC96dGUtengyOTc1MjB2My1jcm0uYwo+IGluZGV4
IDdjMjlhODYwYmUzZjUuLjJkYjk4NWJjMGE0YWYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tZmQv
enRlLXp4Mjk3NTIwdjMtY3JtLmMKPiArKysgYi9kcml2ZXJzL21mZC96dGUtengyOTc1MjB2My1j
cm0uYwoKWyAuLi4gXQoKPiBAQCAtNDIsNiArNDMsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBt
ZmRfY2VsbCB6eDI5NzUyMHYzX2xzcGNybV9jZWxsc1tdID0gewo+ICAJTUZEX0NFTExfTkFNRSgi
engyOTc1MjB2My1sc3ByZXNldCIpLAo+ICB9Owo+ICAKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBt
ZmRfY2VsbCB6eDI5NzUyMHYzX3NvY3N5c19jZWxsc1tdID0gewo+ICsJTUZEX0NFTExfTkFNRSgi
engyOTc1MjB2My1zb2NzeXMtcG93ZXIiKSwKPiArfTsKPiArCj4gIHN0YXRpYyBpbnQgengyOTc1
MjB2M19jcm1fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgewo+ICAJc3Ry
dWN0IGRldmljZSAqZGV2ID0gJnBkZXYtPmRldjsKCltTZXZlcml0eTogTG93XQpTaG91bGQgenRl
LHp4Mjk3NTIwdjMtc29jc3lzIGJlIHJlZ2lzdGVyZWQgdGhyb3VnaCBNRkQgd2hlbiBpdCBvbmx5
IGhhcyBhCnNpbmdsZSBjaGlsZCBkZXZpY2U/CgpNRkQgaXMgbWVhbnQgZm9yIGRldmljZXMgcmVn
aXN0ZXJpbmcgbXVsdGlwbGUgY2hpbGRyZW4gYWNyb3NzIGRpZmZlcmVudApzdWJzeXN0ZW1zLCBu
b3Qgc2luZ2xlLWZ1bmN0aW9uIGRldmljZXMuICBIZXJlIHp4Mjk3NTIwdjNfc29jc3lzX2NlbGxz
Cm9ubHkgcmVnaXN0ZXJzIHp4Mjk3NTIwdjMtc29jc3lzLXBvd2VyIGFuZCB0aGUgVFlQRV9TT0NT
WVMgcGF0aCBpbgp6eDI5NzUyMHYzX2NybV9wcm9iZSgpIHNldHMgdXAgbm8gc2hhcmVkIHBhcmVu
dCByZXNvdXJjZXMuCgpTaW5jZSB0aGUgenRlLHp4Mjk3NTIwdjMtc29jc3lzIERUIG5vZGUgaXMg
YSBmbGF0IHN5c2NvbiBub2RlLCB0aGUgcG93ZXIKZG9tYWluIGRyaXZlciBjYW4gYmluZCB0byBp
dCBkaXJlY3RseSBmb3Igbm93IGFuZCBtaWdyYXRlIHRvIE1GRCB3aXRob3V0IGEKRFQgQUJJIGNo
YW5nZSBvbmNlIGEgc2Vjb25kIHN1YnN5c3RlbSBjaGlsZCBkcml2ZXIgaXMgYWRkZWQuCgpBbHNv
LCB6dGUtengyOTc1MjB2My1jcm0uYyBpcyBzY29wZWQgdG8gdGhlIGNsb2NrIGFuZCByZXNldCBt
YW5hZ2VycywKd2hlcmVhcyBzb2NzeXMgaGFzIG5vIGNsb2Nrcy4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItengyOXVzYi12
Mi0wLTI0YjcyODc0YzNlNUBnbWFpbC5jb20/cGFydD0yCgotLSAKbGludXgtcGh5IG1haWxpbmcg
bGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
