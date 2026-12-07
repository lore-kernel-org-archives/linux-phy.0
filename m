Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741F5606A332
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 08:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CXhENnxq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZirtcz+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpP2f3to
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fut9uPovrzBD5+DefOSW9ixIMawmjJEESXQVNButPnc=; b=CXhENnxqAvhFoOPqGlBS1k5xd7
	SeRwilytBkjFBHaYtXFIm9P4GjHOJ8CXCQ9JRhhBiNVjYkAvXe2ebjY+L0XsU4yPlxQW1u3R5DTJ3
	JwmvE27ZswIH8So0y2RoEQbXZmYZ41FU3G5VFTzK3PSiRUiYNt/Ecx9tVLAwigJvjI/Wm9AujY+Iz
	ZO+/ljHJL75Oi+8X7/D4JBjzuV7ljtNWqMQ+ImeCdu438EGozz5oNVAC8a4cTbo1s/ojidfBaSlBq
	6/S8CvIUaye2SAJp0MmpKBedjclHi3uPl94Z1ejG22zTyh4xQGQ6IozPUS7XHKegHWwOuNfJ0T+It
	eXmd2jcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUOG-00000004z4N-0sec;
	Mon, 07 Dec 2026 08:48:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUOB-00000004z3F-2u5U
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 08:48:07 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kdVF334136
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 08:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=; b=HZirtcz+b1o4cjWr
	m2RPE6PVcbIKEnpAjKXRJf9x/e4GMHWZS35F7hzmBAlruhdwJcR0udaDQVMAJHl/
	Yf6Ng14pEp8AGWJHAqTNY1RPMklJR20qEndwmrnz/u/ppoDUpcJGePgTDTrQ7lb4
	LRzm7hLh+p+WQF19VhSks6DafcxZfm2nCeNGueqC9fP1726D+YcRKL3v6lMQKXQe
	2XYJ5akqC8yAAYX/iDNJxjBY1/EI1zHYZBkdoR1caIWnG/auGUnnJzbPquN7emAa
	44UQIpAzmImVmxvmxGcNky7tuPG9ma0nwkhVT/VbvRHKU6awAfpM7TUi/Dg/1j4g
	cFrI0A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gn6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 08:48:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so2273264b3a.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 00:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796633281; x=1797238081; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
        b=EpP2f3topWF9Inlu/ul7SM6vxG+tVcYV27L2l42y0h9uWsvEZchvga5Z6JQdAHqMf1
         ONl/rJOKHeinkiZtBPMUDGfr8nbgTxXIQ/vTZL4SYdkKl0RerygrwaU2ydWtx+waksVu
         3qqr8l55tEH0ZLVKCT6RWOwx6AXKbLfC2DpyYF4cxTh6TfCaSSXs+pb5KyNaIo1aItyd
         T2Mbv0WCrSeYzSPXH5RqQYe+AaZ6dBLAvbiBchVng1jzc7bNMufd5HXK1XxVSg8QpBWx
         AJ/oEp9cuYV2gRJMoiaOz6YAxQJjofXUjSD9+YO1IcILPvywwjTJG4CdIpGpaBvl/gBG
         8lvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633281; x=1797238081;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
        b=JbqmFt1ms4j5KrD7f1+anv9WhxefptAMY+NaYa6xGgAm4p3Yh7VrpYg4SugkLe1Lhi
         IqsQu8y8fhO6LXW9h1HwIjnJS5j5mHH/SitAkDJDlGJAqrRb7CSnVod0kOnUKxUf0Vlu
         J8RSW43P/MjpUZW2dHy4pkuV+ddHr/zFqVUziBwOW31FPa9eoqt8GRwj8tENytrTAktV
         d4pmdRFarlAkCgS3F7Bh0UlhWehtqViFc05qMNkApld0TkB4IYXpyWux2r/MaG0KZMbo
         WRWJtTn8rpEU32JfkIIiOcd+gYmS9LVOdVMggm6wGlcs0EtEIYnkoZVtysFGSc47IGQ5
         KMxQ==
X-Forwarded-Encrypted: i=1; AL+hErGyS2xt6teTAEbX2CquHs1lZNw44wPOnQomgSTLMMpqK3oDvDVF7V2wmTembzc7KiLYB4DIUIlmbAY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHs+eANdRmIBI7UGkxksboTX2wpsgTj6woO5lV22YptcXQkR7fk
	B+7hSd+7aTf8qh03wrpvu1VdkvGVR7oCy92Ti5+ze/RJHnKP39dZLa7fCjbpAtHPFJ4+jiddAQP
	fgvosrDlvlqNkcekY/cb2E1OG0BwvoJ0YcvYwMrq4CKbSjxKzV+pj3ov++nJ9jsvFM2T0
