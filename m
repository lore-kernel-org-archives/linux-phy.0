Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AC2606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OBI5TL6r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+eWYsz4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=23O8aPK5uUHUOG25nIXHMPEjTl6rqeX4EU9txWCyIXY=; b=OBI5TL6rjQJNamE8sBfo/P10o7
	vIof2mUVD0zFP67UkDgDg/YtbCGRoJzf/W4Dqvl037fCuBEApsLky54RAYNzJTIyLmKTE/LExxyZE
	Olm2l1rdj179S7UJc9R2AUxE1mq7kNI//n2vp7rCpgaNot3NzIslzGIR2cBFI1y9wazlJgxxCtUdw
	L5QjGp9E3Yb7j5vpFYmav6s2mUQSj7UT9Zlptr0lEmYq+H1LJAetYixk5keE63e18ZhE0P1xhpoI9
	Gos9dP9KUm7BQueSL+HEQF56TBvFJoQU+VE8pKH2YcT8oj1en6q00YOPnK0G/DLa5WQu3cwHbjMdJ
	uSc4P8xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK9O-0000000GYJp-2ceW;
	Fri, 04 Dec 2026 03:39:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK9M-0000000GYJI-2VSU
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:39:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4B6F62334;
	Fri,  4 Dec 2026 03:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CBB61F000C2;
	Fri,  4 Dec 2026 03:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355595;
	bh=PwHs7Wccae0fimfnpOou7qVpy9i4YRqzq/KHSExNrNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V+eWYsz4AHff1zC29rsJNp4FoIsTRxUpfadkO908Ua89hJ3jsmQUeRosQ07ySrBnY
	 ZEHrKy72akQqwjlUyX72AIs8zNbKNhrduqplASscr5J5Y3o97RTJRdCjZv1B+9+f5l
	 K00oukw/de3bd1GuqqpL/MijVX+Wi+jBS+Z0hp6asFUWhSGl8/Q/K+9VEIwMDkaayS
	 mSHAJ6vzv/TRQdvAob1dWKJYlOcIsFCUIEnjU9vXw6jSOJWdnCQyYGKEn/CcH0J1Jd
	 O7+pMQSPG3XNo69cypxXmdNyzDRohnAfCzUTmGx99Tnxq/TQtYEJ1JmO2iFYE427LX
	 6WUZR354jld/Q==
