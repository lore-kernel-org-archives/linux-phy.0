Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A1B606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 01:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlGujQqk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIYyAACZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zsOI/eHFvwxGbyBXmbmVdCD2w3D00YljhaGv/50+28g=; b=SlGujQqk0yiydmi9kBvGrRoSOB
	a9eAfG9jbqiRnEPNkEdG2YesxLlCUDuyPl//t2SZMjxxqjmHXxO6TZyuQOeaSSUogJ3/CWEvyNphI
	DL/bpV8ZZUwcGYhmVzS7qtBn4iDPG8CedOTQuB9qn+C/DRTKmZOEfhUe3t8G6RtamMZaBjhZXythO
	aLhpXoEUQvFc8lx6HnQVbOmCEzOc3Br1dTVo5yEMA/BeFYg12jvEFdS1Tus8OPs7m5ZIE6VsYFXhu
	jK9q3NnioYkGOJeNJkXV1/+/yRNaTJowN62ZPYiCLh1RHalXNoyGr5/yLsvqqxl/wIeCuDK2O8TYJ
	e0yaYlKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgB0r-0000000BuqY-0Wxb;
	Wed, 23 Dec 2026 01:19:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgB0p-0000000BuqG-0dm1
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 01:19:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 888E260D7E;
	Wed, 23 Dec 2026 01:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9B71F000DA;
	Wed, 23 Dec 2026 01:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988761;
	bh=AopQi8MklWzS908pb7gwH86naVBAfrhK8yEZ/Ih8vYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lIYyAACZj//eaU0fUT4BdgXVInaCtyrRabNTT8yxoe5Zef1YlOs6cDOPWA1jKfn5L
	 rfcGS1/eiRBXGjU2+xetqQTBQe4zuegQTx8n97u+vU9Md20xvsEH3H+1KP9LKP+bLy
	 MTyvO0hH5D4KfBxQcUP6oiAjniXb5TujjraSuGkh1T7PMu8MGuTdqO01pJciWw/GbM
	 6a1NdijAjSggvpceS6qA0ltOEw9RZGhw+0lO4r/pOy4f9MgVUdZSF9kimdLMa9cywA
	 UCMmL5h9ZQGIQL5EvIOSGdKUeseYU2CL/SVzyDfanZhQ5QkZaWC0kHNYqSPkIeXqJP
	 3DOaG0sXZXaug==
Message-ID: <sashiko-outbox-285231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: rockchip: inno-hdmi: add 82.58 and 93.24 MHz
 pre-pll configs
To: "Michael Peterson" <madmathmike@gmail.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261223010925.312258-1-MadMathMike@gmail.com>
References: <20261223010925.312258-1-MadMathMike@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 01:19:20 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHBoeTogcm9ja2NoaXA6IGlu
bm8taGRtaTogbm9uLXN0YW5kYXJkIEFzc2lzdGVkLWJ5IHRyYWlsZXIgZmFpbHMKICBjaGVja3Bh
dGNoCi0gW0xvd10gcGh5OiByb2NrY2hpcDogaW5uby1oZG1pOiBzdGFibGUgcXVlc3Rpb24gcGxh
Y2VkIGluIHBlcm1hbmVudAogIGNvbW1pdCBtZXNzYWdlCi0tCgpjb21taXQgYjBhYWFjNzE4NjM4
Y2QwOTVhMDhiN2UzZWZjMTA3ZWExYzUxMzA5ZgpBdXRob3I6IE1pY2hhZWwgUGV0ZXJzb24gPG1h
ZG1hdGhtaWtlQGdtYWlsLmNvbT4KCnBoeTogcm9ja2NoaXA6IGlubm8taGRtaTogYWRkIDgyLjU4
IGFuZCA5My4yNCBNSHogcHJlLXBsbCBjb25maWdzCgpUaGlzIGNvbW1pdCBhZGRzIDgtYml0IGFu
ZCAxMC1iaXQgcHJlLXBsbCBjb25maWd1cmF0aW9uIGVudHJpZXMgZm9yIDgyLjU4Ck1IeiBhbmQg
OTMuMjQgTUh6IHBpeGVsIGNsb2NrcyB0byBwcmVfcGxsX2NmZ190YWJsZSBpbgpwaHktcm9ja2No
aXAtaW5uby1oZG1pLmMuCgo+IElmIHRoaXMgaXMgYWNjZXB0ZWQsIGNhbiB0aGlzIGJlIG1hcmtl
ZCBmb3Igc3RhYmxlPyBJJ2QgbG92ZSB0byBzZWUKPiB0aGlzIGluIDYuMTggYW5kIDcuMywgaWYg
cG9zc2libGUuCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgcXVlc3Rpb24gYmUgbW92ZWQg
YmVsb3cgdGhlIC0tLSBzZXBhcmF0b3Igc28gaXQgZG9lcyBub3QgZW5kIHVwCmluIHRoZSBwZXJt
YW5lbnQgY2hhbmdlbG9nPwoKUGVyIERvY3VtZW50YXRpb24vcHJvY2Vzcy9zdWJtaXR0aW5nLXBh
dGNoZXMucnN0LCBub3RlcyB0byBtYWludGFpbmVycyBiZWxvbmcKYWZ0ZXIgdGhlIC0tLSBtYXJr
ZXIuICBTdGFibGUgbm9taW5hdGlvbnMgYWxzbyB1c2UgQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcKYW5kIHJlcXVpcmUgdGVzdGVkIGJ1ZyBmaXhlcyBvciBkZXZpY2UgSURzIHBlciBzdGFibGUt
a2VybmVsLXJ1bGVzLnJzdCwKd2hlcmVhcyB0aGUgMTAtYml0IGVudHJpZXMgaGVyZSBhcmUgbm90
ZWQgYXMgdW50ZXN0ZWQgb24gaGFyZHdhcmUuCgo+IEFzc2lzdGVkLWJ5OiBMTE0KCltTZXZlcml0
eTogTG93XQpTaG91bGQgdGhpcyB0cmFpbGVyIGJlIHJlbW92ZWQ/ICBDb21taXQgMWUwMzUyOTdm
ZmRhICgiZG9jczogcmVtb3ZlCkFzc2lzdGVkLWJ5IHJlZmVyZW5jZXMiKSBkcm9wcGVkIEFzc2lz
dGVkLWJ5IGZyb20gdGhlIGRvY3VtZW50YXRpb24gYW5kCnNjcmlwdHMvY2hlY2twYXRjaC5wbCwg
c28gY2hlY2twYXRjaC5wbCBub3cgZmFpbHMgb24gaXQgYXMgYSBub24tc3RhbmRhcmQKc2lnbmF0
dXJlIHdpdGggYW4gdW5yZWNvZ25pemVkIGVtYWlsIGFkZHJlc3MuCgpUb29sLXVzYWdlIG5vdGVz
IGJlbG9uZyBpbiB0aGUgY292ZXIgbGV0dGVyIG9yIGJlbG93IHRoZSAtLS0gc2VwYXJhdG9yCmlu
c3RlYWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjIzMDEwOTI1LjMxMjI1OC0xLU1hZE1hdGhNaWtlQGdtYWlsLmNvbT9wYXJ0
PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBo
eQo=
