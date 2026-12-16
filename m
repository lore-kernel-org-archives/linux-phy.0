Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC6D606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 16:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y5kPkUVB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0+Pwxw9I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LxyfQ9YvUhiSWB9po9yp+zrDwWNU2Ihix2e4ML4FAvU=; b=y5kPkUVB47VU4/135/y170lHAb
	Dc4wY9QsFn5R4lDz+Fq382VtVdKElJX29U+J96tTMfG+eclTrmylx1ApFptHz64h/C4LWBdNxTlea
	o1rmaBTz8NwURUkPsVZSDQinB1sJwtYP4Q7V2Nme1VI1jKuwmeEkAGg1GGAMrIMTprKqhJRufjog7
	md2a/P8tJ695c9Kif89SpTP/Wz+CGETGUAjaZCFw5Od2OwE1UiQngIaBpMIcItCYZA4L0UIeOMG2K
	49MCdVjzpfqWUpG/IZ4LA7ztjqxLHwQ5vnS4wPYvSEb7ZG8mScJssRiBrT36A5mri/JBS3BPRhPFY
	DylT9iJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds97-0000000ETSN-10rZ;
	Wed, 16 Dec 2026 16:46:29 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds94-0000000ETRb-1MfW
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 16:46:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 75A3C4E419EB;
	Wed, 16 Dec 2026 16:46:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3AF0E60887;
	Wed, 16 Dec 2026 16:46:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CBB7E103C1F71;
	Wed, 16 Dec 2026 17:46:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439579; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Bx0flRJjXCjMwEjQnjL+5FlH075RFVxG41vgTugbpKQ=;
	b=0+Pwxw9I2gRfyuZghEl8Re9EcaN3K5hbgFdU73ZFdXKJCkUrEO3NkGr80rldb+L4dPni8R
	zlQYkBno0w6QIT437Mq3hHSzUS6a/DC1sJspLgQFYlPzBproZYXSJRhB9SIOkTky+KbC1V
	W+xsthehBKxvoZqS7Im/RDDX64hZXUcN3ZVcmxiRogMheIYTpsLodadi4mp7Xi9wiGOd3J
	5BZ2asA/ix/Kx2wxSxTxMct+jv4WwTgdyOQR0w2tpw9/bMcJXbfB+2DinWQU9GQ0NJVXH5
	9+lksERHDg6/nwjjN0wKtrcgLit//dpfi/osqDDehe94NPb0KM0CozpN5+juXw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 10/21] phy: cadence-torrent: use devm_of_clk_add_hw_provider()
