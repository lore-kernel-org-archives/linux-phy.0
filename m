Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24691606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 15:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kzNFPM9z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PjUGi1gp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LUCZQ8cqietvyUw1gUnG3VlifmLuPQlEgRY2mfbvWiA=; b=kzNFPM9zGAZg9bcA2Z71at6Iz6
	oKVNvL+L7IcIhQdEtNUoJuwd+IngoiThzdbnXlhj7+4sdyMZ9AW8TSsBQgTHEaSxGqC9ov1N9aKbI
	HQ13H3nqRiM+zKREEooKMoBFC4OyamiIZDswlDs1Gi2LJSOxt5JbjwlMObtFdBLL3KWEXULy7hdqs
	s+NL+6MQR1/x+CoOQS1keb07t1/0YpUJh9kdn6n7s0b7QvRmNTP4iKT0vWjqQT42d0xcP+QB1Qp0g
	dy13PL3S7LkkXpmlTebrLdCWfCHIVH4CCSrleslfzQJHx+jY4Pm9x7FFxXfQut5tCcVoqwRxnLZIC
	GAff0DMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8TP-0000000F58g-3R96;
	Thu, 03 Dec 2026 15:11:51 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8TN-0000000F55C-1xlg
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 15:11:51 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7FD98C0133F;
	Thu,  3 Dec 2026 15:11:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E292604ED;
	Thu,  3 Dec 2026 15:11:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A078A11EA1896;
	Thu, 03 Dec 2026 16:11:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796310700; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tn0+7eax+tLt45/53c8f/61NKOWn+n+aRA8e9bLnfaU=;
	b=PjUGi1gp5q7ooubSfIhPrZOMtM69OtA5TyXClXPAy5RyGGbUfBnDEpyXDnhoN59ElQvM7f
	a//ZBJJfnIXTtV0YtThTx7JMiDeDgjeqtTRw8eMnqdaeIhjAdxx5UMH9xsg49ZtURbS4b1
	TU0uSj7bv8YeQ/044TCFu2271EqKfsRofwdDuBy+uXyawkP1Pdy8WulOyByHtMT5XaPnLo
	y81OGTZW3PtaQhJ2tCdgPd3Vl907yo8rETzFmFOZNLk1RKLGTaIkGq/khXN33XsrrH5zkH
	G+DVTL5nM2p1tVhBi4P7vxbqNqgSrLgc7F3v3ycz37NEmMRDDeFdgnruBdjMKQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2 11/22] phy: cadence-torrent: use link lane count and mlane for
 DP config
Date: Thu, 03 Dec 2026 16:11:36 +0100
Message-ID: <PTwJarHJTDS34BTIASEK5Q@bootlin.com>
In-Reply-To: <sashiko-outbox-246100@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-11-0b493387347b@bootlin.com>
 <sashiko-outbox-246100@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071149_807639_10E62600 
