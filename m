Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00357606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mu+ThvAB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vyk25MUP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aEw4yRiBwGHf7roGZtlU/6Bl3v2OzB6uKfZSJ0CsBX4=; b=Mu+ThvABAtO/MiqlI1ZQ3tU00v
	jFd5FVvwrJBy51IZHHkkRHEL5e0B+1mMjqjNqo1byho71QpNHt+YoPtP+ewDJ54slfXQtY1dDwxa8
	UDE//ST4dFyQuKJOUk5JZlWiblRodRksJZhVmannpeem0Bb4fBydDwK+Rdcfhs5bBdWRee/PC59QY
	BOS4lP1iuNWj6lFbwlE2lnVkjI+aKyiPjG4HxGiAorxjEX2D8kzP0IAB9frf04dBsYSpJCNTPh61j
	pYnO5U+n0LuTAQ/mpioNW4AkIWpWl+8zD+5q5AoU/zX6J+rQnDxkgx/vGoVQzoDAFWqaaZ6yaRiaz
	sHSv18gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFN2-0000000BiOD-1xuW;
	Wed, 09 Dec 2026 10:58:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFN0-0000000BiMv-2hpf
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 05D1640BF6;
	Wed,  9 Dec 2026 10:57:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8188B1F0092B;
	Wed,  9 Dec 2026 10:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813877;
	bh=FKVP2LP2Xz0tloj/YaWVMH1lAViDlVMBqywpsBEPBxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vyk25MUPaATtSPxxcWbB28hj94h1qioT59D2r3DMTxGjY0mBGsY97ZgDhAtCuDs7Q
	 0M28/i2Q9EGZMQljRTe9YjrV8jghmCr74Gvhng2csTaVtLRvSq+EDMAhJ4BXb+L3SF
	 E0dVvFa79nnECeKpHtFqZFrweEfJjIgAmNSvZ/WXEJKn/cJk5q29UWq5D+vg9Pj8yO
	 QQckN/SeN5a8s9KCKI5tWh13RD4GHFQLu1AKJ6GhtScF3Z/dgBtj59FHM5Qeza6EWw
	 kW/gpiWs8ep1l6IfPy+2njY4BzIsjsnwLtxH7ILFbyqITblzlnMOq/kT3oIK1mo8lD
	 JLsfIgfbBa9fg==
