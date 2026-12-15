Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8FB606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DaECZQVL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=itmqq4s9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yKz3QxtBzfwWMwNfAT7TA5dQrNatqE9sHMUX0ubLFZE=; b=DaECZQVLfRhIFiZQZpFWI1bnDX
	0CEOnQRTSgIMDMa8PwjiyOHnLfrxwYXHXHtRz6T1AAE5pePqJomVqzKYgp8mNIJF2IsdJHT4ND0rQ
	ARHItCGhrEGpGE/nywc5gD8C4si06Cp953/3taBYNScuC6Q5atMEh+8x7egRL/c9VB0A1sTLWAJYA
	IBJJxARPAyaeM1VnYSBR9txO8k3cKMoiBlh1SWbw0WMqgQMn4WaTLLcUNW4aJU8NiaCbECgNW/CWN
	N/LTGFlVJmcwDFfToV0+PpRA80/SztcyyIw8jus4n/QS1On1SBBjOWVPHtmkpfIygqX0sDC+QsM9y
	lK62xZbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXSZ-0000000BOOG-3yME;
	Tue, 15 Dec 2026 18:41:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXSS-0000000BONV-3jxG
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:41:10 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwwXG3110043
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:41:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y1v5t/Qc0UqSGA/siIaJ6KBf
	aS0NBfEAKtL7001KKPM=; b=e1Ozfe9gVoOe14IZC1AjmIVc5oYnsx3AQ5xb/RY7
	4/X9Jj2XhIxeO0I03FxQxULB7kCkPZo+F+unylcslqRM8xWg0HfJigxI3SPfM1cD
	hMQ8gxYc+VMlanqOwglOWzOWLwpa5Gd+K0Zf8AJdj4oQyGtZaVSNHrZRe24lCHrV
	w3gR2IZIStSNRBXgM4vSiPILxfi10Anvb4uAIM1YPtJUmRQykQquwBYy1xo3ZBDJ
	ZuNJj/rXm2yFV2ih8mRk7tPYjXHWmToCgeYLbHOzhRhGdHke/dMj+LNOwfcbuRf3
	dlK+ZRZZ5BEwBY5sKejKbgVsdjFXAwjvJDRjvapyd9rnlw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43fx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:41:04 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99076c676cbso224763241.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360063; x=1797964863; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=itmqq4s9nQw9lFXh0TA/DvDV6zbcZwgVrRbcElnevh9jOHWmocjIcgoPkHfRBKiMfp
         /qzKcz0dZqCdZy7sytvQ5AfZ5qvJVlH0SVVZgQ7J4xk3cViMz0Z1RM3rYILvAnJyeONv
         KCW8OIm3WTlf3xaRu/FBlYRVEQ3FZs2im+1IN5x4Yh50/mcg7vTfhToXjzbjQ5PixL5G
         rhyAIQwRxQ0qnT9+EuHvXaeud8oc9aBVMSqGNQwIDYKWlhpDaVw+XGCQVelP+YyWzfxc
         G2GGEfAYvnn2qhHBDVE3zpx/s5GQZ0qRdAbYMGMU5NQrzLzI9zAfOyKkzBUWhvXzpbI/
         +1dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360063; x=1797964863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=G7oCCJ6sJgof+06jHawVNgrxa0uF3vWUvhb1oWjlFpWcFp9fD6nm5U3wtMQKCVNYpC
         AyMsAezGjGz25AiTO2SfpdfWJcCdb8waOYlT3uTQ96hRKxpnUvQ5nTUay3v7WcganRza
         PX3iBvJBG/N1UMRzu6CV8eIh1PMLPr/7j46ZQkkeBbpUcpBozmMtJKKpRy5QY2nXe8mt
         o8CFZ1+8o/pCmOW7k3M9XGS1xuWivhYhyC1KNm53tNGuU5nmL9zvHwCqk5WI+HsAzSMx
         ZQ/af4Z95RmfLxOnohk2iLtGvdD0ThVBMPaaaCLPfqILBFSmcm007wZJx9XAylGf2X7Q
         ADjg==
X-Forwarded-Encrypted: i=1; AL+hErFD8rjQFTcdcpo71+wxaUX6fG0yiIPISdPdcDLrfuIw8nlU1cYxh6IeMIvaIlmDWn2e+QdnMhjiKDE=@lists.infradead.org
X-Gm-Message-State: AB4q+uHsKiItmmbk0eGnE+NziL59UeY3G58/y4REi0GYmoDJlyUyeWfk
	WFbyykwaqvRSlNhRef/qViT1lmggnTP8vrpAhJyVzB7aGburvs3qJG8HKeVn7TinsWp258DSuBQ
	EBAK3CP6N2Lniph/kjVR10JVdsGiStamdic32OaV3xQHPsXBS8jCYmg0bYIyaCxXNFrL5
