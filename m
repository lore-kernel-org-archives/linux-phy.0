Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FA4606A334
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 14:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wU3pApBY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFSFeEg2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GhqOfvWDVA20opYklWqOm18F7/DnlxPtc0hQQHSideM=; b=wU3pApBYk/aEtwsuqGH/rl2ZAe
	wNBbyWtrSEKlsP7k9UhrPCgGrtbgewmP/wZ0M6hX9Gf5t6F+4KO3d1JEahhPIinkdBkk/0Ue65oDC
	ft4QRQJM8ilMw8USbVJxOttrB1yipVIOLMAqQUCK+mGVGnJM4Bwa7H6UHt0HxCdgFQZdX9ObfH+Ne
	/Zbyg31pZ6PfvYUMAM88TqnP2i2MjkXPU7kSrQkhzAbr6zQ4D5v2/wRegBj9s19GZWzyVCrHXV+UG
	pWCcbcjjsB9QeGm3bwXIVzZvyRkhvdrUonkzG6bZLUMxN5Tpq9m5x8iP7+AJdYCIeafJ6jVgcB0xu
	LfCPXImg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjTm-0000000FFp2-13Ix;
	Thu, 24 Dec 2026 14:07:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjTj-0000000FFoc-2htq
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 14:07:36 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3o9o1283057
	for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 14:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5bz2OL3mpN0BdRWldo/6ewVO
	Nb1CkhidO4BlDQGhvEA=; b=BMPVbILKjpmuhxKsKCx4yaazcNMJ3fFwdd8tkCxo
	HJh+2QrqS/5MbryFtrkcw8VtYc5QRU94danbnTbKorvayYKa83NqIm50b1ixDvo9
	l0vQIEkErX/GiRBlJDm1fCFyA/LTfHG7+CHapkzY29y6dXQ5KREGHWhFSNt+CLt/
	AR5JKXNnytMwNjMfNJnUpvkteEUHQDqbHQxL3GFnc56lteffbX/qsRNor4QciaP4
	sEdby/AkeGC/5DzH2owXVhhmn0lshw/cRkq8Xqvt4bRFRBz7WWlX77uBK7tLa0Dk
	LCmQcYjlkHOqj3cTdu9OOoun0i0RDpdJKinNghsmGw2Mjg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w8ee9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 14:07:34 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd80a5917aso378672137.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121254; x=1798726054; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=AFSFeEg2lb089UKhKwYY921kWG8lJANtRpHLOhSkZ9hzw3Wuj8cmMHmmoqXrEu8Q9r
         O7lud6lTbRyPtc+4WKiErKBtL1GGkc6dxENhrToJJLZD7ZvLLRXNKwlS2zrv5KFQztFF
         uxycaBOMHcITVSa+MSZ5Rb1pnc3l7/rV0ta1yDq/XaSXFffMywP96+D88ouykABEmQpD
         noDFAcxk9pkWXLG/cKIBupLFr8QD8bNrhTW5X56iLz6TJljGJLlfYdYKu9vBM4RUzvzU
         Xto+tsg66WHR+EE2pC+y/KaJAiWe89EhPtorqixmDu66aKLbTetxt757nnIsWz5CT/3V
         tyWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121254; x=1798726054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=Qykofs37yk/99zzHwsqRxA06alio83XCTmQY1nuJTCsM7VC806Be5usNHmOE+4tAdc
         tYVSRqMvu5mPqBXzRyt41VtRNl/m3IJCmZu3RADSl/bjxK4IqMdpC+Jz4xB9Che3qxfS
         eUyBlO/li0H+Zb1zI2MG+6abWJw46NV66UlmYrZWJBTWOAHIcOcaS7dL3rPeSZigdrf8
         jpPRYrW1jfEJE5zJezMPWcGFt2VpnD2FU77AW923u+XrwO6DFXhtQw6ouaJd6TnJ9LGm
         4apmkZ/PTSU1uuqxrwnGmFYseoj4hGjJoeHNLFdtixUbICHj3nVsadNJGuEFMyZ81bFF
         EoHA==
