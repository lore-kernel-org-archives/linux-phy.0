Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E168606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXX37AsY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGMHOl6/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vLR1HdJmhEKxDUaN6lqIcSzGbjB5uT7Rid7TWvk8fRQ=; b=WXX37AsY5TYrQ9UawTv19p1QNJ
	rDFiaBgq0Bkqu7pOxmNSsMKw+oADAPV82s+Ce6NE+oU4PGp+OjMTrvkaSp4EyczesEbChBoecIjjO
	+1JId8FhV6GAp5QZCRubMS4GISvEUFWssV0kVvQE7MR8dsErgGUu5r9qN+CK6btj/tGrDkRm51jZg
	zZyk2z22hyaAyKauun9gpJxlMXvpK9RuJMHq55pfBQl6Ax7Qu5q3s93xiMFuU2VF4C3zBeZW4ezfA
	TtT/uCs5rzaw2pzVGQReRedyZbSyr0MgxVCeR+AF89ZWiXDbunvcweag3icnVU2Nca3U64Pm37wRB
	pOimb1mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVFY-000000022ka-34OF;
	Fri, 18 Dec 2026 10:31:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVFX-000000022kB-0xGt
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:31:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE0A142DD3;
	Fri, 18 Dec 2026 10:31:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7C71F000D9;
	Fri, 18 Dec 2026 10:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589902;
	bh=GzXsXxBn7P03nJl625gTARNXuN6kulknln00cPzDun0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oGMHOl6/3klHhPw039/vche5ZJKiGoo0ubbVgyxdW5mVv1+kYAilALk7w1rxJT1NN
	 HXlCss/A2AmsNHsW9Un6ba7qIrcegw0bDtKdU+KtRnvx5jBkiQV29RqyPxbgAKGM7W
	 rAdj9cvwiqneXHWbY1Z7zWdcszNshBZj4/RAol/QAx+gswsXE9lNZsG4oeqyn6gq9t
	 /UVzwv0hNhanbhWD3DdS6WM6xPgFf886iQoRu5QFimESaBq39/A0KGGiVXBMLZTigv
	 dTtIms1cNRzaSCAwTUseDXkvtM75PHW+ZH8Z0EKaty08ywPncsRRfv5ggvB5VKvew8
	 u+vHXPxlxH6SA==
Message-ID: <sashiko-outbox-277324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-1-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
 <20261218-gs101-usb-phy-orientation-v4-1-21a630cee35f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:31:42 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBleHlub3M1LXVz
