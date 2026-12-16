Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E5A606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eo82w+xk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgJZKAdP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IGmc1HLw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=711YnbTGeAbGMrftjRL22xpmOW13UyrTpi6fgQtL9H8=; b=eo82w+xkEXDhKg+XJpKPumNhyD
	AhNOtq6jR9F8AfZ5AfZHd1DJhoUwDuo29EFEUKCPb6N3lW9lWHmDH3JVo80koDgWoXr9wpaGBzcJY
	9uNEfQles1MH1uMmveIRuQfGbgF7+FBO8jXMXkOP9KB//jqhC3ro37F8SmojqlfbGDshWw+/wL4G1
	yUqHm1NOdKsl2SXWUuLj9nvNQleBryUCb7i2vj7dzwLHLp3geRg3ugRVXDqbo23m97zby7ZnbeYPh
	WlgLZ80dYAxU0Re/arkPzHMNfC1iYxboNlmTBfRAlY8bw4ulrDxyuGg2QMtRs8QkK3+Xa2BPNXQFF
	wnK8Nj9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlPS-0000000DAHF-2cXB;
	Wed, 16 Dec 2026 09:34:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlPQ-0000000DAGs-0wfB
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:34:53 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XGJc2646094
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=; b=RgJZKAdPDb4VrXDu
	Z8oGdJ8zU/LA5e21G4XQnPdoUM0JuP87sWdKSZsprK5BZ7iZGCt58qjsvazwutj0
	g5rv0gcKtnIFROKkoDYNhKsmU6zGfSOSTRv+7YXiao/sQHPqobaQ6CUaL6CWNmbP
	03FsLixQLipavhtXvoYKz3RRTZQ/TWKbT7WGTaPKOZfTSeTfsG4ftRTldCFcVRLd
	UW8litt9u4jsecPqUveAaV+k9HYcopBg2y51KA/W1s3CxZOxtx/6jZtuTklLsQjN
	WwcLIubWS91KB1oRQFJms5+BQdqgeI2BuFs8FojtBsp+G6Yk3Gxxq1UlfIECUheq
	13Ijhw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46g0bp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:34:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4169531cf.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413691; x=1798018491; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
        b=IGmc1HLwB67tQVAIctCAb+3Y6SXOlSJzI1+I5qCvbP1SsLykoKIjLEPhZIFmSTtqzZ
         MVODPE3CTBT408VztLLMrLok0YAg19FG+06UuFZRnfiiXcv50AwLjS/sqqMV3RpvI4bE
         e8Q5t876jPLbTMwvpDTqetwz5uGCO0bxF1BlhgwLwtWELdbc7FpEEndkiPnB9gE7QwZt
         GVPP/5IEtv5QzpQsLrAo7dYl1CvGX/HPLb0QtqgJpfkXORkKnyeI15MPKh1UKAxD5oT5
         cRusexGI9Rpr+BqOJ7x5fXKGpEwFzAR2CvJmpwDCYSQ0UCd7dZi1og/9PHw6igZ4zMgS
         soTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413691; x=1798018491;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
        b=nSCqXXNyH+Kcf+QLZWajAjRT8lzmFDDhElaUzChGagR8OvDM+SQuryLbxww7g2QkVF
         TDk2LOo/99lF35PK4awI2kyaTyzvB3EyGW50mVTcNgEOknHAEL0+0OlYbyTatXVpT4lN
         SZZNAGQSzGDPQsELlFGtmYm/D6+6/Dt9XLmv1lZg6U/dXo6+QPLCzE39QWmES/DEcc9B
         oFxZJqfWauF7GnfuC5uWtNUUrDusJRV2feyAj8ITsUaKig6X9wq9zd8RuUfIM6H3Z9FK
         GakzaWnYrTgTULy90m/RLrZI+ovo2wGVjvhgAqvomVS8Z4iNGHSl167aQSbyqUJMBEEj
         fzvg==
