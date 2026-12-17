Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EBF606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 17:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZrCeFXq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tzmGVVGQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xOn1PivpOS758ygkmfDGAsoDIlUvmhmJf4JeXr9PbBM=; b=tZrCeFXq/5vMHPMPJj5YG2YsU4
	jd3sWKoCxlPrwHHNZP8/Gv2eNihlE0n5L0gVp3goNBHpkHnwOpEBm3SWbAN413ItsGPrGkR9ZZyve
	hmXBz0B6wpwZXRsXkCrnFxMSEIjy3m1YjiOnbYheNlhVJB30WQZnczIcrSJWLH6xm+87jTnp1dNzt
	QWvrGNNpYmiXTA0e/tFMi1PsTl8sJ9M9A0bxqKBgy1THjQsu8cr1fSRoZcbkMbMQpTxfMimsZLtac
	VNRnSin04cGeKaRCIPd6Pw2y1a+2h9pLffP5tidDAgoNOpB8GPvysnPJfdAXn44+/89HWeo17nmzn
	3b56a7jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFYU-0000000HZsz-1YIo;
	Thu, 17 Dec 2026 17:46:14 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFYQ-0000000HZs2-3xga
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 17:46:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A1A1F1A1B12;
	Thu, 17 Dec 2026 17:46:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6946560439;
	Thu, 17 Dec 2026 17:46:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AABA1103C125F;
	Thu, 17 Dec 2026 18:45:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797529561; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ifKJ9Bu1sQ0KvR4pmBgAzinp7/VABoYLUkB6JaB0Yy4=;
	b=tzmGVVGQzn1xmI51+OV9VBNZoDrX/asfSzDtl8x3MRIyTgFyUBCTOwGPnnl2ABxPscFVDn
	kp4kxXQGHd/KrqJosJs+aJEcm/xPE0Ep07eSrhC5qgJGtXfvFo9PtwUrj3QfvrXE9mAUrF
	2j1E0Q+pFIdDNHJ6o88JXjQ6h5PleLddf1GkqeEYiXWwDsXJwhfDehLf5jKEAEElHc9CTq
	zldc4/ZcXw4y6A0+G4IMwCaAvp87atnu523wv480PJHh7NM8hfQHsqnNjbTTH/jndd+A4p
	dVNZZYKadPvpgaz49qLYZ2uHI2cxjme5A7mJQLhluMipBWID75ibTfBwtAbX9A==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 17/21] phy: cadence-torrent: track current DP link bit rate
