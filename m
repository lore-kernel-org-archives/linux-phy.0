Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5288606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hcH/VGMj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI8pxFFA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ogUNtyYTJzsRtB1Wyfi6oGCBhkYenYM2vqa/PTnghIk=; b=hcH/VGMjPk/68cWeW+ckTZyZyT
	xRCuYIE9iexH4MsKyX8cZbOFIYkQEptfZ4IHDy/oKPUEjoGUT2USnT/QYYsPyqE1+akD+quvoVI3u
	my3j38ClnrQ7X1/wounFu2UeGxrs+8RiNI/gLzR/DniWqaQGBRK7A038zMTIJK8406BWeF3J6iJo5
	aBftBTjhBhi+Xk2NyNTrm6rwIvzP/dZG7mfsS1iMGJZ/dEfg7yjzXAUq0vs9ii2DOnD7y2MuKXEAh
	W3oX2YxtuuPMvye1HHTRIxRlUCknII4f9H+Ul+GVERAF9ug9930/gjxrLxEeumHyiAmKtZrHUtyt9
	r5lZCEWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi22-0000000G9A9-2EM6;
	Thu, 10 Dec 2026 17:34:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi20-0000000G9A1-36GS
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 17:34:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 44D5240AA9;
	Thu, 10 Dec 2026 17:34:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C337C1F00936;
	Thu, 10 Dec 2026 17:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924052;
	bh=5eErOgl2/5hdiJefRWAAzy3naZFNdvOioH7S1wC4/lM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hI8pxFFADaBOep2DnbmKxYvNKu5vmqKqtO/6bCtdLVuwAtpPbkAr4PYGuqkG2ZhN3
	 TNcXsLrG3X1mxkQ9aajpDEFEh2LCNfoywNdIWqV00ugHDiJF/tbypI7Q0cVxxsmbHo
	 EBc6g/4SYaW61P6syBd8VfsNKmZC9m67GXMmylRqXvGNKLfoznPJouiLfNyfyeFvr0
	 4hP+hKexDyE0GMYif1P8Gjrp3z1fkdJL77EtoQoF6TY4DFYS7ra3l8xV+6XAngn7CF
	 TxqnFt6knqtQOvUjN87bi2P6J146tpV2I1qsrfEfvYUvB0VfOPRN2BFJ4Dtaw7klVV
	 hFdaF5ASBTM1g==
