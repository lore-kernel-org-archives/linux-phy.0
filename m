Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB5A606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 17:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJ0nFipF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meN15u9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S0RPIZisLBJnIV/rynf3MEyWcrjrYFxgjPP85edhJFk=; b=qJ0nFipFK+/8C6TOegNEYfhXhW
	nLNQcaFLgGSE9TGpNdRXWzPQO46tTstG47LqzfF+r7W7yAkfYdHNSeLO74Pepfpl0UJ8oJgzg+iS6
	X8+6xe+zEBL4eTiTrHk1QjtGhyDE3u1qxAUtReTSG+hrpS39LzHIHP8BO8KXJqzD26QWJ05d/iE5i
	8eWpo5m7tAfR8OPFaNywnjFlbN7Xrj21Msv+9k3/sa66d69JzXo86MT48r2Ai3t//BqzeB20yJtO1
	HnR8mRVryFCKXkDP1WGIkm+sCi8rmfT/TxjDNQnGczLkN++3ZIegla9kA9zh+UpoN4kAO34qZxN76
	0Xh6W1rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Fp-0000000B9OU-3BVl;
	Tue, 22 Dec 2026 17:02:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Fo-0000000B9OG-2YVN
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 17:02:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E9A1260416;
	Tue, 22 Dec 2026 17:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4751C1F000D9;
	Tue, 22 Dec 2026 17:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958943;
	bh=o9mpsNKmdHFw1h4VzaYPwDs5Aqc/u0cX1CQBwZoLC0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=meN15u9mt/twKQGkAA1+9nN3ezw+V6/ehouulWbWtbrO6wRV0ARl5tt4kMKXuZ9bI
	 Xtj7J+f30/RPL0sf57ixnA4V//85I/BsVub29zbZksbqPAME3Y5iq7LAU/mayZpVm7
	 R/xrINKfnX2oa949Ju8cZ4L2240s8AE46zNF7r4z5WFekZhc+88yU5s3vhca33JNbv
	 p1muFxVzdTbZuC+CE+HMDF98wNWq2WT34D23d4ChFBWbVe8F/TJrR621r/VgE6G9CD
	 jMkAEJF8VfiYqm0+nRgjajUk8Yfj9KrR5vTdjeg//islvjpBOANZXEOG4iMjDaV90C
	 6L5UCsswug7yg==