X-CRM114-Status: GOOD (  21.79  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkbmVzZGF5LCBEZWNlbWJlciAyLCAyMDI2IGF0IDQ6MjjigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHBlci1sYW5lIENEQiBpbml0IHVzZXMgbnVt
X2xhbmVzCj4gICBpbnN0ZWFkIG9mIG1heF9sYW5lcwo+IC0tCj4gCj4gY29tbWl0IGE3YmI2ZDgx
YjgwNWYwNzZiYWYyZTkxMjcyNGY3ZjU5YjU4MGY4ZDgKPiBBdXRob3I6IEJlbmphbWluIFJvYmlu
IDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KPiAKPiBwaHk6IGNhZGVuY2UtdG9ycmVudDog
dXNlIGxpbmsgbGFuZSBjb3VudCBhbmQgbWxhbmUgZm9yIERQIGNvbmZpZwo+IAo+IFRoaXMgY29t
bWl0IHNwbGl0cyB0aGUgbGluayBsYW5lIGNvdW50IGludG8gbWF4X2xhbmVzIGFuZCBudW1fbGFu
ZXMgaW4KPiBzdHJ1Y3QgdHBfbGluayBzbyBEaXNwbGF5UG9ydCByZWNvbmZpZ3VyYXRpb24gdXNl
cyB0aGUgYWN0aXZlIGxhbmUgY291bnQKPiB3aGVuIHNldF9sYW5lcyBpcyBub3Qgc2V0LCBhbmQg
c2hpZnRzIHBlci1sYW5lIHJlZ2lzdGVyIG1hc2tzIGJ5Cj4gbGluay0+bWxhbmUuCj4gCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9k
cml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gaW5kZXggMjg2Mjdi
ZDIzNDQ1OC4uNmU0OGMzMTVlNmIxYSAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVu
Y2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3Bo
eS1jYWRlbmNlLXRvcnJlbnQuYwo+IFsgLi4uIF0KPiA+IEBAIC0xMTkwLDcgKzEyMDksNyBAQCBz
dGF0aWMgaW50IHRwX2RwX2NvbmZpZ3VyZV9yYXRlKHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhLCBz
dHJ1Y3QgdHBfbGluayAqbGluaywKPiA+ICAJCS8qIFBNQSBjb21tb24gY29uZmlndXJhdGlvbiAx
MDBNSHogKi8KPiA+ICAJCWNkbnNfdG9ycmVudF9kcF9wbWFfY21uX3Zjb19jZmdfMTAwbWh6KHRw
X2RhdGEsIGRwLT5saW5rX3JhdGUsIGRwLT5zc2MpOwo+ID4gIAo+ID4gLQljZG5zX3RvcnJlbnRf
ZHBfcG1hX2Ntbl9yYXRlKHRwX2RhdGEsIGxpbmssIGRwLT5saW5rX3JhdGUsIGRwLT5sYW5lcyk7
Cj4gPiArCWNkbnNfdG9ycmVudF9kcF9wbWFfY21uX3JhdGUodHBfZGF0YSwgbGluaywgZHAtPmxp
bmtfcmF0ZSwgbGluay0+bnVtX2xhbmVzKTsKPiA+ICAKPiA+ICAJLyogRW5hYmxlIHRoZSBhc3Nv
Y2lhdGVkIFBMTCAoY21uX3BsbDBfZW4gb3IgY21uX3BsbDFfZW4pICovCj4gPiAgCXRwX3JlZ19z
ZXRfYml0cyhyZWdfYmFzZSwgUEhZX1BNQV9QTExfUkFXX0NUUkwsIHBsbF9tYXNrKTsKPiBbIC4u
LiBdCj4gPiBAQCAtMTI4Niw1OCArMTI5NSw1MyBAQCBzdGF0aWMgdm9pZCBjZG5zX3RvcnJlbnRf
ZHBfc2V0X2EwX3BsbChzdHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSwKPiBbIC4uLiBdCj4gPiArCS8q
IHJlbGVhc2UgbWFzdGVyIGxhbmUgcmVzZXQgKi8KPiA+ICsJdmFsdWUgfD0gMSA8PCBtbGFuZTsK
PiA+ICAJdHBfcmVnX2RwdHhfd3JpdGUodHBfZGF0YSwgUEhZX1JFU0VULCB2YWx1ZSk7Cj4gPiAg
Cj4gPiArCS8qIHVwZGF0ZSB0aGUgbnVtYmVyIG9mIHVzZWQgbGFuZXMgKi8KPiA+ICsJbGluay0+
bnVtX2xhbmVzID0gbnVtX2xhbmVzOwo+ID4gKwo+ID4gIAkvKiBXYWl0LCB1bnRpbCBQSFkgZ2V0
cyByZWFkeSBhZnRlciByZWxlYXNpbmcgUEhZIHJlc2V0IHNpZ25hbC4gKi8KPiA+ICAJcmV0ID0g
dHBfZHB0eF93YWl0X3BtYV9jbW5fcmVhZHkodHBfZGF0YSk7Cj4gCj4gW1NldmVyaXR5OiBNZWRp
dW1dCj4gRG9lcyB1cGRhdGluZyBsaW5rLT5udW1fbGFuZXMgdG8gdGhlIGFjdGl2ZSBEaXNwbGF5
UG9ydCBsYW5lIGNvdW50IGxlYXZlCj4gdXBwZXIgcGh5c2ljYWwgbGFuZXMgdW5jb25maWd1cmVk
IHdoZW4gdGhlIGxhbmUgY291bnQgaXMgbGF0ZXIgaW5jcmVhc2VkPwoKVGhpcyBpbmRlZWQgY291
bGQgYmUgYW4gaXNzdWUuIEEgbG90IG9mIHJlZ2lzdGVycyBzaG91bGQgYmUgcHJvZ3JhbW1lZCBi
eQp1c2luZyB0aGUgbWF4X2xhbmVzIGluc3RlYWQgb2YgbnVtX2xhbmVzLiBUaGlzIHdpbGwgYmUg
Zml4ZWQgaW4gdjMuCiAKPiBBZnRlciB0cF9kcF9zZXRfbGFuZXMoKSByZWR1Y2VzIGxpbmstPm51
bV9sYW5lcyBiZWxvdyBsaW5rLT5tYXhfbGFuZXMgKGZvcgo+IGV4YW1wbGUgZnJvbSA0IGxhbmVz
IHRvIDEgb3IgMiksIGNkbnNfdG9ycmVudF9waHlfY29uZmlndXJlX211bHRpbGluaygpCj4gKGNh
bGxlZCBvbiBzeXN0ZW0gcmVzdW1lIGJ5IHRwX3Jlc3VtZV9ub2lycSgpIGFmdGVyIHJlc2V0IGFz
c2VydGlvbikgYW5kCj4gdHBfcGh5X2luaXQoKSBzdGlsbCBsb29wIHVwIHRvIGxpbmstPm51bV9s
YW5lcyBpbnN0ZWFkIG9mIGxpbmstPm1heF9sYW5lcwo+IHdoZW4gcHJvZ3JhbW1pbmcgcGVyLWxh
bmUgQ0RCIHRhYmxlcyAoeGN2cl9kaWFnX3ZhbHMsIHR4X2xuX3ZhbHMsCj4gcnhfbG5fdmFscyk6
Cj4gCj4gZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmM6Y2Ruc190b3Jy
ZW50X3BoeV9jb25maWd1cmVfbXVsdGlsaW5rKCkgewo+ICAgICAuLi4KPiAJCQltbGFuZSA9IHRw
X2RhdGEtPmxpbmtzW25vZGVdLm1sYW5lOwo+IAkJCXNzYyA9IHRwX2RhdGEtPmxpbmtzW25vZGVd
LnNzY19tb2RlOwo+IAkJCW51bV9sYW5lcyA9IHRwX2RhdGEtPmxpbmtzW25vZGVdLm51bV9sYW5l
czsKPiAgICAgLi4uCj4gCQkJaWYgKHhjdnJfZGlhZ192YWxzKSB7Cj4gCQkJCXJlZ19wYWlycyA9
IHhjdnJfZGlhZ192YWxzLT5yZWdfcGFpcnM7Cj4gCQkJCW51bV9yZWdzID0geGN2cl9kaWFnX3Zh
bHMtPm51bV9yZWdzOwo+IAkJCQlmb3IgKGkgPSAwOyBpIDwgbnVtX2xhbmVzOyBpKyspIHsKPiAg
ICAgLi4uCj4gfQo+IAo+IElmIHRoZSBzeXN0ZW0gc3VzcGVuZHMgYW5kIHJlc3VtZXMgd2hpbGUg
ZmV3ZXIgdGhhbiBtYXhfbGFuZXMgYXJlIGFjdGl2ZQo+IGFuZCBhIGxhdGVyIHBoeV9jb25maWd1
cmUoKSBpbmNyZWFzZXMgZHAtPmxhbmVzIGJhY2sgdG8gNCwKPiB0cF9kcF9zZXRfbGFuZXMoKSBy
ZWxlYXNlcyB0aGUgdXBwZXIgbGFuZXMgZnJvbSByZXNldCB3aXRob3V0IHRoZWlyCj4gcGVyLWxh
bmUgQ0RCIHJlZ2lzdGVycyBpbml0aWFsaXplZCAod2hpY2ggYWxzbyByZW1haW5zIHRoZSBjYXNl
IGluCj4gdHBfY29uZmlndXJlX2xpbmtzKCkgYWZ0ZXIgY29tbWl0ICJwaHk6IGNhZGVuY2UtdG9y
cmVudDogcmV3cml0ZSBUb3JyZW50Cj4gUEhZIGRyaXZlciIpLgo+IAo+IFNpbWlsYXJseSwgdHBf
ZHBfY29uZmlndXJlX3JhdGUoKSBwYXNzZXMgbGluay0+bnVtX2xhbmVzIHRvCj4gY2Ruc190b3Jy
ZW50X2RwX3BtYV9jbW5fcmF0ZSgpLCB3aGljaCBvbmx5IHdyaXRlcyBYQ1ZSX0RJQUdfSFNDTEtf
RElWIGZvcgo+IDAgLi4gbGluay0+bnVtX2xhbmVzIC0gMTsgaWYgYSByYXRlIGNoYW5nZSBoYXBw
ZW5zIGF0IDEgb3IgMiBsYW5lcyBhbmQgYQo+IHN1YnNlcXVlbnQgcGh5X2NvbmZpZ3VyZSgpIGlu
Y3JlYXNlcyB0aGUgbGFuZSBjb3VudCB2aWEgc2V0X2xhbmVzIHdpdGhvdXQKPiBzZXRfcmF0ZSwg
dGhlIG5ld2x5IGVuYWJsZWQgbGFuZXMga2VlcCBzdGFsZSBYQ1ZSX0RJQUdfSFNDTEtfRElWIHZh
bHVlcwo+ICh0aG91Z2ggY29tbWl0ICJwaHk6IGNhZGVuY2UtdG9ycmVudDogcmV3cml0ZSBUb3Jy
ZW50IFBIWSBkcml2ZXIiIGxhdGVyCj4gdXBkYXRlcyB0aGUgWENWUl9ESUFHX0hTQ0xLX0RJViB3
cml0ZSB0byB1c2UgbGluay0+bWF4X2xhbmVzKS4KCgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290
bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGlu
LmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcGh5Cg==