Date: Thu, 17 Dec 2026 18:45:58 +0100
Message-ID: <59lqX_-nSvyF7WwbGljRlA@bootlin.com>
In-Reply-To: <sashiko-outbox-261855@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261855@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_094611_143605_FAA8D4D7 
X-CRM114-Status: GOOD (  19.95  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDc6MzPigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHRwX3BoeV9jb25maWd1cmUoKSBkcm9wcyBE
UCBiaXRfcmF0ZQo+ICAgYmVmb3JlIGNsayBpbml0Cj4gLS0KPiAKPiBjb21taXQgOWMyYmRkZGU5
YzQ4ZDc4YTM4YTk3MWM4MDk1OWVlZWY5NjlkYTc4Mgo+IEF1dGhvcjogQmVuamFtaW4gUm9iaW4g
PGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgo+IAo+IHBoeTogY2FkZW5jZS10b3JyZW50OiB0
cmFjayBjdXJyZW50IERQIGxpbmsgYml0IHJhdGUKPiAKPiBUaGlzIGNvbW1pdCByZW5hbWVzIG1h
eF9iaXRfcmF0ZSB0byBiaXRfcmF0ZSBpbiBzdHJ1Y3QgdHBfbGluaywgcmVjb3Jkcwo+IHRoZSBw
cm9ncmFtbWVkIERpc3BsYXlQb3J0IGxpbmsgcmF0ZSBpbiB0cF9kcF9jb25maWd1cmVfcmF0ZSgp
LCBhbmQgdXNlcwo+IHRoYXQgc3RvcmVkIHJhdGUgaW4gdHBfY29uZmlndXJlX2xpbmtzKCkgc28g
c3VzcGVuZC9yZXN1bWUgcmVzdG9yZXMgdGhlCj4gY29uZmlndXJlZCByYXRlIHJhdGhlciB0aGFu
IGFsd2F5cyB1c2luZyB0aGUgbWF4aW11bS4KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Bo
eS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gPiBpbmRleCBmOWNhMGQxZjY2OTlkLi42ZTM2YTE5MDUzZGZh
IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50
LmMKPiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4g
Cj4gWyAuLi4gXQo+IAo+ID4gQEAgLTEyOTIsNiArMTI5Miw4IEBAIHN0YXRpYyBpbnQgdHBfZHBf
Y29uZmlndXJlX3JhdGUoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEsIHN0cnVjdCB0cF9saW5rICps
aW5rLAo+ID4gIAo+ID4gIAkvKiBSZWNvbmZpZ3VyZSByZWdpc3RlcnMgYXNzb2NpYXRlZCB3aXRo
IGxpbmsgcmF0ZSAqLwo+ID4gIAl0cF9kcF91cGRhdGVfcGxsX2ZyZXEodHBfZGF0YSwgbGluaywg
ZHAtPmxpbmtfcmF0ZSwgZHAtPnNzYyk7Cj4gPiArCj4gPiArCWxpbmstPmJpdF9yYXRlID0gZHAt
PmxpbmtfcmF0ZTsKPiA+ICAJcmV0dXJuIDA7Cj4gPiAgfQo+IAo+IFtTZXZlcml0eTogTWVkaXVt
XQo+IENhbiBsaW5rLT5iaXRfcmF0ZSByZW1haW4gc3R1Y2sgYXQgbWF4X2JpdF9yYXRlIHdoZW4g
dGhlIFBIWSB3YXMKPiBwcmUtY29uZmlndXJlZCBieSB0aGUgYm9vdGxvYWRlcj8KPiAKPiBXaGVu
IGNkbnNfdG9ycmVudF9waHlfcHJvYmUoKSBkZXRlY3RzIGFuIGFscmVhZHktY29uZmlndXJlZCBQ
SFksIGl0IHNraXBzCj4gdHBfcmVmX2Nsa3NfaW5pdCgpIGFuZCBsZWF2ZXMgdHBfZGF0YS0+cmVm
X2Nsa3NfaW5pdGlhbGl6ZWQgZmFsc2UgYW5kCj4gbGluay0+Yml0X3JhdGUgYXQgbWF4X2JpdF9y
YXRlLgo+IAo+IElmIGEgY29uc3VtZXIgdGhlbiBjYWxscyBwaHlfY29uZmlndXJlKCkgd2l0aCBv
cHRzLT5kcC5zZXRfcmF0ZSBzZXQgdG8gYQo+IGxvd2VyIHJhdGUsIHRwX3BoeV9jb25maWd1cmUo
KSBza2lwcyB0cF9kcF9zZXRfcmF0ZSgpIGFuZCByZXR1cm5zIDAKPiB3aXRob3V0IHJlY29yZGlu
ZyB0aGUgcmF0ZToKPiAKPiBkcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQu
Yzp0cF9waHlfY29uZmlndXJlKCkgewo+ICAgICAuLi4KPiAJaWYgKG9wdHMtPmRwLnNldF9yYXRl
ICYmIHRwX2RhdGEtPnJlZl9jbGtzX2luaXRpYWxpemVkKSB7Cj4gCQlyZXQgPSB0cF9kcF9zZXRf
cmF0ZSh0cF9kYXRhLCBsaW5rLCAmb3B0cy0+ZHApOwo+ICAgICAuLi4KPiB9Cj4gCj4gT24gdGhl
IGZpcnN0IHN1c3BlbmQvcmVzdW1lIGN5Y2xlLCB0cF9yZXN1bWVfbm9pcnEoKSBpbml0aWFsaXpl
cyB0aGUKPiByZWZlcmVuY2UgY2xvY2tzIGFuZCBjYWxscyB0cF9jb25maWd1cmVfbGlua3MoKSwg
cmVwcm9ncmFtbWluZyB0aGUgRFAgUExMCj4gdG8gdGhlIHN0YWxlIG1heF9iaXRfcmF0ZS4KPiAK
PiBXaXRoIGNkbnMtbWhkcDg1NDYsIEhQRCBjYW4gYnJpbmcgdGhlIGxpbmsgdXAgYmVmb3JlIGEg
Q1JUQyBpcyBlbmFibGVkCj4gYW5kIGxlYXZlIG1oZHAtPmxpbmtfdXAgdHJ1ZSBhY3Jvc3Mgc3Vz
cGVuZC9yZXN1bWUuICBXaGVuIHRoZSBkaXNwbGF5IGlzCj4gbGF0ZXIgZW5hYmxlZCwgY2Ruc19t
aGRwX2F0b21pY19lbmFibGUoKSBza2lwcyByZXRyYWluaW5nIGFuZCBzdHJlYW1zIGF0Cj4gdGhl
IGxvd2VyIHJhdGUgd2hpbGUgdGhlIFBIWSBQTEwgcnVucyBhdCBtYXhfYml0X3JhdGUsIGJyZWFr
aW5nIG91dHB1dC4KPiAKPiBSZWNvcmRpbmcgbGluay0+Yml0X3JhdGUgaW4gdHBfcGh5X2NvbmZp
Z3VyZSgpIHdoZW5ldmVyIG9wdHMtPmRwLnNldF9yYXRlCj4gaXMgc2V0IChhZnRlciB0cF9kcF92
ZXJpZnlfY29uZmlnKCkgc3VjY2VlZHMpIHdvdWxkIGF2b2lkIHJlc3RvcmluZyB0aGUKPiB3cm9u
ZyByYXRlIG9uIHJlc3VtZS4KCkluZGVlZCAgdGhpcyBtaWdodCBiZSBhbiBpc3N1ZS4gSW4gdjQs
IEkgd2lsbCBhZGQgYW4gdXRpbGl0eSBmdW5jdGlvbgpuYW1lZCB0cF9kcF9zYXZlX3JhdGVfY2Zn
KCkgdGhhdCBzYXZlIHRoZSByYXRlIGNvbmZpZ3VyYXRpb24gZXZlbiBpZgp0aGUgcmF0ZSBjYW5u
b3QgYmUgYXBwbGllZCBkdXJpbmcgdGhlIGluaXRpYWwgY29uZmlndXJlLgoKLS0gCkJlbmphbWlu
IFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0
cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcGh5Cg==
