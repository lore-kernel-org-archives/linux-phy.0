Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CACD606A32A
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 12:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=unlO8Y39;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fampjbRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=opyOujhzYL0oXXWO/zcYAmYabxi07ws6KxMGUG48L2Q=; b=unlO8Y39HFqFhiG6L8vn55RPqC
	rKu+HIqrCwxZdJEP1nCViNMMF6HVWyjnKIg/FNx0rDAzfTDdin+cIfLB0mNqT8hmLPVz9V5BxYQ6X
	pYMSudFRVxvCAJpi0TuJ6zyuVev/vWStqTkL7PLv/ZKck+3as/IPRlVsYqpeBqGL1d1BND5Prh8rG
	VCQH7xNhLyHVCMO5+++Kt7zq3k3bBSVPQYEOIh8lctR5LATyLuFHOgX0g0MTeceRURaGC9Uhu5qZE
	aOVRXSm0sOgl6VZ0/9nH8Vm+iae99tGbPxO3DZ/qblgpgRlX59sVGJQjJ7aAlqS5H60A+wb24F6pv
	23xQlJRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe9K-00000001zO5-3DTd;
	Sun, 29 Nov 2026 12:36:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe9J-00000001zNz-3C4z
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 12:36:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27DDE61151;
	Sun, 29 Nov 2026 12:36:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657E51F00896;
	Sun, 29 Nov 2026 12:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955816;
	bh=LW61AxDTK2cTe5Z+IEjw+bBFtfw6zuNPDbJgfFgYiUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fampjbRmvUlUjyk+YKk5BShz/SvrS29QT57fcUPbpD51gVh3T6BXIOylliM7KULN5
	 zp7gOg+uwTInQmzSK7WWKR3JY3SkMzwR74sqELMq3ce5HjYIaKjP3tc7CTg/bYczKK
	 r7SoE6uhpaniVVzP7OH9YUn1HJpsCSk9g5Pu4pjr6vxINBQtPl5XnlYNFVNKB6cBaO
	 fgeD1CXDFkkDZ8TZlvnQEdznekmjWKQyZwY1IkkCtnsObP5ONwm7K/DD4p1wGWXpQK
	 1XPfbEliQavdDTodSPbTHykZgtKTq+tzSkn727HJlre/Tt4IzdfRAG8t5z5O13CwnF
	 Opzl+EufUY/lQ==
