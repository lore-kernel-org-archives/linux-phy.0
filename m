Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85AF606A333
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 16:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4IoKotEP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adUs8ueJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MJXIcgKZnrzMU7tGtF1EEGJAsgAlMm7+d/IN6FD2yqE=; b=4IoKotEPPjqN+zQQr/USX3/U5u
	Xl/uKH3+myAJARc9ve/f7gQY/kn4jmeX0sSSCxO5S4UkPrz8q9uc8TUQLONQ8OnJR3RqQnMhh35sr
	Hri87urOidG4zlTY6gtCBPJTECkFkoDvQOpCWe9/lt4PKqNiaWwN5Yux2//uIjwXHnQojUqVC5F0q
	gl8Qg/qak9nzy/NrW84aCQmnzNktDWPArMpGx8t2zNQ3TrA3TMq8Q/W9bzFwenpJ0AYilznCjn+5u
	UaojIU48dyFKqIbx9G09g4Ydv1KgKDIk9rBoBdsn4lcFe1yhkdi2Kj5R2ZAPZkyNhotpEE9yy2Srs
	Mn/gddZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXA-00000009k0C-1y9y;
	Tue, 08 Dec 2026 16:59:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayX8-00000009jzA-3ZUX
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D26AE6136F;
	Tue,  8 Dec 2026 16:59:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E051F00936;
	Tue,  8 Dec 2026 16:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749157;
	bh=i9waOIxXvwpFwCYB6ScG26SeZp/hYoBQhvgBRl9eLkA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=adUs8ueJsc1vqEza1eNItlMwZ3dEZykdPGLbN+1nnI9M2M8mLXKEYL59n01d39v0l
	 2fG6rkT8XrSaaps4r48azGPbUH2k2YgxZEqhZV58tldymQmWJqA+a1sXN0FKo3GCFA
	 QsWCOTUO7SJ5CTuAzbt1eO6OepuBlKv/lFjw7Jf+88DEVN24KrP8ghoNu81naHfKd5
	 uygYvEWhmSVs1tZlsZmJ8Kuovc8YelK7KjDxTnKLfYUg4Z7IhaPl4HMrwa7O3Q37DI
	 Aw6WTiFpIX5FP0xshLv7ifnQvwgIOG4UyZH73lrDe5yePsO7EPa5gUgAU6WhEbVGsy
	 aAzv+JPXpawPw==
Date: Tue, 8 Dec 2026 10:59:15 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy:
 add Nord compatible
Message-ID: <179674915520.953309.18261661747726773100.robh@kernel.org>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 01:29:11 +0530, Mohd Ayaan Anwar wrote:
> Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
> differ from the QMP v5 offsets used by SA8775P, so it cannot use the
> SA8775P fallback compatible.
> 
> Group the standalone compatibles into an alphabetically sorted enum.
> 
> Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> I have picked up the review tags from v1. Please let me know if you'd
> like for me to drop them.
> ---
>  .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
