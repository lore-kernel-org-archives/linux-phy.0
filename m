Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D93606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 02:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=37ALCmD0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHt5zkE4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cgR3S690vdd/90LD77v/bjA7PWzt/4j6CPFvIcAQ6aE=; b=37ALCmD0WmQeXzUorEXRn7By10
	iwi4Azvb3gkOdPDJFtu/jtkiAZ1JeccCbjy6pOOC6BvY8ipuEH/7/nDpD3rn0RgcIlk9hK9tAoUdU
	gFPtV28FqSq34xeu8rr3QECVl5RiS62EEKM5WtkJDu+HlwO8zBzwxCuKLFxnysv8CDNmuOlkueTqM
	8Jm1pY0xcFps8761+JJvbGBhoSoorUREQjX/wmd3CAx+ihrBqTAPf5tg8o1oC0y/vO/K5ueXMSniL
	kfUAyFKffagJjCGxMPP5wJgJNZL7QcwFOOQ1B4xL0l3sc0Sf/Cqlo5Erl2iNxT3NjcYlFsTPlbAUY
	e2rXyqLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakwV-00000007yjm-20CH;
	Tue, 08 Dec 2026 02:28:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakwT-00000007yjW-3DXa
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 02:28:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1781444378;
	Tue,  8 Dec 2026 02:28:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27B01F0092B;
	Tue,  8 Dec 2026 02:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696913;
	bh=85uKx+P6WZFY9/I1q5fMTbVWP9JnKQQnupltzyoQ+Wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kHt5zkE49qWnQG1IF645ba/p8lmSlPLq1qQzsOIqAp9aqJlKccztmOwPCZBC+Koy5
	 3Da5FEm7szod4AiU8ylQuhOFXqSd4YipMyTglRbNOzIldK3ajsqA1QKqxc1F1WFAs9
	 wIlHUgoJ73J5g+T2Q4eV71Y40W3iFtXBVxmRQSmlm0XsRXUfpVCpZ7iVstpWaX6pBo
	 nyqMjls54q6S183r27FbNxX6LRO8FITbzwVEIM9d6X+rk0rkuWNSWQ9XntZ+c9zYqn
	 dKcrWSOAx0VV6yB3OjmFgzTYQfFQFUMaJiVDTG0kXJUT8Rd6q/yMmg5e02tlrakBVZ
	 93oeSnFXtDf7g==
Message-ID: <sashiko-outbox-255636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208021548.1408492-2-gary.yang@cixtech.com>
References: <20261208021548.1408492-1-gary.yang@cixtech.com>
 <20261208021548.1408492-2-gary.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:28:32 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogY2l4LHNreTEtdXNiZHAtcGh5IG9taXRzIHg0IFBIWSByZWZlcmVuY2UKICBjbG9jawotLQoK
Y29tbWl0IDlkOGMyNzczOThkMTFiZjIxMmViZThhZGJjMzljNmU1YjhlZWEzNDQKQXV0aG9yOiBH
YXJ5IFlhbmcgPGdhcnkueWFuZ0BjaXh0ZWNoLmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBD
SVggU2t5MSBVU0IvRFAgY29tYm8gUEhZCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZpY2V0cmVl
IGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgQ0lYIFNreTEgVVNCL0RQCmNvbWJvIFBIWSwgZGVzY3Jp
YmluZyBpdHMgcmVnaXN0ZXJzLCBjbG9jaywgcmVzZXRzLCBTNSBzeXNjb24gcmVmZXJlbmNlLAph
bmQgT0YgZ3JhcGggcG9ydHMuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvcGh5L2NpeCxza3kxLXVzYmRwLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9jaXgsc2t5MS11c2JkcC1waHkueWFtbAo+IG5ldyBmaWxl
IG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMjAwMjdlOTIzYjRlMQo+IC0tLSAv
ZGV2L251bGwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L2Np
eCxza3kxLXVzYmRwLXBoeS55YW1sCj4gQEAgLTAsMCArMSwxNTAgQEAKClsgLi4uIF0KCj4gKyAg
Y2xvY2tzOgo+ICsgICAgbWF4SXRlbXM6IDEKPiArICAgIGRlc2NyaXB0aW9uOiBQSFkgQVBCIGNs
b2NrLgoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBjbG9ja3MgYWxzbyBkZXNjcmliZSB0aGUg
cGVyLWluc3RhbmNlIHg0IFBIWSByZWZlcmVuY2UgY2xvY2s/CgppbmNsdWRlL2R0LWJpbmRpbmdz
L2Nsb2NrL2NpeCxza3kxLmggZXhwb3NlcyBmb3VyIHJlZmVyZW5jZSBjbG9jayBJRHMKZm9yIHRo
ZSBmb3VyIGNvbWJvIFBIWSBpbnN0YW5jZXMgKENMS19UUkVFX1VTQjNDX0RSRF9QSFlfeDRfUkVG
IGFuZApDTEtfVFJFRV9VU0IzQ19IMC4uSDJfUEhZX3g0X1JFRikuICBDYXBwaW5nIGNsb2NrcyBh
dCBtYXhJdGVtczogMSB1bmRlcgphZGRpdGlvbmFsUHJvcGVydGllczogZmFsc2UgcHJldmVudHMg
RFRTIG5vZGVzIGZyb20gZGVzY3JpYmluZyBpdC4KCkJlY2F1c2Ugc2NtaV9jbGtfb3BzX2luaXQo
KSByZWdpc3RlcnMgU0NNSSBjbG9ja3Mgd2l0aG91dApDTEtfSUdOT1JFX1VOVVNFRCwgY2xrX2Rp
c2FibGVfdW51c2VkKCkgY2FuIGdhdGUgb2ZmIGFuIHVucmVmZXJlbmNlZApyZWZlcmVuY2UgY2xv
Y2sgdW5sZXNzIFNDTUkgZmlybXdhcmUgZXhwbGljaXRseSBmb3JiaWRzIHN0YXRlIGNvbnRyb2ws
CmJyZWFraW5nIFVTQjMgYW5kIERpc3BsYXlQb3J0IFBIWSBvcGVyYXRpb24uCgpDb25zaWRlciBh
ZGRpbmcgdGhlIHJlZmVyZW5jZSBjbG9jayBhbG9uZ3NpZGUgdGhlIEFQQiBjbG9jayB3aXRoCmNs
b2NrLW5hbWVzIChhbmQgdXBkYXRpbmcgdGhlIGV4YW1wbGUpLCBvciBkb2N1bWVudGluZyBpbiB0
aGUgYmluZGluZyBpZgp0aGUgcmVmZXJlbmNlIGNsb2NrIGlzIG5vdCBPUy1jb250cm9sbGFibGUu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjA4MDIxNTQ4LjE0MDg0OTItMS1nYXJ5LnlhbmdAY2l4dGVjaC5jb20/cGFydD0xCgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