X-Forwarded-Encrypted: i=1; AL+hErE9/CsSWm4c7LAMDT5p5Cfr4y46DFNUzTG5/BUZll8iJg7eMvSa/fiUYX0vbeIU1DMidYxFjlVfZdQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHODy6Z65Vnv2apy7hXDQpqgAGzEHn88LOlhQR2llTlKkOpSqtf
	z2p7j4HzUB73HUnFE0HbFwVGm5j0CbjVlm5RPW904/OOQTDSZBHFzuAADF+Yx4LwYoag/UGZlfi
	3XOVs42bJ6xGgPfygosk+asBw/fvCul41Bn7OzKqXnb3f8BhOe83z4z0l+0SqqME1rda+
X-Gm-Gg: AZFdTZcSMmHYRiVgY+2rNyQ9w9KVvNPYO/hCChcAztHxz9ZN7Z2Fo33NML1x4v55IBN
	V/bmTrIPsY1QOr9Menw0+9OT5KE8fnvheYNKHTjyXtzWdNu5EVFeblmR6cpgGy6xm2IQPBCDjFL
	+VehG8n6j1+kKZ8yLpZeRg/iC0A5mAmVR8HVHEyXVRhnDEQ4x3RXL3XrUSvn4fPXn3JEgaG53tq
	t1YEg5HN3jpcIc0EM5Pd53VM27aL9e1YJlb+z6M6SqmekDEiC/gpo4khyaWpm/2SRQV2ix7JouY
	EYqtkBuOjhroMSUJzJZ47ocwTNw3l6Ie6CroEoBeOyUH70srhsnbeN9AX03+6iD+8C+3yQRwDZz
	uIwTOCjMe6gdLgsng4OEnDSpKaSTWnWGQBCsDVAJnx/ddE2zjqM4yvzjqB1tZC1VkwyA8hmiNFO
	o9
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104441137.6.1798121253808;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104415137.6.1798121253251;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm124583465e9.4.2026.12.24.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:07:32 -0800 (PST)
Date: Thu, 24 Dec 2026 16:07:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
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
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
Message-ID: <nggnv2ik3rxrcyengmrlltjhhkmfhqs6n2orgr2xz2buv3uo5r@jrbxzrjndzwu>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 7w6QOd0uqvKjJ2_aWefx7j82KJuyD3D3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXxaUEcCUDXwRh
 0zFjSmMsDcI7gaH8K5V+mEG2UrajBughYqsGLd71b7MKRRdno0Ku6ekbpE5TobbJiKpEdaQcHPQ
 6/of8D3AKojRPXm3Py3OrFUHjIX7pgc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX07SCapti11Hi
 EfCYSLDIbCRRPJzjdkW8d/97kXVgtuF5/DxvaZvM+/R0zFChk4U066eEn/IqUm/6fXzMdiUv/bj
 rzLldfq3oJcTVBe1uI314JLTbuR6nsF3prVIMH8jE06YcdSRZglwuOVF7Fa1nYFPosbMrpyco/Q
 BKpQYzZ5XQaiPo8Jp4d2remAvRfcBOl6nnjNRnYPRpKzAbz3XFrkl/eyDHYCGTIaAjCXOlqYiwQ
 X/34NURHJsn6lmqZ9efCa2Koi4d6IYewV2y+mL2eqOzwHheyTSg1c4h056Ks9TtFN7GBDW1B0PU
 kWrP09YJIlJED4rGAhIv9vgtqAYxZQSuqNqbx107XLspvhN5RWxxMebwud5cwaBDx/GMXz/Ze1I
 6ZtGhIirpcDY07IhLraF6WVWhKPUOxcy24perIpAQ9GYNPdEciSJgqa766CR9JpOsLP3QlXYo5t
 1hJ17mYvbsmL3x0y0MA==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d2726 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=dRVOcV5t_X_5DyVn8ScA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 7w6QOd0uqvKjJ2_aWefx7j82KJuyD3D3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_060735_809700_33F05AC6 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-21 15:03:34, Krzysztof Kozlowski wrote:
> Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
> DSI2HDMI converter.  Add the first one, with the 5V power supply.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
