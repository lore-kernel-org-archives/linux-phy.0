Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEA0606A320
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hRYDyLBh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4XDN9eV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JE3BjSrfo+vfR1yLi47gGhayvb2HWNYIb4UWkMPUUDo=; b=hRYDyLBhwEmCvKBefa3h2qURGh
	kaPKYAvaDH5ppEHRvkCO9Apu7V0PEOwYzrTHn5fZkEk4vMM6gLUbH8qBknewTO6RvMZWzRw1lBiXK
	XkZ3QMlu7NDJudkSUWmPuDNXdJzQb3dxWklD966hbEIQAJxv2pELY66BzDIghukHcwMdSLGDIcpGM
	GlvaYo7dTQ0gKjjTX8jcErBJk0NNkEvqgzNUppmRA1jSSyY1/Jbo2zshZp8/Zy9EqqUuGaWfch7OM
	P8IPSfP1mlOIZiuS4MDoZe4J9dZxg8/ZJnEpbcCFAyhOcB/jb36uYyPuS8eEzFEQ0w7NbkcA9U6RD
	GfifXARA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqF-0000000DI1q-17hx;
	Wed, 16 Dec 2026 10:02:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlq7-0000000DHxp-0i0X
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:28 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BIx93828045
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 10:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=; b=KAbEcECDGhhgWbnD
	+wSbRAKgXARX1UdNdNa8JR0iJ82V5Lx+pSd1HUKXPGJTp/Kh4J4YtJfZY4UOs0y7
	Tqb+Fd5P4XaoJIB6UPljToGPLwBaEBMVPgN1jXKB+5XqW94g574YarVbP5CAoxJS
	gpc0Cd1awahJCzlRqgmmSVMKtN8KryVP9aHSLFfnjzsC5Tkvo1wl4078k/GRqIbS
	kJpJGNYX3ZpoOoX9mBnEwSeZ7gMtREGEJPpTmmwbt/tfCIcVM5AmupoyTMjyKM2f
	WhgWX80KPuWBtDH4QSw+1IpcmLaZZKNrkWo824Wby7qDij032pFVi+QQ4uq6lZQI
	pqESWQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3a9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f15942731so71904241.2
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415346; x=1798020146; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=I4XDN9eViYmMtdQu/rb5K/GgmkKYhPyf6FsVXymomshl+fgWN+M364E4UvcL3t+LLK
         j/QSdtZeqA2AqU8dzSYzaJqunajFNpzR/+If41dDf0RuAjGTdV65iUF5gr7qKwn/NftA
         ak0F8KpmO+USxJ4RgY6xcoFJqgH1/6S93xXpgAhHwJcTRDMtbci2vrNJrAyrjUgCI9/F
         CLubLUVkS+Ebcj2pgI0eAm663G00ft97x2y4Se22jRzXg6v7J1hgtf6PXv2p+8n69U4+
         ycR9XikBI7u+YyEWxCRrc1y7zEUnBPZ03OcK6i5b3I8f1h5p8OhqakpyRVBnnk2Qlb7B
         w6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415346; x=1798020146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=dH4eP6CK+eiCKD4cmbXe187ExAr9I0TilERuPFxz7muZ/BJmDqCoIrHDxjMK+y3bui
         9dLkrTlRB7Z9Ued1u4wxLtlBZJ/MT1DoCpev29mnD2gTIvn0+tTmbIu2KDGpkyliIbIX
         4HZeW8tXmf1FLHaJKqVoCbJIAK2RShwYTfCnY+znXPZDsE/lryo7dyIYhQlepm9V9cMA
         aBPrMvUEMFuSMnm9q8nnBAowOrItrKfcFh4FhKSqehCnJgEzGGFxVS33J15WcrK24odO
         c4akC+tmrfrf82gQFMjWqd8fHamPmV9BDh03B6nhm3FjtOQtoB/9B+JFaK6PtqvsEm1E
         3Uqg==
