Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A247E606A32F
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 11:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=faraiPeh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DADL8Bb9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FEin1U70QoelZrAMkdzmJItXccYyrQdv1T21TGiZVFI=; b=faraiPehYjFv2glEtHvy/cAxFj
	HAppxRTk0edbrbEzHw0PUJrvg82And8A/vEDvy7f/nREw4elfr4BjQRKX1kpItOVOqjvjfLFxIasM
	Zx/vZU+StW4UKY21i8R4ih1xtQtrkhVGiv6saQTegG0pKpMAC2NPrNE7k8YiLC9DtL2Zt4ppfMVAs
	JTReLN+hMc8hHCndyF9KyQtghZXkWlDaBcQCQw+JAd+9DsBtUbOE8kSRartImFUfRZsQMwZbS/kSR
	3mzoqChbTkoSdCGacspBD4djnwFj+puIkY9Mw9wPBc0XTaWXoZSflqp0Z4QurRysfcDJqs3qyFhY6
	eBFl4j+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWOw-00000002Ejz-0bEu;
	Fri, 18 Dec 2026 11:45:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWOt-00000002EjS-2rNv
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 11:45:29 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfspY1523760
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=; b=GfnLURZaOAYdHdLZ
	oaYTMVciUt4JC6xpFzfNZLb6hLJczh5IHf1RoHc+4OWE0tjO44+O5b7/f14zl8l0
	UwH8Dwp0VIe3waraimjeQbrTrQbxjnBJMEEg1lezI0LKqjT+JUlhlF7aickwpDme
	NNDAU3QMMUFWscHV/9skfmRdqvSKsr7Ywx0dvbS6J+KE2bC6xYuPfbkFe5TCIBxQ
	AWhnaty53WcVLOy95pjJf4aSyVSa/FVPfmaRtnYO3n6ShZ1FxAvnKtik9867Z6KJ
	UyGQwGHYuh74BqCILFtnNOkB28wZSIQwTC7HJpyE5ojM17nM72MRZKw5mrJ2Q3Jx
	AzVdDQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5huegf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 11:45:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so3765281cf.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 03:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594326; x=1798199126; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=DADL8Bb9YPjJJquBAOi07lNMLRSVwuxcCqLx9gwKG1rPOnh/0f+eA0Rtgmy3Kgfm9M
         gWXLiT6zGwUY41FJRxvbr6wfX6yC/8Y19qzA8FnJxNPBvrL1+jQVGUvgCvXgm0tOSmiK
         KmkM7+y/mkKfzLFoLNlp0onb8INJLo0PRMzkFDlLR9kEPdjk8sQi63aQ6DujQ2GyBVMe
         xwnLhIPqsL0tUx2X/wErpWPsA/V1yYHp3Avi2NIMH+qJEEIuvPESQmBH7EnJqt5p20Ct
         vZi59BvoSpltpSU+FcOe0YukyycDVKG/KabyD8K93sbVsNL5JlnrTFQr0gAcsM8jEsrl
         8NyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594326; x=1798199126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=YSKBet+D6JKDgBdhh9tiAr3HdeiFzDwpQS53NDmVzYAPt7M4+wfflTkhy/TwAV+cL6
         iLC5hu/2+3KjeP8ke4mozjA//ucxUIWaCkGzL57a4qGJsAWnEMDLd4VUrTSSzW1Pkait
         sTZ6VKDBWMIGUugG52CuoMr2ls1j7BIlmd2jT0COtituyr8mIdr30PPnIxz565FsxePL
         PDOJ8jBtoySj37NPYU0tS3Gcm8PnTZB3SvXG5tFdq1VnsiSBhLyIu4FcIO5Qy5a4obek
         CzPvy7GjXk0NGp9MUChOU2gAyLH3X2542y9RA683XxOLKYYA98XJwxskoOnYxW0COQnc
         eXaw==
X-Gm-Message-State: AB4q+uGrIlZB9bHS/A9HLw0TLCgT6hrzririIhwfOFzuT+ccpMmue4ma
	ztFAJP1OZ+bVg0/V/K+awPKFIToJCRi1zcpMMwipx1zW68htmc33vDJJOUI3aWCBEPfONk2A2Gc
	1ntrUI1ifgr6oH+JpRsL6K3QuACcoyPIGj4Ks1z5LhCiVRdRYrADsmIkBCwE9cTXSsWvR
X-Gm-Gg: AZFdTZe+M6br16Gm9BIOVcJjTLdaTeMpxAomJApFhSaBcbWqNBsl/Ik+Makau9knYN2
	o39CeBpXkItTrcFAf11nCuZNzFxK5dTM96be6oCOcrm4ZSh7zV+7kCSVhmxumA1Jhc6KJuaAGLE
	3P/1yd8sQVkjW9jRP9NBMw/v4kCfZQdXqob9yhx/dE0rKYU9tUJzlPjUHtPeOGW5coLK9uJswTn
	As4rZbCqORwip3KwnCpkM0ilCxKvhJDntTMG9+Pr442m4jCoubY2WuMjr41zwmyYw3y70CBF301
	Df2u6lPTn8UIN2IYeLXIZxiXh+zImbzlrPAd4b1UyhShUMN8Bol0tdUogwKrb8NMuPQgnX4mrK8
	c2gcj3b9Ase968sO7hPm+xkOxSFW4RFMJ2wE3+aeKqT+z3LXGh7Ms27Jxjt7VU+Omq1QA5CfLcq
	9MbUeCVA==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90390501cf.3.1797594326048;
        Fri, 18 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90389961cf.3.1797594325451;
        Fri, 18 Dec 2026 03:45:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm260003966b.29.2026.12.18.03.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:24 -0800 (PST)
Message-ID: <8a5a222c-2998-460c-a604-0cad2376eee7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:45:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251cd7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 7C9lDc8IRagZMDta7MqvbB6xKNlx6HcW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX7H4xSS6cnNem
 nByElsHORrDOue+25RJ9qTMJEzzcJf8oIerPm1pdsctWcLiezGK6AdaJbtTvzT3a5FAN/eC0kuL
 GnavA0j8iELBljn580AR0sJw9gmxQtAOvRq25Oc94tLaJDiK+DEeXpEh0Lq3OKZfa9/i3WKApDD
 zAqWjEQOahnkpkRrOT9FvMzvB/vaozDLqDa8PkPKHJf+rVobd5dm4CrqvOy9JY78PtCxkxrczhY
 b2Pt6Y55EdeHLGNC8jnjZOOExBA1XnBHl6m84s9UT7dvJGMb1wZklFWlmLGmVu88PaoFIXeo9on
 1b/tEkpJyBmdtKb8A9K253yQQct+UDwNeG0kxM2PiXWr03dujgJQXA6jmyJHCvCTyxHg/2y3adO
 JtjL2QDJqPtWVHaU0rImJJAW2LQpzsQCXb1gJuu1hQz6zLL8vZXTcJ9I6Rd4qk/cNallZT8l7hf
 J6rzxUMMBmtciT/zGzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXw2rx84+XHUnK
 0n9DD31yJ+G6WFFo+VbrErfOCb4/708f3IVUgLC7VRJhBuFGthDMRnBF61M9wpsEd2k5HmIXv+Z
 7WxPcRFmvzFQhr25GCMUF4X4os7tnZ4=
X-Proofpoint-GUID: 7C9lDc8IRagZMDta7MqvbB6xKNlx6HcW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034528_283250_E37F8518 
X-CRM114-Status: UNSURE (   7.59  )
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
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:59 AM, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
