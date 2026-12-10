Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49B2606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 17:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bYWiETMO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FoeWpbKQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MDRqUXxmyVz1+pibg6g1oHWFYaJUihJ++R8rR2Cq3bI=; b=bYWiETMO81RjHmE40R7PGLKe2J
	xJAUgs4g4AvxFA5lYZ06xOZUAHOg1BZkgva0usVfXTX6Muncoq9Y5dFEb9R6AEygfJgfuvjCGtHvB
	dSaglAd4ZbnkH3A2Du1VR2f6foEb4ZcqVl9u5oEArbDV2RMsY6Hc+hqNHE04Aq5EFw2DyNMO5ZaQy
	3HqbKj43cC0pPaz6Il4jN6TJcDswkrwz/IjZlJYmSaxgcc012YNKw1qX4NcaiAQr2XgxX4TPEqk1h
	EMtjkVw5PhB8FTmg/pSZsKGsGSfcQcaAmkXeZ1Joub546hfmQAW5r6upgKFHIDFj+13cv6YJEtPMf
	4SH94ZNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhzR-0000000G914-1LYx;
	Thu, 10 Dec 2026 17:31:33 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhzN-0000000G90J-0hMv
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 17:31:31 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 12B0A1A1A21;
	Thu, 10 Dec 2026 17:31:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA5AC60861;
	Thu, 10 Dec 2026 17:31:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A70311ED1318;
	Thu, 10 Dec 2026 18:31:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796923881; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mnS1dIhhsZtEQYKW+q8QSu4MWe528s4E/lNKKscM91w=;
	b=FoeWpbKQSSq+6uXDw+SGQT5UHuXpKQz7rC1SbCcI5ulTvlxHD4roolBQaNqCywFasPbPO+
	ZdzaQ2hCgbWYgBCGf0w2w2J+DZU5XEH1uGaY3B5zwxXoYHTBT4rQgLY5ybEkmnQ7bMqwNx
	lT1gOsYX/2P6CWBP9Lc9RJd//njHyYee+RZilnbh9WNNzuIkQJC+CHVILdaIYcNhPvTzIY
	2I+f4bo8DJyZrIW2PBrWcYXvH1C20Y2UnJYLA8/WHUrshG9D+uibBW11rm4YQzUbJUGEcb
	fJGdWR2uRhBCrYvRPj0spoHybzfFYiO8P8ApjPLjIIwgovDXZ9WFqS4U9n88zQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 11/21] phy: cadence-torrent: rework subnode parsing and lane
 validation
