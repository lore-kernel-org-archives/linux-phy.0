Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A4E606A323
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 14:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YxudPWiF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IpKpVFf7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2DTJgtY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jFSMOPez7jg6sPJ5vBFuyn4HlJLmFoNcHu6xFa4GfeY=; b=YxudPWiFzWkZ359S6FXBcJTMbE
	GkOHsnSvbql1Gk2CndZiaTw1AXw0Tzevj58T0FD7I+LSVMZGPmAYpnlpCqswQmEheezPUX+Qp3ztj
	JsjVUuo3PjmwtxGQV396u6s0dMrdTRr+IsaWrhXlif0iDGTOaOvCh7jz8iivt/9EXhLInsiljhiEo
	iYoY3uidnnDmGBonhRvffogJyAIms53N1Hx2gt0yzjv9ZyNLbL/ZQ5GV89kVaUJTCaO5utGMVtOru
	nrDg5iaD/ENTbqX2oNkrUUyZx5s6rlEREvtlK2vjezXSPWTRTqo6mYELRGYIPOnBebbGINMIUu+FA
	heL6Fqlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCLO-0000000H0t6-2pFR;
	Thu, 17 Dec 2026 14:20:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCLJ-0000000H0sY-3J37
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 14:20:29 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVqq392394
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gCM/5ntc/IkzKFyvFYqGr2+L
	2qFn4k2wQdAiYyueMyU=; b=IpKpVFf7CgGg9rU9F/KG503tK9aYKmBVh5wS1Jez
	eqRKWJPNsG4jfG69RXKo/arjZE3sNLR6r1HQhZOaAAKgD3l7U5wv/XIptYWS7BUi
	vMr6uHcNRiQCeO0dMClNJFwc7pUPS3CCh1jRMpvA54Oox4fv3Q4ncSAvbvn4BC9U
	SNZRoTKMN5kj2P2NaN3K20YkvYkCY1s0SEl08CGY6Ci3S9NPraRiWa1QNYxYWQEH
	+xQISGIeMtV9gnZELVsVAQqr0WWTfY2Pjj6+IFUR3TZvqpSZnp3o6GNW+h/krm28
	7vlwFlCMgwpouWYXyEJUbk47R0/9BSLkglm9bvjBNxxF8Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunruyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:20:25 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso80057241.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517224; x=1798122024; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
        b=d2DTJgtYtc8EsohtdSYIc1T1IIDDLmTFVDlOp1YqWqwhaxQfforREyWUB1WhJ8Qg1a
         R3s+dOun86YTvCjdmaTZaJpiPVBOUHDQV+J3rKPFI0tlWse7lkqCpEmAiKHq3HS7Utio
         CPBbdf+S4MsJzvC2uOwvNsyyP2lG/EQChi9Xfn27PV0+lIkIlguJ1ydOSje2Dr7KyrpZ
         dTftGFd5MEMCWWT8pu60G3GWK3UJGZn++7QMPvw97+OeLASwgldpMpWk7OLSdEfpeM5Z
         c+7ZeDPj2/DixPhN9uhQSdHvouzKNSkaJTGpPbBnWYHsyRjWNjlGy+fkHiknWdVXQJZG
         1cyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517224; x=1798122024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
        b=Vjza5W/y8nnrH55OgxnMWfLMALcMW0G6kCIMIkUcHNcanTbNkdKQUWOagrfwiGVM+Q
         azOTAuMn7FtqVrsYXU576zlEXxdnluahtfud/BF1HfWaFcKxIP1i8XaWtb4Y64jZQEdi
         0p2naDmVZgOTCGx7TSlaloat64Ypr4sg8R9eoLySK9zrCaygvFjBl9zQZ280GJKEjiLN
         6aZfFJ/vajE0bSWVGwTjBHLnmf14OxtsWbdjZjVYfkh7sxr4rwxEQY2fK9ekINo3G6OK
         Yltx7n0t/oBqxK3mWllLnT6wdNq63awFCZDuktNdWoNrGrDFhhYDB3+Qs/L2CjQMWVz4
         nmzg==
X-Forwarded-Encrypted: i=1; AL+hErH3ATRxYIpYuUZVBbVbNz3SB/V3fWbw6limgGfoiAZwD/5PU1lo1B6c4CVajwBxZdD31jNMEjBCb70=@lists.infradead.org
X-Gm-Message-State: AB4q+uFCn+kmsK2xlTrSQ5ismDQHGLB143IBIlldVK+U4pSDd2eayPa7
	CYuOPG5GFHRcSAEevGEuKcnRYws1eSmofJz5CWZIIDWb5+TxihQc6HZrjJRNC8lH76rsEyIjHj2
	hAJI3gQ0GgLbQ07hNZ9WLR/vT4/UnUS/klexshh+aiMamnHvzoj6KnziRd3g3oVmdAVnF
