Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9086A606A68D
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 14:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mVs33EcO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wjo+ZeIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F7rcgTYrdizdFT0kpjjCMd+Q98SjBs5vDLvIK/xOn0M=; b=mVs33EcOI5f1DZGEDA2NY2uoao
	XvGrKT0fRwl7ZGrgV7PxY6Z50Zy2BkUQ5Nd+SaLLVSk0fdhgsKk6h36jld9k6hQ2w7Xn6MPH69ynW
	7ntyrRzIyzkVwvyFX3RXYigmPJExJLLv6xXsGb80B+mkyhh2Qs88scN4YB+sR5YcIT0gKejREe2YY
	imjFgHMRMcxZEyXLneHCEYVIHIbzD310XNVHMYp0Xm+WNu3rRXKgVbu8zAMM5FR6B3edi8+OgS76o
	qRG3jqwRD3ZwJq5/y5p5KFShCQoi2fQ4tIP6ieV/j1gIG28f5oVNdm/fNkHyuGXVuFxFXaDGlK1ns
	5xbSvfhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBsj-00000002T0u-1PA8;
	Mon, 28 Dec 2026 14:39:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBsi-00000002T0l-3Ell
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 14:39:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB66C60D3F;
	Mon, 28 Dec 2026 14:39:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430631F000DA;
	Mon, 28 Dec 2026 14:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468763;
	bh=zS0L/3f0LyTrwP+jiWtgE5p9CJoGbohjsjqwRi/gtCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wjo+ZeIh713sEW/7IkHKHz+sgAZZNLxE3Wi2kzmNoanyInO9C6RKiFTYQ38y9tK2H
	 WLo1flQumDHwLWhpwRyakm3BLZVBCm3SdczSSzsXYo3g7oaE9Fc48KzWb2kjpYB71i
	 23EaqdDNQklpD6q+X3u0GkS5OvEcXXONI5MOxoJlSBrFamP6gQqYCPwddOQWKsv2nh
	 cGoF6br24ZMoYPe5Xl2MnyNpQx6udHRkn1vqmYJwnbWkTuIx0tJVtLl7Z3oVOOxGZj
	 qxRatR14l5rHwDhOukS0dkQyNZm7Xq3NDQ4fC08wxBDpG5zhnlaxMdbv0mSBiGDJJE
	 Jjy1u2s4FF5RQ==
Date: Mon, 28 Dec 2026 08:39:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	freedreno@lists.freedesktop.org,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-kernel@vger.kernel.org,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>, Simona Vetter <simona@ffwll.ch>,
	Maxime Ripard <mripard@kernel.org>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-phy@lists.infradead.org, David Airlie <airlied@gmail.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-arm-msm@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH v3 2/9] dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza
 HDMI PHY
Message-ID: <179846876162.4147987.5927254450003395437.robh@kernel.org>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>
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


On Mon, 21 Dec 2026 15:03:27 +0100, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
> variants with HDMI support, thus no compatibility is expressed.  There
> is no documentation, except register list and register programming
> sequence, and downstream sources do not point to any supplies.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 70 ++++++++++++++++++++++
>  1 file changed, 70 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
