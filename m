Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313F9606A329
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k01qcEyE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fwNx59AN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zqiwrk+kGj9pjeQxyQ3kD+I0m1pLgR+GbZerHhp9Qu8=; b=k01qcEyEKgNOBtUtrmEGCk93DF
	3JgU5LEaN/pzJuNEsZ48UVth8HPzsp3SP4Nrda9rNl9ZQFiEI9T0besWQdg1ygPTF3A4reaxIwRC9
	I1Q9cmz2CEX1CtKWgC/jFSfRBJnJpJQCVPz7FQpbqVXD6HB5XItst4gZQJT3g0vlLnkqLnugTRwRd
	wW/NCrTFCrLGuNrUXCCXC7rdFS5E+2356W9+QMAYBI4KUAczDCD+xTVvFBZaGglz5SKgyRRc6f0WN
	INkfBD7mj31Q4oYnuGfXk7Mr3MW+pPBQKMeJw+72IezJU5MtVMmfEM1FIX2gZ74txNBSFWCngLK1N
	m48N5/Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiSE-0000000BIaH-3yYz;
	Wed, 02 Dec 2026 11:24:54 +0000
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiSC-0000000BIZl-2yva
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:24:54 +0000
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5c00c727a26so1104758e87.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210690; x=1796815490; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=fwNx59AN4rgTj+JhcPESOheMJX8i2IpvB8OogIgfcpvCyJAf3rlmvtGl7UvxjUe+JD
         +a5hvjjMvxihAxIfwjcttE8zvqxrDEME1BzWCv4H7rUbWF8de6TVpNQiw/TxQc+wpnui
         wytk2bBiKXV0coPUrIy6d1qtvmOWx2cNsCq92TIdTIeUZEBsBa6UKKR54kX5OoqVXkcD
         6jOLOdKwmmWMYyPj2JQXirGCryfM6mIhtZH30wigWH8nYI6YhLIe+Tlhd+Q19+HYxcRZ
         SVkgsK+ZGXUGflbuL8clmTjcxFsHDFyTwx8ez3jVedWF+Gpy96uhkCZ2HJboFQK6y7fF
         cLbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210690; x=1796815490;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=KwvyBnMw4n313RLVT71fM75/D7F4fIfEU/9Mf+1Tm4i9Fv0dXyYLybsjZBDlwk9ZuM
         wzoROHBnJOHMb1HO8dFGo34Qv3W2+/6tBKCSVGFwbhTGVCYxWVlNJ9MdUaY9TdUuT+Jb
         n8UU+Kiq6vHgjct9/l15wqcbH1vlZsXxyVMv2HUhwmtXalJLbKNRmq0jFgieHHl0FSE0
         IU9GerCVrt9R5xAu6MiZyp/CRnhraqb4BrRmn7l/rLIFOxEwDf+Gk7yEM07K/0DthrAX
         CES+ZHGwHT2dJiW449NdN4hPbSd9VX3/fKawZpd0onLkRW47wOI2tsWgvXN/X+Su2X4J
         aOmA==
X-Gm-Message-State: APuU4Z/nnygGiWRaeB5TlO4IpI4rs+2TB7AMivWeOOFNbpLgX6wKc81w
	JVr67O5rx5LSBijLrpWyW1f5MkgcD37OuHE5ycFP0Va99RIW+ebfrMrLVjA02l4740o=
X-Gm-Gg: AZFdTZdmPe4bYoCtZZoyg7pBgjmBzEZft2f+gVPeuL+nS+gjpxwmDstw/bYr4NETREF
	xCg9fLXwWYdGomSHH9uXmqgg8kvGPy2k22ZdU/UT8jWsr3BQ0U22D1b9Z8GbG9mmGaZtXwnYR2R
	DotoQKQQ8fq2jJvcyStmWcN3UfL4lsC1ESBEyqnoiO5IlYSMJAntPm6RN/22POgK2i/PRa7Ww03
	II7I4nk+7KVSfnFZLnhTnJQn2HvnLQZ+EfLZMVnlWb9P8LaiMd2lq8f54Kxceo16XoTtteZm4lu
	gFFImb1qB9Sk/KGTzOf5voCz9eXF8lmhlYox1kJmvTzw/tXMBkdqbnahKB8fqNiZ3sB5r8Ny9h9
	Zqyfip3/o7gu/JP52P+Vu4aeYKscTTEAUjTs28RrvNT3CD+5K9ECpFTDS9U3oDy/PObycjmXKm7
	L3beFvrK4JBSGTChnGUp/EZ1cqYnIKNs1+Uw1TNE3Og2ffQ1A42OtXhP7li9s54PlOGSv8HLgQs
	YHqsIFkDhToYk4H6oURnTGXkJRCgQZI/MovZqEHNx32qcg0F5R9MH071u2y8d/2t4a5j7OcXQtp
	Ds9OiQ0qKjcaM9XT2djdDY+aiViZnBUZz+I6wfajspEYKIy5u1SfCSFqvfRU3uswFTWL1wOu6yJ
	CxH/lgTfuN4SHRupGpyM+644UWBQ=
X-Received: by 2002:a05:6512:65c9:20b0:5c3:17a6:7bb6 with SMTP id 2adb3069b0e04-5c317a67d6emr6805767e87.5.1796210690485;
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06d1efsm10026438e87.72.2026.12.02.03.24.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Message-ID: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Date: Wed, 2 Dec 2026 13:24:49 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_032452_795001_01E74F5C 
X-CRM114-Status: GOOD (  17.77  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
> The overlay enables CAMSS, CSIPHY0 and CCI0.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
>   2 files changed, 88 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy0_in_port {
> +	camss_csiphy0_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy0_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c0 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		dovdd-supply = <&vreg_l7b>;
> +
> +		port {
> +			imx577_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

For instance note the difference, here the 'data-lanes' property is
justified, because the sensor supports another option of 2-lane interface.

And even here it may be removed, if there is a match with a selected
"default" hardware configuration, though I didn't check the .yaml,
if it is the case or not.

> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy0_in_ep>;
> +			};
> +		};
> +	};
> +};

-- 
Best wishes,
Vladimir

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
