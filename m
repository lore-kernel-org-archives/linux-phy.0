Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE18606A683
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Usi3nYWY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXQAbNl8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B5nMq/CxOPscsEt7tZ4bfqMCXASKqTA1GSSbL3PcpBg=; b=Usi3nYWY07nEZtZTGDEaELYKQ6
	JHQNQwUMMfn5df/NYko1MV5B3hpmZ1X/pp6rbxS44mpnCNTXWSNJjVwfU4h3Pyx5xkVkCrM7omqNu
	Vl8RZR5uZvthryI2Ruw8amx5GzAEcGuAy0VdWjHysfT7v3+OSqFV1Te3lWjGvrtT73l7UAn8b2qrf
	59psgo/5RKfaDpQ76ng+ABMcYldv5E6RduBvCjrs42u1D4KkNbohyHLtY1TNBk85fqPzio7On44kY
	zxB9OW0YGrzdmesgMdtFgjQwgfeQ+pIRoz04uf/X7QOBFU72xNzsxrBzr66132a5CLpd4kQu0PgtS
	8QVo+B6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCqp-00000007AEo-3tSD;
	Thu, 31 Dec 2026 09:53:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCqo-00000007AEV-2Ztc
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:53:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1F606186D;
	Thu, 31 Dec 2026 09:53:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9591F000DA;
	Thu, 31 Dec 2026 09:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710817;
	bh=VWvg8GZvpJGDwaTaRCwmL/1ckGbQw2zp06Ay0mGPg68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXQAbNl8vCp46gtE/B4U0F+KePV/dImgl8REYl9XIRUUZjxOMq6WPQnUL1bTPTR4a
	 nKBKHMhwCP8meg3JViubMPCqtI58nAGBRci8JcyW6+iWuIynOq6OsLqe0S5hw3s9GS
	 ggKWnktEm5sZdDXJQfNJaf+Mw/jZXtbNW5Hj9BfdYEkOUjRDr2qLmN4xqswW984R34
	 QUPc2aH7ZSgYo0E1i1PFBuWGZwxd+vlyNLu0sl6u1vr3k4Cz1amnPq/u546Zux83E8
	 LRofNZ0gjKXuOcIYELZgfh1XE65pAOMYUpYK41TE9rgtiD37VNOA5BS0IzvrvTe9Pk
	 mVP0UAVmDoGVA==
