Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A3F606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MUfOFujO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hjaP+J9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HI1Ce0D/YExp8MqlxMu/yI/ww9Lsco8LFtiefIqNikA=; b=MUfOFujO5qyQKcfrxQlH2JAv6w
	0xiDLUCqZjHDLeTI9zzTOKpbleBFTlPXYKsvZCLzO5Gm3Gycf6gKBUhylqytTVq/fT2uoAn4f9iOR
	8ZrX0KrJ1JaB5fBCUllENiS4vTAmIcH3i1SkFjpzmv+Zp3fqktU+nemcG5o5CwzZGgjk4P7U5SEK+
	xKspvlon/ds8Mid8lbIakhQpiNAQWS8yhOKE57d67ZD7Y0TQytS1tkwjsge3kkf1aR3PY+2eAx8YQ
	BdspIqz0JNPQF7Vqjw7CqQ4hRhXfth9BlDscZ5VSkPM71m9tncgTLnKQXu4979KpTIQtlq9agjmI1
	yY17dS6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6FN-0000000G0Qv-1H8a;
	Thu, 17 Dec 2026 07:49:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6FK-0000000G0QX-1vMA
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:49:52 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cH0H2773097
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=; b=lnmlsXrYElaebmhO
	4h9ntSpcJ8Mp7ZSD/V8/eVyt66VdW8DWI1WjthW0H75GFb21Vy/td17DlMga21YB
	83e1eoou22eC6LNxXI7YuVczuZQIsn9mmSlNXryTUxVM3zWxNN8Lk7aJYUolxCn5
	jZhU1PHZPQ5nBhQJAIb7Eytgp4+wNWlkVbhMXpCkurgxA+wksiVkLqdaEdicAd+5
	TG8tIBE2Rws5YUYYR7c54PZ3WchBnA+jwcjdSKCF6Mb7qANNoCtWFaTJFyxFX07f
	x6qR8a3R4qjQxOezJwRCpxJIXe80ebJD2deBamf1R2HO7zEOby1n6UE2p6hyKE+G
	xoUGmQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2t5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:49:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso483019a91.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 23:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493787; x=1798098587; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=hjaP+J9kT+WoR9tvQjO/xrgGSYriJLwdUL+RQwKtVGCnfABonrCxsax7msKC5EMktq
         9dZ4CSE614ycIDPQAd2on74LGzjQ9jiXJ4IZkV8h3ll/NyyFwqZsbxZsWn8Pb+qyUAmZ
         Xn7iL61ALtm5sWEsz1vWcNid+S3lH4jN19G7bMecgp5QDMQ0i/9U63/JaweAoC8JRa49
         2gDi2Tbem5MBcZRYNbssBC05bbthIpPZixrgvqpIBjYfNtILdrBIkU4bkBqu/Yacikat
         1SC8/FNLOdydEjYX8imoyUiwhjA/p79plhbkoxRXDcGxiqZGPpV0tocpAh6SpRSKBaOp
         nGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493787; x=1798098587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=iNeySsjdz2zZWLYOLVD1ddFG77uxvofMYDt+V9eSvvhMR+Al6kzcp7LfpuuLfUhV56
         hpxpKPtj9tZUOw/k3xI1wDipdPzDF/utbuRbdcIDYNfmQzb3IEtDTYKH0lcjCVsfscNN
         Uf9h6zLWsC9lyutACpsl5m8TSUSHXSAF6t1rzGQzxfMZ/4egIaz9LKQzQoqpzzR9Kd8D
         Bvhm/GR/UDM17CxneafBWjLsjhcMhOTjwRSqtu7jswqS+nC+HzETaC9BrZ7clRDwQWaC
         T8fYu+Jm7iFdGkWOd0w9264DYdq0aaa8U2T0CsO21FwghgMahIrhJpow6bxr3ow9HGFH
         R+Dw==
X-Forwarded-Encrypted: i=1; AL+hErFH+HCNEoVJls16bJ5GpGDMSxN4Z4iLYCQ5awau8Jx13T868aP+HIAfV2Sgrh+65wkmX83wZ9xF9nI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHiXXl4AxrAWMmgEtfezF+ojaO6dFMyfW6pofVN5p80l8sG4rd3
	S/D4DnwGBkBm0GZIXXU4Gi+dcBfhsaNbn11pNsi0xyTkSl9uGhivJHxyjPf+xAg8rLwjsDBmtmn
	vt913tl4/7DYqSyyOv4lNB5cM+i8fmhcF94iAv9RxNWiw+0wXU+8Mbt4cWWxDfqwYt4Tm
