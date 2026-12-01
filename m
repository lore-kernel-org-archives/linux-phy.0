Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C490606A329
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yk5c07mg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0fpyULsK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:Subject:From:
	To:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PYXmF6xNrXynBmiZzYE6L+nbktHi1l4EnumwvXpFc/k=; b=yk5c07mgd2feHPr4BYNiMRohEU
	vsGX4Wa2oRi5obVvLZa9h15sCxuMmDZiN3xGehHQjFHg7OihMeOsX/yZgUQ+pOQW/Ze+iM5bNMbm4
	T7UM4EjcoxhiCiZ/JY/VvTW5qf7hixssW5bCar84bis9DO16IeyU8R3u6NZo6JTM3XEbtWqfk3A/Y
	EWAkkIQkMK8eJ0Qqr0u/t5Ta1WyyQm4LgpvNSVY2LCacRy4ZbXY4nt1cuP6QKeDIEwTwM9FMNHbXR
	j0v1yKRunfXjQe3hHJhBpXt3R1OuVD2ObWXSiPuSTPZ+oQY2dlvYv/C2E7IzR6ayL6cDMdF5r1tcR
	XmtHO2rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL3F-00000007N5P-0OSH;
	Tue, 01 Dec 2026 10:25:33 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL32-00000007Mqc-0fWl
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 10:25:31 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 24BDFC2B9CB;
	Tue,  1 Dec 2026 10:25:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A1DDA603CB;
	Tue,  1 Dec 2026 10:25:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A90FD11EA134A;
	Tue, 01 Dec 2026 11:25:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796120710; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0QWc/kxI5ZEnpITQ7yUxT58ej5tIlM1ZxMp7R5oTW/g=;
	b=0fpyULsKukb49+HsXMpEK7+r/IZ3lqzqEoYG+cUq2z0ByqI3zPfH0Jv1fZAXmNkuaC+US4
	okUv5iVrHu4vxsVGbKU1TtvrK4YQ/Nb4u0b7plhIxX/9nzhB6y7mnC2QTxc3ccfqo/E8Xu
	4bbNq1edpTKi0RtxiW6zRY3SSb8ObiwvLeaZ//BC28o2bihkDkfLOfSMvepEJeVJwHYoAX
	+1bjnXuUAlGiXCbh+W0R/bqTmE7L5ECRJ6IcTqjTukskZmAO2iw+Uq7VqXAHnHSW04WtaU
	+0XyhpQAnBBlgUAg4jEM7CZbty4RCx+uMilYe87+UtK33ak+Bi6MN9zUvr9f+w==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 11:25:06 +0100
Message-Id: <DN9BNHOPB31T.36NN8MGSEFP0V@bootlin.com>
To: "Ian Rogers" <irogers@google.com>, "Vinod Koul" <vkoul@kernel.org>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 04/10] phy: eyeq5-eth: Set .owner = THIS_MODULE
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan Sadhasivam"
 <mani@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>,
 <linux-phy@lists.infradead.org>, <llvm@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, "Vladimir Oltean" <olteanv@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, <linux-mips@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-5-irogers@google.com>
In-Reply-To: <20261130225428.99361-5-irogers@google.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022520_352322_776EDB14 
X-CRM114-Status: GOOD (  12.31  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gSWFuLAoKT24gTW9uIE5vdiAzMCwgMjAyNiBhdCAxMTo1NCBQTSBDRVQsIElhbiBSb2dl
cnMgd3JvdGU6Cj4gcGh5X2dldCgpIGFuZCBvZl9waHlfZ2V0KCkgY2FsbCB0cnlfbW9kdWxlX2dl
dChwaHktPm9wcy0+b3duZXIpIHRvIHBpbgo+IHRoZSBQSFkgcHJvdmlkZXIgbW9kdWxlIHdoaWxl
IHRoZSBQSFkgaXMgaW4gdXNlLCBhbmQgb2ZfcGh5X3B1dCgpIGNhbGxzCj4gbW9kdWxlX3B1dChw
aHktPm9wcy0+b3duZXIpLiBCZWNhdXNlIHBoeS0+b3BzIGlzIGNvbnN0IHN0cnVjdCBwaHlfb3Bz
ICosCj4gcGh5X2NyZWF0ZSgpIGNhbm5vdCBwb3B1bGF0ZSBvcHMtPm93bmVyIGF0IHJ1bnRpbWUs
IGFuZAo+IHRyeV9tb2R1bGVfZ2V0KE5VTEwpIHJldHVybnMgdHJ1ZSB3aXRob3V0IGluY3JlbWVu
dGluZyB0aGUgbW9kdWxlCj4gcmVmZXJlbmNlIGNvdW50Lgo+Cj4gU2V0IC5vd25lciA9IFRISVNf
TU9EVUxFIGluIGVxNV9waHlfb3BzLCBmb3VuZCB3aXRoIENsYW5nJ3MKPiByZXF1aXJlX2V4cGxp
Y2l0X2luaXRpYWxpemF0aW9uIGF0dHJpYnV0ZS4KPgo+IEZpeGVzOiBiNmUzMzQ0Mzg3NmQgKCJw
aHk6IEFkZCBkcml2ZXIgZm9yIEV5ZVE1IEV0aGVybmV0IFBIWSB3cmFwcGVyIikKPiBTaWduZWQt
b2ZmLWJ5OiBJYW4gUm9nZXJzIDxpcm9nZXJzQGdvb2dsZS5jb20+Cj4gLS0tCj4gIGRyaXZlcnMv
cGh5L3BoeS1leWVxNS1ldGguYyB8IDEgKwo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KykKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9waHktZXllcTUtZXRoLmMgYi9kcml2ZXJz
L3BoeS9waHktZXllcTUtZXRoLmMKPiBpbmRleCBmYWUxNDcyNjhmNWYuLjY5YzQyOGE4NjdjOCAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9waHktZXllcTUtZXRoLmMKPiArKysgYi9kcml2ZXJz
L3BoeS9waHktZXllcTUtZXRoLmMKPiBAQCAtMTgyLDYgKzE4Miw3IEBAIHN0YXRpYyBjb25zdCBz
dHJ1Y3QgcGh5X29wcyBlcTVfcGh5X29wcyA9IHsKPiAgCS5wb3dlcl9vZmYJPSBlcTVfcGh5X3Bv
d2VyX29mZiwKPiAgCS5zZXRfbW9kZQk9IGVxNV9waHlfc2V0X21vZGUsCj4gIAkudmFsaWRhdGUJ
PSBlcTVfcGh5X3ZhbGlkYXRlLAo+ICsJLm93bmVyCQk9IFRISVNfTU9EVUxFLAo+ICB9Owo+ICAK
PiAgc3RhdGljIHN0cnVjdCBwaHkgKmVxNV9waHlfeGxhdGUoc3RydWN0IGRldmljZSAqZGV2LAoK
UmV2aWV3ZWQtYnk6IFRow6lvIExlYnJ1biA8dGhlby5sZWJydW5AYm9vdGxpbi5jb20+CgpUaGFu
a3MsCgotLQpUaMOpbyBMZWJydW4sIEJvb3RsaW4KRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBl
bmdpbmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
