Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E205606A31F
	for <linux-phy@archiver.kernel.org>; Sun,  6 Dec 2026 04:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eubMzf3l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfdCDvAE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vg3CEYGL94celrcAeHMU6RvnlA9aQpIcVvr9wmK++GU=; b=eubMzf3liON4Vdh796uHdPxCgo
	YY0vNR7xXxur/K3Elup3KCY7uRCkG8wdqYuCBxJcrXnA9IkqavmW8/Rs11TPexgYsVMpwiTABWLfX
	Ymdi+KAUv5cDtuVqTYGzN2lYY/J7UEB2oNxc8M0lJXJUM5hHsfOeb1Zhdb88BhzEzHMtKSbbiTDck
	X3tnNBPQtvEi959t2a1BzECZWtPEM4GPmcWGMrezDoUsSo15gTDeJQQRHj1cB+Y3Q33Ssr2RWOkYG
	7yc9qyVaDQd5sPMKLPdVRAnPRujq4DtecqIsdlbtNhKU2J2uv2OmYj42U4o6zC0AcrvJdxWESyLaZ
	lLEbhkvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa4LG-00000003Efq-2nPm;
	Sun, 06 Dec 2026 04:59:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa4LE-00000003Efi-2F4e
	for linux-phy@lists.infradead.org;
	Sun, 06 Dec 2026 04:59:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF79F4362C;
	Sun,  6 Dec 2026 04:59:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8980A1F0093B;
	Sun,  6 Dec 2026 04:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533155;
	bh=ErNjJct+ltDXFX9goK2zxTD1CRYYAaMOLCtcExQ/mKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KfdCDvAE4qEcohOXG6wk364sDg4d+x7Kf1nQK4NO6XSLpt3JVSu3+0sS2LAGX5g3V
	 zRtqZfydWHxnz6QVTXDrTBEFluavtjW/qaxWPPtvHsK3QPlGdHNDswD9hQyZuGDQ0H
	 ecvUMb12bss3ru8atkrOqY09abee77SgXldTvZlDm09+ggtnLuHB39sMZrbAzwv0Ca
	 K+TpJXAmk7f77fC8Z24/AtPaaGCpBSQ2ysplbAWV7Jv14Uoo7ZoMCS0WROyouvV4DH
	 MUHpb89PQmxxC4O1j+xwzgH3iwAEKSKtYn4+hdnqg9upbqjVeHRNT8azG2q7UVI4X2
	 WU88X4q2TDfkQ==