X-Gm-Gg: AZFdTZcadnrYznryZk3dTkMWBjrQxT4PKN4vJLavuBosUL6QRopFBSwjk8sIAf3y3gl
	2T5p45g9hguV57l8XWr3Vjap0puTmQpwNYBzob7uXj0IC8HpLKh1yMv68OOJX355aOQteR7113F
	xHCXVARyoCixypDU6THWPzizeLpWVF9NtIWwmqXAOZHTE5DWQZ7SVOzkg7XCS5eerq6sf1ePcEn
	hdV9P2EZ+YGLRVwtx1eGHrah5j5hMI9YwfLUxyts5E0+s6aXIuBJj+R/yClCMfpLFVKg049A6UK
	y7TbKFY0XhWd14eD+Laukn/DVezvR6EgRydfYr2ep4PNOyAXPt1gNMgAuG9+LazbZ7QPuZGXuXW
	hC8vCG+YwpFY+UxFor8MQfBb+ZX21xqt9rZ4VpQ1TxF2nLCclZ9wdQEyqTqOW03lmcCj3eznc7/
	YRYQrXk1NXR+aTad1Khlktk20Tap8ewNrgQQ==
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b5e0537a12mr8402742a91.1.1796633280870;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b5e0537a12mr8402723a91.1.1796633280404;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1341ef1d2sm1738085b3a.8.2026.12.07.00.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Message-ID: <81493247-8102-49fd-8e55-91a8d78cfec2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:47:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253340@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253340@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX3GFJft5klDQ5
 BM2GeLJmbQGq8bXVzQegkrCe/OVhAE/F2xCW3bhPQE6NFodaEbijriebJPfwsA6pDHy6FYYqZo+
 WgQIvOwTHUaEpi0I2RQo/FD26aNujht7qRpxDuNxnNC2IMC7O4r36I9JFxmtLR/JDre+sKXZHEu
 tCKy1njNUprNn8EaV50w0BiYMBD5defHptQkYTOkRizEeSDk3PHbQkDiU9W3v4xV1B2sBiVhgK2
 9W47Ml7t2/Ljh+rPK3nalV98ShVrW/6/wt3l0QvsNAZsCqqU7m0pxrk3ukxyECw6QTJLhNjC6ye
 nqfMLHfQ9DB3TjjVYniL690Ouf8bxnlchgK4ujUdAimXidv11WdZ6E6SMYwgFHZLBlWy9wYi5y5
 ZX9E0AW4JiwqOP+ej5fn7kaOSFGcf6Q/G0C21rlScP9slEbxcJRTPY7MP1sYGIr58Iex7enbMiz
 vBN7DwJu2cSi11eiDBg==
X-Proofpoint-ORIG-GUID: aCy8FRReD9tjWPKNdVU6FaOLt-2TG97c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXzBl4Y983eHbj
 ePfdr56jNuyLf47hARjoV65ibY6k5xWcPOwfikiTKGDtXe7DH1qEAtNTi1D8Gs0dR4dhGvKt/hB
 R414/zVC5o42Wvq/9IchluASuY5xQEs=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b1672c2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CSO7eA40MHfkX17a4eQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: aCy8FRReD9tjWPKNdVU6FaOLt-2TG97c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_004803_856729_E179B33B 
X-CRM114-Status: GOOD (  22.69  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: leak OPP vote on error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: ignored dev_pm_opp_set_rate() error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> --
> 
> commit 9449dbb5b148ba1908675275afe1569fadbaf3aa
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Add support for PM OPP table
> 
> This commit wires up PM OPP table support for the MSM HDMI driver using
> the "extp" clock, replacing clk_set_rate() with dev_pm_opp_set_rate() in
> msm_hdmi_clk_prepare() and dropping the OPP vote in
> msm_hdmi_clk_unprepare().
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 760d4721b2015..655ca0598eea9 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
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
> [Severity: Medium]
> Should msm_hdmi_clk_prepare() return ret here instead of falling through
> when dev_pm_opp_set_rate() fails?
> 
> If OPP lookup or required-opps scaling fails, ret is overwritten by
> clk_prepare_enable() and msm_hdmi_bridge_atomic_pre_enable() proceeds to
> power up the HDMI PHY and enable HDMI TX without the required domain
> voltage corner or pixel clock rate.
> 

No, that's not a fatal error.

>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
> 
> [Severity: Medium]
> Does the error path for clk_prepare_enable() leak the OPP vote set by
> dev_pm_opp_set_rate()?
> 
> When clk_prepare_enable() fails, msm_hdmi_clk_prepare() returns without
> calling dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL), and the
> err_clk_prepare path in msm_hdmi_bridge_atomic_pre_enable() does not call
> msm_hdmi_clk_unprepare().
> 
> Because HPD holds a runtime PM reference (and genpd restores cached
> performance states on runtime resume anyway), the shared domain rail stays
> pinned at an elevated voltage corner while HDMI is off.

ack

> 
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
>>  }
> 
> [Severity: Medium]
> Can this trigger an unbalanced clk_disable_unprepare() on hdmi->extp_clk?
> 
> msm_hdmi_bridge_atomic_post_disable() calls msm_hdmi_clk_unprepare()
> outside its if (hdmi->power_on) check:
> 

Pre-existing issue

Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
