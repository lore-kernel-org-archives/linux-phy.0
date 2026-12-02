Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC42606A327
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3DeeAMP3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zc71FxkA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3itU5/LNVc6buD9ptneBQDlkwxJ5GhlCDEtLm77DnEU=; b=3DeeAMP38uwp+iUAC5CAYLP6db
	TgkSUu8XZrJTRfEtK/krnBDnHjxm/2hspgCSNMe18Rbl1WzHeNNU1MlEL/m6zxbA/6eVSv5cBQuBe
	iy+rimRHqLe+2l+0Ux9X1jjCWeKXgL5AgXmtAMdHKwR+J6EYhl9zOB1GUkeZIklAgPuGIPBQ5NkrG
	SHUQ/KtZPvRDMkzYP8iUbc67NbGfw+XZQoiFKjgJIOqnI0IqePoo72CNL+hNk+zN0aetjsHdUlGqC
	5E49L/4FkwTNjKvWzS6y4Hsu2nD2VK64yg8llHXEEDeLZmTa4EkaXXDs2cp5la7mFTLp8VCFdlaAH
	ZMGzomTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi6r-0000000BFy2-1SJk;
	Wed, 02 Dec 2026 11:02:49 +0000
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi6o-0000000BFxg-2J5X
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:02:48 +0000
Received: by mail-lf1-x129.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1372921e87.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209364; x=1796814164; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=zc71FxkAVKHA3H9B1uOXtVyAIhV7NLiv+1VI0/yJCSvNc0RQ6cntfpkPKE8qjw2G3L
         FtNP4PIwn4o7DuiEUDlkQXzW1ncQ7WyoCuXLV8QqhGRU0jN+CIxw520RVnbKwlal6NB3
         NIGoXXBCPLtws2nLMiFsAy5aCYfCL6NZ2ZCRcbag8Fmn27cGX6Q2xALPDHPRHDdQNCOT
         vs0r1DF7lMn/KstKpVNzoXe72dM3KQKKxRoiwYaKkHnRm3NwVbok46ehYlfx2415zdga
         XqwZkL1s6yp15fDdAVZHVDtHnF97TWHC7+6wqNf36aQpO37f0RBy0kW+4T6VF7BrNNt/
         7nMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209364; x=1796814164;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=Chli0ITnHZWMygLxyGDE7zva/dTeudcivPZqvjt40aiMsE3duF1R6tqgnKv7FxdSsE
         pa991A3rZ7VO9kLiHlr2vFGUGKKCZRFWnV5MxhU+V2ZugsgbmKLsCnE8UitjTl4EB/Mc
         oz4Nwuc3CZpDexgsaA0xrjuD7duKBTKl8DMpXnWfnsMM4ZRsJfMVo6EnKvgfIwtl8bCg
         Wb2YxCaV1brMh2ivoj1r8t8ZdHjX1nifSUzKjt3D0J3PlSYrvq20uQP+SNhWt7QWlUXE
         JP3Lt7IHIWtJ7veWVzN/EegerT+l4n/niRZz9U2zYU1y2aFpVm7yX0rnhIjY1rjFg79Q
         AYyg==
X-Gm-Message-State: APuU4Z/whxx/TrukD6J8DCnZ6IjSTo+jqwQT4S9iR/2SGBFkQG/UMvC7
	SSr0eEw1wXYMd7Bfa7LEsMnyzMrGkKGGG3u68TYaoBn8ZIau+l3MOFqgFBh6Fc2NLMQ=
X-Gm-Gg: AZFdTZew8cU50qu5ASy/Tguc2Gdt6VEwBEzOJ+rJvRIxall3lqciS84cRCj/GcafqpH
	i2mYFrH2UQR2PrtTepwVDCZKLAK5vm3EFpYjsOdv6QbcFDOr4aQNW1PiYDyWCu5tc3Nc7Q9biqX
	r+x7Ub2rGQ/KfGbltPAs7elCC/TjTtbrC9tmK8gpeXIE+mtcvjX3yOBWl/fz/g+Vu3o/+MgpbME
	AxHAVpvqD8KOwKFwGldD/CqufjqLbT1a1OLV/fTTdqrtmOlp6ne0u416iDaQ6GRLr0Ne+I9vf+3
	DHuDwUEXsHiSeAm3ROAc/NapJJhIHMcwiR9WKaOeqYLbc8rdkU+GbysvkIbelSe+1+K6C7w/s2n
	RcKSxmIUyvg//KiuF1osSvlPTOFSaT5VB5Vme0R3LfutWsXelAvRKrvVfA/Px7vmLNIsd1AmMYq
	1zuidl0hn7lno+qzKOsVkRqf18iOzWJsUqY5uUQXXG+ez8qxufzx0u4e0iWX9QpREAf+9I3LijW
	OS82p8bEBLul8PKlZZUomGKKnJMLVbe9Kd7ppUlOxAoGhQQeyHgGBJnuvg+ySz0rG2gDTETN3bc
	CS89sDpbHBrglMOZgJZhsbvnbYEYIUB0mq1aKszqbksIzrqRAjkOo1lQAlHHcQIkS5fWtYaE9mP
	HtD6yxw==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12051349e87.5.1796209364198;
        Wed, 02 Dec 2026 03:02:44 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd080528sm9539954e87.83.2026.12.02.03.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:02:43 -0800 (PST)
Message-ID: <3bfe318b-2222-4bae-8358-057565f06fb8@linaro.org>
Date: Wed, 2 Dec 2026 13:02:42 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030246_646689_B68CE90C 
X-CRM114-Status: GOOD (  11.99  )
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
> Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
> Eliza so camera sensor nodes can select the MCLK pin functions when
> enabled.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 186>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio65";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio66";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio67";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio68";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio69";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio70";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
