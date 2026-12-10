Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FEA606A338
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mQSxDIBs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T04rOyr+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u0loH7yg6oTLbUbizeJ6cil182ia7jk7pkQBo/iObg8=; b=mQSxDIBs4kDWIi7kId38wNgtBt
	D1/dVdriLjs6Um2/uuEMRRlNFQii5zambrcy41f23NLBR6EjUggN4DPJlp/7Y1uMFGnEymz6nQEvN
	m1lu0IQuZ0e6RWsrOS2K5z4zMoWeIGg3o+pl6h5BGqyEqpC52ifLjmN4nF8ZSSWxMUCvxuFOc9hiC
	PXfmsiNGXNSX+mrGWVqhwe+Gpz905u/V+9shk61xEF/FfAFKSk9Oh0V6JKGaEhUqzNzVin7ySU1Do
	i8II0KlitHT6nIMmBd0A2U7/zEPQ8VuJFnxWoyprMwZWYDdP4ctttoA41RygQiIdfyIZgxPJ/ASbF
	fM51zm1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhCK-0000000G0aJ-3sv8;
	Thu, 10 Dec 2026 16:40:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhCI-0000000G0Zz-2wwk
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:40:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 512E143DFA;
	Thu, 10 Dec 2026 16:40:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87521F00936;
	Thu, 10 Dec 2026 16:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920846;
	bh=FosP0tkSd+J1UguibOG5V9vXDSaHtOgwbd+NQ8Lzw+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T04rOyr+i/I8QRiv8a7NtKdZ9LaNH1sm2hH0LjBy/wH4Zpia2W+aga0x36+7r/Gx1
	 ABpOI51kvCwFtwUboHV49tTd4gVFib3IUd+pGrhau9rhwvrItzorrwrxVTvj3/BSHj
	 yWN86MCspLqhaqEK+oH1F6iIGIOD7KOxTR3X5Pi+gfjvpx3Kh161vFFe4j+yqtfSMC
	 yv2c0ZUaN+GV61UrcxsoQEtwOUWvhbue3y8Pefczg7fGxLSVCzrkzYZumqqJp9aoC6
	 sbxkd04m9QEBREJcq8qACy+6TcP/HUwTe9HHfKDGPnvdGX2cFs2Lu4aP2xUfMyzs5J
	 xIjNyrsHPaPkw==
