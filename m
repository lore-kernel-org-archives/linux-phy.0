Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1897606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 17:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=spYkPY80;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOp4yQ7V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NOzp/1XvcNfceyNtfXQbZKqhv0T4sumxkzi0Et5+QAs=; b=spYkPY80V5vRIOwihiC9pb/VoG
	sNbJg+0HDEyTS1XqmEiuEF64KEqb5lDxrzIUendfxFKv5JnmiK2ou9XaictWUuicW1dUHnZDc4AA3
	w/L/6nJbVfYItF/3V4PoF3B8NainFXtXy6ztUbOliq0o4pwf4k66SjS2CHwuhIbGCla+lgCg/Wzlg
	+SHEflhbxpFXJmO/CZrGVps+pCENYEsDZtY1FvgfQSExhjxDnKTwmhCu+kWV44SdQPv0afIjfKvoQ
	HrrhaLei0snzdt2r1gpojYkYB+JGfWOlr1w5coC3hz0N/VIxLCEufcgKuOFqJuaXkfZtVlja0FNfs
	iAwMU2SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgI-0000000G5xi-2YJM;
	Thu, 10 Dec 2026 17:11:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgG-0000000G5xc-1hzJ
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 17:11:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E01474108E;
	Thu, 10 Dec 2026 17:11:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC2D1F0092B;
	Thu, 10 Dec 2026 17:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922702;
	bh=fnjzUUxZTtoJNlt8fZozWHZ0Yz90bMKlhxIM9kRHt4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gOp4yQ7V+FmD5mV07WGC2hUINNKyJGszPpQiKOf0J8CVscLRc8iPDCJ5GZpjzwNlX
	 7QErwZjFn1UFYhoJKRcsXxHNrs6eDzC8CBEMI7kVtFgrtIygDgTfv4lVqbqjrGBJu7
	 HwTr+4Bfh1L//FRDoyJtZ3kCa/nqjCggkX4K9oLZg8dcAJdiiF9cNLUSVsZp9eXOEX
	 1nBrOJrrtYzAitc0+h6MJlbvDhiLZyOcL+hOk5P6pEdFz1Vnqi3ZP9vd51qBI5sN57
	 MdoUWyFeJ+hj7Cq7WJCsCWeXBI3nDYy9l0Ewan+raYQn7+4z/FATaOZ0hOmF1ebiIg
	 utnLmWQqBnLyg==
