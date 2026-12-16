Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE18606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCZgBThl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA1ZjLvG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZToRiBHF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7LuA0fD3fDCEShRyPO0JSZMjGKQR0UfRluCiFtySs1k=; b=sCZgBThlleZt8aXhwj9TA8b3sN
	d5RQGSUG1XUtWl4c9zO51xb/rUuOuM03qeE6H7yy9GM9Hi1zJIuJ5PnIkWF8SExO6T3xvIIDNhpnB
	6kJEljZvzl1Aomn3f98CchCgEQtFHPpcPUWFc+yFFFcZ6EbCXyQZ3KqvmD82PYEAnemAnbRAy3Pkb
	YZYOnO3NWeXMVQOBDUiYR6UDl+e4N8bl38Euig2d09k+T2Il/2eQLjWNlA/ZDq+QCI2NQ0wEQjtLw
	IYz34ToJtjPb9FveqBK/bscTvujADMxc6JdoipbQYJXhZr9bECJIapPgC2TCzNYsliz0aAta67IWX
	rM10JnMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHa-0000000D8nV-1FTR;
	Wed, 16 Dec 2026 09:26:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHT-0000000D8lK-06PH
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:26:44 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AwP23435772
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=; b=MA1ZjLvG68CZAsdt
	yXVCWD2x40Gpdh3Nl6EAtc6hBPBA/kwsYyeKf+Fpn1wscX/XY6i0gdw+L/NeuYz6
	dDS9R8IF6ZVN4W8IF/mFlN/tKF+USxnEXbu08tUMzX1+TuAFoAIo6WqI6sBeEVn5
	HNUU3hL6sxDtD+pS59hDZTmNM2NFSpaQlH7glqsYAdiT7Dyod0ToKCuXYL6vcfyH
	apOgCOho5xtXQJMUxG9yV50/TgIM+5wui0oi2Ej7uYjM7X2BEyryf8kzP4J989Ui
	ocUoPsEd6AJA7xpZaVAInLxmsuwd3QZA7nqVft6Mb//LiqlN5/YkTAfFjrDNyao+
	hQB9Hg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1v3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:26:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9460411fce4so17347985a.2
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413198; x=1798017998; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
        b=ZToRiBHFrspjetBBOzB0UxT2ldwFewSwe93WkWxgAyOAixPIVdOqAsNuBN9UAWcY4X
         apozEFLDYPsmKkdhSd2+5Y6icwLg2zEUAxTkSpJewErkwvCVLlGm9uDRLiCHGaj87VGd
         akNwGHLDp1jvwST91IeTK/rGzdl30KyOfW+ZE1H790bhKwTVZ79b4kPfBbsDs0x9NWDP
         ZR3gtqxOdtnCVq5MYQCSk2LN7h8HiIZUQKneS8knMUHhtSOCWJ8BZLi+4g4nSagIuYsi
         G+UfVe3zbiD+O8lq0TohcIt1h6ihqqS9SFMhqiE93OoJJbCZvV97FjSA4/NMG/+t78WI
         jVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413198; x=1798017998;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YaFOAtrNM3lFDyt76Qj+kOBqHjyFmcujIf3ns0HT8cM=;
        b=lmc7rvdfmdZPX0yCTOdRsGnoIiElNU1Q7YTgbRXFtS/Rscalb9x6m4HH1y1+op9qT6
         MS/oxD+Qg4LIMA2Ii6Lg8ZTg7VNVEcZPFBa/zv8cI6tKLvLLc2yvDRTpAGqOVpNpWAkh
         gVR6rfLmL7+81sE9niNex8fok0VtwNQA0cDrw9LomPjHVM+I9RkaKRb2cPiLmWMMeTft
         DbhehSFJFMvUtL10VaXdg9PiRTpbs2SKxRsqw6PU/yUhpOcJXwc9TvzAXqTlK4UtMvIl
         nJzsrjo0VHQQNZJZOEW+rzbjitLQc0vpUWtK4aGra5VEkyB4m7VnFY7XbO8OGuRcYISm
         q5yw==
