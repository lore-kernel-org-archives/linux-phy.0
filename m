Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489BD606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNmhJBFO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sDSq6Buq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZVLPWjJO+BA1t9yRkKYKxuILXPNws8QcTi+UQSeGh4=; b=FNmhJBFOFsWJ4fBazqtq1mqFc2
	stzwcyl2W7Qsi4sKj5tag/6dw94P2u1AsKM3Yi8rYlT7xmY330WtQPg1AfURoSlF9URUkmjFoSclH
	XP/CCF42Cpfg6XqRjYAxamCStjzbpdUCyPrXpggAVtAQ71FDjSYdx1AFL5paY9vmMx1UNNU3lOAVo
	Jlp9Tb70bM/cnZPZ1IIvAJV3Vr55T+TtwIe4jO3AIkc45tuoHR3KVrq5iLmDV1YxizEm8LdJiA2Z2
	jAuDwlfPedxJ+t+4P/TorY5k/wAzByNHrs7TIVkTGNth72YUC4APKISG/LaruIo1wXyXGZ0bp5n/t
	7fR/9EbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi5Q-0000000BFot-01aK;
	Wed, 02 Dec 2026 11:01:20 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi5M-0000000BFoS-3Jej
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:01:19 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so319550e87.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209275; x=1796814075; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=sDSq6BuqNgLg81hSavG3xiBfE3sdTHfXm09X/AaL2tuLjFEA3k83BdJf51YNagU+gN
         XaA+01rnoOB2uUpcAGzPNUrp5B1Ie5Bd9Fqp7LtjncihES5z0nU/4Gx/TPUmwTnEc4uN
         DUDEqWP8grwiB4v3c3K/YxDvmsO5ZIRYjARNtSWw14vOu4ovY5dc1BuqvuUa+WI8/I2D
         RK02T3DMhN1GnSas0zJclPJTkKLKPvCbPJ388UfNynurM4aJHx1VJqrRAL8qVrnZ79iW
         xsmskuzBCortazrs3MH/k+hUiEy26WjTIuYkVq9+WY55JD8v3iVE57jPDaIq41KvfFfe
         0xnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209275; x=1796814075;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=VhXTIV/dcSXuQUkYTvqWOrNifgQzNS5rBXMwqnjfzBls9zo3HWaxTagOv/XiTeMWZa
         H7zyPKB0sb7cqqUON915cgLdYEdStoN5gAUo0W7PkhbDv5TMwG3/fpjHztcu/sAR8iI7
         3NRfC92OVTHo4stecUig9ZMhh9Gorw+16i0t6d5LHPypQ4ztKSKHi1rJLG2ZkBikGalq
         ly/qolw1ILqd15NI+niB6DmgEU4qCFsghUk3xYtN9lh1PPXcgs2mPHMnZigw+7s4He5w
         jpLBTRUSbIoaek4ePQFQTJHIILh7mtLv4DM3CZlQC1fxp52x7F/6sRHjC2cEvofdDaNQ
         NJdg==
X-Gm-Message-State: APuU4Z/6b67PCbJXo0+fCw87Ts/2Wdvy6x2Va71xH+JpIjEwJdEV+5Sd
	pQuIs7SibZm/vnDzdI0P/2WGSb1wgIYuwzw84OMbGED7W0s7migvXCt+u6jQC2u/gq4=
X-Gm-Gg: AZFdTZdsC/FDeT8Omjrxc5kuLUTXKaXVvLsa9BAHrR+sWHQzKucme9p574Hfh0w8W0A
	OfbuXgRORhUTyqGpYLAQdKOIcPJgPu36jWSdKlII8C4IB1EP9xhIKCs1v80F8X1KkpIAYAuXNJI
	T2KVb+pJKGxlF9cNeBCCYBcqgcsM836Qk07tAAfavtdx+ysDzVRXcLAQj6IKpyroDejN1D5rutV
	axRM98Q7s+vme6dBa5rO7IivMpTaas05GQFTEjJPqmaAW7O3pXOmmS8L6Ju3QZJmVcpVF12Dxg2
	OsBy7ApGgPZau7jWBu4H+/Tag0aIRIW8AFLkdqgBrARp/4PCwZf84GXfn3ocbtp2OQXSGGrdf78
	pKwoPlCjok2Cn61AXhews6qRLqis0NWL54zNw9o0ZwA2WFNeDV7iff0VfJlyCppX//EV4HBkU9k
	l9eq6AhI5Smr4WYyp6H84lgmu+HyMpMtizq6nZUNVFLKoQYzEQQdj0Xiz9LSWTSyvBjOronPseB
	dDRnY/3bnJsRUZpguE7HCrPuZt+u0mvpcBgqVt5kRu9M/QTyXem6vKVEvBrjxr/fddHNGPA5SOw
	ZzB+39X2FXi29MgJyt+2GNkfAvq42jVIExBp4EkVVT6uJp4m7DaB35wghUzILdeu0avo4l7VeCt
	NgePcB+ZmrQ1m0VgvXnnEPdNd56QM
X-Received: by 2002:a05:6512:2514:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c1bc57989bmr14842979e87.0.1796209274517;
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm10027783e87.69.2026.12.02.03.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Message-ID: <a623c7d1-cd5e-4eec-9bbb-9752cc896e06@linaro.org>
Date: Wed, 2 Dec 2026 13:01:13 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030116_861698_25B5726D 
X-CRM114-Status: GOOD (  11.75  )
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
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Define pinctrl definitions to enable camera master clocks on SM8750.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 216>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio89";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio90";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio91";
> +				function = "cam_aon_mclk2";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio92";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio93";
> +				function = "cam_aon_mclk4";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk5_default: cam-mclk5-default-state {
> +				pins = "gpio94";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk6_default: cam-mclk6-default-state {
> +				pins = "gpio95";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk7_default: cam-mclk7-default-state {
> +				pins = "gpio96";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio113";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