Message-ID: <sashiko-outbox-261713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/21] phy: cadence-torrent: rework subnode parsing
 and lane validation
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:11:41 +0000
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
cnJlbnQ6IGludGVnZXIgb3ZlcmZsb3cgaW4gdHBfc2V0X3VzZWRfbGFuZXMoKQogIGxhbmUgY2hl
Y2sKLS0KCmNvbW1pdCBhMjRhOWIxMjM4ZTJjMWFiZDdjZDFiYmVmZTEyZmFjNjAyMzU5M2U4CkF1
dGhvcjogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgoKcGh5OiBj
YWRlbmNlLXRvcnJlbnQ6IHJld29yayBzdWJub2RlIHBhcnNpbmcgYW5kIGxhbmUgdmFsaWRhdGlv
bgoKVGhpcyBjb21taXQgZXh0cmFjdHMgcGVyLXN1Ym5vZGUgUEhZIHNldHVwIGludG8gdHBfYWRk
X3BoeV9mcm9tX29mX3N1Ym5vZGUoKSwKcmVwbGFjZXMgdGhlIHRvdGFsIGxhbmUgY291bnQgY2hl
Y2sgd2l0aCBhdmFpbGFibGUgYW5kIHVzZWQgbGFuZSBiaXRtYXNrcywKbW92ZXMgbWF4X2JpdF9y
YXRlIGludG8gc3RydWN0IHRwX2xpbmssIGFuZCBtYXBzIHRoZSBEUFRYIHJlZ2lzdGVyIHJlc291
cmNlCm9uY2Ugd2hlbiBhIERQIGxpbmsgaXMgcHJlc2VudC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jIGIvZHJpdmVycy9waHkvY2FkZW5j
ZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiBpbmRleCBhOWNjNmZlZjg3YzdkLi4wNWViZWQ4NmM1
ZGJkIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVu
dC5jCj4gKysrIGIvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKClsg
Li4uIF0KCj4gQEAgLTI1NDQsNiArMjU0MCwxNzMgQEAgc3RhdGljIGludCBjZG5zX3RvcnJlbnRf
Y2xrKHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhKQo+ICAJcmV0dXJuIHJldDsKPiAgfQo+ICAKPiAr
c3RhdGljIGludCB0cF9zZXRfdXNlZF9sYW5lcyhzdHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSwgdTMy
IG1sYW5lLCB1MzIgbnVtX2xhbmVzKQo+ICt7Cj4gKwl1OCBtYXNrX2F2YWlsYWJsZV9sYW5lczsK
PiArCXU4IG1hc2tfbGFuZXM7Cj4gKwo+ICsJaWYgKCgobWxhbmUgKyBudW1fbGFuZXMpID4gTUFY
X05VTV9MQU5FUykgfHwgbnVtX2xhbmVzID09IDApCj4gKwkJZ290byBpbnZhbGlkX2xhbmVzOwo+
ICsKPiArCW1hc2tfbGFuZXMgPSBHRU5NQVNLX1U4KG1sYW5lICsgbnVtX2xhbmVzIC0gMSwgbWxh
bmUpOwo+ICsJbWFza19hdmFpbGFibGVfbGFuZXMgPSB0cF9kYXRhLT5pbml0X2RhdGEtPm1hc2tf
YXZhaWxhYmxlX2xhbmVzOwo+ICsKPiArCWlmICgobWFza19sYW5lcyAmIG1hc2tfYXZhaWxhYmxl
X2xhbmVzKSAhPSBtYXNrX2xhbmVzKQo+ICsJCWdvdG8gaW52YWxpZF9sYW5lczsKPiArCj4gKwlp
ZiAobWFza19sYW5lcyAmIHRwX2RhdGEtPm1hc2tfdXNlZF9sYW5lcykKPiArCQlnb3RvIGludmFs
aWRfbGFuZXM7Cj4gKwo+ICsJdHBfZGF0YS0+bWFza191c2VkX2xhbmVzIHw9IG1hc2tfbGFuZXM7
Cj4gKwlyZXR1cm4gMDsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gbWxhbmUgKyBudW1fbGFuZXMg
b3ZlcmZsb3cgdTMyIGFuZCBieXBhc3MgdGhlIGxhbmUgdmFsaWRhdGlvbiBoZXJlPwoKdHBfYWRk
X3BoeV9mcm9tX29mX3N1Ym5vZGUoKSBwYXNzZXMgdGhlIHUzMiBkZXZpY2V0cmVlIHByb3BlcnRp
ZXMgcmVnIGFuZApjZG5zLG51bS1sYW5lcyBkaXJlY3RseSB0byB0cF9zZXRfdXNlZF9sYW5lcygp
LiAgV2l0aCBtbGFuZSA9IDIgYW5kCm51bV9sYW5lcyA9IDB4ZmZmZmZmZmYsIG1sYW5lICsgbnVt
X2xhbmVzIHdyYXBzIHRvIDEsIEdFTk1BU0tfVTgoMCwgMikKZXZhbHVhdGVzIHRvIDAsIGFuZCBi
b3RoIGJpdG1hc2sgY2hlY2tzIHBhc3MuCgpUaGUgdHJ1bmNhdGVkIHU4IHZhbHVlcyBvbiBzdHJ1
Y3QgdHBfbGluayAobWxhbmUgPSAyLCBudW1fbGFuZXMgPSAyNTUpCnRoZW4gY2F1c2Ugb3V0LW9m
LWJvdW5kcyBpbmRleGluZyBpbnRvIHRoZSA0LWVsZW1lbnQgbGFuZSByZWdpc3RlciBhcnJheXMK
c3VjaCBhcyB0cF9kYXRhLT5yZWdfdHhfbGFuZV9jZGJbXSBpbiB0cF9waHlfaW5pdCgpLgoKQ2hl
Y2tpbmcgbWxhbmUgPj0gTUFYX05VTV9MQU5FUyB8fCBudW1fbGFuZXMgPT0gMCB8fApudW1fbGFu
ZXMgPiBNQVhfTlVNX0xBTkVTIC0gbWxhbmUgYXZvaWRzIHRoZSB3cmFwLWFyb3VuZC4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTAtcGh5LWNhZGVuY2UtdG9ycmVudC1uZy12My0wLTJjY2RkNGJlNDVkZEBib290bGluLmNvbT9w
YXJ0PTExCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1waHkK
