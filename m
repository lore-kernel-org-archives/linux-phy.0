Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E70606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 17:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=US3J4jCM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmgrAoqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZINJFtafPyMHnX+jfuw4sVrqb11OdbU+yF6SyUHcbmQ=; b=US3J4jCMhPRrhF9qeaUqVSKb5p
	OipOnKTqG7KWPEB3XfjIWSBtPQ4LsHCroGSdbGYajrWDP/fFkaDzFl5kCXQsPMeVKx++Vza4sFVUB
	nrKbvubTsLZB3+slAKKkq2yGx+0YeCHJYV7q8eq8h1iqAWOFPv4TIfYdNKDM65P0nHTZ7zdqJUr9C
	dAUWuAIjwqMtqzBchQvPi7wdwuAcw8t3syeVTHLSiKW+NEyiZRKpvcnkBgRWgfgwb+/XxhT9uYGAD
	G6nXWXPz354k0i/4UahtqV8dVtZph990D8ctY8VzoFAlRqR9lHu4bJ2Hh57yGdoiR7MC5AM4L2yD6
	lI9DBssw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEgl-00000002fmb-0Hvr;
	Mon, 28 Dec 2026 17:39:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEgi-00000002fmL-3hDX;
	Mon, 28 Dec 2026 17:39:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69936418C3;
	Mon, 28 Dec 2026 17:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65021F000D9;
	Mon, 28 Dec 2026 17:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479552;
	bh=7lyLUd9g3Gy/iE3JvnPk3//rUkL0UxA/qLa3AyXCsbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GmgrAoqRVzAI5X8CndLWBf9iSWo3+famtCwN8MWtN/uzIaUWiNrYewM+akXZcrkjS
	 ENkJCIaSlQKWuYjTyB4B3s1Ef+iHYxR6LpXCW0oM/XgiUCVvm6O/ZtkFody4CKFH/2
	 upQ+5jDoLQXvCBnKU7+vYX2Bf3cnUc6GO+ZsvLVY0JyVYUuqoKKrVpBR9VLxTv6lEu
	 i4RawZg9Zq9o5Brrc04xRxdZFTM1rJYuAHy/rjo+w4wNcA1I6qG2KFjWwPO49zm9pB
	 0EM3wpuPEokT+BudevxmwZZo4/v06tVmrLXPl1ARPofqjcBuXtvlzovVJjgzNLC+xg
	 RnyWVfI25kpFg==
