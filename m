Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3B6606A331
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 15:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FoF38XRb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VnZXjRK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eYngQY4c/PNxchES7MAhxl+nCso41stgJCn8a5Q0cSA=; b=FoF38XRbyJshb7zRpKhOv9n/Ie
	x+qPdhjnSUdL4mzPm2DJiKHPZoxqakc+MuYy6furOGduRZcQ640yYJrsH+672ZHQAa9Nf5x6yPNTf
	Q6x2xr36/AHr1oxSfA4kpIAsdxKoBgWiqRNt/PGaeZ9hPLR4kNMOllklyJ4phMsjrjOJPnzp1niqf
	xuH12Dnlm+HgE/XZoxGkWzwSND95ys9NGoxpJGdqUhyAMweDEtetvRIOnc7rUzjw/sJZjQBfYMznt
	Ga+7RkV7AFk9YxaBSD5y44zQ9mxstPOHtdOK6XGhdRzFhNaDWX2zJY+FDOIhAKK4el4pjX2bl6MeO
	qHYo+A/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDBT-0000000HBIW-31wx;
	Thu, 17 Dec 2026 15:14:19 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDBQ-0000000HBHj-2jnL
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 15:14:18 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8BB824E419FF;
	Thu, 17 Dec 2026 15:14:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5E670604ED;
	Thu, 17 Dec 2026 15:14:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 945B1103C1F34;
	Thu, 17 Dec 2026 16:14:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520449; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2a4NqL0tox6XRSX7/EFxUu4qid0zj4TzzPmzp/e4w8Y=;
	b=VnZXjRK5xT/s76enV67ukx+G9MX3XuP3dfT/WX7MTDJBgjAKys41tMHEf58/E388uGbSg4
	qCFr9HrnQ3TWSAgLAbRIt+3BFV5QjYrwHJGEwO5MlRShYr/VWs6TmxYODcn8fvuXr5Ss/+
	oja7vecxfOQA9hYWb7vcd2R+dk5x5ExxK3C7ab+oWcBUm+CcQ0lpEhdzRkZIRMlsuCn/iR
	wXee7JMNph0kuL6ZQnYDuAaUmrmosdZegXsCq+FrqbInBTAtbx2DqEN45BdlFZk1z9IOID
	TEc+AZFWu4ijBfaGjSNOBdBtikUerACZyikkg6R+XE1YOBtwE2ntxH+tq139Og==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 16/21] phy: cadence-torrent: allow config on an
 already-configured DP link
