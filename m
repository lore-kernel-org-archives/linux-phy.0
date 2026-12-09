Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61C3606A33F
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dw0d31iG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECisVV6M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yRgoBFjnmJeYiWQfSUJ8i4X58EAm0x6o5uUbsuVH6qI=; b=Dw0d31iGlwNsB0xWulsQYXHvZB
	QEJBwO+fcA/EOKsVUvAEsU+Sk5N8ChqT+8vFp39ait+J1SYyyEv84ip76BsTu+ozNNjIfTgdNImDe
	KfWjYHm8B+9zJf/eNxZHZfjJ0WSQvBjIxiwjbN/sZuu3k6Pty8Mym+Ia4xvwD03+IlxhgRlqthoL+
	FimJUfZYn1wLKdJaVH2yCkgcf97LH5SLTJL+lyGqRKr1xIxdT6F1YgKZv1KdUSbqK1OBQ/dcEDMu6
	9EakhJISnFHtexDTJxa9U8WGL6eXyJE8hwhockacR1GYQsNKhTD4ekYX4hZXO0vPZARmg2AINKMpu
	8M+F9bkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFSS-0000000Bj4E-2SoK;
	Wed, 09 Dec 2026 11:03:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFSR-0000000Bj3q-0jXb
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:03:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A0D3C40438;
	Wed,  9 Dec 2026 11:03:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E471F0092B;
	Wed,  9 Dec 2026 11:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814214;
	bh=pe57nS2iedBacUMQjSZ5voxRkSWaBw61SRzCm9gGa0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ECisVV6MTKlANXpbRc/T7Ai6cIGdnYaXPJGH7QQnO2X/d83vt5TmLb2y696wHEnv4
	 qSxHQ/ASyCUixO7BO4xdzkOQBTW51L+mZMapGO5Qjef+kNg021j1an0thC3J9ePrFy
	 flFQh4VVlCLAJbxqcG3yivgGuhE1MWg9CfTLBKS1HOYzF4grSa2dUfvJoyVxF7RVyn
	 xnUQ2042NhLPPNge3Knq7vHSs9sfb0W/JRF22rwOpqW/fdEKZUZKhmO9aSPB7I7LUN
	 dfyPBrRhkz7qLshqKiaQ2JsnP52GQy/NecguTa5ayGcuIXyRnl2Rx0QFrBmRQBZ66a
	 /IflncLJfD77w==