Message-ID: <sashiko-outbox-284661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:02:22 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogZGVmYXVsdCA0IGxhbmVzIGNvbmZsaWN0cyB3aXRoCiAgd2l6X2dldF9sYW5lX3BoeV90eXBl
cygpCi0tCgpjb21taXQgMGNmOGYwZDA0OWU0N2MzMjUwMmVhNTdhZTEwMzVmYmIzZGZlMDBiNwpB
dXRob3I6IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCmR0LWJp
bmRpbmdzOiBwaHk6IGNhZGVuY2UtdG9ycmVudDogbWFrZSBjZG5zLG51bS1sYW5lcyBvcHRpb25h
bCBhZ2FpbgoKVGhpcyBjb21taXQgcmVtb3ZlcyBjZG5zLG51bS1sYW5lcyBmcm9tIHRoZSByZXF1
aXJlZCBwcm9wZXJ0aWVzIG9mIFBIWSBjaGlsZApub2RlcyBpbiB0aGUgQ2FkZW5jZSBUb3JyZW50
IGJpbmRpbmcgd2hpbGUga2VlcGluZyBpdHMgZGVmYXVsdCBvZiA0IGxhbmVzLgoKPiBkaWZmIC0t
Z2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9waHktY2FkZW5jZS10
b3JyZW50LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3BoeS1j
YWRlbmNlLXRvcnJlbnQueWFtbAo+IGluZGV4IDlhZjM5YjMzNjQ2YWMuLjgyN2Y3NmU1ZWRiYWEg
MTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9waHkt
Y2FkZW5jZS10b3JyZW50LnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvcGh5L3BoeS1jYWRlbmNlLXRvcnJlbnQueWFtbAo+IEBAIC0xMjksNyArMTI5LDYgQEAg
cGF0dGVyblByb3BlcnRpZXM6Cj4gICAgICAgIC0gcmVzZXRzCj4gICAgICAgIC0gIiNwaHktY2Vs
bHMiCj4gICAgICAgIC0gY2RucyxwaHktdHlwZQo+IC0gICAgICAtIGNkbnMsbnVtLWxhbmVzCj4g
IAo+ICAgICAgYWRkaXRpb25hbFByb3BlcnRpZXM6IGZhbHNlCgpbU2V2ZXJpdHk6IE1lZGl1bV0K
RG9lcyBhbGxvd2luZyBjZG5zLG51bS1sYW5lcyB0byBiZSBvbWl0dGVkIHdpdGggYSBkZWZhdWx0
IG9mIDQgY29uZmxpY3Qgd2l0aAp3aXpfZ2V0X2xhbmVfcGh5X3R5cGVzKCkgaW4gZHJpdmVycy9w
aHkvdGkvcGh5LWo3MjFlLXdpei5jPwoKVGhpcyBzY2hlbWEgYWxzbyBjb3ZlcnMgdGksajcyMWUt
c2VyZGVzLTEwZyBhbmQgdGksajcyMDAtc2VyZGVzLTEwZywgd2hvc2UKY2hpbGQgbm9kZXMgYXJl
IHBhcnNlZCBieSB0aGUgVEkgV0laIHdyYXBwZXIgZHJpdmVyIGJlZm9yZSB0aGUgVG9ycmVudCBQ
SFkKZHJpdmVyIHByb2JlczoKCmRyaXZlcnMvcGh5L3RpL3BoeS1qNzIxZS13aXouYzp3aXpfZ2V0
X2xhbmVfcGh5X3R5cGVzKCkgewoJZm9yX2VhY2hfY2hpbGRfb2Zfbm9kZV9zY29wZWQoc2VyZGVz
LCBzdWJub2RlKSB7CgkJdTMyIHJlZywgbnVtX2xhbmVzID0gMSwgcGh5X3R5cGUgPSBQSFlfTk9O
RTsKCQkuLi4KCQlvZl9wcm9wZXJ0eV9yZWFkX3UzMihzdWJub2RlLCAiY2RucyxudW0tbGFuZXMi
LCAmbnVtX2xhbmVzKTsKCQkuLi4KCQlmb3IgKGkgPSByZWc7IGkgPCByZWcgKyBudW1fbGFuZXM7
IGkrKykgewoJCQl3aXotPm1hc3Rlcl9sYW5lX251bVtpXSA9IHJlZzsKCQkJd2l6LT5sYW5lX3Bo
eV90eXBlW2ldID0gcGh5X3R5cGU7CgkJfQoJfQp9CgpXaGVuIGEgc3Vibm9kZSBvbWl0cyBjZG5z
LG51bS1sYW5lcywgV0laIGRlZmF1bHRzIG51bV9sYW5lcyB0byAxIGluc3RlYWQgb2YKNCBhbmQg
bGVhdmVzIHdpei0+bGFuZV9waHlfdHlwZVsxLi4zXSBhcyBQSFlfTk9ORS4gIHdpel9tb2RlX3Nl
bGVjdCgpIGFuZAp3aXpfcGh5X3Jlc2V0X2RlYXNzZXJ0KCkgdGhlbiBza2lwIHBlci1sYW5lIHdy
YXBwZXIgc2V0dXAgZm9yIGxhbmVzIDEKdGhyb3VnaCAzLCBicmVha2luZyBtdWx0aS1sYW5lIGxp
bmtzIG9uIFRJIEszIHBsYXRmb3Jtcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItcGh5LWNhZGVuY2UtdG9ycmVudC1uZy12
NC0wLTUzMTlhNDAxYTJlMEBib290bGluLmNvbT9wYXJ0PTMKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
