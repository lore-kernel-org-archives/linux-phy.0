Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6C9606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 13:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7SeieGw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaylGmSg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IMGn8DJp8DHwFvukB4/ZJtk/NUFodEqNxYI7GooxHnU=; b=g7SeieGwKldE7XLB/Y/AVMclVb
	5hwfBY8mkAdsqIbtHqSz+UuuC3D/uglUG2PuPTfRI8LnKzI6Zpes1y5PYaiG5+2K0P+20+AWLCkp1
	Hp5q2PumhtMgg0rKbjLVtAt4lcZI1BLGMyukBM1aD/0FtmLyd2fWRcx9SVGyshjcnouQyhGwjDXdB
	ckMmxvOptS68w3yAkPI4YhxwxobrLi2D8LREgXUqwtE2Z5Tjawt3plRb0UuBqYZUpvTE6cl5EWJ3N
	Z4PI+9TNSogyC1AQDSopzG7UfIt17IqFM+boIQAn8J4X4frO8AEjffQB5CjzGe8OZMAFXkwnP1WQF
	Qhdo0iFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMDa-0000000DS8K-295o;
	Wed, 23 Dec 2026 13:17:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMDZ-0000000DS7i-0UkX
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 13:17:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A164F409E2;
	Wed, 23 Dec 2026 13:17:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708EF1F000D9;
	Wed, 23 Dec 2026 13:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031840;
	bh=aYoF2GQk4PlHEr4icJk6/OeXVR1g3QWZkgcpQSw/Mpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oaylGmSgYC4VwrOsVo0R4oKwTAvslWrgAW/v+IZyn2dTp853K1on+uyGBfhPr10AL
	 M3quD9XJ0wZzhHHKAK9zSKu4sr1v7NaG5xVYDfxKLjmYlc6+7ihwUE6WCQEVZGaM5v
	 D5RAa+xaSdhG4UjqTitItsgv34y0nHPnRtTQ0GV7l8JxjP/ssiMgzQ3CdsCAQpfZAV
	 TjP14+OFL+xFMLTGycerco5qsE4qL3lpYQkxV73zcs43nAkWmE9ES3fYmwKBo1qLdo
	 ZzQ1m/4AjuKFYXOd6Op0yZdjgQisEo0u0jX/dORajh2/s1iXDAcOCad3rBg2JFe7Tu
	 RFwF/uWV+thPw==
Date: Wed, 23 Dec 2026 18:47:12 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Shawn Guo <shengchao.guo@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH] phy: qcom: qmp-pcie: Fix missing shared
 vdda-phy-a/vdda-pll-a votes on Nord
Message-ID: <ayvJoHKl2k3W24jQ@debian>
References: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDM6MTk6NDBQTSArMDUzMCwgSGFyaWhhcmFuIFNyZWVk
aGFyIHdyb3RlOgo+IFRoZSByZWd1bGF0b3IgbGlzdHMgZm9yIHBvcnQgQiwgQywgRCwgQ0QgYW5k
IEJDRCBvbmx5IGNvbnRhaW5lZCB0aGUKPiBwZXItbGFuZSB2ZGRhLXBoeS14L3ZkZGEtcGxsLXgg
c3VwcGxpZXMgYW5kIG5ldmVyIGluY2x1ZGVkIHRoZSBzaGFyZWQKPiB2ZGRhLXBoeS1hL3ZkZGEt
cGxsLWEgcmFpbHMgdGhhdCBiYWNrIHRoZSBjb21tb24gUENTL2NvbW1vbiBibG9jay4KPiAKPiBX
aGVuIGEgYm9hcmQgZW5hYmxlcyBvbmx5IHBvcnRzIEIsIEMgb3IgRCAob3IgYSBjb21iaW5hdGlv
biB0aGF0IGRvZXMKPiBub3QgaW5jbHVkZSBwb3J0IEEpLCB0aGUgc2hhcmVkIHZkZGEtcGh5LWEv
dmRkYS1wbGwtYSByZWd1bGF0b3JzIGFyZQo+IG5ldmVyIHZvdGVkLiBUaGUgUEhZIGNvbW1vbiBi
bG9jaywgd2hpY2ggYmFja3MgdGhlIERCSSByZWdpc3Rlcgo+IHNwYWNlLCBpcyB0aGVyZWZvcmUg
bGVmdCBpbXByb3Blcmx5IHBvd2VyZWQuIEFjY2Vzc2luZyB0aGUgREJJCj4gcmVnaXN0ZXJzIGZy
b20gdGhhdCB1bmRlci12b3RlZCByYWlsIGR1cmluZyBzdXNwZW5kL3Jlc3VtZSBjcmFzaGVzLgo+
IAo+IEFkZCB2ZGRhLXBoeS1hIGFuZCB2ZGRhLXBsbC1hIHRvIHRoZSBwb3J0IEIvQy9EL0NEL0JD
RCByZWd1bGF0b3IKPiBsaXN0cyBzbyB0aGUgc2hhcmVkIHN1cHBseSBpcyBhbHdheXMgdm90ZWQg
d2hlbmV2ZXIgYW55IG9mIHRoZXNlCj4gcG9ydHMgaXMgYWN0aXZlLgo+IAoKU29tZW9uZSByZWFs
bHkgbmVlZHMgdG8gYWRkIGRldm1fcmVndWxhdG9yX2J1bGtfZ2V0X2FsbCgpLi4uCgo+IEZpeGVz
OiBlMzk3Yzg1MDdlMzYgKCJwaHk6IHFjb206IHFtcC1wY2llOiBBZGQgTm9yZCBHZW41eDE2IFBD
SWUgbXVsdGktUEhZIHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6IEhhcmloYXJhbiBTcmVlZGhh
ciA8aGFyaWhhcmFuLnNyZWVkaGFyQG9zcy5xdWFsY29tbS5jb20+CgpSZXZpZXdlZC1ieTogTWFu
aXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNv
bT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprg
rr/grrXgrq7gr40KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
