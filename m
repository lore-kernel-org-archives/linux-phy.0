Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D815606A33E
	for <linux-phy@archiver.kernel.org>; Sun,  6 Dec 2026 10:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T0lBJDFa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NnbnzpEy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4uTxqMcBmtuko2GGrXafy528LYuUJTbW30nqIhF1FQc=; b=T0lBJDFaSHK6N7nDytU2owkv7C
	yblSe4l81niRCBNCvygIUSiKtAGbLsiKWTcMq8T208CLlfv0fTXX21uOxSvDcXeR33YUpaZuGQLQ5
	ATLknXZvG09hFqVDIq34doKtazNt5DXiL3Jl7PKptEnhXBJTDu+l/j0tiifOG9ZIplg0oSCKLrBcj
	5wo7ZCi6dz1FFU5khaeSX3WeOuIukxNjStpjs1EaQViu9jDNktg5qhvlZUMgBfaW72esNWmzcsmSY
	DPSkaalDPNT9V/5592S6cjQIRvVkujuzrKQ1CkqFN7SVGESQZHLw0TIpXLo//5ard/2uM2F4Ei0IY
	PlMDhExQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9CO-00000003T91-11it;
	Sun, 06 Dec 2026 10:10:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9CL-00000003T8d-3pSh
	for linux-phy@lists.infradead.org;
	Sun, 06 Dec 2026 10:10:27 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a4Lk3982611
	for <linux-phy@lists.infradead.org>; Sun, 6 Dec 2026 10:10:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cPhl35MOwxYvA1RQlbaeZX9k
	SWdm/YmfILaFCLxHtNE=; b=cPt9pshRAlNkWwVoD3q/OqPp+COat5+1yrrlqQLU
	X/XW5UkFBbuQLt8OVXzHFCrWmlVu2Ynyr3SF4T4BF+NfWlXVFiGEasrBUCC1kFpV
	hVzN0FCoL9XoyfiTD9t/pHexxA5jSOUL+Clvlt7C0titQSxygaOlQLA+uj50n4Xa
	PbxMTkyFFeE2bpYyZ8FTIXOHdOvHdPnbl1g1W1aXBA9T1liihdbM5jRZyd9von2r
	PNlRPw/nELaQfYJOa+p7245jI80jJKulRJTPlIvZBmhm3kcdIgcY6vYaQ1Kv4loF
	OD6tNc1l6zYe4CBF33YGu/daFyY8/sBZ+4Kmq323FwOR/g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk539bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 10:10:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949dc497896so254171885a.0
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 02:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551824; x=1797156624; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=NnbnzpEy3ELGZ/Cnu2X6ZpGRgVvTHbWkQcOiEEsGzmYE4+2GnOaaQhbHFniNup5UWp
         iTcAUbQLOpFo7BrhflCPZEHl6eCuYGrWnBJusJ94QVvpP2D0bL4pQXo2BJYtfOYX7eZj
         oQlWeTNMQ9m4l6RT/PpT4qtyF4on0bNab/3w0DON+bDbo7yWhm4byt8eGpj3a2lslD0P
         NNoVdQQ1RvlhTfa94R/zW2jbU9bhhoFUtSmtPY/6kyTY5rmU++5bcqcjygVa1JjufGxU
         UYxfMfsseKoFXgfvYyumtN5GxRpSKPp7ZseRwZa5cpJk9u9/2nBJQraScjKkqRIPula7
         uPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551824; x=1797156624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=DnEnaj4dcssQ3PilHa6AX/0Lxu6c8vzF9XkYAVBHnlIZzbW4Vf34SG/wfPv83ENXHA
         kPwH8a4mUcor3GbzADWnl3a8W0737cqG+TIM4KXLwrnFDg+Y+Yc8uUOk6XI+E2U7JGMX
         GTFeblviTIjkLwJtbqqt3JKszi3HE5BHit0/66b3uxqTZ6A9F3qpO6mynOHpdegaOvbi
         Sz76Fyb58ANNEcHa3p13YEcSa9MdVXjL4wiIfPq1MUpJ7hXSyOssYLpFUxBd0A3+AGQ2
         q09ZLcjReF+mDsfMiIqt+KF9HolkW+qAp3OaitzpLzAuKYi/IBBmPYE8xDHvQPzxD38l
         lHYw==