Message-ID: <sashiko-outbox-249064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
Date: Fri, 04 Dec 2026 03:39:54 +0000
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiByb2NrY2hpcC1z
YW1zdW5nLWRjcGh5OiBtaXNzaW5nIHNsZWVwIFBNIG9wcyBza2lwcwogIHJlc3VtZSBibG9jayBz
ZXR1cAotLQoKY29tbWl0IDQxNzlkYTdhOWU2NWUwMTE2MzI0MDhmYjhkNTU1MzQ0OTZlODliNGEK
QXV0aG9yOiBKYXNvbiBZYW5nIDxqYXNvbjk4MTY2QGdtYWlsLmNvbT4KCnBoeTogcm9ja2NoaXAt
c2Ftc3VuZy1kY3BoeTogTW92ZSBibG9jay1sZXZlbCBzZXR1cCB0byBydW50aW1lIHJlc3VtZQoK
VGhpcyBjb21taXQgbW92ZXMgdGhlIEFQQiByZXNldCBwdWxzZSBhbmQgQklBUyBibG9jayBzZXR1
cCBvdXQgb2YgdGhlCkQtUEhZIHBvd2VyLW9uIHBhdGggaW50byBzYW1zdW5nX21pcGlfZGNwaHlf
cnVudGltZV9yZXN1bWUoKSBzbyB0aGV5IGFyZQpwZXJmb3JtZWQgb25jZSBhdCB0aGUgYmxvY2sg
bGV2ZWwuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAt
c2Ftc3VuZy1kY3BoeS5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1
bmctZGNwaHkuYwo+IGluZGV4IDdhMDA5ZDg3YTY2NTYuLmQ2YWNjM2UyZDQ0ODYgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNhbXN1bmctZGNwaHkuYwo+
ICsrKyBiL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWRjcGh5LmMK
ClsgLi4uIF0KCj4gQEAgLTE2NjcsNiArMTY2MiwxMiBAQCBzdGF0aWMgX19tYXliZV91bnVzZWQg
aW50IHNhbXN1bmdfbWlwaV9kY3BoeV9ydW50aW1lX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYp
Cj4gIAkJcmV0dXJuIHJldDsKPiAgCX0KPiAgCj4gKwlyZXNldF9jb250cm9sX2Fzc2VydChzYW1z
dW5nLT5hcGJfcnN0KTsKPiArCXVkZWxheSgxKTsKPiArCXJlc2V0X2NvbnRyb2xfZGVhc3NlcnQo
c2Ftc3VuZy0+YXBiX3JzdCk7Cj4gKwo+ICsJc2Ftc3VuZ19taXBpX2RjcGh5X2JpYXNfYmxvY2tf
ZW5hYmxlKHNhbXN1bmcpOwo+ICsKPiAgCXJldHVybiAwOwo+ICB9CgpbU2V2ZXJpdHk6IE1lZGl1
bV0KQ2FuIG1vdmluZyBhcGJfcnN0IGFuZCBzYW1zdW5nX21pcGlfZGNwaHlfYmlhc19ibG9ja19l
bmFibGUoKSBpbnRvCnNhbXN1bmdfbWlwaV9kY3BoeV9ydW50aW1lX3Jlc3VtZSgpIHNraXAgYmxv
Y2sgc2V0dXAgYWNyb3NzIHN5c3RlbQpzdXNwZW5kIGFuZCByZXN1bWU/CgpzYW1zdW5nX21pcGlf
ZGNwaHlfcG1fb3BzIGhhcyBubyBzeXN0ZW0gc2xlZXAgY2FsbGJhY2tzLiAgQmVjYXVzZQpkZXZp
Y2VfcHJlcGFyZSgpIGhvbGRzIGEgcnVudGltZSBQTSByZWZlcmVuY2UgdW50aWwgZGV2aWNlX2Nv
bXBsZXRlKCksCmFuIGFjdGl2ZSBEU0kyIGRpc3BsYXkga2VlcHMgdGhlIFBIWSBydW50aW1lLWFj
dGl2ZSBhY3Jvc3Mgc3lzdGVtIHNsZWVwCmFuZCBzYW1zdW5nX21pcGlfZGNwaHlfcnVudGltZV9y
ZXN1bWUoKSBuZXZlciBydW5zLgoKSWYgdGhlIGJsb2NrIGxvc2VzIHBvd2VyIG9yIGlzIHJlc2V0
IGR1cmluZyBzeXN0ZW0gc2xlZXAgb3IgaGliZXJuYXRpb24KcmVzdG9yZSwgYXBiX3JzdCBhbmQg
dGhlIGJpYXMgcmVnaXN0ZXJzIGFyZSBub3QgcmUtcHJvZ3JhbW1lZCBiZWZvcmUKcGh5X3Bvd2Vy
X29uKCksIGxlYXZpbmcgdGhlIGRpc3BsYXkgdW5hYmxlIHRvIHJlY292ZXIgb24gcmVzdW1lLgoK
QWRkaW5nIGxhdGUgc3lzdGVtIHNsZWVwIGNhbGxiYWNrcyB1c2luZyBwbV9ydW50aW1lX2ZvcmNl
X3N1c3BlbmQoKSBhbmQKcG1fcnVudGltZV9mb3JjZV9yZXN1bWUoKSB3b3VsZCBlbnN1cmUgdGhl
IHJ1bnRpbWUgUE0gY2FsbGJhY2tzIHJ1bgphY3Jvc3Mgc3lzdGVtIHNsZWVwIGFyb3VuZCB0aGUg
Y29uc3VtZXIncyBzdXNwZW5kIGFuZCByZXN1bWUgcGF0aHMuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA0LWRjcGh5LXJ4LXYx
LXY5LTAtZmFkMWNmZTdmNTM2QGdtYWlsLmNvbT9wYXJ0PTUKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