Message-ID: <sashiko-outbox-258562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/11] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-9-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-9-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:03:33 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBwaHk6IHFjb20tcW1wLWNv
bWJvOiBMTjAvTE4xX0RSVl9MVkwgbm90IHVwZGF0ZWQgb24KICBzZXRfdm9sdGFnZXMKLSBbTWVk
aXVtXSBwaHk6IHFjb20tcW1wLWNvbWJvOiB1bmNoZWNrZWQgMHhmZiBzZW50aW5lbCBpbgogIHFt
cF92OF9jb25maWd1cmVfZHBfY2xvY2tzKCkKLS0KCmNvbW1pdCA1NDQ3ZGRkZWNmZWQxMjJmMDBj
NDU0YmQ2NThlNTdlOTg1ZTYyMGVmCkF1dGhvcjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJA
b3NzLnF1YWxjb21tLmNvbT4KCnBoeTogcXVhbGNvbW06IHFtcC1jb21ibzogQWRkIHBlci1saW5r
LXJhdGUgYXV4bGVzcy9MRlBTIGFuZCBkcml2ZSBsZXZlbCBmb3IgR2x5bXVyCgpUaGlzIGNvbW1p
dCByZXBsYWNlcyBmaXhlZCBhdXhsZXNzIHNldHVwL3NpbGVuY2UgY3ljbGUsIExGUFMgcGVyaW9k
LCBhbmQKbGFuZSBkcml2ZSBsZXZlbCB3cml0ZXMgaW4gcW1wX3Y4X2NvbmZpZ3VyZV9kcF9jbG9j
a3MoKSB3aXRoIHBlci1saW5rLXJhdGUKdmFsdWVzIGFuZCBhIGRyaXZlLWxldmVsIHRhYmxlIGxv
b2t1cCBiYXNlZCBvbiB0aGUgbWF4aW11bSB2b2x0YWdlIHN3aW5nCmFuZCBwcmUtZW1waGFzaXMg
YWNyb3NzIGFjdGl2ZSBsYW5lcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21t
L3BoeS1xY29tLXFtcC1jb21iby5jIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1w
LWNvbWJvLmMKPiBpbmRleCBhZTY3MWIyOTgxYWY2Li4yZjJkOWMxZDg1NTA0IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gKysrIGIvZHJp
dmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiBAQCAtMzk1MCwyMSArMzk1
MCw0NyBAQCBzdGF0aWMgdm9pZCBxbXBfdjRfY29uZmlndXJlX2RwX3R4KHN0cnVjdCBxbXBfY29t
Ym8gKnFtcCkKPiAgc3RhdGljIGludCBxbXBfdjhfY29uZmlndXJlX2RwX2Nsb2NrcyhzdHJ1Y3Qg
cW1wX2NvbWJvICpxbXApCj4gIHsKPiAgCWNvbnN0IHN0cnVjdCBwaHlfY29uZmlndXJlX29wdHNf
ZHAgKmRwX29wdHMgPSAmcW1wLT5kcF9vcHRzOwo+IC0JdW5zaWduZWQgbG9uZyBwaXhlbF9mcmVx
Owo+ICAJY29uc3Qgc3RydWN0IHFtcF9waHlfY2ZnICpjZmcgPSBxbXAtPmNmZzsKPiArCXVuc2ln
bmVkIGxvbmcgcGl4ZWxfZnJlcTsKPiArCXUzMiBhdXhsZXNzX3NldHVwLCBhdXhsZXNzX3NpbGVu
Y2UsIGxmcHNfcGVyaW9kOwo+ICsJdW5zaWduZWQgaW50IHZfbGV2ZWwgPSAwLCBwX2xldmVsID0g
MDsKPiArCXU4IGxuX2Rydl9sdmw7Cj4gKwlpbnQgaTsKPiArCj4gKwlmb3IgKGkgPSAwOyBpIDwg
ZHBfb3B0cy0+bGFuZXM7IGkrKykgewo+ICsJCXZfbGV2ZWwgPSBtYXgodl9sZXZlbCwgZHBfb3B0
cy0+dm9sdGFnZVtpXSk7Cj4gKwkJcF9sZXZlbCA9IG1heChwX2xldmVsLCBkcF9vcHRzLT5wcmVb
aV0pOwo+ICsJfQo+ICsKPiArCWlmIChkcF9vcHRzLT5saW5rX3JhdGUgPD0gMjcwMCkKPiArCQls
bl9kcnZfbHZsID0gKCpjZmctPmxuX2Rydl9sdmxfaGJyX3Jicilbdl9sZXZlbF1bcF9sZXZlbF07
Cj4gKwllbHNlCj4gKwkJbG5fZHJ2X2x2bCA9ICgqY2ZnLT5sbl9kcnZfbHZsX2hicjNfaGJyMilb
dl9sZXZlbF1bcF9sZXZlbF07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoaXMgbG9va3VwIHJl
dHVybiB0aGUgMHhmZiBzZW50aW5lbCBhbmQgd3JpdGUgaXQgZGlyZWN0bHkgdG8KUVNFUkRFU19W
OF9EUF9QSFlfTE4wX0RSVl9MVkwgYW5kIFFTRVJERVNfVjhfRFBfUEhZX0xOMV9EUlZfTFZMPwoK
Qm90aCB2OCBsbl9kcnZfbHZsIHRhYmxlcyBwb3B1bGF0ZSBlbnRyaWVzIHdpdGggdl9sZXZlbCAr
IHBfbGV2ZWwgPiAzCnVzaW5nIDB4ZmYuICBUYWtpbmcgaW5kZXBlbmRlbnQgbWF4aW1hIGFjcm9z
cyBsYW5lcyAoZm9yIGV4YW1wbGUsIGxhbmUgMAphdCB2b2x0YWdlIDIsIHByZSAwIGFuZCBsYW5l
IDEgYXQgdm9sdGFnZSAwLCBwcmUgMikgaW5kZXhlcyBvbmUgb2YgdGhvc2UKc2VudGluZWwgZW50
cmllcy4gIFVubGlrZSBxbXBfY29tYm9fY29uZmlndXJlX2RwX3N3aW5nKCksIHRoaXMgcGF0aCBk
b2VzCm5vdCBjaGVjayBmb3IgMHhmZiBhbmQgcmV0dXJuIC1FSU5WQUwgYmVmb3JlIHByb2dyYW1t
aW5nIHRoZSByZWdpc3RlcnMuCgpbIC4uLiBdCgo+IC0Jd3JpdGVsKDB4MWYsIHFtcC0+ZHBfZHBf
cGh5ICsgUVNFUkRFU19WOF9EUF9QSFlfTE4wX0RSVl9MVkwpOwo+IC0Jd3JpdGVsKDB4MWYsIHFt
cC0+ZHBfZHBfcGh5ICsgUVNFUkRFU19WOF9EUF9QSFlfTE4xX0RSVl9MVkwpOwo+ICsJd3JpdGVs
KGxuX2Rydl9sdmwsIHFtcC0+ZHBfZHBfcGh5ICsgUVNFUkRFU19WOF9EUF9QSFlfTE4wX0RSVl9M
VkwpOwo+ICsJd3JpdGVsKGxuX2Rydl9sdmwsIHFtcC0+ZHBfZHBfcGh5ICsgUVNFUkRFU19WOF9E
UF9QSFlfTE4xX0RSVl9MVkwpOwoKW1NldmVyaXR5OiBIaWdoXQpBcyByZXBvcnRlZCBieSBLb25y
YWQgRHliY2lvIG9uIHYzIFsxXSwgYXJlIFFTRVJERVNfVjhfRFBfUEhZX0xOMF9EUlZfTFZMCmFu
ZCBRU0VSREVTX1Y4X0RQX1BIWV9MTjFfRFJWX0xWTCBldmVyIHVwZGF0ZWQgZHVyaW5nIGxpbmsg
dHJhaW5pbmc/CgpxbXBfdjhfY29uZmlndXJlX2RwX2Nsb2NrcygpIG9ubHkgcnVucyBkdXJpbmcg
cGh5X3Bvd2VyX29uKCksIGJlZm9yZSBsaW5rCnRyYWluaW5nIHN0YXJ0cy4gIFdoZW4gbXNtX2Rw
X2N0cmxfc2V0X3Z4X3B4KCkgYWRqdXN0cyBzd2luZyBhbmQKcHJlLWVtcGhhc2lzIHZpYSBwaHlf
Y29uZmlndXJlKCkgd2l0aCBzZXRfdm9sdGFnZXMgPSAxLApxbXBfY29tYm9fZHBfY29uZmlndXJl
KCkgb25seSBpbnZva2VzIHFtcF92NF9jb25maWd1cmVfZHBfdHgoKS4KCkJvdGggZHJpdmUtbGV2
ZWwgcmVnaXN0ZXJzIHRoZXJlZm9yZSBzdGF5IHN0dWNrIGF0IHRoZSBpbml0aWFsIFswXVswXQpl
bnRyeSAoMHgwMiBmb3IgSEJSMi9IQlIzIG9yIDB4MDcgZm9yIFJCUi9IQlIsIGluc3RlYWQgb2Yg
MHgxZikgb3Igc3RhbGUKbGV2ZWxzIGZyb20gYSBwcmlvciBhdHRlbXB0LCB3aGljaCBjYW4gY2F1
c2UgbGluayB0cmFpbmluZyBmYWlsdXJlcy4KVXBkYXRpbmcgdGhlbSBpbiBhIHY4IGNvbmZpZ3Vy
ZV9kcF90eCBjYWxsYmFjayB3b3VsZCBrZWVwIHRoZW0gaW4gc3luYy4KClsxXSBodHRwczovL2xv
cmUua2VybmVsLm9yZy9yLzRhZmQzMTdhLTI0YmUtNDRjMS05NTllLTljZGQyMjAyNzNmOEBvc3Mu
cXVhbGNvbW0uY29tCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjA5LWdseW11ci1waHktdjMtdjctMC1mNGZiZGU4NzU1YTBAb3Nz
LnF1YWxjb21tLmNvbT9wYXJ0PTkKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