X-Forwarded-Encrypted: i=1; AL+hErH8T1okIdsOtVrzuiDf8FnWtd5pnIfZ2bLFTseFM/33pF3fxUzW1Gfe+H1ivWJiL96Kr8e+YekrOjw=@lists.infradead.org
X-Gm-Message-State: AB4q+uEH+BngAMlB7bXZzQ58EKuIWab4kqjkqs44+lo/7/jv2GhA13Et
	NxTa0PrhqL2L1QPMLZX+6e5SMRZWu8rLdj8syktehbfNfHYNh9ne72gMptjI8r2+x4DZ+V4mXd5
	lmEYcLMFi9XYQwk4PAEUNln9QA+zhc0l3+6A2E4rOribyYwl1P2uts1fBumcqeoZ1LLUs
X-Gm-Gg: AZFdTZfYGxp+RTk4//oI3/iAdndZ/NUxvCUhNFKnZtzUEzSZo5cOSkoq2uvEoI22XAF
	+g7lebbziFQcMglXKl0RIzHFdk30RUdUDP2N2ebVVIiA6Um/xxu1vyzseaJ/UyF6wE40n9XcMNI
	wOMSoIC00bT+ypwL/kiMO9j2LBHyECB/DnrnY0a3avSf0UV1bNsqfEmWl8vE/9q0DzjpTI8WrDT
	H1uDsGayCqqveNTPLsMEBONqwPdPu7FNqCaGXdiY2fzXQAHVEW9qdLe4xA4vQdqer2FTNXlDh1R
	lR6ciddU9TQZpNU2yWR7bMpPQHSz5Dc0d6AFMBbe1P8lD3jrE0XpNUynsAsOr4AaVyKmJj7QAMc
	Z0BJNgSQ9bBR20ZOwnIn8U/WUphpg5jHpp30iaKmOy8Inu0Zd/aG2vCS1BlkyAb2OscI1oYoBVH
	ITaT8lRg==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234742e0c.3.1797415345739;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234722e0c.3.1797415345264;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm65203166b.61.2026.12.16.02.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:24 -0800 (PST)
Message-ID: <7b957238-05da-42ba-831f-85abbf09cdf3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: rKOiRgrX2QHl3iAdtEPpxeU5zuMjektU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX63u5lXnck1dj
 Z1ULZJw6PFC6DXr7zBzb1vdLXhb14oVGG+T6d7H6/E6odiA/Yb3OU5x0MS+Z0S/F1Cf7/DM5lM8
 5XTWrOcKLt5YldGByCtUypKegRYKmeF4/yvhKGu4SHCnOvaQfTG5MJpow6Q0/jeXJf287hyWCIm
 XoPgtefjMBWuw0zJL2uVM38NNHw4c48X4HDbmO63SZK+pRR2oy9gQPHxYtmisMH0VThqQb0XdSI
 K5GG2zV+P1iHbgkhvk28JoYtCVnDSRF5N99b6xmzPBfkM7FAMqjsL21v3e5JkkYOBUtSBWO5qKe
 r4jMihXFzdO26aTfnRdNcExjmaDHGtQB++ASl76vwsD+xMa8aT/xd7Gwl7D/nzZdNGjI6B4lurz
 hXY2YmfQYVFAZkh3ObA6/YDOjXlPWZd833DH4AktQTiMDyE9XVM8xbFdR3haGWvDshRQlzROeQX
 3nxqi7X2IXCz1qhT7Ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX5/UVdlF3fr22
 vbEsenTVkWRLIo0JMXKDuI7/btH/ML7w9y8EdxxTCLzvuVgFnJ6HhDtLEy9qDAEiRXcTQOII6tZ
 Ij7odZ3ODVksFdMq/8HGRvgW2qO3JA0=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2261b2 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=q-W_fpxK4JZfnsOTfVgA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: rKOiRgrX2QHl3iAdtEPpxeU5zuMjektU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020227_235674_012EC1FE 
X-CRM114-Status: GOOD (  12.04  )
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

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The MSM8974 HSIC USB host - a third Chipidea controller with a
> dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> described, leaving boards with HSIC-attached hubs or modems without
> upstream support.
> 
> Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> inside the ulpi subnode. The controller requires the VDDCX corner at
> nominal or above while operating, as voted by the vendor HSIC host
> driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
> up to the CX rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
