Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C2F606A327
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 19:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a4teBchq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKxct5lB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QVLuVHU0ydVQjSN8+KfPJhJqAUjcLZyspRn6x6MsmYo=; b=a4teBchqGVByOYq2xiV0pqe3++
	mKpQRSUjKx9kR/0r28zHbmGZT/Lq+H+RAkQKvmhSupKEuU6GR7yM6yZbwBPjJgkpBURsWcJq0c4Kx
	/m8KDUv2ntHm9v7cESKx6VWlfrQxzZ/gj4Cc2M2lEv2WPT2usnghLRiLBh16O4okTbasZDb30y36z
	G/oso0D01b0bokItIMJvaHSP4sT2kjHOHlfezzlMt/kZqeuKkJYroreFhaGy9tidxQrgH9ispBRVO
	KSQ1Aq0x+2JL0Zo5hMZy8jVB/+IInfDdw6FS6blcmAZ6XdInHivp+J9fAQzI608fibmPDHuB6BqUf
	SUEmOdYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjyh-0000000GQEJ-0dX4;
	Thu, 10 Dec 2026 19:38:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjyg-0000000GQDm-0aFW
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 19:38:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97DBB45388;
	Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223EE1F0092B;
	Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931533;
	bh=uGvkWjv9hFXJmAhniUglYS11/K7x/I6BcJ9FB1oY2ZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKxct5lBadQ5tFOWgce3c5Q08T0aervq+xdcfLmNTYv9XcbknzkxNe6XOexj+22Hv
	 uc7bpCOQXcUhNamnv9fIZzg/KRWr+zwKpi1f21rDfsaj3BM9PQ3cizXCrGXyM7B11E
	 pcjjoeD8OrKgTdPiIsUOT/z5RWRrykxUbpoyjTU6E4acb3CTO+xo460fh+H2nWfpHr
	 vzbdTSmt+4gFJxeF0ap/Gdx6pMBsXR7tORbYtXEvaDGwndWot0VWoeYVWL6inpjQTk
	 vb9WwTUdZgQciGqoyGvtRwsWpsPS/s5+6VVebgpCwbFVAhjbY+y89ZyYq6qmlKzIuC
	 adVzLrxXz2yfg==
