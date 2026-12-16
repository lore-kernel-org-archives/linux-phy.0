Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95744606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V0vRjIYk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/q/CoVK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VcNdHG6C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SBSggDXD9p3qhzTVnmEdhvJvKvqEW5jbGMnvG1cz/H4=; b=V0vRjIYkQyb7Lc5DeEHcl4ilsc
	Ek7hwwpfK5/QfdhRS+uem9ghoXHJ03aSQrSRwBDd5YeXq2tvRGz/sLUeXHaRW09H4l6kJ48ur++tF
	RBQG8TofDFfSj+3kyIIr8Q2BdQMcDUqTqwxrKsDKopp7gRGpFXgGh41ES9K3AC7BOhw6FnZtZNuv6
	4bHF8OmmhisY6k9EiWkcoG7Bz/CA8es/rw5V1Zfg76C9ELRRWTnCAE+zY9mThKVKx8ONZWZKtoF1J
	zSxqR/Npe6Lr8z62avzu00wt/qmrw0Dnfy5G+zObO4VZdR2R/1rgfaUA0YiqDiqdECxc1l0RAHGoA
	kdp8NX/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlbi-0000000DBuk-1Wxm;
	Wed, 16 Dec 2026 09:47:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlbf-0000000DBtN-1La8
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:47:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6St3805097
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=; b=b/q/CoVKUTGWFAxT
	jBJrAk6Ia/lLpfPH8/ahWVToehvvQ+xGSpi8x3hnlf7AXTr+ArRJeLjThKx5so3N
	hhJkJNdWXp0EXssJFmE7VWE4infUMJlwrG0g72QhKLPWUzLYy7Ot/9/eRaIhSwDB
	Zh/Qd/mWxZR/pNjoQflsfc61iMO6MTqcPlmOAaaDbCFTy+NEyxgm7Snd4b/WxXVa
	5Wu9SGuD4b3i5Bj/lYbgdD6jiKSRHBcr+z9t9Qd5xy766zBNJy0eA+jAZxFfG7Dr
	f1fznr31qs2TbYqBtrM6BKBepHflwXXku2y648dY9LLnrd8K48WmGEknErH9x1c4
	KpAMXw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1w7s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:47:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so3247831cf.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414450; x=1798019250; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
        b=VcNdHG6C4V6e91muaD4Fn8SEQ34IhxeUNn7TwJpcMdaXNwymwT4cfFgpyaZstOVmmu
         XjGxVU3QNYRABgOvH6sMzPTRrsdO/pYHo1qADTm6I84UTABXbLkEF9ac6VBJp2HRCPFu
         xg4H9XN1cHkkIsM9IPYsl22VdiObHcUK+SHtI7P4wAa+ZG5HFs46BgMdRzXP3Doam9ky
         ssAXk2WAJzhV3YMmWP/odEWj4bIzgGeF+BRzpWnXCayvMu1TBlIknH66Bm6tVSgXvYXb
         D1OrdCbHZmh2WSoWJE4T0R/ywzzxUQ2v2CPAsx14hP7VuQ42wmdKQN7Iudz8KCwTF9hB
         +m2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414450; x=1798019250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
        b=Obajsq9PuYqrobmb/bytV8i4/AKqK+kMxQODQc/JwCQCnCAnk+tcLdVY8i0rekRt1p
         2YL7cu6FnFtwWGRZE3CqwASTjbKCy3NItIo73W6/8/gloWRqDiKhPAisc6fwEdVz0Fw5
         ExPqfVx5ui49Bly6CYqLhyupJb9Hf9ON2zbJYTqlKoIVwcs//MWmRHeQNlYt4b92pRLT
         +TfUNyWIFX7htN3OSuAaVFqKt659hmlAIzTKawYNMQPAjQehUWYpliskzHTlxnNZcOHY
         as2y0kzI95PptLoD0Z1/kNxBK+eOly4l5Z1utB3FpUdXGrF0Alj1ieSouCKA6WKYhAmU
         qpjQ==
X-Forwarded-Encrypted: i=1; AL+hErHCg1dL609vWzbkzdpEG2UKloID7126rawEXH51WrTh946/atAymEBh6tUMJFk0VI8oGuR0ejmxUA4=@lists.infradead.org
X-Gm-Message-State: AB4q+uG1RMgnIHf6eIoPhAmx54u690lvr62AAAnibQh+23X9kd0YKOfR
	hhaVYhe6qnW2STjGlXh3j5WLQrkLHI4yDDsREMJ0TRw3JA30qNx4cAHsi9GIBwWXrRPYsiS+Rfh
	d2de7geEAicoI/I5B5N2ydfleWhDsZvqb7A2T/u2XRcE6BFpPpWAe0l/4vYAl2Qk8iHhNt3+SzI
	F/