Message-ID: <sashiko-outbox-252152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: Avoid polling just for ID pin without
 OTG mode
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261206043129.1383610-1-wens@kernel.org>
References: <20261206043129.1383610-1-wens@kernel.org>
Date: Sun, 06 Dec 2026 04:59:15 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBzdW40aS11c2I6IGRh
dGEgcmFjZSBvbiBkcl9tb2RlIGluIHN1bjRpX3VzYl9waHkwX3BvbGwoKQotLQoKY29tbWl0IDFm
NWJiZGNmNzA4ZTNhODYwNjdmZDMzZDdjZTE4ZDY4ZjNlNjE1Y2UKQXV0aG9yOiBDaGVuLVl1IFRz
YWkgPHdlbnNAa2VybmVsLm9yZz4KCnBoeTogc3VuNGktdXNiOiBBdm9pZCBwb2xsaW5nIGp1c3Qg
Zm9yIElEIHBpbiB3aXRob3V0IE9URyBtb2RlCgpUaGlzIGNvbW1pdCB1cGRhdGVzIHN1bjRpX3Vz
Yl9waHkwX3BvbGwoKSB0byBza2lwIHBvbGxpbmcgdGhlIElEIHBpbiBHUElPCndoZW4gZHJfbW9k
ZSBpcyBub3QgVVNCX0RSX01PREVfT1RHLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvYWxs
d2lubmVyL3BoeS1zdW40aS11c2IuYyBiL2RyaXZlcnMvcGh5L2FsbHdpbm5lci9waHktc3VuNGkt
dXNiLmMKPiBpbmRleCBlMmZiZjhjY2Y5OWUxLi5kMTM2ZTRjMGQ4YTNlIDEwMDY0NAo+IC0tLSBh
L2RyaXZlcnMvcGh5L2FsbHdpbm5lci9waHktc3VuNGktdXNiLmMKPiArKysgYi9kcml2ZXJzL3Bo
eS9hbGx3aW5uZXIvcGh5LXN1bjRpLXVzYi5jCj4gQEAgLTQ0MSw4ICs0NDEsMTEgQEAgc3RhdGlj
IGJvb2wgc3VuNGlfdXNiX3BoeTBfaGF2ZV92YnVzX2RldChzdHJ1Y3Qgc3VuNGlfdXNiX3BoeV9k
YXRhICpkYXRhKQo+ICAKPiAgc3RhdGljIGJvb2wgc3VuNGlfdXNiX3BoeTBfcG9sbChzdHJ1Y3Qg
c3VuNGlfdXNiX3BoeV9kYXRhICpkYXRhKQo+ICB7Cj4gLQlpZiAoKGRhdGEtPmlkX2RldF9ncGlv
ICYmIGRhdGEtPmlkX2RldF9pcnEgPD0gMCkgfHwKPiAtCSAgICAoZGF0YS0+dmJ1c19kZXRfZ3Bp
byAmJiBkYXRhLT52YnVzX2RldF9pcnEgPD0gMCkpCj4gKwlpZiAoZGF0YS0+ZHJfbW9kZSA9PSBV
U0JfRFJfTU9ERV9PVEcgJiYKPiArCSAgICBkYXRhLT5pZF9kZXRfZ3BpbyAmJiBkYXRhLT5pZF9k
ZXRfaXJxIDw9IDApCj4gKwkJcmV0dXJuIHRydWU7CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoaXMg
cmVhZCBvZiBkYXRhLT5kcl9tb2RlIHJhY2Ugd2l0aCBzdW40aV91c2JfcGh5X3NldF9tb2RlKCk/
CgpzdW40aV91c2JfcGh5MF9pZF92YnVzX2RldF9zY2FuKCkgY2FsbHMgc3VuNGlfdXNiX3BoeTBf
cG9sbCgpIGFmdGVyCnJlbGVhc2luZyBwaHkwLT5tdXRleCwgd2hpbGUgc3dpdGNoaW5nIHRoZSBN
VVNCIHN5c2ZzIG1vZGUgYXR0cmlidXRlCnVwZGF0ZXMgZGF0YS0+ZHJfbW9kZSB1bmRlciBwaHkw
LT5tdXRleCBvbiBhbm90aGVyIHdvcmtxdWV1ZToKCkNQVTAgKHN5c3RlbV9wZXJjcHVfd3EpICAg
ICAgICAgICBDUFUxIChzeXN0ZW1fd3EpCnN1bjRpX3VzYl9waHkwX2lkX3ZidXNfZGV0X3NjYW4o
KQogIG11dGV4X3VubG9jaygmcGh5MC0+bXV0ZXgpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBzdW54aV9tdXNiX3dvcmsoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBwaHlfc2V0X21vZGUoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IG11dGV4X2xvY2soJnBoeTAtPm11dGV4KQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHN1bjRpX3VzYl9waHlfc2V0X21vZGUoKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgZGF0YS0+ZHJfbW9kZSA9IG5ld19tb2RlCiAgc3VuNGlfdXNiX3BoeTBf
cG9sbCgpCiAgICBpZiAoZGF0YS0+ZHJfbW9kZSA9PSAuLi4pICAgICA8LS0gZGF0YSByYWNlCgpO
ZWl0aGVyIHNpZGUgdXNlcyBSRUFEX09OQ0UoKS9XUklURV9PTkNFKCkgb3IgYSBzaGFyZWQgbG9j
aywgc28gdGhpcwp0cmlnZ2VycyBhIEtDU0FOIGRhdGEtcmFjZSByZXBvcnQuICBQb2xsaW5nIGNh
bm5vdCBiZSBwZXJtYW5lbnRseSBsb3N0CmJlY2F1c2Ugc3VuNGlfdXNiX3BoeV9zZXRfbW9kZSgp
IHJlcXVldWVzIGRhdGEtPmRldGVjdCwgc28gYXQgd29yc3QgdGhpcwpjYXVzZXMgb25lIGV4dHJh
IHBvbGwgaXRlcmF0aW9uLgoKVXNpbmcgUkVBRF9PTkNFKCkvV1JJVEVfT05DRSgpIGZvciBkYXRh
LT5kcl9tb2RlLCBvciBldmFsdWF0aW5nCnN1bjRpX3VzYl9waHkwX3BvbGwoKSB3aGlsZSBob2xk
aW5nIHBoeTAtPm11dGV4LCB3b3VsZCBhdm9pZCB0aGUgcmFjZS4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDYwNDMxMjkuMTM4
MzYxMC0xLXdlbnNAa2VybmVsLm9yZz9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0
CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
