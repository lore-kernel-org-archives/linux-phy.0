Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE6E606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 15:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iQTPAAC3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKuYSkRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tkXGEZ12jl42ThT5I7pGvckRjV4H4JhUBL+4EPpid/4=; b=iQTPAAC3jqwZPnBBB9ewzHMBh3
	2jYIpar+/EftYXM6LU7YowXsyxmckRkEHiTMcMt1mg9qEBqrK1tGlcOFzzzzmLfpCci0kyMUMSpPF
	YIZamkHRZkwlbdsWBb9GtMVZ0A0JPCJmVo6jQILhUXk8npT0cid0sprqavMT2TIklxt0AETtJ6Zb8
	0E0khSf/fcXX2nCPQWMBeFLvCZcmoYuEuxGx1SxdImv3FWMj6pXRFvce1IBEVFdoA/qkD8SdaOp/w
	AZn3UjtfalI0i6w5QEZ8guYmO+QAflJb25dkOTdvuDSBupr9vpQpmJFNs2hYd9aEThNcOynOCQ+V+
	wH+DxENQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmIJ-0000000Byd3-1siU;
	Wed, 02 Dec 2026 15:30:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmII-0000000Bycw-2qLS
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 15:30:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F3DBB62180;
	Wed,  2 Dec 2026 15:30:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58791F00899;
	Wed,  2 Dec 2026 15:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225453;
	bh=q2R8tIFRJrq9JGzFT6kMOhaVbomaCIgpB1IIDySlkJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKuYSkRJJ8rKDqK4+hzgqHbVAZ/CEYJP2+PqvuUbwhjnichhIZ71HFFZvH9QID6VY
	 6Prrb0rr7ENG6p0S00jBWTX+LZlRGuR3evicfqunEUlImwg9yJADGG+XhU2rrOWhZF
	 c/Pq5EaI3i+QPtcUXNh6nid70k77nrWCAP1mfR6Dz11hhX9ihBKuitTcZetxbxHDfp
	 DOtNz4XLvsYd/7BbFw0IjHr93jnSDVNC49B0oDPV5zxGpcw28JwZTuJ4z9rHOzQJrH
	 kfckpIgLxoSNzAleRid9uwbTDH2NJepmS3Ua53czFbC0ZqKYOIObveoOdFz0+KWZMB
	 hSfG4ShcwgpuA==
Message-ID: <sashiko-outbox-246107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/22] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-22-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-22-0b493387347b@bootlin.com>
Date: Wed, 02 Dec 2026 15:30:52 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogY2FkZW5jZS10b3Jy
ZW50OiBtYXNrX2F2YWlsYWJsZV9sYW5lcyAweDBGIGJsb2NrcyA4LWxhbmUKICBzdXBwb3J0Ci0t
Cgpjb21taXQgNGNkMDdiMjM5Mjk4NGZlYmUwZDdlZDI5MzIyZmRkNDAxNGI5YWVlMwpBdXRob3I6
IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCnBoeTogY2FkZW5j
ZS10b3JyZW50OiBzdXBwb3J0IDggbGFuZXMgb24gdGhlIHNkMDgwMSBQSFkKClRoaXMgY29tbWl0
IHJhaXNlcyBNQVhfTlVNX0xBTkVTIGZyb20gNCB0byA4IHRvIHN1cHBvcnQgdXAgdG8gOCBsYW5l
cyBvbgp0aGUgQ2FkZW5jZSBUb3JyZW50IFNEMDgwMSBQSFkuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVu
Y2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggMjFhZDZjMzBhM2YyMC4uNWEzZTMwN2Y2
Yzk2OSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJl
bnQuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4g
QEAgLTIyLDcgKzIyLDcgQEAKPiAgI2luY2x1ZGUgPGxpbnV4L3Jlc2V0Lmg+Cj4gIAo+ICAjZGVm
aW5lIERFRkFVTFRfTlVNX0xBTkVTCTQKPiAtI2RlZmluZSBNQVhfTlVNX0xBTkVTCQk0Cj4gKyNk
ZWZpbmUgTUFYX05VTV9MQU5FUwkJOAoKW1NldmVyaXR5OiBIaWdoXQpEb2VzIGNkbnNfbWFwX3Rv
cnJlbnQubWFza19hdmFpbGFibGVfbGFuZXMgYWxzbyBuZWVkIHRvIGJlIHVwZGF0ZWQgZnJvbQow
eDBGIHRvIDB4RkY/Cgp0cF9zZXRfdXNlZF9sYW5lcygpIGNoZWNrcyBtYXNrX2xhbmVzIGFnYWlu
c3QKdHBfZGF0YS0+aW5pdF9kYXRhLT5tYXNrX2F2YWlsYWJsZV9sYW5lcywgd2hpY2ggaXMgc3Rp
bGwgMHgwRiBpbgpjZG5zX21hcF90b3JyZW50LCBzbyBwcm9iaW5nIGFueSBzdWJub2RlIHRoYXQg
dXNlcyBsYW5lcyA0Li43IHdpbGwgZmFpbAp3aXRoIC1FSU5WQUwuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAyLXBoeS1jYWRl
bmNlLXRvcnJlbnQtbmctdjItMC0wYjQ5MzM4NzM0N2JAYm9vdGxpbi5jb20/cGFydD0yMgoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