Message-ID: <sashiko-outbox-261756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/21] phy: cadence-torrent: rework ref clock init
 and probe cleanup
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:34:10 +0000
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
bnQ6IHRwX3JlZl9jbGtfaW5pdCgpIHRydW5jYXRlcyByYXRlIGFuZCBvbWl0cwogIG5hbWUKLS0K
CmNvbW1pdCBhYzA1ZTg5NGUwYTJjZDRlMGRjMDg4YTM1YzgxYWI5MWUyMDk2ZGMyCkF1dGhvcjog
QmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgoKcGh5OiBjYWRlbmNl
LXRvcnJlbnQ6IHJld29yayByZWYgY2xvY2sgaW5pdCBhbmQgcHJvYmUgY2xlYW51cAoKVGhpcyBj
b21taXQgZmFjdG9ycyByZWZlcmVuY2UgY2xvY2sgc2V0dXAgaW50byB0cF9yZWZfY2xrX2luaXQo
KSBhbmQKdHBfcmVmX2Nsa3NfaW5pdCgpLCBkZWZlcnMgZW5hYmxpbmcgdGhlIHJlZiBjbG9ja3Mg
dW50aWwgYWZ0ZXIgUEhZIHN1Ym5vZGUKcGFyc2luZyBhbmQgQVBCIHJlc2V0IGRlYXNzZXJ0aW9u
LCBhbmQgc2ltcGxpZmllcyBwcm9iZSBjbGVhbnVwIGFuZCByZW1vdmUKcmVzZXQgb3JkZXJpbmcu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQu
YyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gaW5kZXggNjJm
YzQ3ZTE1ZGU3MC4uOTJmOGM3YWI1NWYxNCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRl
bmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCgpbIC4uLiBdCgo+IEBAIC0yNDYxLDg3ICsyNDY2LDg0IEBAIHN0
YXRpYyBpbnQgdHBfb2ZfZ2V0X2NsayhzdHJ1Y3QgdHBfZGF0YSAqdHBfZGF0YSkKPiAgCXJldHVy
biAwOwo+ICB9Cj4gIAo+IC1zdGF0aWMgaW50IGNkbnNfdG9ycmVudF9jbGsoc3RydWN0IHRwX2Rh
dGEgKnRwX2RhdGEpCj4gK3N0YXRpYyBpbnQgdHBfcmVmX2Nsa19pbml0KGNvbnN0IHN0cnVjdCB0
cF9kYXRhICp0cF9kYXRhLCBzdHJ1Y3QgY2xrICpjbGssIGNvbnN0IGNoYXIgKm5hbWUsCj4gKwkJ
CSAgIGVudW0gY2Ruc190b3JyZW50X3JlZl9jbGsgKnBfcmVmX2Nsa19yYXRlKQo+ICB7Cj4gLQl1
bnNpZ25lZCBsb25nIHJlZl9jbGsxX3JhdGU7Cj4gLQl1bnNpZ25lZCBsb25nIHJlZl9jbGtfcmF0
ZTsKPiArCXN0cnVjdCBkZXZpY2UgKmRldiA9IHRwX2RhdGEtPmRldjsKPiArCXUzMiByZWZfY2xr
X3JhdGU7Cj4gIAlpbnQgcmV0Owo+ICAKPiAtCXJldCA9IGNsa19wcmVwYXJlX2VuYWJsZSh0cF9k
YXRhLT5jbGspOwo+ICsJcmV0ID0gY2xrX3ByZXBhcmVfZW5hYmxlKGNsayk7Cj4gIAlpZiAocmV0
KSB7Cj4gLQkJZGV2X2Vycih0cF9kYXRhLT5kZXYsICJGYWlsZWQgdG8gcHJlcGFyZSByZWYgY2xv
Y2s6ICVkXG4iLCByZXQpOwo+ICsJCWRldl9lcnIoZGV2LCAiRmFpbGVkIHRvIHByZXBhcmUgJXMg
cmVmIGNsb2NrOiAlZFxuIiwgbmFtZSwgcmV0KTsKPiAgCQlyZXR1cm4gcmV0Owo+ICAJfQo+ICAK
PiAtCXJlZl9jbGtfcmF0ZSA9IGNsa19nZXRfcmF0ZSh0cF9kYXRhLT5jbGspOwo+ICsJcmVmX2Ns
a19yYXRlID0gY2xrX2dldF9yYXRlKGNsayk7Cj4gIAlpZiAoIXJlZl9jbGtfcmF0ZSkgewo+IC0J
CWRldl9lcnIodHBfZGF0YS0+ZGV2LCAiRmFpbGVkIHRvIGdldCByZWYgY2xvY2sgcmF0ZVxuIik7
Cj4gKwkJZGV2X2VycihkZXYsICJGYWlsZWQgdG8gZ2V0ICVzIHJlZiBjbG9jayByYXRlXG4iLCBu
YW1lKTsKPiAgCQlyZXQgPSAtRUlOVkFMOwo+ICAJCWdvdG8gZGlzYWJsZV9jbGs7Cj4gIAl9Cj4g
IAo+ICAJc3dpdGNoIChyZWZfY2xrX3JhdGUpIHsKPiAgCWNhc2UgUkVGX0NMS18xOV8yTUhaOgo+
IC0JCXRwX2RhdGEtPnJlZl9jbGtfcmF0ZSA9IENMS18xOV8yX01IWjsKPiArCQkqcF9yZWZfY2xr
X3JhdGUgPSBDTEtfMTlfMl9NSFo7Cj4gIAkJYnJlYWs7Cj4gIAljYXNlIFJFRl9DTEtfMjVNSFo6
Cj4gLQkJdHBfZGF0YS0+cmVmX2Nsa19yYXRlID0gQ0xLXzI1X01IWjsKPiArCQkqcF9yZWZfY2xr
X3JhdGUgPSBDTEtfMjVfTUhaOwo+ICAJCWJyZWFrOwo+ICAJY2FzZSBSRUZfQ0xLXzEwME1IWjoK
PiAtCQl0cF9kYXRhLT5yZWZfY2xrX3JhdGUgPSBDTEtfMTAwX01IWjsKPiArCQkqcF9yZWZfY2xr
X3JhdGUgPSBDTEtfMTAwX01IWjsKPiAgCQlicmVhazsKPiAgCWNhc2UgUkVGX0NMS18xNTZfMjVN
SFo6Cj4gLQkJdHBfZGF0YS0+cmVmX2Nsa19yYXRlID0gQ0xLXzE1Nl8yNV9NSFo7Cj4gKwkJKnBf
cmVmX2Nsa19yYXRlID0gQ0xLXzE1Nl8yNV9NSFo7Cj4gIAkJYnJlYWs7Cj4gIAlkZWZhdWx0Ogo+
IC0JCWRldl9lcnIodHBfZGF0YS0+ZGV2LCAiSW52YWxpZCByZWYgY2xvY2sgcmF0ZVxuIik7Cj4g
KwkJZGV2X2VycihkZXYsICJJbnZhbGlkIHJlZiBjbG9jayByYXRlOiAldSBIelxuIiwgcmVmX2Ns
a19yYXRlKTsKPiAgCQlyZXQgPSAtRUlOVkFMOwo+ICAJCWdvdG8gZGlzYWJsZV9jbGs7Cj4gIAl9
CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHJlZl9jbGtfcmF0ZSByZW1haW4gdW5zaWduZWQgbG9u
ZyB0byBtYXRjaCBjbGtfZ2V0X3JhdGUoKT8gIE9uIDY0LWJpdApwbGF0Zm9ybXMsIG5hcnJvd2lu
ZyBpdCB0byB1MzIgdHJ1bmNhdGVzIGFueSBtaXNjb25maWd1cmVkIHJhdGUgPj0gMl4zMiBIeiwK
d2hpY2ggY291bGQgc2lsZW50bHkgbWF0Y2ggYSB2YWxpZCBSRUZfQ0xLXyogY2FzZSBvciBsb2cg
YSB3cm9uZyBmcmVxdWVuY3kuCgpBbHNvLCB0aGUgZGVmYXVsdCBicmFuY2ggb21pdHMgbmFtZSBm
cm9tIHRoZSBlcnJvciBtZXNzYWdlLCBsb3NpbmcgdGhlCmRpc3RpbmN0aW9uIGJldHdlZW4gdGhl
IG1haW4gYW5kIFBMTDEgcmVmZXJlbmNlIGNsb2Nrcy4gIFVzaW5nIHVuc2lnbmVkIGxvbmcKZm9y
IHJlZl9jbGtfcmF0ZSBhbmQgcHJpbnRpbmcgbmFtZSB3aXRoICVsdSBIeiB3b3VsZCBhZGRyZXNz
IGJvdGguCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjEwLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjMtMC0yY2NkZDRiZTQ1ZGRA
Ym9vdGxpbi5jb20/cGFydD0xMwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcGh5Cg==