Message-ID: <sashiko-outbox-239590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
Date: Sun, 29 Nov 2026 12:36:55 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXk6IHNwYWNlbWl0OiBpbnRlcnJ1cHRzIG9yZGVyZWQgYmVmb3JlIGNsb2NrcwogIGluIEszIERQ
VQotLQoKY29tbWl0IDFkMWEwNzIyM2IzYzgzMzRhMzYyMmNkMmQzODU4NWYyNmJhOTIyM2QKQXV0
aG9yOiBDb2R5IEthbmcgPGNvZHlrYW5nQHZzaXQuYWk+CgpkdC1iaW5kaW5nczogZGlzcGxheTog
c3BhY2VtaXQ6IGFkZCBLMyBTYXR1cm4gRFBVIGNvbnRyb2xsZXIKClRoaXMgY29tbWl0IGFkZHMg
dGhlIERldmljZSBUcmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgU2F0dXJuIGRpc3BsYXkKcHJv
Y2Vzc2luZyB1bml0IG9uIHRoZSBTcGFjZW1pVCBLMyBTb0MuCgo+IGRpZmYgLS1naXQgYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9zcGFjZW1pdC9zcGFjZW1pdCxr
My1zYXR1cm4tZHB1LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlz
cGxheS9zcGFjZW1pdC9zcGFjZW1pdCxrMy1zYXR1cm4tZHB1LnlhbWwKPiBuZXcgZmlsZSBtb2Rl
IDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjk3ZWE5ZGE0YjY4ZTQKPiAtLS0gL2Rldi9u
dWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvc3Bh
Y2VtaXQvc3BhY2VtaXQsazMtc2F0dXJuLWRwdS55YW1sCj4gQEAgLTAsMCArMSwxMzIgQEAKWyAu
Li4gXQo+ICtwcm9wZXJ0aWVzOgo+ICsgIGNvbXBhdGlibGU6Cj4gKyAgICBjb25zdDogc3BhY2Vt
aXQsazMtc2F0dXJuLWRwdQo+ICsKPiArICByZWc6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsKPiAr
ICBpbnRlcnJ1cHRzOgo+ICsgICAgaXRlbXM6Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246IE9ubGlu
ZSAobGl2ZSBkaXNwbGF5KSBjb21wb3NlIHBhdGguCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IE9m
ZmxpbmUgKHdyaXRlYmFjaykgY29tcG9zZSBwYXRoLgo+ICsKPiArICBpbnRlcnJ1cHQtbmFtZXM6
Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBjb25zdDogb25saW5lCj4gKyAgICAgIC0gY29uc3Q6
IG9mZmxpbmUKPiArCj4gKyAgY2xvY2tzOgo+ICsgICAgaXRlbXM6Cj4gKyAgICAgIC0gZGVzY3Jp
cHRpb246IFBpeGVsIGNsb2NrLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBNZW1vcnkgY2xvY2sg
Zm9yIHRoZSBjb21wb3NlIHBpcGVsaW5lLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBBWEkgYnVz
IGNsb2NrLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBEU0kgZXNjYXBlIGNsb2NrLgo+ICsgICAg
ICAtIGRlc2NyaXB0aW9uOiBEU0MgY2xvY2suCj4gKwo+ICsgIGNsb2NrLW5hbWVzOgo+ICsgICAg
aXRlbXM6Cj4gKyAgICAgIC0gY29uc3Q6IHB4Y2xrCj4gKyAgICAgIC0gY29uc3Q6IG1jbGsKPiAr
ICAgICAgLSBjb25zdDogYWNsawo+ICsgICAgICAtIGNvbnN0OiBlc2NjbGsKPiArICAgICAgLSBj
b25zdDogZHNjY2xrClsgLi4uIF0KPiArcmVxdWlyZWQ6Cj4gKyAgLSBjb21wYXRpYmxlCj4gKyAg
LSByZWcKPiArICAtIGludGVycnVwdHMKPiArICAtIGludGVycnVwdC1uYW1lcwo+ICsgIC0gY2xv
Y2tzCj4gKyAgLSBjbG9jay1uYW1lcwo+ICsgIC0gcmVzZXRzCj4gKyAgLSByZXNldC1uYW1lcwo+
ICsgIC0gcG9ydHMKPiArCj4gK2FkZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZQo+ICsKPiArZXhh
bXBsZXM6Cj4gKyAgLSB8Cj4gKyAgICAjaW5jbHVkZSA8ZHQtYmluZGluZ3MvY2xvY2svc3BhY2Vt
aXQsazMtY2xvY2tzLmg+Cj4gKyAgICAjaW5jbHVkZSA8ZHQtYmluZGluZ3MvcmVzZXQvc3BhY2Vt
aXQsazMtcmVzZXRzLmg+Cj4gKyAgICAjaW5jbHVkZSA8ZHQtYmluZGluZ3MvaW50ZXJydXB0LWNv
bnRyb2xsZXIvaXJxLmg+Cj4gKwo+ICsgICAgc29jIHsKPiArICAgICAgICAjYWRkcmVzcy1jZWxs
cyA9IDwyPjsKPiArICAgICAgICAjc2l6ZS1jZWxscyA9IDwyPjsKPiArCj4gKyAgICAgICAgZHB1
QGMwMzQwMDAwIHsKPiArICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMy1zYXR1
cm4tZHB1IjsKPiArICAgICAgICAgICAgcmVnID0gPDB4MCAweGMwMzQwMDAwIDB4MCAweDU0MDAw
PjsKPiArICAgICAgICAgICAgaW50ZXJydXB0cyA9IDw5MCBJUlFfVFlQRV9MRVZFTF9ISUdIPiwK
PiArICAgICAgICAgICAgICAgICAgICAgICAgIDw4OSBJUlFfVFlQRV9MRVZFTF9ISUdIPjsKPiAr
ICAgICAgICAgICAgaW50ZXJydXB0LW5hbWVzID0gIm9ubGluZSIsICJvZmZsaW5lIjsKPiArICAg
ICAgICAgICAgY2xvY2tzID0gPCZzeXNjb25fYXBtdSBDTEtfQVBNVV9MQ0RfUFhDTEs+LAo+ICsg
ICAgICAgICAgICAgICAgICAgICA8JnN5c2Nvbl9hcG11IENMS19BUE1VX0xDRF9NQ0xLPiwKPiAr
ICAgICAgICAgICAgICAgICAgICAgPCZzeXNjb25fYXBtdSBDTEtfQVBNVV9EUFVfQUNMSz4sCj4g
KyAgICAgICAgICAgICAgICAgICAgIDwmc3lzY29uX2FwbXUgQ0xLX0FQTVVfRFNJX0VTQz4sCj4g
KyAgICAgICAgICAgICAgICAgICAgIDwmc3lzY29uX2FwbXUgQ0xLX0FQTVVfTENEX0RTQz47Cj4g
KyAgICAgICAgICAgIGNsb2NrLW5hbWVzID0gInB4Y2xrIiwgIm1jbGsiLCAiYWNsayIsICJlc2Nj
bGsiLCAiZHNjY2xrIjsKCltTZXZlcml0eTogTG93XQpUaGlzIGlzbid0IGEgYnVnLCBidXQgY2xv
Y2tzIGFuZCBjbG9jay1uYW1lcyBhcmUgbm9ybWFsbHkgbGlzdGVkIGJlZm9yZQppbnRlcnJ1cHRz
IGFuZCBpbnRlcnJ1cHQtbmFtZXMgaW4gdGhlIHByb3BlcnRpZXMsIHJlcXVpcmVkLCBhbmQgZXhh
bXBsZXMKc2VjdGlvbnMgdG8gbWF0Y2ggdGhlIGNhbm9uaWNhbCBwcm9wZXJ0eSBvcmRlciBhY3Jv
c3MgRFQgYmluZGluZ3MuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtv
LmRldi8jL3BhdGNoc2V0LzIwMjYxMTI5LWszLWRpc3BsYXktdjQtMC1jZTZjZjc5ODgyMDJAZ21h
aWwuY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
