Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D78606A604
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 18:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uD76FT6b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSa8vYam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0SPtqJyJijI82lgvEyw7fwHXazlBf8kFF3dh1Ljpnhw=; b=uD76FT6bTHM4Ov4JAQU8nZ8fSb
	XEatZF8YJJYsQ+8UoYaCNtKCWWAh2XjgDrWvSxlUL9YEOpDt6rR9t8Ej5vAR+AJi4x2wzyf4NB7DC
	kBOLIiqVhB5AzmaBI1QKFFVyeJbRUai6uMX1xrfCsYT4zf5aZMt4ehoAMrtHc0JfQs8e/PV1rgqFg
	Q7oEoTzpWqBqun5OPkGLEM1RqvK3Suw4XVMFYCda3evlnAz8D7czx6WZx04cSDFgmQGd2dRWYYyzf
	tQzbuOEn+2Pit2WpZk1XmW45WAfkwRTT8Ml2PjH0tupXvfHLG/Tgth26H2FLiFeN0cthFnUP2bdhM
	ObBG7AUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi0a-00000008vtm-1xGG;
	Mon, 21 Dec 2026 18:21:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi0Y-00000008vsc-3jbC
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 18:21:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 489B84337A;
	Mon, 21 Dec 2026 18:21:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA6E1F00AF3;
	Mon, 21 Dec 2026 18:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877274;
	bh=AL/nQzOi0agEd7OkOqibV1QZFT2nyCXk4HNDvyuoGlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSa8vYam8H5zXIt/1NsEpxPSRK8w9BOL7+UXyu+TAPh13tfC2LB5WKC5/JVb2j0dn
	 svBVa1nzaeurlEUoaNnnw4LzQpmjSrE4H7/jWZxr0RdFWAXztvIjnag5GJW/pGAakv
	 Bw3lGaAFqBpiwUyQQ6RtpZ+QjN0FN50mNj96wcPLNUwf2N34peiF5EeUvQBatzbNIx
	 CcXwqBKkZqx+jBJ5c9KnKEjlObZd/G+lPm1xmB4mDs6L30OfTbt1Cf8O27DZF81WBd
	 gbYrMKCFHzPv9Uub9hx09ojmm0t8mPxlVoZWmjU8hulunzJpG5HeVWiAjk4qASESNE
	 ZedM/ju7XHB2w==
