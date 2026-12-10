Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D8F606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lZqJR0bP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkwpFwo8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jBK/rP/vjUGqvO55SUukDKMR06qMohVmMu3brQK61Z8=; b=lZqJR0bPcxe/ENcUWh3Q509Qqi
	ExtYgCwPLyadG9KCYYCMiKnIkhhQ5y51xzFjNCEmwPUZO9A8XtlscBX0zeowgReHfySFaraDKgpq9
	9fHFlrMJMBO59fSTlFZIH9zD2EVkZgdhpRqYRqLcZhHaaQjCrjfvadtyB3nni1/dyBxTZlCc0fLBp
	UTBgUCx8VxUNiW6IElZnZnSoStGyaBUOYkCvZlC2R4sHZNXu/dXDy3ZLD2cKCSQtzSYMIrPGBTeyn
	qSwUFc5r1QCpawweRd8cubuXfIbNTja5dPdrNDoEl3V29fZOb2ja9Qdbzw3NUpxk/vCdY62gYrAgI
	/zyARCfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhKj-0000000G2as-0Q3M;
	Thu, 10 Dec 2026 16:49:29 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhKg-0000000G2Yp-18gj
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:49:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CB4384E41939;
	Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E72A60861;
	Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B795611ED12B8;
	Thu, 10 Dec 2026 17:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921358; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l0ij4RIXpVvqF14Ia9LAPwe/CzeqXZK/G21oT0ZibyU=;
	b=YkwpFwo82Od33a/TtavYqH53oHHxad0kgIO5OsbQuw+jHxWze+XvRXuRSdkEd2sMxcozq6
	CkQaRuvHQ6WgciSRfXGgcMAf9P4BTe5wvEgNBx1XD1Vc4qV/K6K5qShZqC606b+fUFOG6J
	fFGupW6AOxcpzB5S792c44rzHhNVsS88JeDLvmmwAn5z5XF8qJg2K+L1Qk/Mkz9EerFup8
	nK1BwtvIsjLbjmN1FKm0j8WEgAb5k7aV6LK+/N+Gr6WyxAdO+vCvjLpbLwyV63XZAyR66I
	CLV6nbAZPSU3Qc3/RRjgCvkvGxLEVzvQarCri1Kz7M1N6mpdnxeTDI6ftV/wuA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 09/21] phy: cadence-torrent: use link lane count and mlane for
 DP config
