Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6510606A32A
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 12:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+zNw1s3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWGyXKMX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b55fAXBaCP307KIjEirYuMzEFox7YysMXrcZEendAKc=; b=P+zNw1s3N7hzCSVubqxckqsiWL
	XodRFQxkOaHJZ8SWxdk89b+qIgkRaYDE9yy0K2UKy9zK2+3H8pEaBKEIHXSkQv3UoVguYjnhvBgCM
	1mChHpFujD8ir9RVfLM5f4M2xaI4pJbZFjKlbt6PhNxJ6MVFCJ+RF1PLOuONFMzrKnv6EJ15r4ltn
	XMXF1DH5OriAyIdADW4GpHSL4f9jLDvbenD/zWSzzzCF7F9u6Gd8z4qBbWuPxdHlFSZfN1CxcqbqJ
	y7TBvj3gw19MI9xY7a4rjOTguI2a/DoixlyF2wL/wlXf5XJBCbp9YebjElwxAMu7EFk8DDyZsAF9C
	YmO0VReA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeKS-0000000210c-1nqZ;
	Sun, 29 Nov 2026 12:48:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeKL-0000000210B-2pGl
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 12:48:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C9F544439;
	Sun, 29 Nov 2026 12:48:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89C91F000C1;
	Sun, 29 Nov 2026 12:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956501;
	bh=KG4k/ysu0AsSV4pgEs1T9LVCZX7o1yfzU4nqWJ81g7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HWGyXKMXn23tQ8SV63u1I4M2ZFfW8k6kW8RwOMvegJrKyJV6z5XxZNVHUhLzxCK0x
	 Rb/FjwmjsJax2DBU4G/FW97lOlxYa7wYrVSIJ/CklW/Crww1qdYnQsZG6rDmPEND5Z
	 fQL31PC2u9Ohvf9q7ppYMX0Csj/l/2obqwhQ/lu6Di9rHZEfeAgRr8YgSHWAsh9A07
	 lgYHo/oR6kyjbbMIAshq1LTDmWzFFZ4KKJ9uNxA1rjfmXMarPtoAcpEiRsCVC46uha
	 P2xe3Ttz1sMyDqAFSJ4SBXymTPGKX83afVTxLESODoCapysZ7SPBVaXSAz5RYcyEae
	 TdzUn5Kv1BfKA==
