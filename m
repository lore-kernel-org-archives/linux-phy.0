Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CE4606A689
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 14:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qdqqwAz9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8JXf77w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/IQlJiTZUT87lbXzgluhHgKOFManLSn9IL0YmhhvxlQ=; b=qdqqwAz98tVd5vmtVFk4HkWdgv
	L9l7UZHJWhAAyaUfwFBvMOJqWHgXNceBidWj4VRb9GtrrIPvNnIe6wpqcYG+EA9nQrCEw1RgBVGqv
	YCH2bTtP6YroTMXtIiPMYDhG6zwZfldjV1kHmMo55GWxybmnEZZFj9iORIxvDsFEEkIkFgOJIsX6D
	MvzBA1WTnyySym4v+5M5A+f7Krw2oWQ1I/nWiqB0Oa/h/HYkpEf0MsUrRAMrMgKtkpCaJC16xM0wa
	TUi+MvLkwMeWA/8Y2ed53RfVQahmiLoOugGIIRejyD3b350mPgLM7HC/kIaCYk4XCvQqGMWgcYpOq
	4ZAi31Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIUO-0000000CESx-42gm;
	Wed, 09 Dec 2026 14:17:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIUL-0000000CERy-33gL
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 14:17:47 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMti1498667
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 14:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1c2h8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 14:17:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a4540f2so13681885a.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=T8JXf77wEeTFg7LiLRCj4knVv0VANf5JKz5ZvQ6F2gKauLr43TfnRID8jqIJQtBt/f
         nj5lTxdzKozCps2q80dibZKrDT2q3DVmA0m3ZPXLzIUFxshfrXtY0gKbfvP1Y2uitlbU
         DRojn3nyaDLb6tw1u4y96hsQkc93CslkVaaufRKrooE9tVMfBBlmUJXVwJqoooL9E9L9
         NuiXxGkqZFvgx9J06MIZvqvK37simJdVTOH7pcHtW0/+Nb+LGkmjvgqTGoqAOThlRFgW
         ZNpXMalzxZYa0FbRRmyi9d/I+G6hGTE+tC5W6pW/njo8X1L+hMnE5VBCWmV4GkisZDiF
         K4fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=gPH1J/1g/tvdsX6fYWQYnf+Lg5oc3MGjw3ZE+9Gl5pRapQtkvPIVC9o0wuKtlmphSl
         Hxyny5SfQSwX+paw1sdpQqx+GMgZHVDh5gSlOO22qMP34g5oakeaCWY/EA/MYQsJz+2l
         RjxdSVlmpBffsudQYas2Vt3m9P9RUHUP4vHNOS9Z3J13JvM+cANkqbFo8qwSbcCL+r1f
         Fw6/OlW7xN3Mn7Me1ZahvEpBUVK3WoomUaMsjRF5+eakyiYyKog/Ur1Ezp97CBSLQMey
         gZ5dP+oFcpocy+rDGf0HXF/NyYpsvUssx2y60UeAMYXwHPukmndNw7UQZ+uJOw6J7iqb
         9IgQ==
X-Forwarded-Encrypted: i=1; AL+hErHFSLf7uugkxeG3qztyj8IGtchqQ21kYi1+h8TjcNIPmEG1SFjcm7Rxd9GfcNNuBrqPT9kaBU2rqGc=@lists.infradead.org
X-Gm-Message-State: APuU4Z/8z/8g7MsxYRHkmjd3BjKP2PE3DAou9sLmAqtdpPzQYRdm8gKA
	88QVPjsLuTnWg+oDoGrQoYfRXU96IOam6q5YOsVF4iXZoNe+k6BgAt4XMsNzK4IKc8qhE+h3NL5
	hhHUl77Ygtqd06T+pBvJK5bNsNwGaVMnPeSTEs1WgvAY6MMvw7G6WdxErCwUVCtLZmjcr
X-Gm-Gg: AZFdTZffZyD+cfzRNmtH+IqQGFfXHtPoEEEmrD0cWafW4WcYo/va1Lj7ve+EmoaG7FH
	slSvqW9BtG8URTquW5Zy4FPbZHEZ5bgO3+xY9oPMty9xcW8UXB9/3tanELIJjhCfkOQYjK8qr6D
	q0yMA0fFEid+yvgCKmigNGOlNviXZ0I3sf9/Lwyf19rqM/VcSmYMf4CQMC7WCWmA08sOQtEK3ub
	nxOk291lTTzraLOu+CsnDvMYat3oAp/+mKaZAJUfCgEIXqjL+DBlDOOZl6W+TJSnylUf4igPMMZ
	XnSNt9Gvuv6eTNCgDlA50lVNqX5X5CpmpCfj8rV/X6A6WEViOuc5vBkeQrpfJ4QdvJdnAUci2rq
	vG2AnuL9HsnKJDEnwyzN3izsIlvje7/iFOb7iJbZEvVKgwKUs6cdD5KPNQxMWf3HsDvG9dA==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213750685a.2.1796825863741;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
X-Proofpoint-ORIG-GUID: 4Pi5Q_NfAxRNUZcqQ8d-b3wPYbomfOZR
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b196308 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX1unn2E7NN9GY
 z1lZRSuTVv3ybgyrzxzntEkDw3XervngGJPVmQgD1nZ5in+OZ9y+cfKFbfK1/jB4wEECk+D7Wqx
 Y+R66CCDHlfe6Gc2Xil6C0ZiBW5Zb5gFnkUlDME/OyE2Gjr2MjSaeTnS6QCXIn52o9N7tyhTw3n
 e9CuB+z6Cz5PlOX0lEIYJossgzHsbo4/nzjYM5W8R+DDzpt31q6ys/CyI6deEI7GcMkMqAuBy+s
 Djs1cnD+Bd/gCSOOZFfyVb3NLgvLpgy/wtKqJTbG2M57sgIZjICjI8jy/AuayEQ1xcm6QbHpjGU
 dc8MDRuYQ0iE6taLMcRJT38sXC9msjG65m8A3go9gag1D954LcYcRLPvyKisfvI/LdMjzlixN5j
 +gCsTm0adpVuE5QaWLRk41LOGRaA/jtaPlWwnRd7Vn9Bn14BwnUkR3tDPQ/9O00sJ3QhoTqZPXP
 B2Gey4N83QzzEvS+rCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX6TuR1tIG92+6
 ZLEcfClHmu2595zExzWDyzfr7kBM9tAEZ4VXggmJFa2OFKj9y93sL2DHbMOnS5kiZ3TruTuCpFs
 LW6qu5bi+puolddoRcOw2mXZsitI1sw=
X-Proofpoint-GUID: 4Pi5Q_NfAxRNUZcqQ8d-b3wPYbomfOZR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_061745_953903_CEF4F7A6 
X-CRM114-Status: GOOD (  20.93  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
