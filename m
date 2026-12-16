Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D84606A320
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MbywOtjE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTvvM25q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4rJ7fR5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VFL3nA4O9Ri/Tjg7/tZcmix+MIMjZdLgaLHg1nfWXaA=; b=MbywOtjE/vOPfhiiVrvUGqHI4/
	nef/a+bU1mILwVLMBanp6e4+y3qOUSANnNPpiByDeZuJhu99pYgqPTkplYen9LtgTyMBN1uyklm/I
	IDAmNPYJJCkfCgosF3gNZJ5L2EmrSVDkiuqkdoisaNs+ou/qPUEgeErkxXmrbOJBi0sGqGPkeoNz7
	tGpDEubqWO3i3soBMpxVy4qUFkhj4MHJ5QqVb1vgxTDUZJUglNl4ZuLxk1R4f9lOUZd18IYw1P/xZ
	x72kgkpxBqSDvrvu/Ov0VWbc84BtCe1cWZ4bRacYiGO6xqJpjHxHKB5KfQMAV3Id5jHmpiF8ReTzc
	/BfFy5wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlKM-0000000D9MP-1i7K;
	Wed, 16 Dec 2026 09:29:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlKJ-0000000D9M4-3agH
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:29:37 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BKDs3034849
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=; b=NTvvM25qR2kc4F3f
	WB5HzZcT/UuHUaBCmXcw3kffX+DqATMC69qO13cv8vj8WFhjQHUtH80puEThzxbs
	VS2kfY3kMb6zGphB4ffHOEtjYUHAfITySYXuq+drZGAeAPYTK4v+2rxcAOp/KlOE
	QLm7ihZxBbto8HzsduCkStq72yPi27WIQt9uFUFuwzXt48K+4MnyaPybVgVpZNL9
	3y25pSu+gOixc2yO2/TtnmZWg4ps0ZHp8cMCBWQUfa2oij47NEO2uGW42PaCN47R
	i0GhFaqaZQzc6Ae+W5jnkCxNXBKUUd+jJ8fE50nygn+ZWXkkdneeGcf1rbz0IrKi
	/TSGHw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t3de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:29:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so3212731cf.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413374; x=1798018174; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
        b=E4rJ7fR5C7SnEq4bseMav30pCytqaSJIG/GZe5ZiyIAaMyFxeUOPMCxwGRLa9ZAcAo
         IlP4hl6K4L0mjC1DWbV5KfkT4UiwIeyRZ3pTrACv2Us1d9i9qKyFcE2GcoI9UUkhKO3D
         h60ncAn17emIFf9Y63Sh6Gr1QU7wKKWWleuOvV3NXviZLZ4LFWglTKQU2TwDeJ6vsHiI
         PrCNexCYNM2vtjcArpWmDa/zQyrvk4rBGdzc+Jl2QDyosK+ox9o1EyMhaShkhw9bh8Yj
         pfqjL2szOh1gdI8BviAALduoGvlXPWZ5SGs4tQ23ZAPF1TjUXHDHmKNThVCYe2k7htc7
         ENPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413374; x=1798018174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
        b=XZmi2rlzEBBzFNjGGFksqVA4dA9tY8zzF+kaNYwvlimHFaF31SuLgPO9ZXQebnRKLa
         pLi49yeyaYcVdbTNIJ7vlb/euOiupbaNb45OX/TZCpwYmfcajNQc+4Ny/AcjzO/nRxS/
         HoUnvjawBk+Vm+OFQguLekVPCsl48Cs1igrcHtDuZgpAzQ17ij4uYKCixNPSKYmhAWzo
         Cd1IsTk+30tY/ftA0q6aoB8FejJhYtWRarVOobJwtnpv9Q+Fd/2SrePCEu38SyxAtxir
         h8KAbu2j+Levktv/WlmD3VQPIQ1SKC9qhtAjdtegk1Obf+iq5LGiMMuM1L6U5E26czP8
         Xrag==
