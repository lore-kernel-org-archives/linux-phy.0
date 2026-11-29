Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EA4606A31C
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 12:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pxOOOeq1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztje1W3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LZr3BRZD+qiXwLOATcbucSaTgB7NfhoB+g2RNhxxelg=; b=pxOOOeq1hcmJjACiBELw+4i5B1
	JVtImRus2Q9qC++N5lN5hd84j+Wiw6ODbTwegWpMduSN6qLem/W4O/2W2QVXtFC53vxsGX4hZ9q4s
	7hzYQYggeIvHJYxGO2L5p/N6emh3N3P031fzGczyU94eH7EwHGX0Jl3J9i29hNXgBLspqFWGtjsYk
	t7Kmn2pyuVnsNg+FxPFZpQRl0eYrdKoSB3ugYGbM62jvCx/y5IcsG1TinOBLBQjmXDYkELFJfH/mD
	Yk/6nbeQZwST/3567y3YjESWW9LoNuWI8GA7eHTcGmEAdpeWMh1P7VEAIGVZtJR3XxBKNYedICZWL
	g1ZD9yYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeKI-000000020zV-3zl0;
	Sun, 29 Nov 2026 12:48:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeKA-000000020z6-0WOC
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 12:48:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF31C41141;
	Sun, 29 Nov 2026 12:48:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2398A1F00898;
	Sun, 29 Nov 2026 12:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956489;
	bh=wIPcpmEXzhk/6m18sM4IovqviFX8EkAzGxiMEgR1G/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ztje1W3Lffz9rMbMEEN5ZXB3Ycvb/YWU/S3pOEMgedeE3rTnH3ECgwsGXjD5N25al
	 buHgO5sYwILtcXSPoZCSt/Uz2vOBpO3386XSbrXx6hNk8HjhrHH5bOFJMKXoOSDh4Z
	 kKxIiamnS6ieHYHDgUsMhd/dbT3imUwMtx8/gU41G9idMtKy4moO9/FEVwxb1rJwcj
	 T50Kafsmb8qDmp6FG7B3+RdO42KxGdTAWTaaiOdyDjR1bhxmtDfZXlVryTK9IiiADK
	 Md6xZRThGMJmrAJ2I0nUTnsyHR3Rp4BuKqxxp36lDITurWWxQGP5jzzyAKV8eXKEfX
	 Qa7ORWRmkiDGw==
