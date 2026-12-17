Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A720606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aIHlwq7Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFoOtLZe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yQSCkqgJ4ZTW/OzCEiA/CUy7dddnRV3eWTxdmEte1io=; b=aIHlwq7ZAGSnQ3+uy5roW9T+ar
	4WEts1ekwBsaWu2FXGvKEk1aIgh/pn2wwPlV+FumAiQG+ZRNK8c4tQRMjbm8gX3xaUfnldNw+tCpH
	agHFTZZhfb4ywBaNiy/FXSD1fGJapybpNl+MaW0XmeLtUBkkMQnRS3/LLyb2nzDOgJsb/kc6+evA9
	yjPQX9aoCdugHDttRyXEO+PvKNOfOAHjVeUKPor5Yvlf/MtQxdoiNGkcki1Lg2QH6wJ2AgTmYoTNh
	NxiKCoskI18hc8CHg+aNWpnpn9pFn32vxUWncqWKiB5LWJBv6DwcLGcMXIoBMtync/NZQEQksPIt1
	x5GMm2bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe621-0000000FyaG-3Hg8;
	Thu, 17 Dec 2026 07:36:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe620-0000000Fya4-3ylf
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:36:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B19F612C3;
	Thu, 17 Dec 2026 07:36:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9801F00936;
	Thu, 17 Dec 2026 07:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492963;
	bh=7JqnbsAv3Q3sBxHwgM/9WXHPZCEYJQHpSgMvXK5t+Ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bFoOtLZegXa0TWiqRZvTH6oZWU00ar35+16Oc++9gYyp+Yvc6SsuY36AHP9Z8ADWE
	 SB17OQbPMA2bsMDrDiReEXfSJXGvFxljq0uztuY0UG85Mqm9OHMeX/24BalZFG3vlp
	 +wINreSeLkWNnri+5CkUp2bw8kR9QRS6VQqEhMSaygDvDcEQu7gORg+r6XCF2iXCVE
	 gfKnFPcj55NiuBs16NIvRibPxH35Ku/hKGiMXlMSrj6sgE5VzAXB9zLGlcR44riyHf
	 HM4bmfmX26hs7QfkG30BcrW8P5bEUMsCn3Bv+/iRfV8gR+U2zkX5QmKjX4Nenymzvi
	 mlmOBwuhcHaYQ==
Date: Thu, 17 Dec 2026 08:36:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
Message-ID: <20261217-competent-discerning-falcon-af03eb@quoll>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:26:11AM +0200, Dmitry Baryshkov wrote:
> The MSM8974 SS PHY has its own block reset in the GCC
> (GCC_USB3_PHY_BCR) and is powered from the 1.8 V analog rail supplied
> by the PMIC, but the binding can describe neither of them, leaving the
> PHY to rely on the bootloader state of its block and on other users
> keeping the rail on.
> 
> Add the reset and the supply, required for MSM8974. Neither is used on
> IPQ806x, so do not allow them there.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml        | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)

Same comment, I don't get why this is separate from introduction of
qcom,msm8974-usb-phy-ss compatible.

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
