Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2501F606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QZMjxE4f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOTOtufQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4igUa4mRJjBSGbsuEG0Z8vPY/qAC1x2vOKI9u4MMYRE=; b=QZMjxE4f+mC96J656utxHPywva
	BRFvqdpSopALXHBIbnPUWAXoz6oHaAx3NGKtmv8cwNgFvKwAx5PKgSgL+1t3lcaSrHS8jwDLgiLJa
	oV65bUjyQmYkZPBRwlNQfzrfuF+Oq/HrGoksfEpsg48BbyvLpSbJbfzVfhjWw0DRjYxBAseljl0Un
	0ALnOkUnMYVQlQqW2kLm/1B+U2UzNo3JBo+mymfOJgg/UNbR8kYrPmml7StlypJYzVZk+4OgJIoAy
	yfkLHR7SupJqBajAb6/BQ1lqnCv+WbXz8sUKqKF2fjpcJU9eoNLgqW1Z4PyqKbQ0/OPrvSipRhJR5
	sIrAefQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenyc-00000004DuO-33qr;
	Sat, 19 Dec 2026 06:31:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenyV-00000004DtV-3nV4
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:31:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6A994196B;
	Sat, 19 Dec 2026 06:31:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509311F000D9;
	Sat, 19 Dec 2026 06:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661883;
	bh=mud39IOQauDwaekh/4pX0MgLsIZwjNSFknRyh8icqgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOTOtufQholesrtWHW8xO/u7dcKy8kGquef7PP8VQ7R+S9u5OdRSzzx2ilE4uQZvP
	 nuBCl23DFENyGpf4DCHfvo1g16dRY2fWMivxif+yMSS7Cs6RfHDBw7x1NEKxBa2NYT
	 AL4Qhcdaoh1BkfxPfAd2srXAHXeO6S4GIO2ViSind70S5xy2wmnt7/PWKyJoqnhwJ8
	 RAgqo1vVy/wcUaUeBI5RGmmG9huxBQKQ1AupkjWwVXPeiuzlNGSwf2MZu6ZvGsMZSN
	 98ZOJ2dg/EpOF6FCNO3FsKeeUvIS8UceX/KpkS8mp9hqgq7LNz851bdLJfaTbOJ2i1
	 XY7qyPSUFPdiw==
Message-ID: <sashiko-outbox-279107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] usb: dwc3: Add glue hooks around the core soft
 reset
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-11-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-11-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:31:22 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdXNiOiBkd2MzOiBtaXNzaW5n
IERXQzNfRENUTCByZWFkYmFjayBiZWZvcmUKICBkd2MzX3NvZnRfcmVzZXRfYXNzZXJ0ZWQoKQot
LQoKY29tbWl0IGM0YTA1YjM1NmY0OGJlYmU1YmI0ZGNkZDc0YTliMDBjYWZiYWE5NWIKQXV0aG9y
OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+Cgp1c2I6IGR3YzM6IEFk
ZCBnbHVlIGhvb2tzIGFyb3VuZCB0aGUgY29yZSBzb2Z0IHJlc2V0CgpUaGlzIGNvbW1pdCBhZGRz
IHNvZnRfcmVzZXRfcHJlcGFyZSwgc29mdF9yZXNldF9hc3NlcnRlZCwgYW5kCnNvZnRfcmVzZXRf
ZG9uZSBjYWxsYmFja3MgdG8gc3RydWN0IGR3YzNfZ2x1ZV9vcHMgYW5kIGNhbGxzIHRoZW0gYXJv
dW5kCkRDVEwuQ1NGVFJTVCBpbiBkd2MzX2NvcmVfc29mdF9yZXNldCgpLgoKPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYwo+IGlu
ZGV4IDQ2ZDc5M2QyMDU3NmMuLjUwNGYyNjZmMWFmNDggMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy91
c2IvZHdjMy9jb3JlLmMKPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYwoKWyAuLi4gXQoK
PiBAQCAtMzgxLDExICszODIsMTUgQEAgaW50IGR3YzNfY29yZV9zb2Z0X3Jlc2V0KHN0cnVjdCBk
d2MzICpkd2MpCj4gIAlpZiAoZHdjLT5jdXJyZW50X2RyX3JvbGUgPT0gRFdDM19HQ1RMX1BSVENB
UF9IT1NUKQo+ICAJCXJldHVybiAwOwo+ICAKPiArCWR3YzNfc29mdF9yZXNldF9wcmVwYXJlKGR3
Yyk7Cj4gKwo+ICAJcmVnID0gZHdjM19yZWFkbChkd2MsIERXQzNfRENUTCk7Cj4gIAlyZWcgfD0g
RFdDM19EQ1RMX0NTRlRSU1Q7Cj4gIAlyZWcgJj0gfkRXQzNfRENUTF9SVU5fU1RPUDsKPiAgCWR3
YzNfZ2FkZ2V0X2RjdGxfd3JpdGVfc2FmZShkd2MsIHJlZyk7Cj4gIAo+ICsJZHdjM19zb2Z0X3Jl
c2V0X2Fzc2VydGVkKGR3Yyk7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIGR3YzNfY29yZV9zb2Z0
X3Jlc2V0KCkgcmVhZCBiYWNrIERXQzNfRENUTCBiZWZvcmUgY2FsbGluZwpkd2MzX3NvZnRfcmVz
ZXRfYXNzZXJ0ZWQoKT8KCmR3YzNfZ2FkZ2V0X2RjdGxfd3JpdGVfc2FmZSgpIGlzc3VlcyBhIHBv
c3RlZCB3cml0ZWwoKSB0byBkd2MtPnJlZ3MsIG1hcHBlZAp2aWEgZGV2bV9pb3JlbWFwX3Jlc291
cmNlKCkuICBXaXRob3V0IGEgcmVhZGJhY2sgdG8gZmx1c2ggdGhlIHdyaXRlLCBhIGRlbGF5Cmlu
IHNvZnRfcmVzZXRfYXNzZXJ0ZWQoKSBjYW4gc3RhcnQgZWFybHkgb3IgYSBnbHVlL1BIWSB3cml0
ZSBjYW4gcmVhY2ggdGhlClBIWSBiZWZvcmUgRENUTC5DU0ZUUlNUIGhpdHMgdGhlIGNvcmUsIGRl
ZmVhdGluZyB0aGUgcmVzZXQgd29ya2Fyb3VuZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTkwNjIxMTUuMzkyODk1OC05LXJk
YmFiaWVyYUBnb29nbGUuY29tP3BhcnQ9MgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGlu
dXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