Message-ID: <sashiko-outbox-239604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
Date: Sun, 29 Nov 2026 12:48:08 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHJpc2N2OiBkdHM6IHNwYWNl
bWl0OiBrMzogc3lzY29uX2FwbXUgY2xvY2stbmFtZXMgbWlzbWF0Y2ggd2l0aAogIGNjdS1rMy5j
Ci0tCgpjb21taXQgYWU2NzZlZjVmNGFiOWJjNDVjNzBmOWU2MmEzYzA2ZmRhZGJkNWQ2YgpBdXRo
b3I6IENvZHkgS2FuZyA8Y29keWthbmdAdnNpdC5haT4KCnJpc2N2OiBkdHM6IHNwYWNlbWl0OiBr
MzogYWRkIGRpc3BsYXkgbm9kZXMKClRoaXMgY29tbWl0IGFkZHMgazMtZGlzcGxheS5kdHNpIGRl
ZmluaW5nIHRoZSB0d28gU2F0dXJuIERQVSBub2RlcywgdGhlCnR3byBEUC9lRFAgY29udHJvbGxl
ciBub2RlcyB3aXRoIHRoZWlyIFBIWSBjaGlsZHJlbiwgYW5kIGFuIG92ZXJyaWRlIG9uCnN5c2Nv
bl9hcG11IHRvIHN1cHBseSB0aGUgUEhZIFBMTCBwaXhlbCBjbG9ja3MuCgo+IGRpZmYgLS1naXQg
YS9hcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2szLWRpc3BsYXkuZHRzaSBiL2FyY2gvcmlz
Y3YvYm9vdC9kdHMvc3BhY2VtaXQvazMtZGlzcGxheS5kdHNpCj4gbmV3IGZpbGUgbW9kZSAxMDA2
NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi5jODcwYjAzNzJkMzgxCj4gLS0tIC9kZXYvbnVsbAo+
ICsrKyBiL2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazMtZGlzcGxheS5kdHNpCgpbIC4u
LiBdCgo+ICsvKgo+ICsgKiBGZWVkIHRoZSBQSFkgUExMIHBpeGVsIGNsb2NrcyBiYWNrIGluIGFz
IHRoZSBBUE1VIG11eCBwYXJlbnRzLiBUaGlzIGxpdmVzCj4gKyAqIGhlcmUsIG5vdCBpbiBrMy5k
dHNpOiB0aGUgUEhZcyBvbmx5IGV4aXN0IHdoZXJlIHRoaXMgZmlsZSBpcyBpbmNsdWRlZC4KPiAr
ICovCj4gKyZzeXNjb25fYXBtdSB7Cj4gKwljbG9ja3MgPSA8Jm9zY18zMms+LCA8JnZjdGN4b18x
bT4sIDwmdmN0Y3hvXzNtPiwgPCZ2Y3RjeG9fMjRtPiwKPiArCQkgPCZlZHAwX3BoeT4sIDwmZHAx
X3BoeT47Cj4gKwljbG9jay1uYW1lcyA9ICJvc2MiLCAidmN0Y3hvXzFtIiwgInZjdGN4b18zbSIs
ICJ2Y3RjeG9fMjRtIiwKPiArCQkgICAgICAiZWRwMF9wbGxfcHhjbGsiLCAiZWRwMV9wbGxfcHhj
bGsiOwo+ICt9OwoKW1NldmVyaXR5OiBIaWdoXQpEbyB0aGUgY2xvY2stbmFtZXMgImVkcDBfcGxs
X3B4Y2xrIiBhbmQgImVkcDFfcGxsX3B4Y2xrIiBtYXRjaCB3aGF0IHRoZSBLMwpBUE1VIGNsb2Nr
IGRyaXZlciBsb29rcyB1cCBmb3IgdGhlIGVEUCBwaXhlbCBjbG9jayBtdXggcGFyZW50cz8KCklu
IGRyaXZlcnMvY2xrL3NwYWNlbWl0L2NjdS1rMy5jLCBib3RoIGVkcDBfcGNsa19wYXJlbnRzIGFu
ZAplZHAxX3BjbGtfcGFyZW50cyBzcGVjaWZ5IENDVV9QQVJFTlRfTkFNRShleHRlcm5hbF9jbGsp
LCB3aGljaCBzZXRzCi5md19uYW1lID0gImV4dGVybmFsX2NsayI6Cgpkcml2ZXJzL2Nsay9zcGFj
ZW1pdC9jY3UtazMuYyB7CiAgICAuLi4Kc3RhdGljIGNvbnN0IHN0cnVjdCBjbGtfcGFyZW50X2Rh
dGEgZWRwMF9wY2xrX3BhcmVudHNbXSA9IHsKCUNDVV9QQVJFTlRfSFcobGNkX3B4Y2xrKSwKCUND
VV9QQVJFTlRfTkFNRShleHRlcm5hbF9jbGspLAp9OwpDQ1VfTVVYX0dBVEVfREVGSU5FKGVkcDBf
cHhjbGssIGVkcDBfcGNsa19wYXJlbnRzLCBBUE1VX0xDRF9FRFBfQ1RSTCwgMiwgMSwgQklUKDEp
LCAwKTsKCnN0YXRpYyBjb25zdCBzdHJ1Y3QgY2xrX3BhcmVudF9kYXRhIGVkcDFfcGNsa19wYXJl
bnRzW10gPSB7CglDQ1VfUEFSRU5UX0hXKGRzaTRsbjJfbGNkX3B4Y2xrKSwKCUNDVV9QQVJFTlRf
TkFNRShleHRlcm5hbF9jbGspLAp9OwogICAgLi4uCn0KCkJlY2F1c2Ugc3lzY29uX2FwbXUgZG9l
cyBub3QgaGF2ZSBhIGNsb2NrIG5hbWVkICJleHRlcm5hbF9jbGsiLCB0aGUgY2xvY2sKY29yZSBj
YW5ub3QgcmVzb2x2ZSB0aGUgUEhZIFBMTCBwYXJlbnQgZm9yIGVkcDBfcHhjbGsgb3IgZWRwMV9w
eGNsaywgYW5kCnNwYWNlbWl0X2RwX3Byb2JlKCkgLT4gY2xrX3NldF9wYXJlbnQoZHAtPnB4Y2xr
LCBkcC0+cGxsX2Nsaykgd2lsbCBmYWlsCndpdGggLUVJTlZBTCB3aGVuIGVkcDAgb3IgZHAxIGlz
IGVuYWJsZWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMTI5LWszLWRpc3BsYXktdjQtMC1jZTZjZjc5ODgyMDJAZ21haWwuY29t
P3BhcnQ9MTMKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXBoeQo=
