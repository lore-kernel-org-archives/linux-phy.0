Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCFF606A338
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 11:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sk/VQwwJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie4o4WcS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xBQznkBmUdrUhe3OuZO4zn0BdMaKa8GfqpSd7clL1f0=; b=Sk/VQwwJTkUjo/d7iUBzgzdSVr
	EXzk/q4bixUyAbv8e4ywBN0Qqq0blUdBmNh939KSaIPeM9IFhr40q82/0NbRnRSsa2Iu3rrmP/gp+
	DFs3tq1FCubOqyllRvPfPoUhFzwX3vcvG7zhLvBhYduD+WztA9r3eWJQQCMAOvUSwdR/JVJGT42tW
	BpuQH2bg46C05ugi1K7RZqpZUINicXyqjzMrIBfAyEtds+0OUsygynTwzUQuZKb/7Jhh822ktM8qD
	ssmmLw4HiD3RGW4ebvq5qB/Rf9aiJ0YECf3DLd+ftyFpOxLcMRC0OywPHezhPLceVOPU2+njtrniw
	oft7whgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb9t-00000007nmh-1H2s;
	Mon, 21 Dec 2026 11:02:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb9r-00000007nmK-3Hub
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 11:02:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 318CB609F5;
	Mon, 21 Dec 2026 11:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0A51F000D9;
	Mon, 21 Dec 2026 11:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850942;
	bh=gAD6qvHgZ/5w9KyyBhVHKFuY3ZeWq/Q/TF3eKRhVDdk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ie4o4WcS5xsZVHhe/I1MLnx7ms04Cy3tfjMipK/wElPqgLHYxphCxYscJWm5I0VhM
	 r378Z9C1tSZPKZaZFc5bGgJnTI+J6iK/33viAT6HPG51waPIzr5yS9J+7JlUkLmZGF
	 qqkikrs+upKrPBbn+NM6dqEHos1hhP+XzfxsYEXKKTvNRPCQ9unCBYTiXoPHiPJNyR
	 Ns8b+HfUIXwU2KZotNfwcRh+785acJRmjPmt/qt/CRFUe76uLWWqo+hYh8czP6gvUn
	 h1u0m4ICwoPh5e++evQlztNlWnpMp2tq8XNLlOV3I+OW8xJdow4kKREByUObQ4RFL4
	 oSrdk06d+gsPA==
Date: Mon, 21 Dec 2026 12:02:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xilin Wu <sophon@radxa.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Luca Weiss <luca.weiss@fairphone.com>, Vinod Koul <vkoul@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-phy@lists.infradead.org, dragon@radxa.com, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 3/3] arm64: dts: qcom: milos: Add the USB3/DP combo PHY
Message-ID: <20261221-vehement-termite-of-reputation-8c668c@quoll>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 18:59:19 +0800, Xilin Wu wrote:
> Describe the QMP USB3/DP combo PHY on Milos, including its clocks, resets
> and power domain. Connect its PIPE clock output to GCC and provide graph
> endpoints for the connector, USB and DisplayPort controllers.
> 
> Add the USB3 PHY to the USB controller and connect their SuperSpeed graph
> endpoints. Leave the combo PHY disabled for boards to provide supplies and
> external port routing.
> 
> Override the PHY list on the Fairphone 6 and Nothing Phone (3a) to retain
> their USB2-only configuration without depending on the disabled combo PHY.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |  2 +
>  .../boot/dts/qcom/milos-nothing-asteroids.dts      |  2 +
>  arch/arm64/boot/dts/qcom/milos.dtsi                | 68 +++++++++++++++++++++-
>  3 files changed, 69 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