X-Gm-Gg: AZFdTZcRM+MHDbuZILuzhldFHyTjtNM9mtvrJ87XgdqsHpgxasH0hy0QZRCObGYuHhU
	gCTV+U+TAx3EUefWy8wAsi9PA/s/oQsq/D5AAa5OirltV0XB9MX0FlEEPcx7PXrPHG+KadsnG9u
	CBSFxwG6dsJHjeXkXRhkoat2df+JsQk7GilrcxTYgQOM6OHuLUkvfSDwLNb0T5Ds/KTReUANXiF
	+0wlEAlOTzqcm6CYXoRUpCuFyYjKIvDoROiiKHaENCzut+IbWYutWyYZo+tVzbxTdUSTOZ4JCBQ
	46XPtLKjieZXDG1dJfIZ79QFCFiKvYaUhyLKUb2ndDjvMemHxUcS7MMUCQMPlYHn1J83XgW0yUb
	E4U4j2J7sUCj6Tk5VVy62gRXXrpWRfVMwiknGbtz6d/gTGNkLWMMleEE6wLza85LmoKVFsrk94e
	yDva/AALsSl5fTznQVefW+1lEDWp06HnbdfULo6xW7PAHuJz9YFD9gwg==
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793151a91.52.1797493786755;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793109a91.52.1797493786263;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm5375588a91.0.2026.12.16.23.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:49:45 -0800 (PST)
Message-ID: <025c01b0-7b22-4b85-9ea5-57b2c84f2061@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:49:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23941b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=5dHLMf0y6Tj-fdnmM_MA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: YrhIJmVc2jsA5QfK-764G0y5r7fZ1W6O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfXzcK5u2cq3Cbb
 E7M4zefNNPu+cX5d546+flzOyI2/RB0DUcsJQTKRCYAChM5W2SHRRqyEqxpDDp1qXkKkdUuhWt2
 3BscKJcrG4EP0yQ/4xFZVYJlDi3mbwY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX75O35mPNTT95
 iX6DrL2flQ51Qe0szvmnkz71Btn9Xe71dQ3W6y+WgJgTzlmn1r2eSzqQ+4c40osJTJxN0mJe382
 x0tnHIQ0tNOHk8h+dDA7ZXn8m5VqNpvdwLwNLtyfMBiIBaMd+amW4RV194K3CqrHJgiZbS4cHO3
 PoTJqWJfDkPcXzhRHVsGmyi6b+z0do+KgWBAkV4bc7va6lJGeKkJ7ZyozVB5skg8xPs1yxO5lX7
 wdbwolv88hK5ShRV7IbMzpRxJJLks2ZL62vdyPeyuIPD3/VXcrqPBZ/j2nUG2DU6zrVkWl2mWLL
 fgCqz+4v7V6IVFh4ZsyuZc1xL0DWgAAeXpoo/Z0RzakE3dPIDBcUXYzp7NlKyTS9wKXTRj8IjeN
 Slirg/ElUwfd1SXWZ+PpWtrxSbY0fHgd7szU2Cca9jSzcE/k6ErU1RmzQgQCg8pDPyy95dCnlio
 qMSIjnJqjPA6jepxZBQ==
X-Proofpoint-ORIG-GUID: YrhIJmVc2jsA5QfK-764G0y5r7fZ1W6O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234950_638907_76BFFEFA 
X-CRM114-Status: GOOD (  16.21  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 14:39, Konrad Dybcio wrote:
>> +	if (hdmi->extp_clk) {
>> +		ret = devm_pm_opp_set_clkname(dev, "extp");
>> +		if (ret)
>> +			goto err_put_bridge;
>> +	}
>> +
>> +	ret = devm_pm_opp_of_add_table(dev);
>> +	if (ret && ret != -ENODEV) {
>> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
> 
> ret =

ack

> 
> [...]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> If this fails, we shouldn't continue

ack

> 
>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
> 
> Can we keep the clock lifetimes bound to the runtime pm state?

Is there even runtime PM for the bridge? The struct hdmi_bridge does not
have runtime PM as it is not a device. Or you suggest to move all clock
handling to hdmi.c and its HDMI TX struct device runtime PM?


Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