X-Gm-Gg: AZFdTZfAEcVIvGZpIstkxO4UpUdewQWK+SzeCW07witrthceo296Q3PoKPhNRvVE5fc
	4D0TnD1Udg9VS1iu60TmolcAiIuWbjccttIq2UGimZ/V+6tEzYXmUqilLpXqH7aPA8EpQKIKszF
	QD0Q/TMe9w1P7w8uJ1b9oJvtPzEkTq2KPcoJth70e+wJq5Mo/Blo13FbysJUiFmzLvD4Eu9s6+5
	Q65aUxSxLXZncOfIO3Na2G/QnjuD09nBPm+qcA2uL9NdaorXrc/9YdCVZ6MeolLUsRjf5D5tOAk
	vuGdzmU0EZinypOQclFh8Rgc9R7BwTuqcfoBB67zqHfjlMEqjbd5IHDFVupTHXo8j8LaaqKjakA
	O0cAl3S5F1kJ0uZ5C0Rxye+G0PAQBcvRXndWkxtdLNi3+26Xs7R5KHauw7caqCX2v4awIfzwwYZ
	48
X-Received: by 2002:a05:6102:5127:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7dd6bed4cb3mr578351137.3.1797517223937;
        Thu, 17 Dec 2026 06:20:23 -0800 (PST)
X-Received: by 2002:a05:6102:5127:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7dd6bed4cb3mr578289137.3.1797517223086;
        Thu, 17 Dec 2026 06:20:23 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm207403125e9.1.2026.12.17.06.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:20:22 -0800 (PST)
Date: Thu, 17 Dec 2026 16:20:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
Message-ID: <otbesnuhsamifls6ljtwvojpvfodycvgm5em76lheslxd4j2ms@bq5gv3todtfe>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXwY9DLCkq+TYi
 /sbJTJcpdoJEahrPzieRayfYyZBBlV8OtuQieNMRM1M9H+S55ZuDWNAF7da+xXetOtCoqAdqF3A
 ijWDLnY0+0PJ2gfmkPo3ee1uLW2JQYU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX26zmc9rmTy9F
 FEWCI71gHVhuMny7QjuiiWq2a+pnhPFsOsPL62Svv4YjOjRibcCRmDK1Js23zKYnfCrZHV5L3xr
 FOw+tlH8ZLIbJ4VbkZhVp5llNS6jAki7jZZrwGKkJuvbGCX/AtEBiuu3UoazDuLUk6OZCREtOQC
 YTkDfHY6WjdrYHx9gOUoZ+A3ZW+9+2WfNF4tdvyTriXHxLaT/fxScPvia+kNq/nE1hXLGU2qyzm
 EV/BltpoYbEdxJutjEj3WlZotdNzCGxR8nkxffNFXNsW+RK1JcagK7W2YJR1ugpdbzUzGNtpNxz
 nYKxaTR9T6CTKPKTu90olnfSP32cHynCVBxolEc9u6zHMy1E/WFz351J1VlFNtTk5W2elCDpipe
 rCwvtkPrWX2l+ky2jdkmcUSxhzaCM5ph6gMIIesMQH/unpXtcnEfr/sq/TerN6DSRlyk+oU5hHf
 DPBNpbfq+cZWpaQEbYA==
X-Proofpoint-GUID: W0f_JzrhfEXwPS7Wa1zHERB2lHp4Ce0U
X-Proofpoint-ORIG-GUID: W0f_JzrhfEXwPS7Wa1zHERB2lHp4Ce0U
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23efa9 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=TW9wGqM_VwtU34YUd0gA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062028_347204_AFD892EF 
X-CRM114-Status: GOOD (  17.48  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 19:14:51, Dmitry Baryshkov wrote:
> The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
> Qualcomm wrapper - is not described, so boards can only use the two
> ChipIdea controllers.
> 
> Describe the wrapper and the DWC3 core together with both of its
> QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
> SuperSpeed PHY at qscratch + 0x30.
> The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
> keeping the XO alive; the SS PHY takes its reference from the pads,
> driven by the PMIC differential XO buffer (diff_clk), matching the
> ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
> GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
> vendor kernel keeps at the nominal corner while USB is active.
> 
> Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
> wrapper. They cannot be children of the flattened DWC3 node, whose
> child nodes describe the USB devices behind it.
> 
> Both PHYs must be described and initialized even for high-speed-only
> use: leaving the SS PHY dead does not just cap the speed, it confuses
> the upstream-facing state machine of at least the TUSB8040A hub on the
> APQ8074 dragonboard, which then connects but never answers enumeration
> in any speed configuration.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