Message-ID: <sashiko-outbox-261626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/21] phy: cadence-torrent: use link lane count and
 mlane for DP config
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:40:44 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBjYWRlbmNlLXRvcnJl
bnQ6IHVubG9ja2VkIG51bV9sYW5lcyByZWFkIGluCiAgY2Ruc190b3JyZW50X3BoeV9wcm9iZSgp
Ci0tCgpjb21taXQgNjUxNTdkZjExZGZhZDBiMjIyNDY5ZmE2YTRiZDc3ZGEwODY0NGI4OQpBdXRo
b3I6IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCnBoeTogY2Fk
ZW5jZS10b3JyZW50OiB1c2UgbGluayBsYW5lIGNvdW50IGFuZCBtbGFuZSBmb3IgRFAgY29uZmln
CgpUaGlzIGNvbW1pdCBzcGxpdHMgdGhlIFRvcnJlbnQgbGluayBsYW5lIGNvdW50IGludG8gbWF4
X2xhbmVzIGFuZCBhCnJ1bnRpbWUtdXBkYXRlZCBudW1fbGFuZXMsIHZhbGlkYXRlcyBEUCBsYW5l
IGNvbmZpZ3VyYXRpb24gYWdhaW5zdAptYXhfbGFuZXMsIGFuZCBzaGlmdHMgb3V0Z29pbmcgcGVy
LWxhbmUgRFAgcmVnaXN0ZXIgYWNjZXNzZXMgYnkKbGluay0+bWxhbmUuCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5
L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggMzgzZDgzNGU3MGVhMC4uNTBm
NWI4NDQyZjVmMyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNl
LXRvcnJlbnQuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVu
dC5jCgpbIC4uLiBdCgo+IEBAIC0xMzE1LDU4ICsxMzE4LDUzIEBAIHN0YXRpYyB2b2lkIGNkbnNf
dG9ycmVudF9kcF9zZXRfYTBfcGxsKHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhLAo+ICB9Cj4gIAo+
ICAvKiBDb25maWd1cmUgbGFuZSBjb3VudCBhcyByZXF1aXJlZC4gKi8KPiAtc3RhdGljIGludCB0
cF9kcF9zZXRfbGFuZXMoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEsIHN0cnVjdCB0cF9saW5rICps
aW5rLAo+IC0JCQkgICBzdHJ1Y3QgcGh5X2NvbmZpZ3VyZV9vcHRzX2RwICpkcCkKPiArc3RhdGlj
IGludCB0cF9kcF9zZXRfbGFuZXMoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEsIHN0cnVjdCB0cF9s
aW5rICpsaW5rLCB1MzIgbnVtX2xhbmVzKQoKWyAuLi4gXQoKPiArCS8qIHVwZGF0ZSB0aGUgbnVt
YmVyIG9mIHVzZWQgbGFuZXMgKi8KPiArCWxpbmstPm51bV9sYW5lcyA9IG51bV9sYW5lczsKCltT
ZXZlcml0eTogTG93XQpDYW4gdXBkYXRpbmcgbGluay0+bnVtX2xhbmVzIGhlcmUgcmFjZSB3aXRo
IHRoZSBkZXZfZGJnKCkgbG9vcCBhdCB0aGUgZW5kCm9mIGNkbnNfdG9ycmVudF9waHlfcHJvYmUo
KT8KCkJlY2F1c2UgY2Ruc190b3JyZW50X3BoeV9wcm9iZSgpIHByaW50cyB0cF9kYXRhLT5saW5r
c1tpXS5udW1fbGFuZXMgYWZ0ZXIKZGV2bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoKSBoYXMg
YWxyZWFkeSBwdWJsaXNoZWQgdGhlIFBIWSBwcm92aWRlciwKdGhlIHVubG9ja2VkIHJlYWQgY2Fu
IG92ZXJsYXAgd2l0aCBhIGNvbnN1bWVyIGNhbGxpbmcgcGh5X2NvbmZpZ3VyZSgpOgoKZHJpdmVy
cy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmM6Y2Ruc190b3JyZW50X3BoeV9wcm9i
ZSgpIHsKCS4uLgoJcGh5X3Byb3ZpZGVyID0gZGV2bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIo
ZGV2LCBvZl9waHlfc2ltcGxlX3hsYXRlKTsKCS4uLgoJZm9yIChpID0gMDsgaSA8IHRwX2RhdGEt
Pm5iX2xpbmtzOyBpKyspCgkJZGV2X2RiZyhkZXYsICIlcyAoJWQgbGFuZXMpIiwKCQkJY2Ruc190
b3JyZW50X2dldF9waHlfdHlwZSh0cF9kYXRhLT5saW5rc1tpXS5waHlfdHlwZSksCgkJCXRwX2Rh
dGEtPmxpbmtzW2ldLm51bV9sYW5lcyk7Cn0KCkNQVTAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBDUFUxCmNkbnNfdG9ycmVudF9waHlfcHJvYmUoKQogIGRldm1fb2ZfcGh5X3Byb3Zp
ZGVyX3JlZ2lzdGVyKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNkbnNf
bWhkcF9wcm9iZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC4uLgog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNkbnNfbWhkcF9saW5rX3Ry
YWluaW5nX2luaXQoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
cGh5X2NvbmZpZ3VyZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIG11dGV4X2xvY2soJnBoeS0+bXV0ZXgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHRwX2RwX3NldF9sYW5lcygpCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgbGluay0+bnVtX2xhbmVzID0gbnVtX2xhbmVzCiAgZGV2
X2RiZyguLi4sIGxpbmtzW2ldLm51bV9sYW5lcykKICAgIDwtLSBkYXRhIHJhY2UKCldpdGggZndf
ZGV2bGluaz1vZmYgb3IgZndfZGV2bGluaz1wZXJtaXNzaXZlLCBhIERQIGNvbnN1bWVyIHN1Y2gg
YXMKY2Rucy1taGRwODU0NiBjYW4gcHJvYmUgYW5kIHRyaWdnZXIgbGluayB0cmFpbmluZyBiZWZv
cmUgcHJvYmUgcmV0dXJucy4KVGhpcyBjYXVzZXMgYSBLQ1NBTiBkYXRhIHJhY2Ugd2hlbiBkeW5h
bWljIGRlYnVnIGlzIGVuYWJsZWQgYW5kIGNhbiBsb2cKdGhlIHJlY29uZmlndXJlZCBsYW5lIGNv
dW50IGluc3RlYWQgb2YgdGhlIHByb2JlLXRpbWUgY291bnQuCgpQcmludGluZyB0cF9kYXRhLT5s
aW5rc1tpXS5tYXhfbGFuZXMgb3IgbW92aW5nIHRoZSBkZXZfZGJnKCkgbG9vcCBiZWZvcmUKZGV2
bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoKSB3b3VsZCBhdm9pZCB0aGUgcmFjZS4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTAtcGh5LWNhZGVuY2UtdG9ycmVudC1uZy12My0wLTJjY2RkNGJlNDVkZEBib290bGluLmNvbT9w
YXJ0PTkKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