X-Forwarded-Encrypted: i=1; AL+hErEGpFYtIlyqBH1NPFbT5RX+fuCmAL64SHKxU6pTNPYQiZFY5H2LB7UQu6pYhjnE/dggu3b7wiZnv7o=@lists.infradead.org
X-Gm-Message-State: APuU4Z8BSLyIQkj1s3jZRnCI0XF+1cml+Hkd9oxfo8ekb1oaub25aP7A
	qy91z+pBlcmGGSx4YTWbYEvdUETYguXD4w+K7nPC+9QML+iRpZ0iN6QuvEHr3Wvpwwc61lWGj9U
	gTi5I94gT1nbzswIv8zJRCsw1Qfstt0Fghj7igoDyuwOSqn1PtAbWM/6/zAln4P3F1KtN
X-Gm-Gg: AZFdTZdWKyIvxZ9sBh15TPL6rHeMKsxjw8uMijHtN8m1e1Qmhq7cO7XOARUpEuGqbm/
	eCJ0uBsPFk/oPZyh5GjIpdN9B8eQtJQloiBVBab/nIafYVq7JuFgl/pJTWwEVi5V89NM4GvYIC/
	n3GqrZx+0T4gmO7+yb0Fl3/ppW2vAm/xB8ASuJ0a3UEvf0ZYvmOg9qTdUcfU0UDL8Gj4pGcWTAq
	fUyiGk8vFtT2feFd0YLmcS3iz6duRvOvUD078mWLMPuNRaxzoJ5S2vnu0KqI/ZtCLTgrda5/36T
	RcjBmqa//xZlJUCAOmL2rqUIVVLdDXkMv9e0F+GzE1/ERGYH6x877oa9pSL1vy/hlqV0ZDTZP8d
	Zd/0AG4CZ/130+R5ZnSCoKS5Hv2dUfxoIxxzGeFhkpVgRQtgM4ZxkG5bQvL8xxrgVziJ+2Nf9zf
	z/+Y7F691MkI/uMtAE+2+GSFA5fzfsGlZ3j5eoPdgkAibngCZoEKUz9MV4Qk5Y
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101360785a.34.1796551824417;
        Sun, 06 Dec 2026 02:10:24 -0800 (PST)
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101357685a.34.1796551823958;
        Sun, 06 Dec 2026 02:10:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm1043042e87.36.2026.12.06.02.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:22 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:19 +0200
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
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
Message-ID: <km7wcono2bzc5r5o374pjq3nbyyhykt3vkbltfnnx54uxwnhaw@mkbjszmddbey>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX/gYsx38o1aGE
 al6PSPlqNi16CCZKp9YnxjVjAUpQyu5+3Oe1bKeBWSrRyUe1YfHf53hzJTyCjkSw9rn5a4eokDF
 eMJ6gDJ1tf4UFBjIKExYBt5LtidM014=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b153491 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=q1PPgigc7BF8OTyXO64A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: wIG24km9fcIS2i46oCFYc-JK80GKOzC1
X-Proofpoint-ORIG-GUID: wIG24km9fcIS2i46oCFYc-JK80GKOzC1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXw9mLyhYAoV5m
 +GXw3g/IUBIBKOfA2YmBHuY9dTk6dCGTF0BowATs6x+q1bTKh3RVE/fhE6tYc1MV92EM3Xs7NHf
 YNiN5p0ngyQBwt9FFoZgLtmDUQ1lZDbq5dm0EuWazftiyXPjhp8LU3gA0Z3T44RGA6Szy2HOsSk
 STGZdTXW6zYIVHfLHtgkjT+xjxK8nsiZMkDDjxwBmhCvwgeAWOSeuxks3XasFKSZ47KEPBfv6eG
 13bUFLhPBwHnnuxBthh9HgeK4k3ryAnR9ijbSbiYzOVbm0ZANsBPzr3BPqtnNKfzl5H2/6GJ/Bo
 bFXDkxOvZ/uhFwkm7H6vuP2hYSZLcab4A8RrwtaRrc1GnXduFVRbfvLTpD8kiVCnnH1ezc0uSEG
 D/IY/mn2A5BVwPD+Ip+mkSrNk24c9ekD+NN5j+R/a/rwdF2dVIGl6w6SvjrfOA596pSiUreR0zy
 KhWHz/4o5d5Tb04rzow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_021025_997791_A0F24AF9 
X-CRM114-Status: GOOD (  12.08  )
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

On Thu, Dec 03, 2026 at 04:06:17PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add Mobile Display Subsystem (MDSS) support for the Nord
> platform.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
