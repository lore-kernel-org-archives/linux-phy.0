Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4043F606A683
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9z3vs3e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tt6UgZwV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qTBht3T4MrD2GjA5rPqby69JumMfZS1H8UqOGUKv6ws=; b=P9z3vs3exK9fQHXwrpnEBNwZgM
	6S54m0/Qc+D+dYmM8mrcq0NlesJ0gmPhwT8jXGGrWIQ/dhprDsodmKcNoXlwVLhd5B1JEkRv8zhwD
	Ku5lo7dRQgdhG0Sq7S/Vw24S2ND1cyPsN0vn01L1hjiZa/OqbkUcqsnLPOaTZw4pDnrFkFDVq5Ln4
	i5KEgdR6txFqoMHRWNfPCT1yMzpa1b/YgkWp4CGebBE0KsbEPn0fAXU1xVy6/nz29nv98wbDKvv7m
	pUmiyu/KsbOsBfZrvCOskgfY7HzHFPYwToDHLDQ58O37GJ0ui9aAyZnzyt8hJJK22IYtv/EsFxHat
	0Xphtv9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiM5-0000000BI4A-3dht;
	Wed, 02 Dec 2026 11:18:33 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiM2-0000000BI37-1vE6
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:18:31 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so833444e87.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210308; x=1796815108; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=Tt6UgZwVwWtVTJ9LFR3eAfPnsebwVbp2PRK/bc1KUr2wFrg5lmo6yTCFNMUpK9pYfd
         Q8qp7zTxTi+FjUGDda3avZzGobSnMWoOXQ8mJ2acP6NNsLxcOUsi8BNWMZUa4Q6u1qvr
         BYcWlkoFSOSKmGvF5uqoTUbtpZW1b/BkDTMaNLVPW6Rb8N3ZPRMMb7ru5dnWpNWq4SsE
         7byViZaPe+bKGkBbdICwu3AUTsxAGCHvBJNIe6BIkBsck8WhdNopY8GD2yEsZb1szv//
         47NxTLzs4aWHJGDhvuQuufyw6pbRUyG00DI8LcO+ZGZJzzJSy4plateRJ2wqtrbcvPl3
         LUFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210308; x=1796815108;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=Xzhn8YYgKWfyx/zcEUYYGjj+r61cdSRmlak1VFPTgD2R3mgFSmPKsJO1XxM/Os+lvK
         rf9nxPsrnv/qk+Bbmkk7l6YgP49lJMo3vrcn6eEuGkq0+Zyj2IMB74VafpUNE7jeQ8S2
         cZE6xy5r9vwf4loHL1d6G9b7r4XA3H0IYLwwur7a+scF7ieSi/v6jyxnwjT7ZTf0ZVnB
         GeuttedWygfYNGtazhHxhaz1TrfTbxQKSNYxe8wjNqtn2ISMKHvo/q2l/C3ohP+T0O9x
         BtIm8GbPQkAea7TJ6P0EV9ozbJ9DwnekYxLvX1qV3wvEj57ktV0irch27EW0NO+s22TX
         Pn+A==
X-Gm-Message-State: APuU4Z/lc68471XsdDrcPIc60bPP8QtSVlovCA84IdzkHghYqq18QXfH
	z+5X0/fOnQckwLFBuArNjWn/x2xj/jWUd9bwnXFW3fQDH+p1tBQaM7+I1PULJ8TiKm0=
X-Gm-Gg: AZFdTZdcY61WS8PzWrYD69+KuI6fF9BlcR97I0WzLbFyr12FVC7IaA1abikOQshaB1a
	cnoMa60stFFL9n2I+4WSCc/Cgvo89Quj6JAGSX2BwwzjSReYLlWTO0QbSuOjPbLR2siJCpfLqYE
	kcDrMpuIdaq10ZmzAl2kVkHqFRAy2oAAR/CHIlMq7M2503dNTKkqgo9rheoVKdavTGryzwA5+/W
	VCBKzsYC0zsxlDo32Vb+W5p9oo0l1eDqT+7ro7ZqaxugAqlJn8z7xeSaEX6pCbRzzCYSWtGP+Tc
	vfwIX698xotGcpiAd0UuOXKi6YaX+4J0XJUEjPztCnUzmY/Fu3k7w/Zc0YUejzjZf61EpVhtu14
	M8PFMSQeTfBwTVGPNgSCQxR9HchSf6I4uRKTcecOIIwwbkHDANHLsHTwBn54B3b1pr2ifj0oowc
	X8qhG8yLeGnVP90v0djU+BPMw2Z5SW0nnMQDQ2/bpRX3Il0fHaqeEQ5yx1DR15bnc94/XufV60v
	mnZv/OCmDlSIX7nbCNqAfNNtwfTxojJyDsxIOKyVlf2INrD4G+XTEYhmS0rP5nYptBN917H2iQN
	UEIdsP6UuXZkYCXoqOkjUsV2vvVBHJIYj1YbOhQHy62aiPUE/HHwIW64DmWYJ6te7mFmC1wzYXQ
	Th+spww8=
X-Received: by 2002:a05:6512:1151:b0:5c0:62:7fc3 with SMTP id 2adb3069b0e04-5c1bc7ceb5fmr16920843e87.5.1796210308110;
        Wed, 02 Dec 2026 03:18:28 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf33a96sm9868484e87.11.2026.12.02.03.18.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:18:27 -0800 (PST)
Message-ID: <da7b88c6-8102-487f-a5b7-8cb83f0995b9@linaro.org>
Date: Wed, 2 Dec 2026 13:18:26 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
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
 <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_031830_615421_9B2F20A7 
X-CRM114-Status: GOOD (  14.76  )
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
> Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
> bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
> at 24 MHz, is powered from the PM8010 regulators added in the previous
> patch and is reset through GPIO125.
> 
> Also enable CAMSS, CSIPHY2 and CCI1.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> @@ -6,6 +6,7 @@
>   /dts-v1/;
>   
>   #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "eliza.dtsi"
> @@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c0 {
> +	camera@56 {
> +		compatible = "samsung,s5kjn1";
> +		reg = <0x56>;
> +
> +		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m>;
> +		vddd-supply = <&vreg_l2m>;
> +		vddio-supply = <&vreg_l5n>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

The same thing about the sensor, 'data-lanes' property is fixed, which makes
its description redundant.

-- 
Best wishes,
Vladimir

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