X-Forwarded-Encrypted: i=1; AL+hErG5iaSadsq6uOlOmMuJxXUp2hsPpS/hWtaGNkVmEfBKVGhanJducvelw9C2sZBukyAWUAN+Gl/dDMU=@lists.infradead.org
X-Gm-Message-State: AB4q+uG8jNnRXkrx1bF28gZnbJdK70wTQrpwvqGvOOfEl3g4yMYktLdo
	H35iDSSfh8BuiWBxFhlIH1cCQHmk4RQ5TOzsDZutGoAb/FcYS5sEeznQRCPwoxx2DCbg1Fq+yVt
	fLqvSid31SQVb/+JCuN6CjgD8Qkvk1hL9738+p4XtsvBB8ECDFWDmUghFdtoqyWjFsieM
X-Gm-Gg: AZFdTZeqPPIb5iVNY+3IgbnvLY1j/T+q71RilrCksbS0lRALQutB7rAxEQ9Hl/F4NXQ
	HTCWjZiJ/hgTsq5q4Cp6rOK36pYv0AvTYBXZBu993r0FMLq9sH5LrPyWKFRVbSKvly6WtEJ9Lts
	ZXm/qVZMDOa0tsjTWrDA7LcEFIA5xz6fzaheqMa5DwcBmO+KArpxM98xXUIuOR+q4Q/5IHF9Alm
	1rADRMsNgIOEoSx6CNME/9ZGOhTqtD70VMkYMvBzalXixax1AXwP4Dq2QQo2j2A6/WqjQuE9PKB
	v7qWoC4akAsZeaX83c7G/GTorwe3hITsmNgT7P91vJYGTYkUnyUX5tIxfk1qFN8qkwYf6nhl2Yc
	3g0s+sun2HGr/+eUqmfogHexkSV/3bMv+VSG+ZYIhsIWBTykplOG6x/+PPQvo9DrE/xBC92A6VN
	Na8kSO6g==
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr41198851cf.2.1797413374261;
        Wed, 16 Dec 2026 01:29:34 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr41198611cf.2.1797413373799;
        Wed, 16 Dec 2026 01:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm62338766b.45.2026.12.16.01.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:29:33 -0800 (PST)
Message-ID: <996f158a-8cf4-4732-b5dc-1fc546926ce6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:29:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/18] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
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
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXzg+LKX0uQPoR
 pbe+yeyTLMYKS6oTvnlzJpyTofSnsTegW746vFD23jWfkNTNjEDTLLfkPbDKs5tEN5Qc0fiB5+5
 IHMdjmW1oMHPf8NsLNYuGbkgysYfHhnEnUmCL6yK1Ax+SiktbSn0F7iDPIJyyfhfEU46Xpk0tfy
 yDrw2wcd9SszY5PR+tiymlaI3axio/K+g3ujFAGi8CycbwaaAcKKJszZSHC8DpJIHa5yvDHS9hD
 u632LHwlhzp1acxeBcK7NkBbODOqoKDuIJ0cPmF5UShiCjkBYfQRBSmoo0mrxjdTdO3VbTgKVQ3
 Fy8o9BPpwfVOuqOzC+KgycAzFXIMCnZjSFkXIn6+1/AkHAmVmzSyxP4crKR9+dk3wA8p8vpsv4N
 CcQJ6FNXTLRJFfQSpYCBZSuo6rIBs3umJsErFTIR+PivToKRcBIVuIEi5XWvvjLjQh0VjVPUPNM
 hu747q1nKO40dEFON+w==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2259fe cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7qSxeczm7Lfxqn2MbEYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX29xVAdd9oBoN
 6qBiIE38SMMjGFjE+r1M8tjQjcPrsE7PUytxnA0daMmSHKGfWngL2M1ckAR2PzjnbjZyNSCPMuZ
 y+ZEk0sLAMqGD4nxOWRcHNjMfR144ac=
X-Proofpoint-ORIG-GUID: FwT5qdTCXzSiFOVA2k57c08rKzeZv1Jz
X-Proofpoint-GUID: FwT5qdTCXzSiFOVA2k57c08rKzeZv1Jz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012936_017427_B16050DD 
X-CRM114-Status: GOOD (  11.45  )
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
> The SS PHY exit sequence is meant to put the PHY into retention by
> setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
> leaving the PHY powered.
> 
> Set the bit on exit, as intended, and clear it again on init, so that
> the PHY comes out of retention when it is initialized again.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