Message-ID: <sashiko-outbox-293821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/13] arm64: dts: qcom: ipq5018-rdp432-c2: Enable
 USB Super-Speed PHY
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-13-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-13-487dc1ef1241@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:53:36 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogcWNv
bTogaXBxNTAxOC1yZHA0MzItYzI6IG1pc3NpbmcgdmRkLXN1cHBseSBvbgogIHVzYnBoeTAKLS0K
CmNvbW1pdCA1OTU3ZTg3NmEyOGRjYmEwZDA5M2U2NTBhZTNkYTFjYzk4NWRiMjk2CkF1dGhvcjog
R2VvcmdlIE1vdXNzYWxlbSA8Z2VvcmdlLm1vdXNzYWxlbUBvdXRsb29rLmNvbT4KCmFybTY0OiBk
dHM6IHFjb206IGlwcTUwMTgtcmRwNDMyLWMyOiBFbmFibGUgVVNCIFN1cGVyLVNwZWVkIFBIWQoK
VGhpcyBjb21taXQgYWRkcyBhIEdQSU8tY29udHJvbGxlZCA1ViBmaXhlZCByZWd1bGF0b3IgYW5k
IGVuYWJsZXMgdGhlIFVTQgpTdXBlci1TcGVlZCBQSFkgKHVzYnBoeTEpIG9uIHRoZSBJUFE1MDE4
IFJEUDQzMi1DMiBib2FyZC4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNv
bS9pcHE1MDE4LXJkcDQzMi1jMi5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vaXBxNTAx
OC1yZHA0MzItYzIuZHRzCj4gaW5kZXggMWMxMDA2ZWM1MGNhZS4uNDUxYTA3MDMxZDYzOCAxMDA2
NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vaXBxNTAxOC1yZHA0MzItYzIuZHRz
Cj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL2lwcTUwMTgtcmRwNDMyLWMyLmR0cwo+
IEBAIC0yMiw2ICsyMiwxNCBAQCBhbGlhc2VzIHsKPiAgCWNob3NlbiB7Cj4gIAkJc3Rkb3V0LXBh
dGggPSAic2VyaWFsMDoxMTUyMDBuOCI7Cj4gIAl9Owo+ICsKPiArCXJlZ3VsYXRvcl9maXhlZF81
cDA6IHJlZ3VsYXRvci1zMDUwMCB7Cj4gKwkJY29tcGF0aWJsZSA9ICJyZWd1bGF0b3ItZml4ZWQi
Owo+ICsJCXJlZ3VsYXRvci1taW4tbWljcm92b2x0ID0gPDUwMDAwMDA+Owo+ICsJCXJlZ3VsYXRv
ci1tYXgtbWljcm92b2x0ID0gPDUwMDAwMDA+Owo+ICsJCXJlZ3VsYXRvci1uYW1lID0gImZpeGVk
XzVwMCI7Cj4gKwkJZ3Bpb3MgPSA8JnRsbW0gMjQgR1BJT19BQ1RJVkVfTE9XPjsKPiArCX07Cj4g
IH07Cj4gIAo+ICAmYmxzcDFfdWFydDEgewo+IEBAIC0xMjksNiArMTM3LDEyIEBAICZ1c2JwaHkw
IHsKPiAgCXN0YXR1cyA9ICJva2F5IjsKPiAgfTsKPiAgCj4gKyZ1c2JwaHkxIHsKPiArCXZkZC1z
dXBwbHkgPSA8JnJlZ3VsYXRvcl9maXhlZF81cDA+Owo+ICsKPiArCXN0YXR1cyA9ICJva2F5IjsK
PiArfTsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgdXNicGh5MCBhbHNvIHNwZWNpZnkgdmRk
LXN1cHBseSA9IDwmcmVndWxhdG9yX2ZpeGVkXzVwMD4/CgpCZWNhdXNlIHJlZ3VsYXRvcl9maXhl
ZF81cDAgaGFzIG5vIHJlZ3VsYXRvci1ib290LW9uIHByb3BlcnR5LApyZWdfZml4ZWRfdm9sdGFn
ZV9wcm9iZSgpIGRyaXZlcyBHUElPIDI0IGluYWN0aXZlIGF0IGJvb3QgdW50aWwgYSBjb25zdW1l
cgplbmFibGVzIGl0LiBXaXRob3V0IHZkZC1zdXBwbHkgb24gdXNicGh5MCwgbTMxdXNiX3BoeV9w
cm9iZSgpIGZhbGxzIGJhY2sgdG8KYSBkdW1teSByZWd1bGF0b3IgaW5zdGVhZCBvZiBzaGFyaW5n
IHJlZ3VsYXRvcl9maXhlZF81cDAgd2l0aCB1c2JwaHkxLgoKSW4gZHdjM19waHlfcG93ZXJfb24o
KSwgdXNicGh5MCBpcyBwb3dlcmVkIG9uIGJlZm9yZSB1c2JwaHkxLCBzbwptMzF1c2JfcGh5X2lu
aXQoKSBydW5zIHdoaWxlIHRoZSA1ViBzdXBwbHkgaXMgc3RpbGwgb2ZmLiBPbiB0ZWFyZG93biwK
ZHdjM19waHlfcG93ZXJfb2ZmKCkgdHVybnMgb2ZmIHVzYnBoeTEgZmlyc3QgYmVmb3JlIG0zMXVz
Yl9waHlfc2h1dGRvd24oKQpydW5zLCBhbmQgaWYgdXNicGh5MSBpcyBkaXNhYmxlZCBvciBmYWls
cywgdXNicGh5MCBuZXZlciBnZXRzIDVWIHBvd2VyLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIzMS1pcHE1MDE4LXVzYjMtdjUt
MC00ODdkYzFlZjEyNDFAb3V0bG9vay5jb20/cGFydD0xMwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5n
IGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
