Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF05606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4EVVslsh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mTfqVdl/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L4I08pat
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M8K8ZcjyzRp/iKvJvmXJPM9CER7LJnmNnOb1Mp6p/bI=; b=4EVVslsh43+EO1wA1EEXSvr0hE
	90AzBQHRDCLa6E9dwpurbj0oRxFqcSZ5xnFqcL/EwzM7jcbAEOuFAAMMtSpjDf5Du9NiW/uo1Bd1p
	RxLQbhtX1NfgooPU7DWHT8silabvMmUO83tg4gUqyRs9ZWpkCRNeDI+mKykujDZe/evnMtRYULcqO
	t/ukwzfvS8wubAadRXEbqhcyp7YMxqq7aXGx3pF8o4vc2nOm2iePPMlMyk6uiaeZt/LFINCiFyVDm
	FgnIsMPeLzAbX7zw1nbxeN33TS5AwazjV2/Vtqmb4cX0Cxyo1VIQaexnJCVLExuhgkC3GDsvfMZcC
	vmnplm6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlLi-0000000D9P8-3JZI;
	Wed, 16 Dec 2026 09:31:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlLf-0000000D9On-3h0r
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:31:01 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BFvg3806555
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=; b=mTfqVdl/qn587lQq
	RPUnfLTvyQ1KpmDVKxu6L7USPwa/ybKGMT55IMmIqspTNqZl5mJrndPuQFxUkWvF
	fyHQbgf2qE3Mo+wDDogDsn+ZZjZ2NtADR707WxohRKtcqD/ekEuUQ6NvYjGqIiUr
	nF9Rm9DFaW2u5g2ppqORycAkZ1+mnrsQmw2CwEmDzcxZ8HHi6EXGpXwXqZrHRMGC
	E60OCVUhPwwl0wlTlEJThI82P/lgtqyQmaxJkchzvFNVS2Ll/upouObBamOrboSG
	FMnmBTZygj+lIjsXrUFoEOe/2LO3sc5iYya6K5IAStlBeEmZQQ6NU+7vFgFj2P+m
	O5uVag==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1t92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:30:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eafd730b4so3214531cf.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413437; x=1798018237; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
        b=L4I08patEBuBYAw4zn0zUBycFj6brsupI7YfHphs7sAFeDW4FoXMnaB+dcUMQjq2ik
         uRMZT8GqpsmJpCa5xrtgpZ6aKWX7kpZjg0S+mOY9IrLwALr2hC0e7K7MNHNANYFF55+/
         WX/r5xugov45QJBDoYYbfAmaX5Vp5fxe8Ly0TE8uC1m05xmWPR0wJudAEhIg7mmdia5o
         9V0HxJyyVNNptgRO1dzMc8fyD75PYhVlRdjbPub06NxxceK1A5wsNftjg2/u2hi/3lNc
         IddiRYohROIgsrlKPTUhmef41rVWWezrM4Nnsel63MZdwVnUA+leSV/tQ+RLRrV++QNV
         3rXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413437; x=1798018237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
        b=A+WrTVTuKxrHjbNkCABStn1kgzKF0a/LuGjlFFlIWOzB3Gs5jdcDQOnx6K39azFNp/
         v066NIu4h0v2ZyZEJfj4NbborrYyUcPOoLP/wxJxsawHhPA+GyYqCID8HBhpRKUHfggn
         aixWEB4H6C5K21w971YrXn6EuumhbQjOfQd3VyqoQ/4ey/2jo5t+ojAcWx1W83E+rtOc
         sx995kFPNFCkECSyCZE6jvszb27nBjfZa+toe7yJWaWVPx7U6qGW0PG9P9+cQLI+ZOiF
         Fx3QccDtCyXs22/4oQwIgaq2IHp6DvefxgP8wd28XNn3qsROV2Xv/CrpBsM3EU7+qHAI
         SGfA==
