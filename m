Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73F3606A339
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1/+MFHS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Brxgc7vU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hNJftowLycP9DBaD1z9S2aDXtt9eQk20+IBcl78IHM8=; b=y1/+MFHSMN0jLDK6GuVF3VhG3H
	TcmIeNxRA/IX1kSx7BTO14G3LEynPVfOxgDFg7Qk5+FRKjBqoovxsaY1a+PP5i1N0nLQqhxyEJUee
	J7I1D69tGX3qQG4XC2Hz77wTzuqdub+IMwXNgaiFTbuXKA06XRo/NFRL2hl1JgZwA4sFlsWQbVZvM
	LLfJnlqsitYW1e4yebBW3AvTkN3/RrPsSPGCSD2eu8qp6sel1QWugXJFfoaY8/Sf3w41hkktsg9cw
	FE4N63AZ2pNgMdftl8xIhSsf2cFrkNgcgLvmDHKi9LGn9KJE4xf/Ecg7WVmz5RfPPoZ7NbWVuSa/X
	EGpM4H6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6HP-00000007hfx-1yYp;
	Mon, 14 Dec 2026 13:39:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6HM-00000007hfL-2hZM
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 13:39:49 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ7L1995007
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:39:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=; b=hBhSqA0XIWXY2KHd
	R/Yt0mhzbF8sf3mDWoFMDZvHhy9TBsbustk00gCLjsAb+syDdG9rSwjWP+pbhu/C
	ns58hhul/b2f0fpE4/c3I78aKtQ/BMmVxzRPeAexiiBLbjUUEESfFRMhYSKPJEUy
	FTUXpy/si1qr7Zkwl9i0LLpxTZXH+G2SPLwifX5+3p49H+1KuJtiPey81fuiO+Om
	pIaeKkqfnuqnnCOX5TAe4zAr2+ULO8foKp5VPTWGgzwPRJBsW02BjlxdhnumQcNR
	DaeMfRw7xPOz0MVLyZ7qbFUwo7XINoYzkM++mSpmmVDZwcJnMdULRXXQg5dGmyCm
	1z8Zow==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw175s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:39:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so13165741cf.3
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 05:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255587; x=1797860387; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=Brxgc7vUNTWS4wF41rqY1e6j8zi3ntLRm/GYDqUCAI6jECYt22ZkBCtK1yeVufqWoQ
         fz+2EE8LkSlUO0ubtSZyeO1lwTgoiWwDVVQoAcK96yFNbOwL4AKtW1ORwSsZaOZAvgnW
         kbcAOGYR8N4aupaQpSI9TCT2iSfFY3zv6LkMoxhAZsqLGMsCrAVcU61kn/kDgqYQCluJ
         hPwQk1YSuDDTgNCQzYgsFh5OhrXqJBlTPEIcu6UZYUhDAf5aqAs4bKtFgYA0YQmU3qVD
         6H/4f/MpmbdYI8DBjvioIoog8wOtNDjIs4kR/WUtPNzy5IE8YcagZpzF0OINeLWvrioP
         qPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255587; x=1797860387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=1t2NGSzhtUauAD101d9uPK4xTn1P0LdtGm/wranUXPX6N5j4iWFwuhzV3KAuY0N2d4
         timobBFeEI0b4uL2jW4SfXj5CMQHKguqWp2Rpu7Eh5T1EmdfAPIDpUSiU2xMSIDxXr5X
         cs6dLjF8AqsGkxVn7l3KX+B/p0wO/4bmZcR4d+6qts//M5wObzw228iHOcLPOmFbc0XC
         pr5Bph1umCfR3Eg1FoiY7qeet5tniZ0j5snpSuh33HOgccbW/ueO6O0BCqlUBsrqg3Xi
         AjO//+6AJmmCnDP3QxCg9Vtpkzwzz7/H+F/UjMvwY1hbTdYf9oO0H7zwUErPpZiSU4RA
         gJTg==
X-Forwarded-Encrypted: i=1; AL+hErGuN8UazqeYq220BIKbugp+h87hGMJ7dlPo9eD9SgN3X3qRsuYq4aRsq8AtDiWk4OmR9tv5Zu56hao=@lists.infradead.org
X-Gm-Message-State: APuU4Z++l80ilX6A3p7l0ufFQ+J9/rz51qcYHrCwrnSTkU667L9uBBBs
	ZpcTneI44WLJjWZJxA8F8Ij+XnSnbX0tizG+tENADZRrlQ0QFnyVx9Eccu6MiTmVGFw5er3enhA
	aESPepaOHTgXoeKST2mTxyoT4ML0ZpuhC5pBnI4izxBF+WxPohmzP23mZ52sfjys+OsEJ