Date: Thu, 10 Dec 2026 18:31:18 +0100
Message-ID: <ih2vbs7IRUaBaE2l87SMVw@bootlin.com>
In-Reply-To: <sashiko-outbox-261713@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261713@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_093129_363873_9B98A89A 
X-CRM114-Status: GOOD (  15.62  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDY6MTHigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGludGVnZXIgb3ZlcmZsb3cgaW4gdHBfc2V0
X3VzZWRfbGFuZXMoKQo+ICAgbGFuZSBjaGVjawo+IC0tCj4gCj4gY29tbWl0IGEyNGE5YjEyMzhl
MmMxYWJkN2NkMWJiZWZlMTJmYWM2MDIzNTkzZTgKPiBBdXRob3I6IEJlbmphbWluIFJvYmluIDxi
ZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KPiAKPiBwaHk6IGNhZGVuY2UtdG9ycmVudDogcmV3
b3JrIHN1Ym5vZGUgcGFyc2luZyBhbmQgbGFuZSB2YWxpZGF0aW9uCj4gCj4gVGhpcyBjb21taXQg
ZXh0cmFjdHMgcGVyLXN1Ym5vZGUgUEhZIHNldHVwIGludG8gdHBfYWRkX3BoeV9mcm9tX29mX3N1
Ym5vZGUoKSwKPiByZXBsYWNlcyB0aGUgdG90YWwgbGFuZSBjb3VudCBjaGVjayB3aXRoIGF2YWls
YWJsZSBhbmQgdXNlZCBsYW5lIGJpdG1hc2tzLAo+IG1vdmVzIG1heF9iaXRfcmF0ZSBpbnRvIHN0
cnVjdCB0cF9saW5rLCBhbmQgbWFwcyB0aGUgRFBUWCByZWdpc3RlciByZXNvdXJjZQo+IG9uY2Ug
d2hlbiBhIERQIGxpbmsgaXMgcHJlc2VudC4KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Bo
eS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gPiBpbmRleCBhOWNjNmZlZjg3YzdkLi4wNWViZWQ4NmM1ZGJk
IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50
LmMKPiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4g
Cj4gWyAuLi4gXQo+IAo+ID4gQEAgLTI1NDQsNiArMjU0MCwxNzMgQEAgc3RhdGljIGludCBjZG5z
X3RvcnJlbnRfY2xrKHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhKQo+ID4gIAlyZXR1cm4gcmV0Owo+
ID4gIH0KPiA+ICAKPiA+ICtzdGF0aWMgaW50IHRwX3NldF91c2VkX2xhbmVzKHN0cnVjdCB0cF9k
YXRhICp0cF9kYXRhLCB1MzIgbWxhbmUsIHUzMiBudW1fbGFuZXMpCj4gPiArewo+ID4gKwl1OCBt
YXNrX2F2YWlsYWJsZV9sYW5lczsKPiA+ICsJdTggbWFza19sYW5lczsKPiA+ICsKPiA+ICsJaWYg
KCgobWxhbmUgKyBudW1fbGFuZXMpID4gTUFYX05VTV9MQU5FUykgfHwgbnVtX2xhbmVzID09IDAp
Cj4gPiArCQlnb3RvIGludmFsaWRfbGFuZXM7Cj4gPiArCj4gPiArCW1hc2tfbGFuZXMgPSBHRU5N
QVNLX1U4KG1sYW5lICsgbnVtX2xhbmVzIC0gMSwgbWxhbmUpOwo+ID4gKwltYXNrX2F2YWlsYWJs
ZV9sYW5lcyA9IHRwX2RhdGEtPmluaXRfZGF0YS0+bWFza19hdmFpbGFibGVfbGFuZXM7Cj4gPiAr
Cj4gPiArCWlmICgobWFza19sYW5lcyAmIG1hc2tfYXZhaWxhYmxlX2xhbmVzKSAhPSBtYXNrX2xh
bmVzKQo+ID4gKwkJZ290byBpbnZhbGlkX2xhbmVzOwo+ID4gKwo+ID4gKwlpZiAobWFza19sYW5l
cyAmIHRwX2RhdGEtPm1hc2tfdXNlZF9sYW5lcykKPiA+ICsJCWdvdG8gaW52YWxpZF9sYW5lczsK
PiA+ICsKPiA+ICsJdHBfZGF0YS0+bWFza191c2VkX2xhbmVzIHw9IG1hc2tfbGFuZXM7Cj4gPiAr
CXJldHVybiAwOwo+IAo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiBtbGFuZSArIG51bV9sYW5l
cyBvdmVyZmxvdyB1MzIgYW5kIGJ5cGFzcyB0aGUgbGFuZSB2YWxpZGF0aW9uIGhlcmU/Cj4gCj4g
dHBfYWRkX3BoeV9mcm9tX29mX3N1Ym5vZGUoKSBwYXNzZXMgdGhlIHUzMiBkZXZpY2V0cmVlIHBy
b3BlcnRpZXMgcmVnIGFuZAo+IGNkbnMsbnVtLWxhbmVzIGRpcmVjdGx5IHRvIHRwX3NldF91c2Vk
X2xhbmVzKCkuICBXaXRoIG1sYW5lID0gMiBhbmQKPiBudW1fbGFuZXMgPSAweGZmZmZmZmZmLCBt
bGFuZSArIG51bV9sYW5lcyB3cmFwcyB0byAxLCBHRU5NQVNLX1U4KDAsIDIpCj4gZXZhbHVhdGVz
IHRvIDAsIGFuZCBib3RoIGJpdG1hc2sgY2hlY2tzIHBhc3MuCj4gCj4gVGhlIHRydW5jYXRlZCB1
OCB2YWx1ZXMgb24gc3RydWN0IHRwX2xpbmsgKG1sYW5lID0gMiwgbnVtX2xhbmVzID0gMjU1KQo+
IHRoZW4gY2F1c2Ugb3V0LW9mLWJvdW5kcyBpbmRleGluZyBpbnRvIHRoZSA0LWVsZW1lbnQgbGFu
ZSByZWdpc3RlciBhcnJheXMKPiBzdWNoIGFzIHRwX2RhdGEtPnJlZ190eF9sYW5lX2NkYltdIGlu
IHRwX3BoeV9pbml0KCkuCj4gCj4gQ2hlY2tpbmcgbWxhbmUgPj0gTUFYX05VTV9MQU5FUyB8fCBu
dW1fbGFuZXMgPT0gMCB8fAo+IG51bV9sYW5lcyA+IE1BWF9OVU1fTEFORVMgLSBtbGFuZSBhdm9p
ZHMgdGhlIHdyYXAtYXJvdW5kLgoKVGhlIHVzZXIgcmVhbGx5IHNob3VsZCBub3QgcHV0IHRoYXQg
aW4gdGhlIERUUywgaG93ZXZlciBzaW5jZSB0aGUgZml4Cml0IHF1aXRlIHNpbXBsZSwgdGhpcyB3
aWxsIGJlIGZpeCBpbiB2NAoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExp
bnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