X-Forwarded-Encrypted: i=1; AL+hErEOqttW8idSgRUY6+JhIaw52030QR0yRDc4eqYdogmj19kkM+oyBxuekEACDYELCbJTNlioa/21OqM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEV4wXOwcNDQwNkIuVQX/clq/CB/+skO/jmAarpLEYPxT4KoO8X
	ejmctfyckj94wqB9kRrBU0mcSHK1/RB00coswphlcWlNugsrj4ogHX/shTUcc5/SFBXPspdVckP
	J513oGdSUS+LkuWlHAzY9DTU4luof2Euh0hP6ZMMaz2UrIS0ffeFvnbcKGk3bqc16c0zNzmut/Q
	Ri
X-Gm-Gg: AZFdTZeG3mDYzkHzs0+by2my22n6oFQtmfZK1L26uf31b0cu824aJ8X/YjANDH7K1qc
	bEvleBAx76wT3WVtm8WH1Ila5uoXRzoBh/otCffMtrOrfQKUcws58Jb+xxZxHwk1pZd1IccAHyI
	KAZkpzCwaJiYobtiz156qBm42UoP+vs8rLf8ghgVz2PelFdR9AKXEGUPKw/Ct/xHVDQWgNXnwbE
	hxobNoPgxIQDrAmPIwodDdqKK/Fculij8MMGsVTfKE0lvb6llikOJvNbBtHqg1aFS47ryKnTc7U
	kg0po09gKIcL/k0tI+IWHiNVLp8KoQ9JUzx/X694TIqR3XC7yFDqObIPEPk/BE06WebQRZQRGQw
	5sAbsORC25LaavXob9ajlDPCOMOllSKpqEIP6o9opGOBm9WjaCamO3qmq/i4k0btQVhg3e8mlht
	pFusnOnw==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr35465541cf.1.1797413436412;
        Wed, 16 Dec 2026 01:30:36 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr35465001cf.1.1797413435810;
        Wed, 16 Dec 2026 01:30:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm60826566b.84.2026.12.16.01.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:30:34 -0800 (PST)
Message-ID: <6cf497ea-11ad-4c9e-93cc-c8971033545a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:30:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/18] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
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
        devicetree@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225a3d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=p8nYo3Dtr568GL8E-tQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: ctWX03BRTJXFc3StwjRmhuPDa75IjKPn
X-Proofpoint-GUID: ctWX03BRTJXFc3StwjRmhuPDa75IjKPn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXzGgr+gYardUe
 bOCW3zSHUgwoESY+NHU6pocAYndvMllHvWyIBtkSnJYI5Iv3sz0oWYcqbryHU5BdEKCCosbgFmC
 wP4/YzQaKM1LTGSPrn1CECw/MaaABbs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXwKQKk8MZB4DL
 jgtUYePbAwtMjP/L7taKir8iVfHMGQ8XarBJVSwT6lAXpttoHDXUGEjK36HwovVQsZAg3AU47LB
 y6PFTdX3liv4pBx3nXeRl3Lbx/ghZK9X0fv7+qjjLqJBdviemfLZ1/W2y+92kUSIb+XIZtArymC
 O5r2Rh6PyfspHN1Hv6C+L2P3LbGQDWH8/zLMavPq1+4yRlYPA19+bJSYUjkNk70crWA4Vtfop2o
 lZtjY4GaRSliRpJq0rRFBqqRb/lUOkl7Hpw5xL8BVKI2aFUuiuUYoBNCAGQp4Rq3niEo7lW7r18
 qjeXa/yQl5PFPoL1Sw/mkzRDK72S0sbELzIjQBUbonnIvDGrvnyeMYDQOgubkvncOo21u4dY3lp
 +sdJ8lNxSZ/7wdz+0IAFAqqO+RizMqVp+yDb375KhKXYT4YklYV91ENLVR8M8oB/XJmtzNn2xvJ
 f3sfrhCQCo74UEqU2jQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013100_042410_B3ADBC98 
X-CRM114-Status: GOOD (  12.47  )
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
> Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
> documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
> TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
> GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
> to FIELD_PREP() every value lands one bit below its field and corrupts
> its neighbour, so the masked write-readback in the SS PHY init reports
> 'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
> the whole register value instead of the masked fields, so any bit set
> outside the mask fails it too.
> 
> The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
> [2:0]. Align the masks with the documented field positions, rename the
> LOS field, and pass only the field values to the write-readback.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
