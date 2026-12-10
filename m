Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67438606A325
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9Gvkn+2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUBH9tNU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bWwshTksnLf+lz0heFeXf1W2/Ser86qQjqs4n0073QQ=; b=P9Gvkn+2AaX73RI2uGR1DTrzCQ
	cfK8qZwC5JeRdumh5PbfatyStKDW57vq7HEh2n+GJML/rOGf0sXvC1Cs9cZcnEk23+hiELgUSr+IW
	BZYuJJFpY/s0X5M61pc2S8f7gN6fKwO0/fIgDzCIhtz/X9fTVZ/eMR+g0Db8RnhRyH/dwWogcdOBq
	t6kgFLDK+xt8haviKwa7Rbu3+4aiW0DqvKIC9KWy072MA/+ZvjPMh9wEqGU2WMlXurO2OV/1FEU38
	eLVpkV4AqOCaQlRODiioVBdHpJQqO+1hfukuUN9MinHCy1OPDIN0T25aVXfijG7iWBoiG8eO36dFd
	v680v2kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgKM-0000000FoZR-3NtG;
	Thu, 10 Dec 2026 15:45:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgKK-0000000FoYu-3wkO
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 15:45:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 11EC262F1E;
	Thu, 10 Dec 2026 15:45:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C671F0092B;
	Thu, 10 Dec 2026 15:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917499;
	bh=3diEMic9fmGGVQBCtpBqTkXzXtPvhzN1s2kZezRrxb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUBH9tNULJEeJyuQePmyt6EdXZOSpOirZhPHb4JWf37jMh+V+OWIQPQDXyNDdQ3tZ
	 Dbk6RbFFu3AOhPGmNlqyGNoiVLbTemx7W6BklguZm/p6diJNA54Mbfa4EkgVBpglO5
	 rIuUHYugiJPpEYG6Zn+YQGoOeb+gRaI/YvUeQnOn8p4tRmgaeC8GXze16qb+ME+dfU
	 w5R1CVM0dbeCijop2bf45eIB6sihXzFqiEJXquW4ahkzOHuDnxfSOMh2g0jFfyOS4X
	 AO7wRZxgGFkBanwRHZovd6L1MVBU3ydWE3X9ivk0XzY8vOvBPdMs8Q+z4lSo4D/rFG
	 lsNDui9BUFhcg==
