Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26828606A690
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 16:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UaQb+CJR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de3T2RkR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vOsJyjwIQfpcuocATG6KUNG4JYkDtTeeLzHRX+66FNc=; b=UaQb+CJRyyZtJSAZ4TcikWj3Ko
	f2YC+n4KIGYnNu+Xta3SgjiF6mv0qpORSCvjTNKxkzT30JWEXVEekIHvY8xpmj2F9jhVbw6AgEPXi
	WDJKCfZ6QtYQpy8eMHaYLG/GT5T1xYWWpwVujJ2y36G6N4kPj/58VR5We820sWj9oU0Acdf9G82wd
	OA2Z5mmbkJOw65fuNpaJvP9VCNgstIfaQ0FkVE28kikNc2F2AZmlw9P9D/2m7ZrImOg4dVAgsuvnc
	Cr1XtREacwMDpQXla8oPe7rx2iRGL97VXKHYuAOHZcS+Xcz0BUvff5bgb8CCO5F92QKqlMVLL7GPs
	FzuvJ+HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexYG-000000059HR-3e8A;
	Sat, 19 Dec 2026 16:44:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexYF-000000059HC-3qpj
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 16:44:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4615961861;
	Sat, 19 Dec 2026 16:44:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3204C1F000DB;
	Sat, 19 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698695;
	bh=4gfKta+j6IAqJHqkY3oIkR2YvV9WUuUGbvU8CPrCMlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=de3T2RkRe5Bjf6hASjsEoUPYARVf7btjBa0f8fmwwQw6RA1LADR4zU47RyCCDGuQw
	 plKjjyjA8TmjRvNEs+nCgrjMcSF6jveSiTKlkRtsTRWYHmaMZIHd6NSVdEuZyaKfpv
	 dfamcVRclKckHzm7ACONqRLZ0W2uiPPZMlyRiJvetlYG6jhiSNvCiJbaPEngLriJ5c
	 U1CLzT+q0xiBQ7xBw+J3NrYdrJbSyvT2dUcDtBOvAkhrerCMcKB+IaGNs7YoLPQk5U
	 ueLxretDjfL5e5+o/92H8eDY/1Lse6oj+2ugV1JFlnKG91BQvkkPJ7HwyhBC9w40x3
	 mcGZvk9aZtH3A==
Date: Sat, 19 Dec 2026 17:44:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Christian Marangi <ansuelsmth@gmail.com>, 
	linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH v4 01/17] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
Message-ID: <20261219-fast-ginger-mongrel-8f49d5@quoll>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-1-c57330e55b5e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218-msm8974-usb3-v4-1-c57330e55b5e@oss.qualcomm.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 08:09:22 +0200, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
> HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
> binding only covers IPQ806x, leaving the MSM8974 controller to run on
> bootloader-configured PHY state.
> 
> Add the qcom,msm8974-usb-phy-hs compatible. On MSM8974 the PHY is
> powered from the 1.8 V and 3.3 V analog rails supplied by the PMIC and
> from VDD_CX, which has to stay at the nominal corner while the PHY is
> in use, so require the supplies, the power domain and its performance
> state there. The IPQ806x PHY rails are not software-controlled, so do
> not allow them for that SoC. The MSM8974 PHY takes the USB30 master
> clock, which clocks its QSCRATCH registers, and its reference, the CXO.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      | 54 ++++++++++++++++++++--
>  1 file changed, 49 insertions(+), 5 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