Message-ID: <sashiko-outbox-261937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:38:52 +0000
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
cnJlbnQ6IGZvcmNlX3JlY29uZmlndXJlIG9taXRzIEFQQi9DREIgYW5kIFdJWgogIHJlc2V0Ci0t
Cgpjb21taXQgMTViOTY0MWM4MWZhOGExZGNiOWJjZmE5OTdlZDQxMDc0M2VjNDQzOQpBdXRob3I6
IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCnBoeTogY2FkZW5j
ZS10b3JyZW50OiBhbGxvdyBmb3JjaW5nIGEgUEhZIHJlLWNvbmZpZ3VyYXRpb24KClRoaXMgY29t
bWl0IGFkZHMgYSBmb3JjZV9yZWNvbmZpZ3VyZSBtb2R1bGUgcGFyYW1ldGVyIHRvCnBoeS1jYWRl
bmNlLXRvcnJlbnQgc28gY2Ruc190b3JyZW50X3BoeV9wcm9iZSgpIGlnbm9yZXMgdGhlCmFscmVh
ZHktY29uZmlndXJlZCBzdGF0ZSBhbmQgcnVucyB0aGUgY29uZmlndXJhdGlvbiBwYXRoIGV2ZW4g
d2hlbiB0aGUKYm9vdGxvYWRlciBoYXMgYWxyZWFkeSBjb25maWd1cmVkIHRoZSBQSFkuCgo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2Ry
aXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggZmI1YmFjZGRh
M2FmYS4uOTg0ZDg5YjM0ZGY1NyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3Bo
eS1jYWRlbmNlLXRvcnJlbnQuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVu
Y2UtdG9ycmVudC5jCgpbIC4uLiBdCgo+IEBAIC01MTMyLDcgKzUxMzcsMTIgQEAgc3RhdGljIGlu
dCBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4g
IAlpZiAocmV0KQo+ICAJCWdvdG8gY2xlYW51cDsKPiAgCj4gLQl0cF9kYXRhLT5hbHJlYWR5X2Nv
bmZpZ3VyZWQgPSB0cF9pc19hbHJlYWR5X2NvbmZpZ3VyZWQodHBfZGF0YSk7Cj4gKwkvKiBXaGVu
IGZvcmNlZCwgaWdub3JlIGEgY29uZmlndXJhdGlvbiBsZWZ0IGJ5IHRoZSBib290bG9hZGVyIGFu
ZCBhbHdheXMKPiArCSAqIHJlLWNvbmZpZ3VyZSB0aGUgUEhZIGZyb20gc2NyYXRjaC4KPiArCSAq
Lwo+ICsJaWYgKCF0cF9mb3JjZV9yZWNvbmZpZ3VyZSkKPiArCQl0cF9kYXRhLT5hbHJlYWR5X2Nv
bmZpZ3VyZWQgPSB0cF9pc19hbHJlYWR5X2NvbmZpZ3VyZWQodHBfZGF0YSk7Cj4gKwo+ICAJaWYg
KCF0cF9kYXRhLT5hbHJlYWR5X2NvbmZpZ3VyZWQpIHsKPiAgCQlib29sIHJlZl9jbGtfY2hhbmdl
ZCA9IGZhbHNlOwo+ICAKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGZvcmNpbmcgYWxyZWFkeV9j
b25maWd1cmVkIHRvIGZhbHNlIGFjdHVhbGx5IHJlc2V0IHRoZSBDREIgcmVnaXN0ZXJzCmJhY2sg
dG8gaGFyZHdhcmUgZGVmYXVsdHM/CgpXaGVuIHRwX2ZvcmNlX3JlY29uZmlndXJlIGlzIHNldCwg
Y2Ruc190b3JyZW50X3BoeV9wcm9iZSgpIGFzc2VydHMgbG5rX3JzdAphbmQgcGh5X3JzdCBiZWZv
cmUgdHBfY29uZmlndXJlX2xpbmtzKCksIHdpdGhvdXQgcHVsc2luZyBhcGJfcnN0LiAgVGhvc2UK
cmVzZXRzIGRvIG5vdCBjbGVhciB0aGUgQ0RCIHJlZ2lzdGVyIGJhbmsgKHRwX3BoeV9vZmYoKSBh
c3NlcnRzIGJvdGggYW5kCnRwX3BoeV9vbigpIGRlYXNzZXJ0cyB0aGVtIHdpdGhvdXQgcmVwcm9n
cmFtbWluZyBDREIgcmVnaXN0ZXJzKS4KCnRwX2NvbmZpZ3VyZV9saW5rcygpIHJlbGllcyBvbiBw
b3dlci1vbiBkZWZhdWx0cyBhbmQgc2tpcHMgcmVnaXN0ZXJzIG5vdAp1c2VkIGJ5IHRoZSB0YXJn
ZXQgc2V0dXAsIHN1Y2ggYXMgdW5tYXRjaGVkIGxhbmUgcmVnaXN0ZXJzIGluCnRwX2ZpbmRfY2Zn
X3dyaXRlX2xhbmVzX3JlZygpIGFuZCB1bnVzZWQgUExMcy4gIElmIHRoZSBib290bG9hZGVyIHBy
b2dyYW1tZWQKYSBkaWZmZXJlbnQgcHJvdG9jb2wgb3IgUExMIG1hcHBpbmcsIHN0YWxlIHZhbHVl
cyByZW1haW4gaW4gdGhvc2UgcmVnaXN0ZXJzLgoKT24gVEkgSzMgcGxhdGZvcm1zLCBkcml2ZXJz
L3BoeS90aS9waHktajcyMWUtd2l6LmM6d2l6X3Byb2JlKCkgYWxzbyBjaGVja3MKUF9FTkFCTEUg
YW5kIFBfRU5BQkxFX0ZPUkNFIGluZGVwZW5kZW50bHkgYW5kIHNraXBzIHdpel9pbml0KCkgKGlu
Y2x1ZGluZwp0aGUgcG9yX2VuIHJlc2V0IGFuZCBsYW5lIG1vZGUgc2V0dXApLCBzbyBmb3JjZV9y
ZWNvbmZpZ3VyZSBsZWF2ZXMgdGhlCnBhcmVudCBXSVogd3JhcHBlciB1bnJlc2V0IGFzIHdlbGwu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjEwLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjMtMC0yY2NkZDRiZTQ1ZGRAYm9vdGxp
bi5jb20/cGFydD0yMQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
