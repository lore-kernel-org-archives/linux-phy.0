Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1584606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 13:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qxZtl6lJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfX7bXpT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6XNdZ6xbVAqbHFG6G72ZfxA4sZxuQyO/jwdJj0rhROc=; b=qxZtl6lJrp2FHInTzuranAV1NQ
	34o8LX+hBCEMzhieTnXP79p66ve5125auTlmKOmvV1ERaJetpwDrVuODBHgrfwj/wudP5aPxT7dR6
	VAdKeMgEnUVx37rzS1D3BDiOFN4T9YQyH83sq2tWnhNOFrcy4xG03d2vi8cdB+3B6u13Zr5pWg2Fn
	14ZNGEgosDBVi2z0lvXIzUxsWxgPJW1qs995tXioczb+Tf8ILTyioIBy+LjBifZBLb0AKHgymFoKw
	0+neWWjOAS5nhDmEynJRlAvBw1Y573QemICLxdz3FtwGQi37TQwa6eu7CCVm9wpcKROHlOC2ohbpO
	KTVA+vww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkN1-0000000Baqa-329E;
	Wed, 02 Dec 2026 13:27:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkN0-0000000Baq5-0qJY
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 13:27:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A098261D86;
	Wed,  2 Dec 2026 13:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060EF1F0089C;
	Wed,  2 Dec 2026 13:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218056;
	bh=vMvOogHkYGS9dfOhH/CkKghbrwG15C+ADoIXWYO0ScI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kfX7bXpTh2sJKukpxCG5tYNPPKkcjMrv04qo3uhcGVgcF9tBJbtMdQZIm1G8CxFEM
	 hAPkExT5ZrORhx9/uqNe7op34yVPmVnJ4u+1KyptnCzbtR2R8TLjrOaFq8uZBGjAve
	 NSDiEk6YxM7tCnQ7eMu54RcxKB3p9i9gQEDUJGyQhWFNf+WRA0JGjALF6LFMG7tMMQ
	 SoxKltnaKvI/eNoqDHUS/SfWNyVFlXPrmo7/X4hjuX/8qP2of10hTAW7CMxebR2eey
	 y+7ifMZ2Qeah/XNFcuLpaMRhxxru2lKDG1JlMDXOPeoSeJRxPBA4KF/0a9tpionGFB
	 IpYVtmVR0FDvQ==
Date: Wed, 2 Dec 2026 14:27:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>, linux-phy@lists.infradead.org, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 04/23] dt-bindings: media: qcom,eliza-camss: Add Eliza
 CAMSS
Message-ID: <20261202-slick-marten-of-tact-5791bf@quoll>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-4-a07210023c55@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-4-a07210023c55@oss.qualcomm.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:59:36PM +0800, Wenmeng Liu wrote:
> Add bindings for Camera Subsystem (CAMSS) on the Qualcomm Eliza platform.
> 
> The Eliza platform provides:
> - 3 x CSID (CSI Decoder, version 970)
> - 1 x CSID Lite
> - 3 x VFE (Video Front End, version 970), 4 RDI per VFE
> - 1 x VFE Lite, 4 RDI per VFE Lite
> - 2 x TPG (Test Pattern Generator, version 2.3.0)
> 
> The CSIPHYs are standalone PHY devices connected to CAMSS through the OF
> graph, so they are not described here.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  .../bindings/media/qcom,eliza-camss.yaml           | 283 +++++++++++++++++++++
>  1 file changed, 283 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