X-Gm-Gg: AZFdTZdOAkQoost/BCvZz/FfnIqzWJcaaekzBti4mkZl+3gFUt3BHlhGnf9i0g2fa2c
	d4uFnGA8zcxudCVxnBT+VbpLbDE9b8XA5kt9NKA8rwBnhacSAhjoj6UtSZkmZ8D45gdaWov8l1/
	BJTZsZpisGRpPrymIx7GRXYi5mUqlu1slo2fPOtiad4zrvXxBhu9iO9T3Y6UU8kw0ws+zsU7h6p
	d8Z86I9a0PBzjRm1ISce6KQvQCJrg13GnjcN5fzDqct8LhTNYmFPFPm6SjWci2x1c+EIcltvhMq
	i+wJX+PqSIgRgs4XDzGC1erQiMaT25+uJBpILwRY9jBeDwM+sZ8B76Ja/50heVWqcFIqyiv30Or
	kqYVGTLKinY8Z8htHQRm99cUGgDaEjlO5mk6OuM7DahfMj8iR/4T6ToqRYAReGP0oBynCzRk=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176523501cf.4.1797255586943;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176522691cf.4.1797255586191;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2054431a12.5.2026.12.14.05.39.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:39:45 -0800 (PST)
Message-ID: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
X-Proofpoint-GUID: 0yOifHQKhmIHhu7TsXa45HxwFHa3HeX1
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1ff1a4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ILMF8DMdDITuNzN3PyAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 0yOifHQKhmIHhu7TsXa45HxwFHa3HeX1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX7iuxXqQ9XWwj
 FjjSymVbWYduQSYYjmbVF3zxXW+vapKHzf507GIzz2esWZn9VfD9LuicN8XzkLq/+Gx8z873eKq
 bKE/bC5nUHh+6EedVqGnjtiQyrLcl6f4o/ddUwyHUv8FyzBBJy+P9+R2UE3ROp6NCNbZLvwppsZ
 ln+wfhCPVN1dtfGAlwPsE1SW1UrMRepz44nY4T1Rv1vkdp9SmoQR2+WzQhT/yVOmTfowbPMgl07
 GwZMczWLGfCpg1sPqtrVBcQPSbQ/v9RIJwXScaiMo9RM29tBOdte0Q8mRa/c+yTigWc7uVuPU7Q
 cC03PQjZR1pIgtVUgXtCmxDezmq3fwQ7UIH41XE65Gb3JS18SihDhbn9hYGyRfR/Y1u0MMtPNGa
 nsx8DE95aAK6MZbgSUIjvqEWhFGj3WhnHmSQC7DIDADX62GrTRsDnQ8f9DRrsSH288H2dx0gzLu
 QakYMsqBXIIxnfQ0X3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX5gL8gTEQ50ic
 kc7g2O6CY/wir2iNGmOf29XYLhJyQiccg+HUcOZRUGE4WJ2UZWWlg/KDlSDo+RDoDmLoRmlQWV7
 vt6QkGodXPL+yG04EeydweAWcy15dHs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053948_703202_8BD9A9DE 
X-CRM114-Status: GOOD (  20.61  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Allow scaling the domain rails with PM OPP, which uses the pixclock
> ("extp").  This allows proper votes depending on requested HDMI pixel
> rate.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
>  drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
>  2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
> index 6c41d064b440..ca3966b17a53 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
>  		goto err_put_bridge;
>  	}
>  
> +	if (hdmi->extp_clk) {
> +		ret = devm_pm_opp_set_clkname(dev, "extp");
> +		if (ret)
> +			goto err_put_bridge;
> +	}
> +
> +	ret = devm_pm_opp_of_add_table(dev);
> +	if (ret && ret != -ENODEV) {
> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");

ret =

[...]

> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>  
>  	if (hdmi->extp_clk) {
>  		DBG("pixclock: %lu", hdmi->pixclock);
> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
> +
> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);

If this fails, we shouldn't continue

>  
>  		ret = clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {
> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>  
> -	if (hdmi->extp_clk)
> +	if (hdmi->extp_clk) {
>  		clk_disable_unprepare(hdmi->extp_clk);
> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
> +	}

Can we keep the clock lifetimes bound to the runtime pm state?

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