Date: Thu, 10 Dec 2026 17:49:14 +0100
Message-ID: <dkdgHliiQ6uHCFdD_hp-4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261626@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261626@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084926_701803_D5CAAB95 
X-CRM114-Status: GOOD (  19.40  )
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

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDU6NDDigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W0xvd10gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHVubG9ja2VkIG51bV9sYW5lcyByZWFkIGluCj4g
ICBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKCkKPiAtLQo+IAo+IGNvbW1pdCA2NTE1N2RmMTFkZmFk
MGIyMjI0NjlmYTZhNGJkNzdkYTA4NjQ0Yjg5Cj4gQXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVu
amFtaW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gCj4gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHVzZSBs
aW5rIGxhbmUgY291bnQgYW5kIG1sYW5lIGZvciBEUCBjb25maWcKPiAKPiBUaGlzIGNvbW1pdCBz
cGxpdHMgdGhlIFRvcnJlbnQgbGluayBsYW5lIGNvdW50IGludG8gbWF4X2xhbmVzIGFuZCBhCj4g
cnVudGltZS11cGRhdGVkIG51bV9sYW5lcywgdmFsaWRhdGVzIERQIGxhbmUgY29uZmlndXJhdGlv
biBhZ2FpbnN0Cj4gbWF4X2xhbmVzLCBhbmQgc2hpZnRzIG91dGdvaW5nIHBlci1sYW5lIERQIHJl
Z2lzdGVyIGFjY2Vzc2VzIGJ5Cj4gbGluay0+bWxhbmUuCj4gCj4gPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9kcml2ZXJzL3BoeS9jYWRl
bmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gaW5kZXggMzgzZDgzNGU3MGVhMC4uNTBmNWI4
NDQyZjVmMyAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2Ut
dG9ycmVudC5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJl
bnQuYwo+IAo+IFsgLi4uIF0KPiAKPiA+IEBAIC0xMzE1LDU4ICsxMzE4LDUzIEBAIHN0YXRpYyB2
b2lkIGNkbnNfdG9ycmVudF9kcF9zZXRfYTBfcGxsKHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhLAo+
ID4gIH0KPiA+ICAKPiA+ICAvKiBDb25maWd1cmUgbGFuZSBjb3VudCBhcyByZXF1aXJlZC4gKi8K
PiA+IC1zdGF0aWMgaW50IHRwX2RwX3NldF9sYW5lcyhzdHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSwg
c3RydWN0IHRwX2xpbmsgKmxpbmssCj4gPiAtCQkJICAgc3RydWN0IHBoeV9jb25maWd1cmVfb3B0
c19kcCAqZHApCj4gPiArc3RhdGljIGludCB0cF9kcF9zZXRfbGFuZXMoc3RydWN0IHRwX2RhdGEg
KnRwX2RhdGEsIHN0cnVjdCB0cF9saW5rICpsaW5rLCB1MzIgbnVtX2xhbmVzKQo+IAo+IFsgLi4u
IF0KPiAKPiA+ICsJLyogdXBkYXRlIHRoZSBudW1iZXIgb2YgdXNlZCBsYW5lcyAqLwo+ID4gKwls
aW5rLT5udW1fbGFuZXMgPSBudW1fbGFuZXM7Cj4gCj4gW1NldmVyaXR5OiBMb3ddCj4gQ2FuIHVw
ZGF0aW5nIGxpbmstPm51bV9sYW5lcyBoZXJlIHJhY2Ugd2l0aCB0aGUgZGV2X2RiZygpIGxvb3Ag
YXQgdGhlIGVuZAo+IG9mIGNkbnNfdG9ycmVudF9waHlfcHJvYmUoKT8KPiAKPiBCZWNhdXNlIGNk
bnNfdG9ycmVudF9waHlfcHJvYmUoKSBwcmludHMgdHBfZGF0YS0+bGlua3NbaV0ubnVtX2xhbmVz
IGFmdGVyCj4gZGV2bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoKSBoYXMgYWxyZWFkeSBwdWJs
aXNoZWQgdGhlIFBIWSBwcm92aWRlciwKPiB0aGUgdW5sb2NrZWQgcmVhZCBjYW4gb3ZlcmxhcCB3
aXRoIGEgY29uc3VtZXIgY2FsbGluZyBwaHlfY29uZmlndXJlKCk6Cj4gCj4gZHJpdmVycy9waHkv
Y2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmM6Y2Ruc190b3JyZW50X3BoeV9wcm9iZSgpIHsK
PiAJLi4uCj4gCXBoeV9wcm92aWRlciA9IGRldm1fb2ZfcGh5X3Byb3ZpZGVyX3JlZ2lzdGVyKGRl
diwgb2ZfcGh5X3NpbXBsZV94bGF0ZSk7Cj4gCS4uLgo+IAlmb3IgKGkgPSAwOyBpIDwgdHBfZGF0
YS0+bmJfbGlua3M7IGkrKykKPiAJCWRldl9kYmcoZGV2LCAiJXMgKCVkIGxhbmVzKSIsCj4gCQkJ
Y2Ruc190b3JyZW50X2dldF9waHlfdHlwZSh0cF9kYXRhLT5saW5rc1tpXS5waHlfdHlwZSksCj4g
CQkJdHBfZGF0YS0+bGlua3NbaV0ubnVtX2xhbmVzKTsKPiB9Cj4gCj4gQ1BVMCAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIENQVTEKPiBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKCkKPiAg
IGRldm1fb2ZfcGh5X3Byb3ZpZGVyX3JlZ2lzdGVyKCkKPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgY2Ruc19taGRwX3Byb2JlKCkKPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAuLi4KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGNkbnNfbWhkcF9saW5rX3RyYWluaW5nX2luaXQoKQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBwaHlfY29uZmlndXJlKCkKPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBtdXRleF9sb2NrKCZwaHktPm11dGV4KQo+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRwX2RwX3NldF9s
YW5lcygpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBs
aW5rLT5udW1fbGFuZXMgPSBudW1fbGFuZXMKPiAgIGRldl9kYmcoLi4uLCBsaW5rc1tpXS5udW1f
bGFuZXMpCj4gICAgIDwtLSBkYXRhIHJhY2UKPiAKPiBXaXRoIGZ3X2Rldmxpbms9b2ZmIG9yIGZ3
X2Rldmxpbms9cGVybWlzc2l2ZSwgYSBEUCBjb25zdW1lciBzdWNoIGFzCj4gY2Rucy1taGRwODU0
NiBjYW4gcHJvYmUgYW5kIHRyaWdnZXIgbGluayB0cmFpbmluZyBiZWZvcmUgcHJvYmUgcmV0dXJu
cy4KPiBUaGlzIGNhdXNlcyBhIEtDU0FOIGRhdGEgcmFjZSB3aGVuIGR5bmFtaWMgZGVidWcgaXMg
ZW5hYmxlZCBhbmQgY2FuIGxvZwo+IHRoZSByZWNvbmZpZ3VyZWQgbGFuZSBjb3VudCBpbnN0ZWFk
IG9mIHRoZSBwcm9iZS10aW1lIGNvdW50Lgo+IAo+IFByaW50aW5nIHRwX2RhdGEtPmxpbmtzW2ld
Lm1heF9sYW5lcyBvciBtb3ZpbmcgdGhlIGRldl9kYmcoKSBsb29wIGJlZm9yZQo+IGRldm1fb2Zf
cGh5X3Byb3ZpZGVyX3JlZ2lzdGVyKCkgd291bGQgYXZvaWQgdGhlIHJhY2UuCgpUaGlzIGlzIHZl
cnkgdGhlb3JldGljYWwsIGFuZCBpdCBpcyBvbmx5IGEgZGVidWcgbWVzc2FnZS4gSG93ZXZlciwg
c2luY2UKdGhlIGZpeCBpcyB2ZXJ5IHNpbXBsZSBhbmQgZG9lcyBub3QgaW1wYWN0IGFueXRoaW5n
LCBJIHdpbGwgY2FsbApkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3RlciBhZnRlciB0aGUgZGV2
X2RiZygpIGxvb3AuCgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4
IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
