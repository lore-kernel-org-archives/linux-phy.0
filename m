Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A953B606A336
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 12:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0NtFPEBH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmCQygIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FfM9r2EOm/Pe+0UjnW/rGKGdWQTTZFsN1d3UI5zfyPg=; b=0NtFPEBHx2pt2ibV8wsFXPI3yB
	XOqINh/jfFCHB2oOSpSfTlQzV2xH/aJk7V/yIepWVpt7kl3CSWWRRUdxlFQaiZuJGlVtL80ICCjLU
	7uZmDiJakveuMTik0GlvL5QxDmXdu41IgwKwcjiXG5b4D+Vf1uCbjMdjSprSMyGN5bgewM9/zoP1Z
	cM1aZORu4pV+ABNmy208Cf5SouePfXMX2gTdzVY1zDIk3u+vl4U58yiUmsX5lsCeTrjev4DvZMkyR
	4tnvc33v48rx6qRse6mqRF2l7hkLRjgytWaysDmxeW58yfe4dtAIUMh6qzJYphoN+ypXQ5PRJ7mUl
	4XZsw/QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLWn-0000000DHns-17wD;
	Wed, 23 Dec 2026 12:33:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLWm-0000000DHnO-04Gb;
	Wed, 23 Dec 2026 12:33:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3393361F49;
	Wed, 23 Dec 2026 12:33:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8C41F000DA;
	Wed, 23 Dec 2026 12:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029185;
	bh=2B1YGAc05Gkg4In0hlBRfJlYwFYTuyB7eQ8p6RzlzHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lmCQygItMPbiv/nZticO962vMKpsvKR2tEpWNkdw1ofE7PHwLUS7F9Cvibdnd7tut
	 6ObvtS+eDHZ53f8tMSIBdkMLp6CcjCiDV5OZUrPXkt6QYERr9oJC9R+D+tePrIjZ7y
	 NnApSqifXKdeAMcAsj7m6kAYDthZFP18tJuTyu8kqkaY436RO+uO57bF3S+JfFh9Ba
	 BGc5AZkIztzieKwMTtMin/oLMhZmzaZ2Vds5uAorXeC2cNaXp+5ojO/A7di9UtRuh+
	 tgYh56TKH0IAZjhNvaxmZxMzl1fBZmkV93sEwvSzFu+pIZWn/v3g2JpASVnex1wZ8W
	 GHUShLai5dhlA==
Date: Wed, 23 Dec 2026 18:02:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, 
	chunfeng.yun@mediatek.com, vkoul@kernel.org, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, jie.qiu@mediatek.com, junzhi.zhao@mediatek.com, 
	neil.armstrong@linaro.org, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH v2] phy: mediatek: hdmi: Fix potential stale PLL provider
 on unbind
Message-ID: <ayu_QHX37fvT1UW9@debian>
References: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMDk6MDY6MjJQTSArMDgwMCwgVGlhbiBYdWVjaGVuIHdy
b3RlOgo+IFRoZSBIRE1JIFBIWSByZWdpc3RlcnMgaXRzIFBMTCB3aXRoIGRldnJlcyBidXQgbGVh
dmVzIHRoZSBPRiBjbG9jawo+IHByb3ZpZGVyIHJlZ2lzdGVyZWQgb24gdW5iaW5kLiBQdWJsaXNo
IHRoZSBQTEwgaGFyZHdhcmUgdGhyb3VnaCBhCj4gbWFuYWdlZCBwcm92aWRlciBzbyBpdCBpcyB3
aXRoZHJhd24gYmVmb3JlIHRoZSBQTEwgaXMgdW5yZWdpc3RlcmVkLgo+IAo+IFRoaXMgaXNzdWUg
d2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMgYW5hbHlzaXMgdG9vbCB1bmRlciBkZXZlbG9wbWVudC4K
PiAKPiBGaXhlczogOGY4M2YyNjg5MWUxICgiZHJtL21lZGlhdGVrOiBBZGQgSERNSSBzdXBwb3J0
IikKPiBTaWduZWQtb2ZmLWJ5OiBUaWFuIFh1ZWNoZW4gPDIwMjMwMDQ2MDA2NEBtYWlsLnNkdS5l
ZHUuY24+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNh
ZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+Cv
jeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