Message-ID: <sashiko-outbox-261493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes
 optional again
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:44:59 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRv
cnJlbnQ6IGRlZmF1bHQgbGFuZSBjb3VudCBtaXNtYXRjaCB3aXRoCiAgcGh5LWo3MjFlLXdpegot
LQoKY29tbWl0IDM0NWRjNTRiNWMzYjg0NmZkODZhODliNDI0NzEyNzRlZjU4MjUwNjUKQXV0aG9y
OiBCZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+CgpwaHk6IGNhZGVu
Y2UtdG9ycmVudDogbWFrZSBjZG5zLG51bS1sYW5lcyBvcHRpb25hbCBhZ2FpbgoKVGhpcyBjb21t
aXQgcmVzdG9yZXMgdGhlIGRlZmF1bHQgb2YgNCBsYW5lcyB3aGVuIGEgVG9ycmVudCBQSFkgY2hp
bGQgbm9kZQpvbWl0cyB0aGUgY2RucyxudW0tbGFuZXMgcHJvcGVydHksIGluc3RlYWQgb2YgZmFp
bGluZyBwcm9iZSB3aXRoIC1FSU5WQUwuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jYWRl
bmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVu
Y2UtdG9ycmVudC5jCj4gaW5kZXggMWUxNzhhYTJmZmQ3Ni4uNDJkNjAxMDJjMGY4YyAxMDA2NDQK
PiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ICsrKyBi
L2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCgpbIC4uLiBdCgo+IEBA
IC0zMDMzLDEzICszMDM0LDggQEAgc3RhdGljIGludCBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKHN0
cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gIAkJCWdvdG8gcHV0X2NoaWxkOwo+ICAJCX0K
PiAgCj4gLQkJaWYgKG9mX3Byb3BlcnR5X3JlYWRfdTMyKGNoaWxkLCAiY2RucyxudW0tbGFuZXMi
LAo+IC0JCQkJCSAmY2Ruc19waHktPnBoeXNbbm9kZV0ubnVtX2xhbmVzKSkgewo+IC0JCQlkZXZf
ZXJyKGRldiwgIiVzOiBObyBcImNkbnMsbnVtLWxhbmVzXCItcHJvcGVydHkuXG4iLAo+IC0JCQkJ
Y2hpbGQtPmZ1bGxfbmFtZSk7Cj4gLQkJCXJldCA9IC1FSU5WQUw7Cj4gLQkJCWdvdG8gcHV0X2No
aWxkOwo+IC0JCX0KPiArCQljZG5zX3BoeS0+cGh5c1tub2RlXS5udW1fbGFuZXMgPSBERUZBVUxU
X05VTV9MQU5FUzsKPiArCQlvZl9wcm9wZXJ0eV9yZWFkX3UzMihjaGlsZCwgImNkbnMsbnVtLWxh
bmVzIiwgJmNkbnNfcGh5LT5waHlzW25vZGVdLm51bV9sYW5lcyk7Cj4gIAo+ICAJCXRvdGFsX251
bV9sYW5lcyArPSBjZG5zX3BoeS0+cGh5c1tub2RlXS5udW1fbGFuZXM7CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KRG9lcyByZXN0b3JpbmcgdGhlIDQtbGFuZSBkZWZhdWx0IGhlcmUgbGVhdmUgYSBtaXNt
YXRjaCB3aXRoCndpel9nZXRfbGFuZV9waHlfdHlwZXMoKSBpbiBkcml2ZXJzL3BoeS90aS9waHkt
ajcyMWUtd2l6LmM/CgpPbiBUSSBLMyBwbGF0Zm9ybXMgdXNpbmcgdGksajcyMWUtc2VyZGVzLTEw
ZyBvciB0aSxqNzIwMC1zZXJkZXMtMTBnIHdyYXBwZWQKYnkgcGh5LWo3MjFlLXdpeiwgd2l6X2dl
dF9sYW5lX3BoeV90eXBlcygpIHJlYWRzIHRoZSBzYW1lIGNkbnMsbnVtLWxhbmVzCnByb3BlcnR5
IG9uIHRoZSBjaGlsZCBzZXJkZXMgc3Vibm9kZSBidXQgZGVmYXVsdHMgbnVtX2xhbmVzIHRvIDE6
Cgpkcml2ZXJzL3BoeS90aS9waHktajcyMWUtd2l6LmM6d2l6X2dldF9sYW5lX3BoeV90eXBlcygp
IHsKCS4uLgoJZm9yX2VhY2hfY2hpbGRfb2Zfbm9kZV9zY29wZWQoc2VyZGVzLCBzdWJub2RlKSB7
CgkJdTMyIHJlZywgbnVtX2xhbmVzID0gMSwgcGh5X3R5cGUgPSBQSFlfTk9ORTsKCQkuLi4KCQlv
Zl9wcm9wZXJ0eV9yZWFkX3UzMihzdWJub2RlLCAiY2RucyxudW0tbGFuZXMiLCAmbnVtX2xhbmVz
KTsKCQkuLi4KCQlmb3IgKGkgPSByZWc7IGkgPCByZWcgKyBudW1fbGFuZXM7IGkrKykgewoJCQl3
aXotPm1hc3Rlcl9sYW5lX251bVtpXSA9IHJlZzsKCQkJd2l6LT5sYW5lX3BoeV90eXBlW2ldID0g
cGh5X3R5cGU7CgkJfQoJfQp9CgpXaGVuIGEgZGV2aWNlIHRyZWUgb21pdHMgY2RucyxudW0tbGFu
ZXMgb24gYSA0LWxhbmUgVG9ycmVudCBzdWJub2RlLApjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKCkg
Y29uZmlndXJlcyBhbGwgNCBsYW5lcyB3aGlsZQp3aXotPmxhbmVfcGh5X3R5cGVbMS4uM10gc3Rh
eSBQSFlfTk9ORS4gIEFzIGEgcmVzdWx0LCB3aXpfbW9kZV9zZWxlY3QoKQphbmQgd2l6X3BoeV9y
ZXNldF9kZWFzc2VydCgpIG1pc2NvbmZpZ3VyZSBsYW5lcyAxLi4zLCBicmVha2luZyBtdWx0aS1s
YW5lLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIxMC1waHktY2FkZW5jZS10b3JyZW50LW5nLXYzLTAtMmNjZGQ0YmU0NWRkQGJv
b3RsaW4uY29tP3BhcnQ9NAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