YmRyZDogbWlzc2luZyBQSVBFIG92ZXJyaWRlIG9uIGdzMTAxIFBJUEUzCiAgcmUtaW5pdAotLQoK
Y29tbWl0IDFiY2VmZDViMzFhZTEwYTU0OGI2MDU3ZDI0YzlhNDdkODhkODRhOGMKQXV0aG9yOiBB
bmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgoKcGh5OiBleHlub3M1LXVz
YmRyZDogZ3MxMDE6IHJlLWluaXQgUElQRTMgb24gb3JpZW50YXRpb24gY2hhbmdlCgpUaGlzIGNv
bW1pdCB0cmFja3MgdGhlIGdzMTAxIFBJUEUzIHBoeSBpbml0aWFsaXphdGlvbiBzdGF0ZSBhbmQg
bG9ja2VkCm9yaWVudGF0aW9uLCBhbmQgcmUtcnVucyBQSVBFMyBpbml0aWFsaXphdGlvbiBmcm9t
IHRoZSBUeXBlLUMgb3JpZW50YXRpb24Kc3dpdGNoIGNhbGxiYWNrIHdoZW4gdGhlIHJlcXVlc3Rl
ZCBvcmllbnRhdGlvbiBkaWZmZXJzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvc2Ftc3Vu
Zy9waHktZXh5bm9zNS11c2JkcmQuYyBiL2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUt
dXNiZHJkLmMKPiBpbmRleCAyMTg2Yjc0NWQ1OGYxLi43MTkwMDUzMGE3ODVmIDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKPiArKysgYi9kcml2
ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jCgpbIC4uLiBdCgo+IEBAIC0xODgw
LDggKzE5MDcsNDUgQEAgc3RhdGljIGludCBleHlub3M1X3VzYmRyZF9vcmllbl9zd19zZXQoc3Ry
dWN0IHR5cGVjX3N3aXRjaF9kZXYgKnN3LAoKWyAuLi4gXQoKPiArCQlpZiAocmVpbml0X3BpcGUz
KSB7Cj4gKwkJCWNvbnN0IHN0cnVjdCBleHlub3M1X3VzYmRyZF9waHlfY29uZmlnICpjZmcgPQo+
ICsJCQkJcGh5X2RyZC0+cGh5c1tFWFlOT1M1X0RSRFBIWV9QSVBFM10ucGh5X2NmZzsKPiArCj4g
KwkJCXJldCA9IGNmZy0+cGh5X2luaXQocGh5X2RyZCk7Cj4gKwkJCWlmIChyZXQpCj4gKwkJCQlk
ZXZfd2FybihwaHlfZHJkLT5kZXYsCj4gKwkJCQkJICJGYWlsZWQgdG8gcmVjb25maWd1cmUgU1Mg
bGFuZXM6ICVkXG4iLAo+ICsJCQkJCSByZXQpOwo+ICsJCX0KCltTZXZlcml0eTogTWVkaXVtXQpT
aG91bGQgZXh5bm9zNV91c2JkcmRfdXNiX3YzcDFfcGlwZV9vdmVycmlkZSgpIGJlIGNhbGxlZCBi
ZWZvcmUKY2ZnLT5waHlfaW5pdChwaHlfZHJkKSBoZXJlPwoKRHVyaW5nIG5vcm1hbCBpbml0aWFs
aXphdGlvbiwgZXh5bm9zODUwX3VzYmRyZF91dG1pX2luaXQoKSBjYWxscwpleHlub3M1X3VzYmRy
ZF91c2JfdjNwMV9waXBlX292ZXJyaWRlKCkgdG8gc2V0IExJTktDVFJMX0ZPUkNFX1BJUEVfRU4g
c28gdGhlCkRXQzMgUElQRTMgaW50ZXJmYWNlIGlzIGlzb2xhdGVkIHdoaWxlCmV4eW5vczVfdXNi
ZHJkX3VzYmRwX2cyX3Y0X2N0cmxfcG1hX3JlYWR5KCkgcG93ZXJzIG9mZiBhbmQgcmVzZXRzIHRo
ZSBQTUEuCgpXaGVuIGV4eW5vczVfdXNiZHJkX29yaWVuX3N3X3NldCgpIHJlLWluaXRpYWxpemVz
IGFuIGFscmVhZHkgYWN0aXZlIFBJUEUzIHBoeQpkaXJlY3RseSwgTElOS0NUUkxfRk9SQ0VfUElQ
RV9FTiBpcyAwLCBzbyB0aGUgUE1BIGlzIHBvd2VyZWQgb2ZmIGFuZCByZXNldAp3aGlsZSBzdGls
bCBjb25uZWN0ZWQgdG8gdGhlIGxpdmUgRFdDMyBsaW5rLiAgVGhpcyBjYW4gY2F1c2UgUElQRTMg
bGluawpnbGl0Y2hlcywgZmFpbGVkIFN1cGVyU3BlZWQgdHJhaW5pbmcsIG9yIGNvbnRyb2xsZXIg
c3RhbGxzLgoKQWxzbywgaWYgY2ZnLT5waHlfaW5pdCgpIGZhaWxzIHRvIGxvY2sgUExMIG9yIENE
UiBhbmQgdGhpcyBmdW5jdGlvbiBjb250aW51ZXMKdG8gc2lnbmFsIFZCVVMgdmFsaWQgZm9yIGhp
Z2gtc3BlZWQgZmFsbGJhY2ssIHRoZSB1bmxvY2tlZCBQTUEgaXMgbGVmdApjb25uZWN0ZWQgaW5z
dGVhZCBvZiBiZWluZyBwbGFjZWQgYmFjayBpbnRvIFBJUEUgb3ZlcnJpZGUgYW5kIGxvdy1wb3dl
ciBtb2RlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIxOC1nczEwMS11c2ItcGh5LW9yaWVudGF0aW9uLXY0LTAtMjFhNjMwY2Vl
MzVmQGxpbmFyby5vcmc/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
