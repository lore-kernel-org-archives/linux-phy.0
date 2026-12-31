Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928EA606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CkyxNwW5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz/j11sX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VBXnOyWwzUGZzOM/JPb8y4ozcFMpx1xHz3mcVKjUS+U=; b=CkyxNwW5YdWDtvlfotnR92bjT0
	85RmWMUIHv2GbDccTCNsJS96vN0dUOu/N4op3EURhRRmUWLb+clh2X5ylqJxJa/9Ypb+eKypf1Pl3
	3ppXTS4KquwSKZffwWViFqLd/NSqpQ/F90H7wrndyzvmu1psGnADl7zb4lhbGNQSAsNCP01NJgKJ+
	rR5ufZHBrW8vw+JJxAjEZ9TTbkxoZgpTk3mDvg2XjIeUXlvFpp/xd71uy24jvorKaHnPCh9oGVcZX
	d6OJlpZsO+ULNAfG2RP1N9X77aTavfvzjgk5IyaLtXXDgmXXdDsO7c/bxoZki5c3uDuSkhQY5BCHk
	hyNBk+uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCky-000000079Gt-1D8e;
	Thu, 31 Dec 2026 09:47:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCkw-000000079G5-3FZi
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:47:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2E7EF61159;
	Thu, 31 Dec 2026 09:47:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725EA1F000DB;
	Thu, 31 Dec 2026 09:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710453;
	bh=UmBmsyhXhpQnpaQfW+hJ6gAaX9I73JNPCzw/SQnMVBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gz/j11sXuMYWmuzrdOj84Nv8yGVNjJnqUYVsMOKWRimSculDCCRKThMJyZHFuOUi+
	 lMudiJ1m6RNDkvmSa+VX4sCZf8VnUm5x20PAcfbhf4BwsvN2Ucl2uIegrurp+kCea1
	 6RBhXA2W0xHvnF/lCLczMRlnMMzVW+iyWxAT/1ZutSOlplbG6XvRCXh/3CnjC8g79b
	 q6VSwBxvHXjK6FAlzNvMccoZNBM652S9bypPdN0fFEIrfD8paeTb+pFWlVW6RDBk2k
	 CCs4EUuEz+/9GDjS3r2PUyW+OImzHqZ3MjBu9VE0CBwO8IwROernWrsLpr367Ya5eu
	 OLxREnFrDm24w==
Message-ID: <sashiko-outbox-293805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp:
 Assert reset on clock enable failure
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-7-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-7-487dc1ef1241@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:47:33 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxdWFsY29tbTogbWlz
c2luZyBGaXhlcyB0cmFpbGVyIGZvciBjb21taXQgNzRiYWRiOGIwYjE0Ci0tCgpjb21taXQgMjIx
OWQ2NmVhMzA1OTY3NWM5ODI3M2E1NGZlNjE3NTc2MTY2NTk2YwpBdXRob3I6IEdlb3JnZSBNb3Vz
c2FsZW0gPGdlb3JnZS5tb3Vzc2FsZW1Ab3V0bG9vay5jb20+Cgo+IHBoeTogcXVhbGNvbW06IHFj
b20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwOiBBc3NlcnQgcmVzZXQgb24gY2xvY2sgZW5hYmxlIGZh
aWx1cmUKPgo+IFdoZW4gdGhlIFBIWSBmYWlscyB0aGUgZW5hYmxlIGNsb2NrcywgaXQgbGVhdmVz
IHRoZSBQSFkgb3V0IG9mIHJlc2V0Lgo+IEZpeCB0aGlzIGJ5IGFzc2VydGluZyB0aGUgcmVzZXQg
YmVmb3JlIHJldHVybmluZyB0aGUgZXJyb3IuCj4KPiBUZXN0ZWQtYnk6IFN0YW5pc2xhdyBQYWwg
PGt1bmN5N0BnbWFpbC5jb20+Cj4gUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8
bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5jb20+Cj4gU2lnbmVkLW9mZi1ieTog
R2VvcmdlIE1vdXNzYWxlbSA8Z2VvcmdlLm1vdXNzYWxlbUBvdXRsb29rLmNvbT4KCltTZXZlcml0
eTogTG93XQpUaGlzIGZpeGVzIGFuIGVycm9yLXBhdGggYnVnIGluIHFjb21fdW5pcGh5X3BjaWVf
cG93ZXJfb24oKSB0aGF0IGhhcyBiZWVuCnByZXNlbnQgc2luY2UgdGhlIGRyaXZlciB3YXMgaW50
cm9kdWNlZC4gIFNob3VsZCB0aGlzIGluY2x1ZGU6CgogIEZpeGVzOiA3NGJhZGI4YjBiMTQgKCJw
aHk6IHFjb206IEludHJvZHVjZSBQQ0llIFVOSVBIWSAyOExQIGRyaXZlciIpCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjMxLWlw
cTUwMTgtdXNiMy12NS0wLTQ4N2RjMWVmMTI0MUBvdXRsb29rLmNvbT9wYXJ0PTcKCi0tIApsaW51
eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
