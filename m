Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4189606A332
	for <linux-phy@archiver.kernel.org>; Sun,  6 Dec 2026 10:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIWS7Knq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gY6wQKRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N08ARayUjgFH7Pm714hmhQhqaeSs1k0Whl2n5SeMn1g=; b=oIWS7Knq0KViLns/afuBr4G6Ia
	jCOa+gKfS+0a4IaWepGsoZP9PMo0ckeogSBqhUDUWivzVT3ujKRoufDIEO5oESgBkZNp2OA3sxt7e
	YRVWuKgq31AChyLQylTDo8YUBRHN2Wx1FXs5AKktK8vFglhf1MeD53HrLU8sCN4nkelEheWTuj+DZ
	T2LpKZF4y9dWhp9lRbY8fkeJceAax/YOINdG5Nm6awAa+jHkS1QkJOFNW4bD/v9gc29+NbbfSRyPK
	paDJGPxpi2jXMX2bP31f2X2VDM52od/rICUsxvV7Fj8Jc/2wXUvI9zSZvC8Y2IV/mZI2s1XNxI8u6
	9e0e1iIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9Cx-00000003TBG-1fXm;
	Sun, 06 Dec 2026 10:11:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9Cu-00000003TAs-4750
	for linux-phy@lists.infradead.org;
	Sun, 06 Dec 2026 10:11:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a3jI3460815
	for <linux-phy@lists.infradead.org>; Sun, 6 Dec 2026 10:11:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mDF3CKoP623bYAW2w0hflHZi
	wca00YCK+7Dk+MVVcqs=; b=in19SQRtiwmZgf+9qFS2LLrY2Fg5zrqe7+1+FijN
	9ULevhUbn/Ntslr5u9BDHKlbHRdfbbVFRKewyPYgWgwJCbWFPGNerpW9m93QIOAL
	LocAMGNBjWYOeIwrse77zVvmz4cj4DxtpR4IoVK4wBu83nsl1B8kdtQEz7Z3HBde
	xD0LlnPntXQ7R8mSFv87X11vTE1sU6F6hon49lIhAnherluqfGmUeH8D5gUdbd1o
	t5d4J70Yg+NS7RVr8GtQLnq5ZL1F7E6qRGO2zmgFc5H4R2bwEq1FBQV3nCIie1ZU
	7qkP1Gl/YIFgSzMwr5TCyeWzp/WoRouoHmUU9+W2tqsw7A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3apv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 10:11:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso44908491cf.1
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551859; x=1797156659; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=gY6wQKReZLuyPK3KboC1oTzk4KIyy7317lRDCOWHi8p/ivBMRG5gTMKKY15t+0HLAA
         G8N+Hbi6Lc/a5sIbbt99fdFYn7q2uAi7TUVNSskuxcNSzCcO38TY0kU4XN8PjzbCBi3w
         dAwi54a3c+b301BBNqti0nQbR5ARP5k/IzuK8X5PD+Tp8VYROvr+fS9HESJeB+c2oU+P
         dZNfHUK0qYF+HJWBjE1rRgy9w8XLzaQ2HekNGKGVGePBzGQZndQ5bGBHORyYVAClxauz
         dhFpqMNoWD75E+mMsXR0s0pp81VBGf95slehkGG4FUVZgccKnrMuUXB62ad3iY8nHyf7
         fNZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551859; x=1797156659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=kfmS0lg+THmfQ4eKDN7pNwvm1UpVulE74LYK9Wdx41jj8Sl4WZlfu5+gYZz+zVKmig
         i1oy5tEk9IyxxdRlBH8eVgahxn/0cmkMp+SFiMTsBO/N+js1XGPzeZv+5e0QhkBvjJnE
         bhydIqni/qy8u5Wy61aULkYs3V3qU4ZJPLn+PJ+sJXi5Kgqe2/gyQCIbwI3j29Nyvqsl
         n3UbrnQzFFBxW2IS76p3zY0GmG1lwIsKOv9Bq5OygNCSxA/r4Dz0w2U0L7OgVh4P+18C
         qox06NOtTgzjTOJway859KZ9SDENrsuw6zFR9EEh4iWDzKA06UWl+ba6xjThMngR4q5e
         1xmA==
