Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16DC606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 11:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YQebPC/A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQt5lKdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZPvqkD3Ee/WPb89qf8xAHu+2DH8eIZZoznc8T3IB+s4=; b=YQebPC/AnsjTUfG2ygBLoEX4e6
	TtGfELvStgyUb1fvzwzM9eRSN/Tdnr7EXf30vVTnupCRPfO6pcnZDzRSjm+Iv1VmVAlW0XIfcl1M4
	3db3Lc0oA9DolcTG/u7t+cPJUNZjXoR3qrtp+siRAwOLyx022iQQe7xR0K7ujI9bEE3+KVh52syht
	WoObL8WUWExuhUiK7oU5a4kfgCzldrqtR5oJLacnKF2tcgDM7VIJYrVI4dlaK46ym0Ky0NTgHMA9u
	4l2AwWCwV+//D6K48VGczMpxE4SXt2hOV53PHxIjQzXCAWktseo4J7ZHsSoEeGfplBKYMpKugHuty
	xIFBFh8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghFd-0000000F0hi-2DQE;
	Thu, 24 Dec 2026 11:44:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghFc-0000000F0hc-3Vmq
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 11:44:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D2D6601F1;
	Thu, 24 Dec 2026 11:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF7C1F000D9;
	Thu, 24 Dec 2026 11:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112691;
	bh=FUYNoQ+JqAvbhN5eDz9+WqTTE5tr3JNM7YHtp5CszTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQt5lKdhzqkA4ivZeTsYAu+Q4YIUI+yfh6RlSJ4SfDbhegtb/w7qcWqDA9UHmKDX4
	 RBuT1bbof6isq+B7VPxjt/X4051pEqfW6HB8BVarZdnPDi2axS+7pLjjMBkkVGJrqm
	 IiMRLtc0y15//0RM9YFa5Jn1F9aihRDd1+slcLiIdpS3sIk8OwCve0MjZNMOcRBp62
	 G+lreVBbngz9g7h8a9UeSvwiExsoTVC3tDtJnfDV3XAEBji6D6jHk1VQ0CkkWonLzN
	 gB8gj0JsX+zsbnDJWcd5WX98gSm/wPKlVGITuZu6zcEEnlCu7h7BY+x5aTGAletCTZ
	 TX704urQcLBlQ==
Message-ID: <sashiko-outbox-287253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] usb: musb: sunxi: Assert reset before
 deasserting on init
To: "Bobek Brzeczyszczykiewicz" <admin@roadbobek.com>
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-usb-sunxi-reset-fix-v4-1-efb9ae349374@roadbobek.com>
References: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
 <20261224-usb-sunxi-reset-fix-v4-1-efb9ae349374@roadbobek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 11:44:51 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdXNiOiBtdXNiOiBzdW54aTog
dXNlIGZzbGVlcCgpIGluc3RlYWQgb2YgdXNsZWVwX3JhbmdlKCkgaW4KICBzdW54aV9tdXNiX2lu
aXQoKQotLQoKY29tbWl0IGNmMTM5ZTQxOTFhYzk5MzQ4MTVhNDYxY2U5ODNkMjYwNzA0MjUyNjYK
QXV0aG9yOiBCb2JlayBCcnplY3p5c3pjenlraWV3aWN6IDxhZG1pbkByb2FkYm9iZWsuY29tPgoK
dXNiOiBtdXNiOiBzdW54aTogQXNzZXJ0IHJlc2V0IGJlZm9yZSBkZWFzc2VydGluZyBvbiBpbml0
CgpUaGlzIGNvbW1pdCBhc3NlcnRzIHRoZSBjb250cm9sbGVyIHJlc2V0IGxpbmUgYnJpZWZseSBi
ZWZvcmUgZGVhc3NlcnRpbmcKaXQgaW4gc3VueGlfbXVzYl9pbml0KCkgd2hlbiBTVU5YSV9NVVNC
X0ZMX0hBU19SRVNFVCBpcyBzZXQsIGNsZWFyaW5nCmFueSBzdGFsZSBNVVNCIHN0YXRlIGxlZnQg
YnkgYSBib290bG9hZGVyLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvbXVzYi9zdW54aS5j
IGIvZHJpdmVycy91c2IvbXVzYi9zdW54aS5jCj4gaW5kZXggYTE3YjFjMTUwNjI2Yi4uZWE4ZjNl
ZTlmYTUwOCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3VzYi9tdXNiL3N1bnhpLmMKPiArKysgYi9k
cml2ZXJzL3VzYi9tdXNiL3N1bnhpLmMKClsgLi4uIF0KCj4gQEAgLTIzOSw2ICsyNDAsMTAgQEAg
c3RhdGljIGludCBzdW54aV9tdXNiX2luaXQoc3RydWN0IG11c2IgKm11c2IpCj4gIAkJZ290byBl
cnJvcl9zcmFtX3JlbGVhc2U7Cj4gIAo+ICAJaWYgKHRlc3RfYml0KFNVTlhJX01VU0JfRkxfSEFT
X1JFU0VULCAmZ2x1ZS0+ZmxhZ3MpKSB7Cj4gKwkJcmV0ID0gcmVzZXRfY29udHJvbF9hc3NlcnQo
Z2x1ZS0+cnN0KTsKPiArCQlpZiAocmV0KQo+ICsJCQlnb3RvIGVycm9yX2Nsa19kaXNhYmxlOwo+
ICsJCXVzbGVlcF9yYW5nZSgxMCwgMjApOwoKW1NldmVyaXR5OiBMb3ddCkFzIHJlcG9ydGVkIGJ5
IEdyZWcgS3JvYWgtSGFydG1hbiBvbiB2MiBbMV0sIHNob3VsZCB0aGlzIHVzZSBmc2xlZXAoMTAp
Cmluc3RlYWQgb2YgdXNsZWVwX3JhbmdlKDEwLCAyMCk/ICBGb3IgZGVsYXlzIG9mIDEwIG1pY3Jv
c2Vjb25kcyBvciBsZXNzLApmc2xlZXAoKSB1c2VzIHVkZWxheSgpIGFuZCBhdm9pZHMgdGhlIGhy
dGltZXIgc2V0dXAgb3ZlcmhlYWQgb2YKdXNsZWVwX3JhbmdlKCkuCgpbMV0gaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvci8yMDI2MTIwMzU4LWRvb3JiZWxsLWlzb2xhdGlvbi05MWM4QGdyZWdraAoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIyNC11c2Itc3VueGktcmVzZXQtZml4LXY0LTAtZWZiOWFlMzQ5Mzc0QHJvYWRib2Jlay5j
b20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1waHkK