Message-ID: <sashiko-outbox-239606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY
 driver
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
Date: Sun, 29 Nov 2026 12:48:20 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBzcGFjZW1pdDog
cmVzdG9yZSBEUFRYX0FOQV9CR19FTl9SQ0FMIGFmdGVyCiAgazNfaW5ub19kcF9waHlfZXhpdCgp
Ci0tCgpjb21taXQgZGI0NzUzODk5MmRhZjgyY2Y0OWJjNjBjMjU1MjQwMWIzMzYyYTBiNwpBdXRo
b3I6IENvZHkgS2FuZyA8Y29keWthbmdAdnNpdC5haT4KCnBoeTogc3BhY2VtaXQ6IGFkZCBJbm5v
c2lsaWNvbiBEUCBUWCBQSFkgZHJpdmVyCgpUaGlzIGNvbW1pdCBhZGRzIGEgUEhZIGFuZCBwaXhl
bC1jbG9jayBwcm92aWRlciBkcml2ZXIgZm9yIHRoZSBJbm5vc2lsaWNvbgpEaXNwbGF5UG9ydCB0
cmFuc21pdCBQSFkgb24gdGhlIFNwYWNlbWlUIEszIFNvQy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvcGh5L3NwYWNlbWl0L3BoeS1rMy1pbm5vLWRwLmMgYi9kcml2ZXJzL3BoeS9zcGFjZW1pdC9w
aHktazMtaW5uby1kcC5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAw
MDAwLi43NWVjOWUxNmQyNzU3Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2RyaXZlcnMvcGh5L3Nw
YWNlbWl0L3BoeS1rMy1pbm5vLWRwLmMKWyAuLi4gXQo+ICsvKiBCYW5kZ2FwIGFuZCBsYW5lIHN1
cHBsaWVzIGJhY2sgb24gYWZ0ZXIgZXhpdC4gKi8KPiArc3RhdGljIGludCBrM19pbm5vX2RwX3Bo
eV9pbml0KHN0cnVjdCBwaHkgKnBoeSkKPiArewo+ICsJc3RydWN0IGszX2lubm9fZHBfcGh5ICpw
ID0gcGh5X2dldF9kcnZkYXRhKHBoeSk7Cj4gKwlzdHJ1Y3QgcmVnbWFwICpybSA9IHAtPnJlZ21h
cDsKPiArCWludCByZXQ7Cj4gKwo+ICsJcmV0ID0gcmVnbWFwX3NldF9iaXRzKHJtLCBEUFRYX0FO
QV9UWF9DVFJMNiwgRFBUWF9BTkFfQkdfRU4pOwo+ICsJaWYgKHJldCkKPiArCQlyZXR1cm4gcmV0
Owo+ICsKPiArCXJldCA9IHJlZ21hcF9zZXRfYml0cyhybSwgRFBUWF9BTkFfVFhfRU5BQkxFLAo+
ICsJCQkgICAgICBEUFRYX0FOQV9UWF9FTl9MRE9fRDMgfCBEUFRYX0FOQV9UWF9FTl9MRE9fRDIg
fAo+ICsJCQkgICAgICBEUFRYX0FOQV9UWF9FTl9MRE9fRDEgfCBEUFRYX0FOQV9UWF9FTl9MRE9f
RDAgfAo+ICsJCQkgICAgICBEUFRYX0FOQV9UWF9FTl9EUlZfRDMgfCBEUFRYX0FOQV9UWF9FTl9E
UlZfRDIgfAo+ICsJCQkgICAgICBEUFRYX0FOQV9UWF9FTl9EUlZfRDEgfCBEUFRYX0FOQV9UWF9F
Tl9EUlZfRDApOwo+ICsJaWYgKHJldCkKPiArCQlyZXR1cm4gcmV0Owo+ICsKPiArCXJldHVybiBy
ZWdtYXBfc2V0X2JpdHMocm0sIERQVFhfQU5BX1RYX0NUUkwzLAo+ICsJCQkgICAgICAgRFBUWF9B
TkFfVFhfRU5fUDJTX0QzIHwgRFBUWF9BTkFfVFhfRU5fUDJTX0QyIHwKPiArCQkJICAgICAgIERQ
VFhfQU5BX1RYX0VOX1AyU19EMSB8IERQVFhfQU5BX1RYX0VOX1AyU19EMCk7Cj4gK30KPiArCj4g
K3N0YXRpYyBpbnQgazNfaW5ub19kcF9waHlfZXhpdChzdHJ1Y3QgcGh5ICpwaHkpCj4gK3sKPiAr
CXN0cnVjdCBrM19pbm5vX2RwX3BoeSAqcCA9IHBoeV9nZXRfZHJ2ZGF0YShwaHkpOwo+ICsJc3Ry
dWN0IHJlZ21hcCAqcm0gPSBwLT5yZWdtYXA7Cj4gKwpbIC4uLiBdCj4gKwlyZWdtYXBfd3JpdGVf
Yml0cyhybSwgRFBUWF9BTkFfVFhfQ1RSTDYsIERQVFhfQU5BX0JHX0VOLAo+ICsJCQkgIEZJRUxE
X1BSRVAoRFBUWF9BTkFfQkdfRU4sIDApKTsKPiArCXJlZ21hcF93cml0ZV9iaXRzKHJtLCBEUFRY
X0FOQV9UWF9DVFJMNywgRFBUWF9BTkFfQkdfRU5fUkNBTCwKPiArCQkJICBGSUVMRF9QUkVQKERQ
VFhfQU5BX0JHX0VOX1JDQUwsIDApKTsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgazNfaW5u
b19kcF9waHlfaW5pdCgpIChvciBrM19pbm5vX2RwX3BoeV9jYWxpYnJhdGUoKSkgcmUtZW5hYmxl
CkRQVFhfQU5BX0JHX0VOX1JDQUwgaW4gRFBUWF9BTkFfVFhfQ1RSTDc/ICBrM19pbm5vX2RwX3Bo
eV9leGl0KCkgY2xlYXJzCml0LCBhbmQgbmVpdGhlciBrM19pbm5vX2RwX3BoeV9pbml0KCkgbm9y
IGszX2lubm9fZHBfcGh5X2NhbGlicmF0ZSgpIHNldHMKaXQgYmFjaywgbGVhdmluZyB0aGUgcmVz
aXN0b3ItY2FsaWJyYXRpb24gcmVmZXJlbmNlIGRpc2FibGVkIGlmIHRoZSBQSFkgaXMKcmUtaW5p
dGlhbGl6ZWQgYWZ0ZXIgcGh5X2V4aXQoKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjExMjktazMtZGlzcGxheS12NC0wLWNlNmNm
Nzk4ODIwMkBnbWFpbC5jb20/cGFydD01CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51
eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1waHkK