X-Forwarded-Encrypted: i=1; AL+hErFXLio2M4MxBmqNUQV2uVNlxCLOsdiFCmrzws1UqAmnTzlU5U+/lEBMF9EQUmbuiIKNoicRmtPEzoU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8MqCfURl5PhV6Ablygd7aqYv/PoUwOxocf9a18k51nm2zm3+pS
	c20DNQ6RF1eijeXxq8aR3znLgMLW/jx0L1lubpTRrk+qGAYuHR0XgVrbW12EuAnSO+fZjoO29SU
	OVbgyUhGI/ucFTJzI2HA22V33joVWZPgldJRmq2UunyzgsHteWN76njrdN0uBEMxA7FkI
X-Gm-Gg: AZFdTZfQ6CDiGxBe4M66vdM9pZ7Pk3G2oBGL1daRFRK5Dn23IsvT3krmwrzdvqyaEdv
	AlPjKAq46qsPWN+bqT9bGYN+/tLtMnznx9PvSzG7eyPXsT0U0/HHE6b1O/5n1orK2oz4/mR06/c
	5rhRmEjXnj5zEn5Sp5cUgCRPAWZ3CTNOP4IbJ+IydEIVyc3LN1HvbK15wK0HrSOWpSfOaDY0Kbr
	K320Jzbx7bRvHb4KAuD6cPxxFS8VdSCFJmMtLI2r2o/j3Xj7OhxC3BxfT836O7axZ82Ki3LLss/
	lt72NJ0heHmBBgaqq8JEsHA7FkLgBayFHUUwVTcJko/pNEPApb4nXT1T0IsQKKPzaLPd9KMmv8d
	c5Zw7ArVGCID50+GkhIIaYkyCgUbDbtU5wNoGCQJllStVITSPhDqnWI1af3B5JXEboTb1UHEvFR
	wJ8UIOix6OAxmGEY0MzlQ+xLQ3vC7j8Sp190k2vlz6r+P6q3WPm4Zy410O7xMu
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102837001cf.52.1796551859336;
        Sun, 06 Dec 2026 02:10:59 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102836811cf.52.1796551858911;
        Sun, 06 Dec 2026 02:10:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39dac32f5sm45640e87.3.2026.12.06.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:57 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
Message-ID: <qz5ku4sw6tqmqigwcwohk7roajrcwbugo33eummvno2r4tnts7@aap5czd2um6p>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX8vOn1V5c7IMk
 FCuJnlYHJp3d3uHC/1GHNFRcUqb6cQDPx1tE9ROPsUXUZnHk544Xko8pB/0t71W0R7sXIwTyMCL
 AUkpxQEGtOED2OnVZWXqUmoEW2Gb/DKRPVKpLKvadt6zc+r3Rx/4iLw6IyMEGFOIV3bLWlaCBbD
 mVlNDsHr0n+khOJLab1c1az1UbKVUOFRpS7ZSyyhQoihdWDnqTYEYppd/zWTaz2+9EkGNVxiloF
 AVXpNqRvg6jX+VkX0ygBvJn60CGyWlMzOIh/TdM64INS99Wz0qheaKc7NIh/wtlo1zKWXGxFV2J
 oOuoJjFZtty8bEgOpbUe7202MsezfQ1XQng/mta0TACcg0ANmvdMxDpsaxMVw93ESrc7GvaB7D5
 W4VsXWvhb3gjYYtcTKhrcqIAVLTaWDLDUiv2ZdD9OftpGlVar1EAYLjOaKmYSzh5dkJzD2sA7Wa
 3BjGkb98BBgv+/qwhcQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1534b4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=mroxFQsm661iMlEVpzsA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX5Pp8BZBRWg8t
 xBgjdMjU8Bfse8YZRcFwHhoSqkHA2XIcL9y0HXQJaBsGsFJ15sEf5X++bjl8hPpyuzvxHO6ZLc8
 u9lqFM0lMKtaZmzhNh9phPj4Sg96EFM=
X-Proofpoint-ORIG-GUID: sRQ4DHmCs8Hjs0ANoIgtVZJ2Fz8tF1m5
X-Proofpoint-GUID: sRQ4DHmCs8Hjs0ANoIgtVZJ2Fz8tF1m5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_021101_072793_3BC50F93 
X-CRM114-Status: GOOD (  17.99  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:06:18PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has two MDSS instances, each with two DP controllers. The IO
> start addresses for the first MDSS instance's DP controllers are
> already covered by the existing SA8775P descriptor table. Add the
> IO start addresses for the second MDSS instance's DP controller.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index bc646d172abe..8b1b01af11cf 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
>  	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
>  	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
>  	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
> +	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
> +	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },

Keep it sorted, please.

>  	{}
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