Date: Wed, 16 Dec 2026 17:46:17 +0100
Message-ID: <g4xnC3EGS_qeyCBoNpnRnA@bootlin.com>
In-Reply-To: <sashiko-outbox-261686@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261686@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_084626_504293_F1E0F050 
X-CRM114-Status: GOOD (  15.89  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDU6NTbigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W0hpZ2hdIHBoeTogY2FkZW5jZS10b3JyZW50OiBkZXZtX29mX2Nsa19hZGRfaHdfcHJvdmlkZXIo
KSBzaGFkb3dzCj4gICBwYXJlbnQgY2xrIG5vZGUKPiAtLQo+IAo+IGNvbW1pdCBjODQyOWUzYzg1
MTBmOTFkOThkNTY0OGQ3OGI3ZjgzOGJkNzg5ZmU5Cj4gQXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8
YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gCj4gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHVz
ZSBkZXZtX29mX2Nsa19hZGRfaHdfcHJvdmlkZXIoKQo+IAo+IFRoaXMgY29tbWl0IHJlcGxhY2Vz
IG9mX2Nsa19hZGRfaHdfcHJvdmlkZXIoKSB3aXRoCj4gZGV2bV9vZl9jbGtfYWRkX2h3X3Byb3Zp
ZGVyKCkgaW4gdHBfY2xrX3JlZ2lzdGVyKCkgYW5kIHJlbW92ZXMgdGhlIG1hbnVhbAo+IGNkbnNf
dG9ycmVudF9jbGtfY2xlYW51cCgpIGhlbHBlci4KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2Uv
cGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiBpbmRleCA1MGY1Yjg0NDJmNWYzLi5hOWNjNmZlZjg3
YzdkIDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3Jy
ZW50LmMKPiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5j
Cj4gCj4gWyAuLi4gXQo+IAo+ID4gQEAgLTI0MjIsOSArMjQxNCw5IEBAIHN0YXRpYyBpbnQgdHBf
Y2xrX3JlZ2lzdGVyKHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhKQo+ID4gIAkJcmV0dXJuIHJldDsK
PiA+ICAJfQo+ID4gIAo+ID4gLQlyZXQgPSBvZl9jbGtfYWRkX2h3X3Byb3ZpZGVyKG5vZGUsIG9m
X2Nsa19od19vbmVjZWxsX2dldCwgZGF0YSk7Cj4gPiArCXJldCA9IGRldm1fb2ZfY2xrX2FkZF9o
d19wcm92aWRlcihkZXYsIG9mX2Nsa19od19vbmVjZWxsX2dldCwgZGF0YSk7Cj4gPiAgCWlmIChy
ZXQpIHsKPiA+IC0JCWRldl9lcnIoZGV2LCAiRmFpbGVkIHRvIGFkZCBjbG9jayBwcm92aWRlcjog
JXNcbiIsIG5vZGUtPm5hbWUpOwo+ID4gKwkJZGV2X2VycihkZXYsICJGYWlsZWQgdG8gYWRkIGNs
b2NrIHByb3ZpZGVyXG4iKTsKPiA+ICAJCXJldHVybiByZXQ7Cj4gPiAgCX0KPiAKPiBbU2V2ZXJp
dHk6IEhpZ2hdCj4gQ2FuIGRldm1fb2ZfY2xrX2FkZF9od19wcm92aWRlcigpIHJlZ2lzdGVyIG9u
IHRoZSBwYXJlbnQgZGV2aWNlJ3MgRFQgbm9kZQo+IGFuZCBzaGFkb3cgaXRzIGNsb2NrIHByb3Zp
ZGVyPwoKWWVzIHRoaXMgaXMgYW4gaXNzdWUuCgo+IFVubGlrZSBvZl9jbGtfYWRkX2h3X3Byb3Zp
ZGVyKGRldi0+b2Zfbm9kZSwgLi4uKSwKPiBkZXZtX29mX2Nsa19hZGRfaHdfcHJvdmlkZXIoKSBj
YWxscyBnZXRfY2xrX3Byb3ZpZGVyX25vZGUoZGV2KSwgd2hpY2ggZmFsbHMKPiBiYWNrIHRvIGRl
di0+cGFyZW50LT5vZl9ub2RlIHdoZW5ldmVyIGRldi0+b2Zfbm9kZSBvbWl0cyAjY2xvY2stY2Vs
bHMgYW5kCj4gdGhlIHBhcmVudCBkZWZpbmVzIGl0Lgo+IAo+IE9uIFRJIEo3MjFFIChhcmNoL2Fy
bTY0L2Jvb3QvZHRzL3RpL2szLWo3MjFlLW1haW4uZHRzaSksIHNlcmRlczQgb21pdHMgdGhlCj4g
b3B0aW9uYWwgI2Nsb2NrLWNlbGxzIHByb3BlcnR5IHVuZGVyIHBhcmVudCBzZXJkZXNfd2l6NCwg
d2hpY2ggc2V0cwo+ICNjbG9jay1jZWxscyA9IDwxPiBhbmQgcmVnaXN0ZXJzIGl0cyBvd24gY2xv
Y2sgcHJvdmlkZXIgaW4gd2l6X3Byb2JlKCkuCj4gVG9ycmVudCdzIHByb3ZpZGVyIGlzIHRoZW4g
cHJlcGVuZGVkIHRvIG9mX2Nsa19wcm92aWRlcnMgZm9yIHNlcmRlc193aXo0Lgo+IAo+IFdoZW4g
dHBfb2ZfZ2V0X2NsaygpIHJ1bnMgbmV4dCwgcmVmY2xrICg8JnNlcmRlc193aXo0IFRJX1dJWl9Q
TEwwX1JFRkNMSz4pCj4gcmVzb2x2ZXMgdG8gVG9ycmVudCdzIG93biAwIEh6IENETlNfVE9SUkVO
VF9SRUZDTEtfRFJJVkVSIGluc3RlYWQgb2YgdGhlCj4gV0laIGNsb2NrLCBjYXVzaW5nIGNkbnNf
dG9ycmVudF9jbGsoKSB0byBmYWlsIHByb2JlIHdpdGggLUVJTlZBTC4KPiAKPiBPbiB0ZWFyZG93
biwgZGV2bV9vZl9jbGtfcmVsZWFzZV9wcm92aWRlcigpIGFsc28gY2FsbHMKPiBvZl9jbGtfZGVs
X3Byb3ZpZGVyKCkgb24gc2VyZGVzX3dpejQsIGNsZWFyaW5nIGZ3bm9kZV9kZXZfaW5pdGlhbGl6
ZWQgb24KPiB0aGUgc3RpbGwtYWN0aXZlIHBhcmVudCBub2RlLgo+IAo+IEd1YXJkaW5nIGRldm1f
b2ZfY2xrX2FkZF9od19wcm92aWRlcigpIHdpdGgKPiBvZl9wcm9wZXJ0eV9wcmVzZW50KGRldi0+
b2Zfbm9kZSwgIiNjbG9jay1jZWxscyIpLCBvciBwYWlyaW5nCj4gb2ZfY2xrX2FkZF9od19wcm92
aWRlcigpIHdpdGggZGV2bV9hZGRfYWN0aW9uX29yX3Jlc2V0KCksIHdvdWxkIHByZXNlcnZlCj4g
dGhlIG9yaWdpbmFsIGJlaGF2aW9yLgoKSW4gdjQsIEkgYW0gZ29pbmcgdG8gZ3VhcmQgdGhlIGNh
bGwgdG8gZGV2bV9vZl9jbGtfYWRkX2h3X3Byb3ZpZGVyKCkgd2l0aAphIGNhbGwgdG8gb2ZfcHJv
cGVydHlfcHJlc2VudChkZXYtPm9mX25vZGUsICIjY2xvY2stY2VsbHMiKQoKCi0tIApCZW5qYW1p
biBSb2JpbiwgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVyaW5nCmh0
dHBzOi8vYm9vdGxpbi5jb20KCgoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