X-Forwarded-Encrypted: i=1; AL+hErE8QgFF+PmXhepNXdCqym5PcMP8gUoCJEkKBA0YklMKNNMrKOzvIxRkPbxf5Raunt72mySs+vudmww=@lists.infradead.org
X-Gm-Message-State: AB4q+uGwIZGM+bolGaIdAGCMg3xajo6QDpdjTY/dOLak/0pjoE8NTt3d
	T3i5RFIejqMMqaMv4nKElZD9RwVI68wesky+EiM75z5GJPu08JmxO2zVgJyTsrax8mnhhvVOJGv
	+oyzSGYNvgN3RxjzMVPq2n9yayxpiDe4xdaJV5N5ra8h+4Thj/WfDmki95CX2th18AyVN
X-Gm-Gg: AZFdTZeDN5NSt+t+0StTcFE0xPaZ9Tp7VLsbiO0WXggHR54NioKEg7ln4gUWZz+SPOW
	kHWfn+UaFrBoYkoXLODdvmnOIteL93QsfTyaYFDOIhKmTvmB4s8ZtOSWBj8psMVezgWfGLcLsBU
	dLWkT6fzuNH0Zn1DmPnlKlkA0e0cabjzD6VTO0Gr0nVV60WBebxOmyO/6Vwxm5NQWfgCRHd/CVA
	RctEPMQADMbRXIb9M5VuBloud1HyXQjNve05AkicWk4C2Ka4agCDVKoFyIWpUSlV2DrxoJus9O4
	7DbflpIkYI2NX15cDnJ2LFxNhS4TuK14I51g98DGuFLpYLdvc4EOk+i3eppaiwdNEVfxt4Nemzh
	md0jVCXUbxNWCli4JQ4M4sMQ69y/dj5q2fQ3/bkvf5Sb+aDWg+y1LfEVwkzFTsr7l73aPEycBXr
	UwZeKAXg==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr38509851cf.4.1797413690599;
        Wed, 16 Dec 2026 01:34:50 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr38509601cf.4.1797413689999;
        Wed, 16 Dec 2026 01:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm61121366b.55.2026.12.16.01.34.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:34:49 -0800 (PST)
Message-ID: <1c05e020-d92d-49f8-8796-0e4803c6f05a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:34:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/18] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
 <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b225b3b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=uvIoIGs-bcT02u1HiTwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: u4RbKC6JOHA2tTcR5_alNf5bEkhOyVde
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX7VSfMXTimXoe
 j5Xwni8u83KrHgs+PmG3greilYrOljU+v5dDHZDZ1HLE10nh3QX1VXpOjgmlyGPf8XyoCgrZ3gK
 bfxEPzDK5l0Mnj2Cu2u5Vvo3tOdanDo=
X-Proofpoint-ORIG-GUID: u4RbKC6JOHA2tTcR5_alNf5bEkhOyVde
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX9Yv72vckhrK1
 NpsZRt7M52otGY8Mu5mONIQ1M2qjLpdBfx3NjEwas/dbrQ/e/jXSwDj25DVz3tRAOZt5M9WAR+R
 StD6ylFi8VOiIS5DfsQyI/bfMg9NAqAlhq5LgziJgB1EjX03BonVelPYF54z2cMH59Te4BY3HOn
 d+jkoepFKG44eKCHrpl8qjMnjXWN1PpZgk3N3uSGR/Zw3GcZ1wsdFLswBFjV9IdXgLN8tUMKuo+
 VAgmCS5gWVUxmX85TVQZcRpQahjwdXwrLuCbxmJqMOKq8R1Sxex1MNnwOrHD7dF8oXHrGzG/w19
 eklIjh/GQyr14+GxXG//+6lOS7flsP7ywHyEI+b2J8ncIEUCSUjWblItACAGScZmaUhceeOV31N
 tQDdPPqDbDF+i43R7v9zMTGKJ2Un3EGtzs4oN1U6kB/xq8YRtFuMHLcJKZUdsuJa5zVpg7ZXs2t
 Ppem6lhEenh+ZBFRVzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013452_386029_FD02ECE2 
X-CRM114-Status: GOOD (  11.72  )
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
> The XO clock is optional, but any error getting it is treated as its
> absence, including -EPROBE_DEFER. If the clock provider probes after
> the PHY, the PHY silently falls back to the configuration without the
> external reference: the HS PHY switches to the core clock, the SS PHY
> stops using the reference from the pads and fails to initialize.
> 
> Use devm_clk_get_optional() and fail the probe on errors.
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