X-Gm-Gg: AZFdTZe81gjHhPhEAPFDehbPpoqbQvJXj95264z/IVeK+1MYNQ/svYbjxeXlkJRwVEY
	YpeF0g6xByamZUqjgpoWdPeNE/nM65TdVTxTta/Ma0izVZ+PncsSeIGbmdgS6kx+Vix/TA9vUC1
	Njpa24dHZLhyvMmp4dgHloj6sMeghatLG3QOYThcr4tO2LYXpiZLP9qvONBmqVCb5Sr3EUu0jYm
	OI7ql/lcBTHbTnQxiLSWKR86CgjPK9sZTgJhFGTaT5kvMOdkU886RIyjt9rj8bqCc9yBEEQFdo8
	WbPhOWnDzctMFQcBlWmtAztoHQYNtbQSy6InDEBSo8dAogDKbulsyALfsouafwK5skI6Jq10y4P
	zNIKtLs4U0EJwOf8NCcxdNZ3fm7Zq3OWq7m//J5TkphjI5bmmugb1bTEATFRIFfzcYM0hQiCFPQ
	p/4UMC8Q==
X-Received: by 2002:a05:622a:ea10:20b0:55f:df53:2577 with SMTP id d75a77b69052e-5603dd19ab0mr37227551cf.5.1797414449668;
        Wed, 16 Dec 2026 01:47:29 -0800 (PST)
X-Received: by 2002:a05:622a:ea10:20b0:55f:df53:2577 with SMTP id d75a77b69052e-5603dd19ab0mr37227301cf.5.1797414449045;
        Wed, 16 Dec 2026 01:47:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm64757566b.0.2026.12.16.01.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:47:28 -0800 (PST)
Message-ID: <9e8a5229-3270-4bfc-ae89-9ed5eb71ce64@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:47:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225e32 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TW9wGqM_VwtU34YUd0gA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: k1xqpiDWU5hO3p0LG5IyE84SwudWRQ8k
X-Proofpoint-GUID: k1xqpiDWU5hO3p0LG5IyE84SwudWRQ8k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXyVi1UvohWY3S
 CnTH9x/QCyJEJicQ2sibPGuzkwv0OQePP6zgZOeTiimDfBUB0ip2L+NSBSdvznTR7fxwLJf1vMg
 mxj1nRNdxBK2VKTQKQ3vmgQnk16iRVA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX8MExXZqSh2fG
 Dpj3zO2FGqSLMatLaBP6HjkPChbwRpc8qPf/ABF8ZZMzkz2mB7LkhrR1P8CjWEZPON+sqyMgDyE
 u2LRceuEF3ceKyJXP6BiPAC6srq3+kZOYZuLLdsbV7qhH5Yw3gGLItiZQ4x4pi//I5KL4AEdJJg
 70Lec/8pxUqqXuQhoXOUSscXj0o5JtROPefAYvfTMscwo8uve+P8WtGT9bH1VuW3/EhoxM0SOng
 4QfdyDWAiz8o2Q9AH97xlbYQ624VFD8NyWBx6bc97/8HCrdLgEAV6ojtACg3POLctmIl6q6CgZC
 C1NL9frDKTEJEuKsUL5YNhyX4TbZG9iiq6uJK/j3hs8IEQSLBUYJyg+ye/05k0cQRdSI8axq/Nx
 nUw0cz+M3pNi3O0sg34GcCH6XxJ3qIvVWwYxg/qn1ikHO6xFm14hff3WB56bZDPKkJd2cvEk/MV
 5r2rOEIQ3HMM9lhHA4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014731_486882_495BED02 
X-CRM114-Status: GOOD (  17.47  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
> Qualcomm wrapper - is not described, so boards can only use the two
> ChipIdea controllers.
> 
> Describe the wrapper and the DWC3 core together with both of its
> QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
> SuperSpeed PHY at qscratch + 0x30.
> The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
> keeping the XO alive; the SS PHY takes its reference from the pads,
> driven by the PMIC differential XO buffer (diff_clk), matching the
> ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
> GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
> vendor kernel keeps at the nominal corner while USB is active.
> 
> Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
> wrapper. They cannot be children of the flattened DWC3 node, whose
> child nodes describe the USB devices behind it.
> 
> Both PHYs must be described and initialized even for high-speed-only
> use: leaving the SS PHY dead does not just cap the speed, it confuses
> the upstream-facing state machine of at least the TUSB8040A hub on the
> APQ8074 dragonboard, which then connects but never answers enumeration
> in any speed configuration.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]


> +		usb3_hs_phy: phy@f92f8800 {
> +			compatible = "qcom,msm8974-usb-phy-hs";
> +			reg = <0xf92f8800 0x30>;
> +			clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
> +				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
> +			clock-names = "ref",
> +				      "xo";
> +
> +			#phy-cells = <0>;
> +
> +			status = "disabled";
> +		};
> +
> +		usb3_ss_phy: phy@f92f8830 {
> +			compatible = "qcom,msm8974-usb-phy-ss";
> +			reg = <0xf92f8830 0x30>;
> +			clocks = <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&rpmcc RPM_SMD_DIFF_CLK>;

These clocks smell a bit..

+ both PHYs need a VDDCX handle

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
