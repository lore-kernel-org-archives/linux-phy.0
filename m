Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B1E606A31C
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 17:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Py90EYS1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkBTBqE8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8VLJhgM216mz7W2Lc1accVavbvn/ddg7NLb5ksWYkTM=; b=Py90EYS1aVjYsWMdhaabf8kJWa
	2DBsIn/JYefR8hXOhXFtIA6wmRXyy3K6RkSSXI4wM8ZlZGSuS7BX38w44h5R4tRFi2rLBCptW5TX2
	lwAt8DLcEZR8rYY8yGb8sxoWNFeJKG4bUZ169gNpnobM/QO6F0M8cAezttVZhPaW9uJ/xuOvbtT/p
	M5XeWLGX0Z4ln2tm2XKwxWFKXYAyZlT1YQ49TegM1nlJU/RiyxyY3VbceRoJJ5r6WDYLxSeUOPVsS
	U7ZaAxYdDmr/CZjyOQUO4C19k1JI3RrCYaXKeWa6G8PcvFTz4Bc7wInactyJ1kLn5wlOmpPmzAcIF
	nsEW4epg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiyl-00000002K8c-2aVR;
	Sun, 29 Nov 2026 17:46:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiyk-00000002K8W-15GV
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 17:46:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5ACC26124A;
	Sun, 29 Nov 2026 17:46:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D481F00897;
	Sun, 29 Nov 2026 17:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974381;
	bh=tH+tRkaa5kzQoowk5pvK7JDSVHi30A9mZGIdwS2eHFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YkBTBqE82ynjVI8CJ/rAxmGZEXjz4HtB1AlZkyJDgdMbE9u9qYpajG4rK8tEsvg+5
	 qDgrg7JUynDUEL6nmDUrBJ74PEZ1s6uedApc1eJNoInt7cmhDy4ONe8hRFY25opMHy
	 bl3QQMmtdxTosCIxmx2LDgpgwVqH3HWY1BRLrWRd4FrkWZ9qvvZv546jW8w3DKDmT9
	 LiNyhnH0h+IZ7vQXHD5dvQLld/w7F/+4vx/f0QzKv+Dz+b6quCAPfx0ua75lVpiRXK
	 pJ9ipa08wjYA4FHDIgOHBBVUMhrtjN4SMSJobcIBGxcaMD0WZiD8jmBTrxRxYB8Fgt
	 Duexg1h9RXyuw==
Message-ID: <sashiko-outbox-239849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261129173739.282027-3-marek.vasut+renesas@mailbox.org>
References: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
 <20261129173739.282027-3-marek.vasut+renesas@mailbox.org>
Date: Sun, 29 Nov 2026 17:46:20 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZG9jczogcGh5OiBpbmRleC5y
c3Qgbm90IGluY2x1ZGVkIGluIGFueSBwYXJlbnQgU3BoaW54IHRvY3RyZWUKLS0KCmNvbW1pdCAw
NjIwZjU0NjA0OTI5ZGI1YzhiMzEzYmZkMzczNjM1MzM1ZTBlMDM2CkF1dGhvcjogTWFyZWsgVmFz
dXQgPG1hcmVrLnZhc3V0K3JlbmVzYXNAbWFpbGJveC5vcmc+CgpwaHk6IHJlbmVzYXM6IHJjYXIt
Z2VuNS1tcHBoeTogRG9jdW1lbnQgaG93IHRvIG9idGFpbiBmaXJtd2FyZQoKVGhpcyBjb21taXQg
YWRkcyBkb2N1bWVudGF0aW9uIG9uIGhvdyB0byBleHRyYWN0IGFuZCB2ZXJpZnkgdGhlIGJpbmFy
eQpmaXJtd2FyZSBmb3IgdGhlIFJlbmVzYXMgUi1DYXIgWDVIIE11bHRpLVByb3RvY29sIFBIWS4K
Cj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vcGh5L2luZGV4LnJzdCBiL0RvY3VtZW50YXRp
b24vcGh5L2luZGV4LnJzdAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAw
MDAwMC4uZjYxY2Y2ZjFjNDU5ZQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9Eb2N1bWVudGF0aW9u
L3BoeS9pbmRleC5yc3QKPiBAQCAtMCwwICsxLDEwIEBACj4gKy4uIFNQRFgtTGljZW5zZS1JZGVu
dGlmaWVyOiBHUEwtMi4wCj4gKwo+ICs9PT0KPiArUEhZCj4gKz09PQo+ICsKPiArLi4gdG9jdHJl
ZTo6Cj4gKyAgICA6bWF4ZGVwdGg6IDEKPiArCj4gKyAgICByZW5lc2FzLXJjYXItZ2VuNS1tcHBo
eS1maXJtd2FyZQoKW1NldmVyaXR5OiBMb3ddCkRvZXMgRG9jdW1lbnRhdGlvbi9waHkvaW5kZXgu
cnN0IG5lZWQgdG8gYmUgYWRkZWQgdG8gYSBwYXJlbnQgdG9jdHJlZSwgb3IKc2hvdWxkIHJlbmVz
YXMtcmNhci1nZW41LW1wcGh5LWZpcm13YXJlLnJzdCBsaXZlIHVuZGVyIHRoZSBleGlzdGluZwpE
b2N1bWVudGF0aW9uL2RyaXZlci1hcGkvcGh5LyBkaXJlY3RvcnkgaW5zdGVhZD8KCkFzIHdyaXR0
ZW4sIG5vdGhpbmcgcmVmZXJlbmNlcyBEb2N1bWVudGF0aW9uL3BoeS9pbmRleC5yc3QsIHNvIHJ1
bm5pbmcKbWFrZSBodG1sZG9jcyBlbWl0cyBhIFNwaGlueCAiZG9jdW1lbnQgaXNuJ3QgaW5jbHVk
ZWQgaW4gYW55IHRvY3RyZWUiCndhcm5pbmcgYW5kIGxlYXZlcyB0aGUgbmV3IHBhZ2UgdW5saW5r
ZWQgZnJvbSB0aGUgbWFpbiBkb2N1bWVudGF0aW9uCmhpZXJhcmNoeS4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjExMjkxNzM3Mzku
MjgyMDI3LTEtbWFyZWsudmFzdXQrcmVuZXNhc0BtYWlsYm94Lm9yZz9wYXJ0PTMKCi0tIApsaW51
eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