Message-ID: <sashiko-outbox-258558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset
 on A733
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:57:57 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBzdW40aS11c2I6IG1p
c3NpbmcgcmVhZGJhY2sgZmx1c2ggaW4KICBzdW40aV91c2JfcGh5X2NsZWFyX2hjaV9waHlfY3Rs
KCkKLS0KCmNvbW1pdCBiYzFkMDE5NmQ1ZGE3NmM0MWZhNWJmNzNkYmFiMzY1YTc4NjRjYmJkCkF1
dGhvcjogVmluaWNpdXMgUGVkcm9zYSA8dmluaWNpdXMuZWR1YXJkby5wZWRyb3NhQGdtYWlsLmNv
bT4KCnBoeTogc3VuNGktdXNiOiBjbGVhciBTSUREUSBiZWZvcmUgdGhlIFBIWSByZXNldCBvbiBB
NzMzCgpUaGlzIGNvbW1pdCBhZGRzIGEgc2lkZHFfYmVmb3JlX3Jlc2V0IGNvbmZpZyBmbGFnIGFu
ZCBhbiBBNzMzLXNwZWNpZmljCmNvbmZpZ3VyYXRpb24gc28gc3VuNGlfdXNiX3BoeV9pbml0KCkg
Y2xlYXJzIFNJRERRIGluIFJFR19IQ0lfUEhZX0NUTApiZWZvcmUgZGVhc3NlcnRpbmcgdGhlIFBI
WSByZXNldCBvbiBBNzMzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvYWxsd2lubmVyL3Bo
eS1zdW40aS11c2IuYyBiL2RyaXZlcnMvcGh5L2FsbHdpbm5lci9waHktc3VuNGktdXNiLmMKPiBp
bmRleCBlMmZiZjhjY2Y5OWUxLi5jOTE4MDg1YTkyODE2IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMv
cGh5L2FsbHdpbm5lci9waHktc3VuNGktdXNiLmMKPiArKysgYi9kcml2ZXJzL3BoeS9hbGx3aW5u
ZXIvcGh5LXN1bjRpLXVzYi5jCgpbIC4uLiBdCgo+IEBAIC0yNTMsNiArMjU0LDE5IEBAIHN0YXRp
YyB2b2lkIHN1bjRpX3VzYl9waHlfcGFzc2J5KHN0cnVjdCBzdW40aV91c2JfcGh5ICpwaHksIGlu
dCBlbmFibGUpCj4gIAl3cml0ZWwocmVnX3ZhbHVlLCBwaHktPnBtdSk7Cj4gIH0KPiAgCj4gK3N0
YXRpYyB2b2lkIHN1bjRpX3VzYl9waHlfY2xlYXJfaGNpX3BoeV9jdGwoc3RydWN0IHN1bjRpX3Vz
Yl9waHkgKnBoeSkKPiArewo+ICsJc3RydWN0IHN1bjRpX3VzYl9waHlfZGF0YSAqZGF0YSA9IHRv
X3N1bjRpX3VzYl9waHlfZGF0YShwaHkpOwo+ICsJdTMyIHZhbDsKPiArCj4gKwlpZiAoIXBoeS0+
cG11IHx8ICFkYXRhLT5jZmctPmhjaV9waHlfY3RsX2NsZWFyKQo+ICsJCXJldHVybjsKPiArCj4g
Kwl2YWwgPSByZWFkbChwaHktPnBtdSArIFJFR19IQ0lfUEhZX0NUTCk7Cj4gKwl2YWwgJj0gfmRh
dGEtPmNmZy0+aGNpX3BoeV9jdGxfY2xlYXI7Cj4gKwl3cml0ZWwodmFsLCBwaHktPnBtdSArIFJF
R19IQ0lfUEhZX0NUTCk7Cj4gK30KPiArCj4gIHN0YXRpYyBpbnQgc3VuNGlfdXNiX3BoeV9pbml0
KHN0cnVjdCBwaHkgKl9waHkpCj4gIHsKPiAgCXN0cnVjdCBzdW40aV91c2JfcGh5ICpwaHkgPSBw
aHlfZ2V0X2RydmRhdGEoX3BoeSk7Cj4gQEAgLTI3MCw2ICsyODQsMTAgQEAgc3RhdGljIGludCBz
dW40aV91c2JfcGh5X2luaXQoc3RydWN0IHBoeSAqX3BoeSkKPiAgCQlyZXR1cm4gcmV0Owo+ICAJ
fQo+ICAKPiArCS8qIFNvbWUgU29DcyB3YW50IFNJRERRIGNsZWFyZWQgd2hpbGUgdGhlIFBIWSBp
cyBzdGlsbCBpbiByZXNldC4gKi8KPiArCWlmIChkYXRhLT5jZmctPnNpZGRxX2JlZm9yZV9yZXNl
dCkKPiArCQlzdW40aV91c2JfcGh5X2NsZWFyX2hjaV9waHlfY3RsKHBoeSk7Cj4gKwo+ICAJcmV0
ID0gcmVzZXRfY29udHJvbF9kZWFzc2VydChwaHktPnJlc2V0KTsKCltTZXZlcml0eTogTG93XQpE
b2VzIHN1bjRpX3VzYl9waHlfY2xlYXJfaGNpX3BoeV9jdGwoKSBuZWVkIGEgcmVhZGJhY2sgb2YK
UkVHX0hDSV9QSFlfQ1RMIGJlZm9yZSByZXNldF9jb250cm9sX2RlYXNzZXJ0KCk/CgpwaHktPnBt
dSBpcyBtYXBwZWQgd2l0aCBpb3JlbWFwKCksIHdoaWNoIHVzZXMgcG9zdGVkIERldmljZS1uR25S
RSB3cml0ZXMKb24gYXJtNjQsIHdoZXJlYXMgcmVzZXRfY29udHJvbF9kZWFzc2VydCgpIC0+IGNj
dV9yZXNldF9kZWFzc2VydCgpCndyaXRlcyB0byB0aGUgc2VwYXJhdGUgQ0NVIHBlcmlwaGVyYWwu
CgpXaXRob3V0IGEgcmVhZGJhY2sgb2YgcGh5LT5wbXUgKyBSRUdfSENJX1BIWV9DVEwgdG8gZmx1
c2ggdGhlIHBvc3RlZAp3cml0ZSwgdGhlIENDVSByZXNldCByZWxlYXNlIGlzIG5vdCBvcmRlcmVk
IGFmdGVyIGNsZWFyaW5nClBIWV9DVExfU0lERFEuICBJZiB0aGUgd3JpdGUgaXMgc3RpbGwgYnVm
ZmVyZWQgaW4gdGhlIGludGVyY29ubmVjdCwgdGhlClBIWSBjYW4gY29tZSBvdXQgb2YgcmVzZXQg
d2l0aCBTSUREUSBzdGlsbCBzZXQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA5MTA0MDI1Ljg0MjAxLTEtdmluaWNpdXMuZWR1
YXJkby5wZWRyb3NhQGdtYWlsLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0
CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