X-Gm-Gg: AZFdTZf7Dr1d+b1NiLx47ZPMueXIc1ycteGrhZ4n3GFexIgfV9F4cN51TTKIZTrMfU7
	JKYgHcNbFemvPLE/5uz1x97+7QeuC+8ztaycGj7sXHHomcA1PySCKEPthCJ9uPNLa6i88UgrHH2
	GQMCCfGWcdQROSjejK0AWlfgnlJULxPh4VRq5exH733V7h4og+9K2O3GKOhEHwc5G8mBySfQsDg
	CHWTB+EhCApXHpBjtrAc8SUk4UfoQTijLZ6V6BFK8syC3zPzpoOOULDXzy6U2pvociTCES61KJ2
	ABGgcGD3bKCeRKmnbMnlGsg5SdfWPPQqez/QQG9MpDoXxcG0WuiE7/nMbrNqdTYZA8VPiWSyoJ2
	VTtPaGub4nT7ZwMRr/UIihi+VLzVigXovpqVb20x8OYihsKLda7QZy1K3EDcT2Tqm7vU8/5ctS8
	P+94hrNB1ulv/vQ8Ob80IPPFquh3nQOj2w9NpNiXYRB/5GdxVlR1q2fUmqYtXZ0Gj2nk7Zb7yA
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307896137.3.1797360063309;
        Tue, 15 Dec 2026 10:41:03 -0800 (PST)
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307881137.3.1797360062738;
        Tue, 15 Dec 2026 10:41:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c80bsm646737e87.57.2026.12.15.10.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 20:40:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 03/10] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
Message-ID: <2ruutrmjmwqnc6rau4wkyaocynro4kp4xfzaf3kwgj2psturz7@46ncjpnfxql3>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-3-e5f93ea76ffa@oss.qualcomm.com>
 <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2189c0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=6nj3s22b6mMzZfExMwUA:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: wnux26M36cy4PE70t4yFddPUKhVlBaJz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX++Z8Q2ZtjWjx
 clpOAhiUz7HmKcetwtkuzB+1FNhUnkitz6ZzDKdZgUd4DqZv4ndsTf0FNxLWLZZwMbtD8Mecm+f
 yPAsyj0D74NsaG8WEDsynpI/HH1OcCYZxWHfD/r2fsXSFdQ4UHxWtkHJoDGQkyVeW6TA+QWqbnD
 yy4ywo+2Ed+TrGZNKlbd3+SQUIinCNyhTpM++qMpeseYxWQVwsUb1H8SpkgIye4r/keCO1Ra8Hm
 yhUoDGk/CjZwbNQ7dPD3qzIKleY54YAoe0TirZykwMSK75AZf+Q3Un/wI8TZIBXlwhZcvIQbrIx
 fZNlyVui1dxkCedgUGaFB93GBd3EAGDTv67ruA0clqQVLHAIkKPwTI12aOBIP4QdH6/aGFmil9M
 nRAB2CGLmbzZeX7Xux7Wle3aDVadrwEIarmssyoowqGgYzkAGgoC9mzACmOY7G7IkpGzbJ9X+Jl
 plS/b3m95DpoDqjMySA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+4GCUimER4tD
 kt/QlKuyFX7uy3viY+671kQROEcH/rXIVtOz8EYIOnyrolTZ8xNXQptSU4jE+imZlO1OZMz5rNZ
 Jh+lhns7oWvZgMXL56qYJfUi0AWtZPg=
X-Proofpoint-GUID: wnux26M36cy4PE70t4yFddPUKhVlBaJz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104105_274799_9E0AE8FF 
X-CRM114-Status: GOOD (  20.02  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 11:55:06AM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > With the cal_sleep (32 kHz IO calibration sleep) clock running, the
> > HSIC PHY engages its sleep calibration: the strobe/data pad
> > calibration converges to different values than with the active
> > calibration alone, HSIC_CFG reports the sleep calibration state, and
> > the port no longer detects a device connect - an onboard HSIC hub
> > signalling its attach after reset is never seen (observed on the
> > APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
> > register state against the vendor kernel, which never enables this
> > clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
> > registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
> > working vendor configuration).
> > 
> > Stop requesting and enabling the cal_sleep clock.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> it seems to be used by the slightly different xhci-hsic driver for 8084 

Yes, the 8084 xhci-msm-hsic driver enables its phy_sleep_clk, but that's
a different (DWC3/xHCI) controller and PHY, not handled by this driver.
The msm8974 vendor kernels (ehci-msm-hsic in 3.4 and 3.10) never enable
the cal_sleep clock, and the HSIC connect doesn't work with it running.

> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