Date: Thu, 17 Dec 2026 16:14:06 +0100
Message-ID: <kArCUN7XTVqGfo0caBNO4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261830@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261830@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_071416_834050_2ABE65AD 
X-CRM114-Status: GOOD (  25.49  )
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

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDc6MjHigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAt
IFtIaWdoXSBwaHk6IGNhZGVuY2UtdG9ycmVudDogdW5wb3dlcmVkIERQVFggUEhZX1JFU0VUIHJl
YWQgZHVyaW5nCj4gICBwcm9iZQo+IC0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHRw
X2RwX2ZpbmRfdXNlZF9sYW5lcygpIGNhbiBzdG9yZQo+ICAgaW52YWxpZCBudW1fbGFuZXMKPiAt
LQo+IAo+IGNvbW1pdCBiYjE0MzBkNzY1ODZmM2MzYmNmYTUwY2I5OTNmYTI5NWJjYmQzZDI0Cj4g
QXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gCj4g
cGh5OiBjYWRlbmNlLXRvcnJlbnQ6IGFsbG93IGNvbmZpZyBvbiBhbiBhbHJlYWR5LWNvbmZpZ3Vy
ZWQgRFAgbGluawo+IAo+IFRoaXMgY29tbWl0IGFsbG93cyBEaXNwbGF5UG9ydCBwaHlfY29uZmln
dXJlKCkgY2FsbHMgd2hlbiB0aGUgUEhZIHdhcwo+IGFscmVhZHkgY29uZmlndXJlZCBieSB0aGUg
Ym9vdGxvYWRlciwgYW5kIHJlY292ZXJzIHRoZSBhY3RpdmUgRFAgbGFuZQo+IGNvdW50IGZyb20g
UEhZX1JFU0VUIGR1cmluZyBwcm9iZS4KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9j
YWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNh
ZGVuY2UtdG9ycmVudC5jCj4gPiBpbmRleCA0MGViZGRjY2U4MjFhLi5mOWNhMGQxZjY2OTlkIDEw
MDY0NAo+ID4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMK
PiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiBA
QCAtMTMzOCw2ICsxMzM4LDI3IEBAIHN0YXRpYyBpbnQgdHBfZHBfdmVyaWZ5X2NvbmZpZyhjb25z
dCBzdHJ1Y3QgdHBfbGluayAqbGluaywKPiA+ICAJcmV0dXJuIDA7Cj4gPiAgfQo+ID4gIAo+ID4g
K3N0YXRpYyB2b2lkIHRwX2RwX2ZpbmRfdXNlZF9sYW5lcyhjb25zdCBzdHJ1Y3QgdHBfZGF0YSAq
dHBfZGF0YSwgc3RydWN0IHRwX2xpbmsgKmxpbmspCj4gPiArewo+ID4gKwl1MzIgbWxhbmUgPSBs
aW5rLT5tbGFuZTsKPiA+ICsJdTMyIHVzZWRfbGFuZXNfbWFzazsKPiA+ICsJdTMyIGFsbF9sYW5l
X21hc2s7Cj4gPiArCXUzMiB2YWx1ZTsKPiA+ICsKPiA+ICsJYWxsX2xhbmVfbWFzayA9ICgoMVUg
PDwgbGluay0+bWF4X2xhbmVzKSAtIDEpIDw8IG1sYW5lOwo+ID4gKwl2YWx1ZSA9IHRwX3JlZ19k
cHR4X3JlYWQodHBfZGF0YSwgUEhZX1JFU0VUKTsKPiA+ICsKPiA+ICsJLyogb25seSBrZWVwIHRo
ZSBsYW5lcyBub3QgaW4gcmVzZXQgKi8KPiA+ICsJdXNlZF9sYW5lc19tYXNrID0gdmFsdWUgJiBh
bGxfbGFuZV9tYXNrOwo+ID4gKwo+ID4gKwkvKiBvbmx5IGtlZXAgdGhlIGxhbmVzIHdpdGggVHgg
ZGlmZmVyZW50aWFsIG91dHB1dCBub3QgaW50byBlbGVjdHJpY2FsIGlkbGUgKi8KPiA+ICsJdXNl
ZF9sYW5lc19tYXNrICY9ICh+KHZhbHVlID4+IFBNQV9UWF9FTEVDX0lETEVfU0hJRlQpKSAmIGFs
bF9sYW5lX21hc2s7Cj4gPiArCj4gPiArCS8qIHVwZGF0ZSB0aGUgbnVtYmVyIG9mIHVzZWQgbGFu
ZXMgKi8KPiA+ICsJdXNlZF9sYW5lc19tYXNrID4+PSBtbGFuZTsKPiA+ICsJbGluay0+bnVtX2xh
bmVzID0gX19mZnMofnVzZWRfbGFuZXNfbWFzayk7Cj4gPiArfQo+IAo+IFtTZXZlcml0eTogTWVk
aXVtXQo+IENhbiB0cF9kcF9maW5kX3VzZWRfbGFuZXMoKSBzdG9yZSBhbiBpbnZhbGlkIGxhbmUg
Y291bnQgaW4gbGluay0+bnVtX2xhbmVzPwo+IAo+IHRwX2lzX2FscmVhZHlfY29uZmlndXJlZCgp
IGNoZWNrcyB0aGUgY29udHJvbGxlci13aWRlIFBIWV9QTUFfQ01OX0NUUkwxWzBdCj4gYml0LCBz
byBhIG11bHRpbGluayBTRVJERVMgd2hlcmUgdGhlIGJvb3Rsb2FkZXIgb25seSBicm91Z2h0IHVw
IGEgbm9uLURQCj4gbGluayBsZWF2ZXMgYWxsIERQIGxhbmVzIGluIHJlc2V0IG9yIGVsZWN0cmlj
YWwgaWRsZS4gIF9fZmZzKH4wVSkgdGhlbgo+IG92ZXJ3cml0ZXMgbGluay0+bnVtX2xhbmVzIHdp
dGggMCAob3IgMyBmb3IgcGFydGlhbCBtYXNrcykuCj4gCj4gSWYgdGhlIHN5c3RlbSBzdXNwZW5k
cyBhbmQgcmVzdW1lcyBiZWZvcmUgcGh5X2NvbmZpZ3VyZSgpIHNldHMgbGFuZXMsCj4gdHBfZHBf
cGh5X2luaXQoKSBjYWxscyB0cF9kcF9zZXRfbGFuZXModHBfZGF0YSwgbGluaywgMCksIGxlYXZp
bmcgYWxsIERQCj4gbGFuZXMgaW4gZWxlY3RyaWNhbCBpZGxlLCBhbmQgdHBfZHBfcnVuKCkgZW5h
YmxlcyAwIGxhbmVzIHdoaWxlIHJldHVybmluZyAwLgoKSWYgdGhlIGJvb3Rsb2FkZXIgaGFzIG5v
dCBjb25maWd1cmVkIHRoZSBEaXNwbGF5UG9ydCBsaW5rIGluIGEgbXVsdGlsaW5rClNFUkRFUyBj
YXNlLCB0aGUgZGV0ZWN0ZWQgbnVtX2xhbmVzIHdpbGwgaW5kZWVkIGJlIDAsIGFuZCB0aGUgRGlz
cGxheVBvcnQKd2lsbCByZW1haW4gbm9uLW9wZXJhdGlvbmFsIGFmdGVyIHN1c3BlbmQvcmVzdW1l
IHVudGlsIHNvbWVvbmUgc2V0cyB0aGUKbGFuZSBjb3VudCB2aWEgcGh5X2NvbmZpZ3VyZSgpLgpU
aGlzIGlzIGV4cGVjdGVkOiBpZiBuZWl0aGVyIHRoZSBib290bG9hZGVyIG5vciBhbnkgY29uc3Vt
ZXIgY29uZmlndXJlZAp0aGUgbGluaywgaXQgY2Fubm90IHdvcmssIHdoaWNoIGlzIG5vcm1hbC4K
Cj4gSW4gdGhhdCBzYW1lIG11bHRpbGluayBjYXNlLCB0cF9waHlfaW5pdCgpIGFsc28gc2tpcHMg
dHBfZHBfcGh5X2luaXQoKSB3aGVuCj4gYWxyZWFkeV9jb25maWd1cmVkIGlzIHRydWUsIHNvIFBI
WV9BVVhfQ1RSTCBhbmQgUEhZX1JFU0VUIGJpdCA4ICgweDAxMDApIGFyZQo+IG5ldmVyIHByb2dy
YW1tZWQgYmVmb3JlIHRwX3BoeV9jb25maWd1cmUoKSBydW5zLgoKVGhlcmUgaXMgY3VycmVudGx5
IG5vIHVzZSBjYXNlIGZvciB0aGF0LiBTdGlsbCwgaXQgY291bGQgYmVjb21lIGFuIGlzc3VlIGlu
CnRoZSBtdWx0aWxpbmsgU0VSREVTIGNhc2Ugd2hlcmUgdGhlIGJvb3Rsb2FkZXIgY29uZmlndXJl
ZCB0aGUgb3RoZXIgbGluayBidXQKbm90IHRoZSBEaXNwbGF5UG9ydCBvbmUuIFRoaXMgc2VyaWVz
IGlzIG5vdCBnb2luZyB0byBhZGQgc3VwcG9ydCBmb3IgdGhpcwp1c2UgY2FzZSB0byBrZWVwIGl0
IGFzIHNpbXBsZSBhcyBwb3NzaWJsZS4KCj4gPiBAQCAtMjgwMyw2ICsyODMxLDkgQEAgc3RhdGlj
IGludCBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYp
Cj4gPiAgCQlyZXQgPSB0cF9jb25maWd1cmVfbGlua3ModHBfZGF0YSk7Cj4gPiAgCQlpZiAocmV0
KQo+ID4gIAkJCWdvdG8gY2xlYW51cDsKPiA+ICsJfSBlbHNlIHsKPiA+ICsJCWRldl9kYmcoZGV2
LCAiYWxyZWFkeSBjb25maWd1cmVkXG4iKTsKPiA+ICsJCXRwX2luaXRfYWxyZWFkeV9jb25maWd1
cmVkX2xpbmtzX29wdHModHBfZGF0YSk7Cj4gPiAgCX0KPiAKPiBbU2V2ZXJpdHk6IEhpZ2hdCj4g
SXMgaXQgc2FmZSB0byByZWFkIFBIWV9SRVNFVCBmcm9tIHRwX2RhdGEtPmJhc2UgZHVyaW5nCj4g
Y2Ruc190b3JyZW50X3BoeV9wcm9iZSgpPwo+IAo+IE9uIFRJIEszIEo3MjFFIChhcmNoL2FybTY0
L2Jvb3QvZHRzL3RpL2szLWo3MjFlLW1haW4uZHRzaSksIGRwdHhfcGh5IGF0Cj4gMHgwYTAzMGEw
MCBzaXRzIGluc2lkZSB0aGUgbWhkcC9EU1NfRURQMCBibG9jayB1bmRlciBleGNsdXNpdmUgcG93
ZXIgZG9tYWluCj4gazNfcGRzIDE1MSBhbmQgY2xvY2sgazNfY2xrcyAxNTEgMzYsIHNlcGFyYXRl
IGZyb20gc2VyZGVzX3dpejQgKGszX3BkcyAyOTcpLgo+IAo+IGNkbnNfbWhkcF9wcm9iZSgpIGNh
bGxzIGRldm1fb2ZfcGh5X2dldF9ieV9pbmRleCgpIGJlZm9yZQo+IHBtX3J1bnRpbWVfZW5hYmxl
KCkgYW5kIHBtX3J1bnRpbWVfcmVzdW1lX2FuZF9nZXQoKSwgc28gVG9ycmVudCBQSFkgcHJvYmUK
PiBtdXN0IGZpbmlzaCB3aGlsZSBNSERQIGlzIHN0aWxsIHBvd2VyZWQgb2ZmLgo+IAo+IFdoZW4g
dHBfaXNfYWxyZWFkeV9jb25maWd1cmVkKCkgaXMgdHJ1ZSBiZWNhdXNlIHRoZSBib290bG9hZGVy
IGluaXRpYWxpemVkIGEKPiBzaWJsaW5nIG5vbi1EUCBsaW5rIHdpdGhvdXQgcG93ZXJpbmcgb24g
TUhEUCwKPiB0cF9pbml0X2FscmVhZHlfY29uZmlndXJlZF9saW5rc19vcHRzKCkgLT4gdHBfZHBf
ZmluZF91c2VkX2xhbmVzKCkgcmVhZHMKPiBQSFlfUkVTRVQgdW5wb3dlcmVkIGFuZCB1bmNsb2Nr
ZWQsIHJpc2tpbmcgYW4gZXh0ZXJuYWwgYWJvcnQgb3IgYnVzIGhhbmcuCj4gCj4gRGVmZXJyaW5n
IHRoZSBQSFlfUkVTRVQgcmVhZCB0byBhIHBoeV9vcHMgY2FsbGJhY2ssIGFmdGVyIGNkbnMtbWhk
cDg1NDYgaGFzCj4gcG93ZXJlZCBvbiBNSERQLCB3b3VsZCBhdm9pZCB0b3VjaGluZyB0aGUgcmVn
aXN0ZXIgd2luZG93IGR1cmluZyBwcm9iZS4KCkluZGVlZCB0aGlzIG1pZ2h0IGJlIGFuIGlzc3Vl
LiBJbiB2NCB0cF9kcF9maW5kX3VzZWRfbGFuZXMoKSB3aWxsIGJlIGNhbGxlZApmcm9tIHRwX3Bo
eV9pbml0KCkuCgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFu
ZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