Message-ID: <sashiko-outbox-282380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] phy: rockchip: usbdp: Re-init the PHY
 on orientation change
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221171316.1184659-362-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-362-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:21:13 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBwaHk6IHJvY2tjaGlwOiB1
c2JkcDogYnVpbGQgZmFpbHVyZSBmcm9tIG1pc3NpbmcKICBwaHlfbmVlZHNfcmVpbml0IG1lbWJl
cgotIFtIaWdoXSBwaHk6IHJvY2tjaGlwOiB1c2JkcDogbWlzc2luZyBVU0IzIHBvcnQgZ2F0aW5n
IGluCiAgcmtfdWRwaHlfcG93ZXJfb24oKSByZWluaXQKLS0KCmNvbW1pdCBmMTY5Y2I1NGQ1MDQw
OTc4YmQwZDhlNTczMWZiMTFlMGE2ODA5ZjdkCkF1dGhvcjogU2ViYXN0aWFuIFJlaWNoZWwgPHNl
YmFzdGlhbi5yZWljaGVsQGNvbGxhYm9yYS5jb20+CgpwaHk6IHJvY2tjaGlwOiB1c2JkcDogUmUt
aW5pdCB0aGUgUEhZIG9uIG9yaWVudGF0aW9uIGNoYW5nZQoKVGhpcyBjb21taXQgbWFya3MgdGhl
IFVTQkRQIGNvbWJvIFBIWSBmb3IgcmUtaW5pdGlhbGl6YXRpb24gaW4KcmtfdWRwaHlfb3JpZW5f
c3dfc2V0KCkgd2hlbiB0aGUgVHlwZS1DIGNhYmxlIG9yaWVudGF0aW9uIGNoYW5nZXMuCgpMaW5r
OiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjA5MTUtcm9ja2NoaXAtdXNiZHAtY2xlYW51
cC1wYXJ0Mi12MTUtMy04ZDUwN2NiMTE3NGZAY29sbGFib3JhLmNvbQoKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXVzYmRwLmMgYi9kcml2ZXJzL3BoeS9y
b2NrY2hpcC9waHktcm9ja2NoaXAtdXNiZHAuYwo+IGluZGV4IDA3YTgzOWU0MWRiNzEuLmExYWNh
Y2Y4ZTIzOWYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlw
LXVzYmRwLmMKPiArKysgYi9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtdXNiZHAu
YwoKWyAuLi4gXQoKPiBAQCAtNjY1LDcgKzY2NiwxMCBAQCBzdGF0aWMgaW50IHJrX3VkcGh5X29y
aWVuX3N3X3NldChzdHJ1Y3QgdHlwZWNfc3dpdGNoX2RldiAqc3csCj4gIAkJZ290byB1bmxvY2tf
cmV0Owo+ICAJfQo+ICAKPiAtCXVkcGh5LT5mbGlwID0gb3JpZW4gPT0gVFlQRUNfT1JJRU5UQVRJ
T05fUkVWRVJTRTsKPiArCWlmICh1ZHBoeS0+ZmxpcCAhPSBmbGlwcGVkKQo+ICsJCXVkcGh5LT5w
aHlfbmVlZHNfcmVpbml0ID0gdHJ1ZTsKCltTZXZlcml0eTogSGlnaF0KRG9lcyBzdHJ1Y3Qgcmtf
dWRwaHkgaGF2ZSBhIHBoeV9uZWVkc19yZWluaXQgbWVtYmVyIGluIHRoaXMgdHJlZT8gIFRoZQp1
cHN0cmVhbSBwcmVyZXF1aXNpdGUgY29tbWl0IHRoYXQgcmVuYW1lZCBtb2RlX2NoYW5nZSB0byBw
aHlfbmVlZHNfcmVpbml0CmlzIG1pc3NpbmcgaGVyZSwgc28gY29tcGlsaW5nIHdpdGggQ09ORklH
X1BIWV9ST0NLQ0hJUF9VU0JEUCBlbmFibGVkIGZhaWxzLgoKcmtfdWRwaHlfcG93ZXJfb24oKSBh
bmQgcmtfdWRwaHlfdHlwZWNfbXV4X3NldCgpIHN0aWxsIHVzZQp1ZHBoeS0+bW9kZV9jaGFuZ2Uu
ICBCYWNrcG9ydGluZyB0aGUgcHJlcmVxdWlzaXRlIGNvbW1pdCBvciBhZGFwdGluZyB0aGlzCnJl
ZmVyZW5jZSB0byB1ZHBoeS0+bW9kZV9jaGFuZ2Ugd291bGQgZml4IHRoZSBidWlsZC4KCj4gKwo+
ICsJdWRwaHktPmZsaXAgPSBmbGlwcGVkOwo+ICAJcmtfdWRwaHlfc2V0X3R5cGVjX2RlZmF1bHRf
bWFwcGluZyh1ZHBoeSk7CgpbU2V2ZXJpdHk6IEhpZ2hdCklzIHJrX3VkcGh5X3Bvd2VyX29uKCkg
bWlzc2luZyB0aGUgVVNCMyBwb3J0IGdhdGluZyBuZWVkZWQgZm9yIG9yaWVudGF0aW9uCnJlLWlu
aXRpYWxpemF0aW9uIGluIHRoaXMgdHJlZT8KCldoZW4gYSBjYWJsZSBpcyByZXBsdWdnZWQgZmxp
cHBlZCB3aGlsZSB0aGUgUEhZIGlzIGFjdGl2ZSwKcmtfdWRwaHlfc2V0X3R5cGVjX2RlZmF1bHRf
bWFwcGluZygpIHNldHMgdWRwaHktPm1vZGUgdG8gVURQSFlfTU9ERV9EUF9VU0IuClRoZSBuZXh0
IHJrX3VkcGh5X3Bvd2VyX29uKCkgZW50ZXJzIHRoZSByZWluaXQgYnJhbmNoOgoKZHJpdmVycy9w
aHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXVzYmRwLmM6cmtfdWRwaHlfcG93ZXJfb24oKSB7CiAg
ICAuLi4KCX0gZWxzZSBpZiAodWRwaHktPm1vZGVfY2hhbmdlKSB7CgkJdWRwaHktPm1vZGVfY2hh
bmdlID0gZmFsc2U7CgkJdWRwaHktPnN0YXR1cyA9IFVEUEhZX01PREVfTk9ORTsKCQlpZiAodWRw
aHktPm1vZGUgPT0gVURQSFlfTU9ERV9EUCkKCQkJcmtfdWRwaHlfdTNfcG9ydF9kaXNhYmxlKHVk
cGh5LCB0cnVlKTsKCgkJcmtfdWRwaHlfZGlzYWJsZSh1ZHBoeSk7CgkJcmV0ID0gcmtfdWRwaHlf
c2V0dXAodWRwaHkpOwoJCWlmIChyZXQpCgkJCXJldHVybiByZXQ7Cgl9CiAgICAuLi4KfQoKQmVj
YXVzZSB1ZHBoeS0+bW9kZSBpcyBVRFBIWV9NT0RFX0RQX1VTQiByYXRoZXIgdGhhbiBVRFBIWV9N
T0RFX0RQLApya191ZHBoeV91M19wb3J0X2Rpc2FibGUodWRwaHksIHRydWUpIGlzIHNraXBwZWQg
YW5kIHJrX3VkcGh5X2Rpc2FibGUoKQpnYXRlcyBhbGwgUEhZIGNsb2NrcyBhbmQgYXNzZXJ0cyBh
bGwgcmVzZXRzIHdoaWxlIHRoZSBVU0IzIHBvcnQgcmVtYWlucwplbmFibGVkLCBicmVha2luZyBV
U0IzIHN0YWJpbGl0eS4KClRoZSByZWluaXQgYnJhbmNoIGFsc28gbmV2ZXIgY2FsbHMgcmtfdWRw
aHlfdTNfcG9ydF9kaXNhYmxlKHVkcGh5LCBmYWxzZSkKYWZ0ZXIgcmtfdWRwaHlfc2V0dXAoKSwg
bGVhdmluZyB0aGUgVVNCMyBwb3J0IGRpc2FibGVkIHdoZW4gcmV0dXJuaW5nIGZyb20KNC1sYW5l
IFVEUEhZX01PREVfRFAgdG8gVURQSFlfTU9ERV9EUF9VU0IuICBCYWNrcG9ydGluZyB0aGUgdXBz
dHJlYW0KcHJlcmVxdWlzaXRlIHRoYXQgZ2F0ZXMgdGhlIFVTQjMgcG9ydCBpbiBya191ZHBoeV9w
b3dlcl9vbigpIGZpeGVzIGJvdGguCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIxMTcxMzE2LjExODQ2NTktMzYyLXNhc2hhbEBr
ZXJuZWwub3JnP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
