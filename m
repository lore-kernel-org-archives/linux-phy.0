Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2798F606A31F
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 22:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=recuAjgx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9siYDAs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5McdqJiIm8GyC94CoFbwnza8buEdkxInIRM5ROGBJD4=; b=recuAjgx9ZLs2X0hnfymQa4iOX
	UuYGz7P6WS+nL35Kg+YRhO6BHUX3XsFrJN0w62sUMwdf8YFHFEDbizVAqbkbT04HZ6Tx2z57YeSIw
	+JdnKu+O+V8iW5DfjNrG/XsCCfX28+K/WhL6UFoisH2ycBfcVfjl57TeeLxTGqJ1/KLetwkxo59VY
	tsN5n7r7daecxBQ2EKFACdLm3KEp2sJp8GFPeCPZZsh5w+Z02Dgu2bMRjqx5qsa4Y/nI8ykv48ySU
	zaO0VN4QiPzWgZJkFiG/qyL4o5hq+tldaRSH73CPFZP46BhPapAnYZ20ZgsgpBxlnD9WHWkJFQwp3
	Tls2Ru4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhDRQ-0000000GmVC-2Itd;
	Fri, 25 Dec 2026 22:07:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhDRO-0000000GmV5-3Zhy
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 22:07:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 66AA8605D1;
	Fri, 25 Dec 2026 22:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD76A1F000D9;
	Fri, 25 Dec 2026 22:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236429;
	bh=POCypkGynRwRCkTs4VYpkXYqQfUb+YLdCokogMO6u74=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U9siYDAse476d2tDlxA3ivAdsb7+DAwc2pjirOQL8bjWtkmLfhTeN1yBD672L/qxs
	 U9k3KvT44pdJRKKg3rdEXrSTiOjZ50ApVVJCOM49wua6sfIs4ySsV1pQXIp+jaL9QR
	 4+3cVZvBUXU6/A4lnR3ZsviOAWZK2iy0/HDIebozjvvEpxTkrX5c9xWvYd9Nbip2Rh
	 ueJh/L8LlfISfRvZJRV4UkPRM6jhg5eaU9zfeVsSv1Zmgq6O0dobnCuzGvmqOldwxl
	 Psm16PrTe3i7p51lhcBsiRGcHlKH8feO9XCv/XJpybJZMyReMTA0UBjnApHSpGSqcm
	 1CdGT3CBFfIqQ==
Date: Fri, 25 Dec 2026 23:07:05 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	linux-phy@lists.infradead.org, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
Message-ID: <ay7o8l5j6OMycqSV@zenone.zhora.eu>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wenmeng,

On Wed, Dec 02, 2026 at 05:59:37PM +0800, Wenmeng Liu wrote:
> Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
> to "qcom,msm8996-cci".
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Acked-by: Andi Shyti <andi.shyti@kernel.org>

Andi

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