Message-ID: <sashiko-outbox-290681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/11] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add hdmi-phy child node
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:39:11 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBzb2M6
IGFtbG9naWM6IGFsbG93IGFkZHIvc2l6ZS1jZWxscyBvbiB2YXJpYW50cwogIGZvcmJpZGRpbmcg
aGRtaS1waHkKLSBbTG93XSBkdC1iaW5kaW5nczogc29jOiBhbWxvZ2ljOiBHWEJCIGV4YW1wbGUg
bWl4ZXMgRzEyQSBoZG1pLXBoeQogIGNvbXBhdGlibGUgYW5kIHNpemUKLS0KCmNvbW1pdCBjMjQy
MDY2NTg3NjhkYjVmNjY3M2FiOTc4Njk0YmNkNzhiMTkyZDdhCkF1dGhvcjogUm9uYWxkIENsYXZl
YXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+CgpkdC1iaW5kaW5nczogc29jOiBhbWxvZ2lj
OiBtZXNvbi1neC1oaGktc3lzY3RybDogQWRkIGhkbWktcGh5IGNoaWxkIG5vZGUKClRoaXMgY29t
bWl0IGFkZHMgYW4gb3B0aW9uYWwgaGRtaS1waHkgY2hpbGQgbm9kZSBhbG9uZyB3aXRoICNhZGRy
ZXNzLWNlbGxzCmFuZCAjc2l6ZS1jZWxscyB0byB0aGUgQW1sb2dpYyBNZXNvbiBISEkgc3lzdGVt
IGNvbnRyb2xsZXIgYmluZGluZywgd2hpbGUKZm9yYmlkZGluZyBoZG1pLXBoeSBvbiB0aGUgQU8g
YW5kIEFYRyB2YXJpYW50cy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9zb2MvYW1sb2dpYy9hbWxvZ2ljLG1lc29uLWd4LWhoaS1zeXNjdHJsLnlhbWwg
Yi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc29jL2FtbG9naWMvYW1sb2dpYyxt
ZXNvbi1neC1oaGktc3lzY3RybC55YW1sCj4gaW5kZXggMjg1ZWRhYzRjMDgyMS4uMTM3ZDNiNmFh
ZDlmOCAxMDA2NDQKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc29j
L2FtbG9naWMvYW1sb2dpYyxtZXNvbi1neC1oaGktc3lzY3RybC55YW1sCj4gKysrIGIvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3NvYy9hbWxvZ2ljL2FtbG9naWMsbWVzb24tZ3gt
aGhpLXN5c2N0cmwueWFtbAoKWyAuLi4gXQoKPiBAQCAtODAsNiArOTEsOCBAQCBhbGxPZjoKPgo+
ICAgICAgICAgIHBvd2VyLWNvbnRyb2xsZXI6IGZhbHNlCj4gICAgICAgICAgcGh5OiBmYWxzZQo+
ICsgICAgICBwYXR0ZXJuUHJvcGVydGllczoKPiArICAgICAgICAiXmhkbWktcGh5QFswLTlhLWZd
KyQiOiBmYWxzZQo+Cj4gICAgLSBpZjoKPiAgICAgICAgcHJvcGVydGllczoKPiBAQCAtMTA0LDYg
KzExNyw4IEBAIGFsbE9mOgo+ICAgICAgICAgICAgb25lT2Y6Cj4gICAgICAgICAgICAgIC0gJHJl
ZjogL3NjaGVtYXMvcGh5L2FtbG9naWMsZzEyYS1taXBpLWRwaHktYW5hbG9nLnlhbWwKPiAgICAg
ICAgICAgICAgLSAkcmVmOiAvc2NoZW1hcy9waHkvYW1sb2dpYyxtZXNvbi1heGctbWlwaS1wY2ll
LWFuYWxvZy55YW1sCj4gKyAgICAgIHBhdHRlcm5Qcm9wZXJ0aWVzOgo+ICsgICAgICAgICJeaGRt
aS1waHlAWzAtOWEtZl0rJCI6IGZhbHNlCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZXNlIHR3
byBibG9ja3MgYWxzbyBzZXQgIiNhZGRyZXNzLWNlbGxzIjogZmFsc2UgYW5kCiIjc2l6ZS1jZWxs
cyI6IGZhbHNlPwoKTm9uZSBvZiB0aGUgcmVtYWluaW5nIGFsbG93ZWQgY2hpbGRyZW4gb24gdGhl
IEFPIG9yIEFYRyB2YXJpYW50cyBoYXZlIGEKcmVnIHByb3BlcnR5LCBzbyBhIERUUyBzcGVjaWZ5
aW5nICNhZGRyZXNzLWNlbGxzIGFuZCAjc2l6ZS1jZWxscyBvbiB0aG9zZQpub2RlcyB0cmlnZ2Vy
cyBhIGR0YyB3YXJuaW5nIChjaGVja19hdm9pZF91bm5lY2Vzc2FyeV9hZGRyX3NpemUoKSkuCkZv
cmJpZGRpbmcgYm90aCBwcm9wZXJ0aWVzIGhlcmUgd291bGQga2VlcCB0aGUgc2NoZW1hIGZyb20g
YWNjZXB0aW5nCmludmFsaWQgbm9kZXMuCgpbIC4uLiBdCgo+IEBAIC0xNTUsNiArMTcyLDEyIEBA
IGV4YW1wbGVzOgo+ICAgICAgICAgICAgICAgICAgY2xvY2tzID0gPCZjbGtfdnB1PiwgPCZjbGtf
dmFwYj47Cj4gICAgICAgICAgICAgICAgICBjbG9jay1uYW1lcyA9ICJ2cHUiLCAidmFwYiI7Cj4g
ICAgICAgICAgICAgIH07Cj4gKwo+ICsgICAgICAgICAgICBoZG1pLXBoeUAzYTAgewo+ICsgICAg
ICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJhbWxvZ2ljLG1lc29uLWcxMmEtaGRtaS10eC1waHki
Owo+ICsgICAgICAgICAgICAgICAgcmVnID0gPDB4M2EwIDB4MWM+Owo+ICsgICAgICAgICAgICAg
ICAgI3BoeS1jZWxscyA9IDwwPjsKPiArICAgICAgICAgICAgfTsKPiAgICAgICAgICB9Owo+ICAg
ICAgfTsKCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhpcyBleGFtcGxlIG5vZGUgdXNlIGNvbXBh
dGlibGUgPSAiYW1sb2dpYyxtZXNvbi1neGJiLWhkbWktdHgtcGh5IgphbmQgcmVnID0gPDB4M2Ew
IDB4MTA+IGluc3RlYWQ/CgpUaGUgZW5jbG9zaW5nIHN5c3RlbS1jb250cm9sbGVyIGV4YW1wbGUg
bW9kZWxzIGEgR1hCQiBTb0MgKHVzaW5nCmFtbG9naWMsZ3hiYi1jbGtjIGFuZCBhbWxvZ2ljLG1l
c29uLWd4YmItcHdyYyksIHdoZXJlIHRoZSBIRE1JIFBIWQpyZWdpc3RlciBibG9jayBzcGFucyAw
eDEwIGJ5dGVzIHJhdGhlciB0aGFuIEcxMkEncyAweDFjLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyOC1tZXNvbi1kcm0tY3Jl
YXRlLWhkbWl0eC1waHktdjctMC02OWNhYjMzMWMyOGNAYWxpZWwuZnI/cGFydD0zCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
