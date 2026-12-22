Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D84606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 15:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bhkpv0wO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR7P7oc8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XUcGmi8moQhjVTN1IMrDXj6llDGk1vEiH2GFgKq5HVs=; b=Bhkpv0wOn+EsEkLTN+VRNoW32f
	nXPK0/eeO00iMh+VLgICaRYANgLvWJYXYyANQaVvnzTotNjz8ghJCzFH0if+Miot4eldKOXZmy/8H
	uACQikjMZNNympNQRqbCONS7lttZqrloyaKjCzc3O5MB4mzfJOcbXaztj7C3LcmaBZTytpkhSxTFN
	JrD9bxKVQdBjcLW3oRZ/V2Flx6yapro1bdMogiQQmdB8DyJuvfghDRwMi69XLR0XE+11n3DyZqXqK
	+l6jzvoeIt4uhU0YrJ10arFjacQNTqTWwgKnkyH+wWH6u43emwZxYNGVIreNa4fGnLmwz8I/6GWy6
	lPUB3NfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1tO-0000000Awrt-2xeb;
	Tue, 22 Dec 2026 15:35:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1tM-0000000Awri-3jHZ
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 15:35:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5367E42EFB;
	Tue, 22 Dec 2026 15:35:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9DE1F000D9;
	Tue, 22 Dec 2026 15:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953708;
	bh=SvfxBWVbJSnz+mWIjdw9o67kr6iH5V7oaahv+TUpcEQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SR7P7oc8clNKi7Ex26tjjjYQQ/T+olwbcj4bT78zB1MAdf0rqCS2fImnW4P5ypwa4
	 mY1CrProSEXCUmW7zl6aIRvl3FsiVjjo1DOvnqhg2HnyOR5OUJaPORQFoTMHa1uvSK
	 fYgf0Ej2YqIBrfXMZvIX40ZaX/z19HaZjJv/ddTRzCOS3J60OjfclCrq+SNidjIcGd
	 IYhpC8LlmE/U8t1jcMwCiJ1L1OK7BWwK0Ni6W3r0X0Ve9jsVXgBN50SMuwWccz8mvB
	 fysZgg9gd3m+8qSvWNt4CKLpN6I2dPmIAkO1Yj93tCAUedFouBH1nBc/fSHuLPCzYk
	 Y46bY67wKBShA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:35:04 +0100
Message-Id: <179795370492.221401.959998179326745175.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 14:21 +0530, Hariharan Sreedhar wrote:
> The reference clock of the Nord PCIe PHY is routed through the QREF
> (refgen) block, which is powered by its own supply, separate from the
> per-port PHY and PLL supplies.
> 
> Document the vdda-qref-supply property.
> 
> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml         | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
> index e8a779bcfe83..666f9ee0f4c4 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
> @@ -100,6 +100,8 @@ properties:
>  
>    vdda-pll-d-supply: true
>  
> +  vdda-qref-supply: true

Looks incorrectly placed. Take a look at other bindings how we recently
represented qref stuff.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