X-Forwarded-Encrypted: i=1; AL+hErHDjptON/ocrKh1qjWKjobjNOwcOVvr3DdhEz5aFL7H2f1bpxdPwh2U4aPZgluOXA0O07OkWMb682E=@lists.infradead.org
X-Gm-Message-State: AB4q+uFphn8ZJV3dpE+ZaYFcZDJ81L5eLQyxH5ksFwIPB0h6Tq0tngTt
	jSthDGavj6AdsGoBHRx11PaQzSQb4p77dloK4Cv/4WdyH/PBHH0X930NNTdbtlBYbC4G2CeGD4L
	M6LZv5meHFSr9paXOgW7NDQ8YC6CHIOvoxF1z/NrhMOl9yMPi1DZJje/2nHEDMuQ2dxrQ
X-Gm-Gg: AZFdTZdNfIxLBdfgRSBefMwAwt87V6LaNfzlTqRjNoH2md8ynuirqo/i/RRtHapmvrD
	sO70bYGM6DEZGqOzF+ZBu9l5P02EoeiZx3qyneaQkrVRZus3vvXC8Uh7nFCCt0KSXTXTcDZrqMJ
	WWNCSNh15ySSD3QBdo3rbLF2TGg88MCHIHf9FPXrgY2k220h2qAApIDGBNLu2udGTgXLqS53Okl
	uhN2INA/1aeRC4DbeltIwwpavdSPSkpa5Y0klSmFDF8D/tlYrN4FRcsjScd+btaD37r1IrS6CNP
	VRSBV6CBuCZQCqajUeAiGP6uzFFgVUvlywpPPvD2xn0lRnsQ8qmii9OHLmZ9Wjc1AomEvMJaOo3
	ozpuJLKgJh1yI3IO4v1+AVziuGBQvwPsW4ldlqE6jOxbN7pK/xcb9dB9RltF7EmLPypGwpsYcba
	xQb6B9sg==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331982185a.3.1797413197726;
        Wed, 16 Dec 2026 01:26:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331979785a.3.1797413197243;
        Wed, 16 Dec 2026 01:26:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9986661cbsm422905a12.5.2026.12.16.01.26.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:26:35 -0800 (PST)
Message-ID: <d436de34-807f-4f21-af44-aba95e05b103@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:26:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 11/18] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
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
 <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
X-Proofpoint-GUID: ljcRh9J2B3yt9Zp_OopnXhRt4DpSSAZz
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22594e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=NmraHmMJ8yLpe5Xe7oQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: ljcRh9J2B3yt9Zp_OopnXhRt4DpSSAZz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXxSrGY4wv8wmS
 RsqWuYKPGp/PIJGtGD6uhyhZYJI3tmwGy5eEOq0XPWFVKrzkPltgSu7QxaleEna/lSlSucfIcWH
 MpsjgOvRHc3qXN3Nf8c5yyTR7li/+Y4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX03bWNkwHY5RH
 11DqkpP78ohDWB0gzojrRqlfh508m9qIQz5+6k6OKoOtg+xhAQg55AvAFFRFt2rZcD/GXF/Slpf
 L33CzYqKrNzxtwFB+AKRZxmWM8b+NMbkgYF1CdjRGzDdviFxaiBw9iMJ0Baz4OMRLsGjBajmtkO
 n3RMO9Z9sZdnKucMsCjm09qLYH29571qE1akyXAgOydKiSbX3w0C8u2KhAEQPc0BuMvAw19MrwP
 4ctPeFqalin/Ae0QsLZvSAh3ouXWcA0XYfuZkqg63d+Qx0ioWjAwNHCFci9etXsRh4knEmJGLD+
 2Hqp2a7zvEjnddjB7rxBJhy2UQeKBFbZPbb2/rrD6isBOpHewX3J6C6K7U02H86e2m95xSX5hWT
 iyAAftfDM1yx9RcwK8jVdOhUJ1yXeOvhvpTq71RlzTAK8wuMaCReJ7TJo8BtBu5rjyTQqEH6f2W
 Yd+wcYKsl4x4CZZe/NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012639_086745_32F3D11F 
X-CRM114-Status: GOOD (  10.57  )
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
> The driver reads the transmit de-emphasis override from
> qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
> so a device tree following the binding is silently ignored and the
> default is used instead.
> 
> Parse the property under its documented name, falling back to the
> undocumented spelling, which existing IPQ8064 device trees use.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
