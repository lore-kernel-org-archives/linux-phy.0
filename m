Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A3B606A686
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 14:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qudeboup;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrG0i8Mk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N8kinP9rk/4gNhMpd8v9A4PmdCBr1j+Py1SiVk3DFGA=; b=Qudeboup6MxrWc3vLrK8EAghKv
	40BuYy6WwMPXE51XYx8KHdPct0jNnYKOYViV89OfG3MY6+Ek0Zvd01A7Za29mKRrJ1cx4bAPchHkj
	rzWlTlwlEiXnsGLDTtbOZHbz8eGhhtEgP+/YKOgns9sTJ11rqGBCcZdH4IvMmMjpMdDI9vhGocwjm
	yS59sCMKUtz/fYfv+SAINO2yQbddZjCF1bndjmJvHWFtmKgS2sO2K8WGiZp2/56ZvdZ7lMUx/8q4d
	C3JWjqalj0SXRKysoaY3YNS6udCaaqBS6qz3sS6b7nA0kzFxEiSAYYT2SSPIyNfno+Gskpl2Qthsc
	0PVD31qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBr3-00000002Sos-0Jqp;
	Mon, 28 Dec 2026 14:37:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBr1-00000002Soa-2QQX
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 14:37:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA12241790;
	Mon, 28 Dec 2026 14:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E72C1F000D9;
	Mon, 28 Dec 2026 14:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468658;
	bh=wgr7SHDp+4byBF79PCwfRlBGdJvu1DlRKfU6fqUGRxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PrG0i8Mkr3NBVVpFKFTc6Oa5XoJmWUPSg8oYsLlh4Y1190UpmdGC/VDNEuWvyT/03
	 gtfsrVOUR0SFYsHlEtDSakBkcLC2ii41ZKdXNJunHfVXb+27JIw/FRCE1DVyxCNXKT
	 JBsmFfTMmBsu4eOCLfftgvrTGSG0Bd51qgnZSoobwHfL4Q6EzeYP0ZmspPDuPO9s1X
	 TIXWjRdPXDAZOvc2Wvd3F354JVwRf+3H7JXd9s91QYZElgcNv61TttDzJrtd/cP+5I
	 r+BLO6AL3N/5164kDjn3eLeG2Qkst+QQg5ubFGVUEjAIRGvJmRn2dgnGpFFZIPSYwF
	 taL9iwAswfLxw==
Date: Mon, 28 Dec 2026 08:37:37 -0600
From: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
Message-ID: <20261228143737.GA3947611-robh@kernel.org>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:03:26PM +0100, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
> previously present in MSM8998.  There are just a few differences in
> hardware, mostly about handling clock reparenting, but more notable the
> old binding looked incomplete, thus devices could not be considered
> compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
> not include it in the new device support.
> 
> Document also VDD IO supply, which is providing power to external 5V
> elements, like HPD pull ups.  This is not a suuply for internal HDMI
> elements, thus it is valid for older variants as well.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/display/msm/hdmi.yaml      |  67 ++++++++++++-
>  .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++++++++++++++++++++-
>  2 files changed, 171 insertions(+), 5 deletions(-)

[...]

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> index bd4ba91a171f..df2e8143fc1b 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> @@ -63,13 +63,22 @@ patternProperties:
>          contains:
>            const: qcom,eliza-dsi-ctrl
>  
> +  "^hdmi@[0-9a-f]+$":
> +    type: object
> +    additionalProperties: true

blank line

> +    properties:
> +      compatible:
> +        const: qcom,eliza-hdmi-tx
> +

required: [ compatible ]


>    "^phy@[0-9a-f]+$":
>      type: object
>      additionalProperties: true

blank line

>      properties:
>        compatible:
>          contains:
> -          const: qcom,eliza-dsi-phy-4nm
> +          enum:
> +            - qcom,eliza-dsi-phy-4nm
> +            - qcom,eliza-hdmi-phy

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
