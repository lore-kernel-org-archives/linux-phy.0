Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E777606A682
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AR5NNGLp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUWFmgi+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bkbFQ72seRimq57+KV5+DlwEQY8FnGwpzfhwrgK6Y30=; b=AR5NNGLpr5AiU3OQ303IIQW2tb
	DJmz2MpIi0xc2kz5Arxf/8JvLKVgxEdDeE7gxCVqttQ3kyuoYErWO9MKAib27PYMo0a91WxHyZ55z
	TeDb+7sAt52t4Db50WbaAozUdD7UdL7VL4eX1CbdPoNH6ykH9/GnWPz/5Tj2PAghNdWw9flM+AuTM
	ESTUaWDAjAUgYbJeZKAF1lbLWVr06hXRNiACKkqRG0fSZBb0ZnTV651Ahb3h5QIR7iYIErA3CIHpR
	zcTi6/Ek9SSCSBXG//lofCJ0RGLIb5YJJznnvm4aXNvK5b+ViYeAuVPBac3Hj7+hctGdECjQIlbr+
	bN1m9DfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNHG-0000000DdAN-1WLN;
	Wed, 23 Dec 2026 14:25:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNHF-0000000Dd9q-2AzW;
	Wed, 23 Dec 2026 14:25:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1DFF448CF;
	Wed, 23 Dec 2026 14:25:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E04E1F000D9;
	Wed, 23 Dec 2026 14:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035912;
	bh=sqiNHaSaIVfhRSaQl/pS9IAxXgl+T3R8RGr045TP9IE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KUWFmgi+3fePEL39uJkMfGbYw1Kdlko9BFr6nN4WgYAtVQM+PYQ2o2tGSZjKZoCFb
	 9qJ4C3cxeJPKWZaJCqpP3l8I2oFqf7iv9jWYXmw+6O3Vhbs2h8AtL5jOTBFaIEAPx+
	 TIWGPDDoYVz9/TqZMcAOzm1p+EDDCjVOwEgJq7EiKXTE5aVKC4dlDPgWLucL25P55r
	 3rKUR8+b9oKh+wn41+3gA+h1CEm3DC1Xywemiy7/3cxHI3hBt9BW2pgkrEKMTyoNY0
	 4QDEQ3hVq91VGXD0ansTsZrsxZJwX9+PVq7J3aew37NI3DH2wRoSPL3hagKKM0ekFM
	 wy7wXSIK6DdjQ==
Date: Wed, 23 Dec 2026 19:55:03 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Joey Lu <a0987203069@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused
 linux/io.h include
Message-ID: <ayvZuE3HN2d_2sqZ@debian>
References: <20261202014001.424366-1-a0987203069@gmail.com>
 <20261202014001.424366-4-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202014001.424366-4-a0987203069@gmail.com>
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

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDk6NDA6MDBBTSArMDgwMCwgSm9leSBMdSB3cm90ZToK
PiBUaGlzIGRyaXZlciBuZXZlciBwZXJmb3JtcyBkaXJlY3QgTU1JTyBhY2Nlc3MgKG5vIHJlYWRs
KCkvd3JpdGVsKCkvCj4gaW9yZW1hcCgpL19faW9tZW0pOyBhbGwgcmVnaXN0ZXIgYWNjZXNzIGdv
ZXMgdGhyb3VnaCByZWdtYXAgdmlhCj4gc3lzY29uX3JlZ21hcF9sb29rdXBfYnlfcGhhbmRsZSgp
LiBsaW51eC9pby5oIGhhcyB0aGVyZWZvcmUgYmVlbgo+IHVudXNlZCBzaW5jZSB0aGUgZHJpdmVy
IHdhcyBmaXJzdCBhZGRlZC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBKb2V5IEx1IDxhMDk4NzIwMzA2
OUBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFu
bmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+Cu
teCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
