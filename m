Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCE0606A324
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lk6SSeHK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEo/GZEe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wf6aysn5mthtRaJAEjhjDV/2LwCNRM7qXqumIw0aQG0=; b=Lk6SSeHKNrEWaIDg7Ma6JWADzr
	Xh8ZVYWFh8r2nxZI8n1d1jzuN+aHkdot6+vMae5q51of5UNMhF+6F88dmNQyLDeoV8dF2MvCs5u5P
	4YR4FJHBrV8RIZ2AASUQzHsvJ7tC5LKQ1tKcs/NBCnXobOVaEdrcaMurDEESyp95rDQYGaA1StC72
	3lth6zu73DLwD0viiG1PPYVvNgXS+j3KP0duW2+0bSR7cbbhWcnZYuy90VJRJssj5qfjR/ydx5XLe
	Nkc4e25pHXcb/TbITx/NxTP1E6QtNlELv5h6j/DBpTt89ov5VkFTx3Lw8zIk/vfLRslpQ0gksY/Ag
	trA8DVeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabyg-00000006YG2-3ybG;
	Mon, 07 Dec 2026 16:54:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabyb-00000006YCR-2P8t
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 16:54:13 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVWBC3645636
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 16:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=; b=ATcxor9lwJGwZK9J
	2nxzcyv+dP7beJkZ4gF2Zz98Nu/g9vYL8Dh9AgkEW9yt7393XBGk/CrvZsbo4ZDZ
	UujqqL/AsF3Trr8w2x7qdNHVDHXrm8876Une3I5hZZoK+l7ezdp7c58kHTSVe7xk
	oRn/Wm59Rgz5uj1WrcmeYCyLo+GOWR6o4wTbIG0OMof8wt78DKswb4qFKQ2/4Lbn
	f34kD18nBzLRT7q5FNDyHyCtgRi1dAL7cY3R3RFtTzir6oYshDZq+MtSlitRjqS1
	S0IJSisY9/zSVumS4xnE/MNwS3CR5AXi8F+SDck6WS/K0BAPwcLjYKTJxdY1Bxl9
	YVipTw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41d2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 16:54:09 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so6521981cf.2
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 08:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662448; x=1797267248; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=UEo/GZEe4mxpPct4/CRhzZITEtZk1rpMpmX47QagHS3DHpJkOGpWCAr7RCCCRa4+YM
         FXHrOS/pLmU1llTMxZanQ0+nt5Sr8VZcp27TLI7tHF9yygNt6TWEKJ5lv+HXGGyJLYSX
         LWA5O/IiVAxkYqvtOTlpYb5Pdw/fTDJuorrY8FG0r4toZCBAbs3RK46j9K35imo4RsGR
         vlJ+MKF+gReFJY44309HkQxnLgi9vxgzJ/6Jn0dKI3Q/BgAXEbERwUV0OHAl7PZ0F4Pe
         2FAJ8lVWgayMsdD8ODviIiPs5ys3XOtuFCdGMfR1YMmri/jcJko1znaajDxa+wh4nXOn
         uehg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662448; x=1797267248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=bhRh6Lnp8SDqHaa0d7+fiOFaB1vFVVvmJdFOJDJ3ommot8HUW2XA5ShrAROt+ogV/e
         rsEJPdKI6NEVXsGkno5jnxvAn7sNFuFK45wImQu6TYvtrsP6awivJmqUw9vlaR8+RN6l
         fLZbyJcvd+8/0K3vX1xOHF57r92JH/8vOXXSszpiC2wyZr8jI8PmFa3g3MTMqm5Jub9w
         mMkTbo2BfG5wKrO12bau/CtK1khfjaHnZHY4NN85+yVRCut/9Cp+GKLvIpxW5Bc3f0HJ
         a+B58oM+Qk+ip/IHm1E9LonLlqO4EIk8NU9HQjUNzIZIYKhRSdFNqWT6n25qfMMkL1y9
         GKtQ==
X-Forwarded-Encrypted: i=1; AL+hErHWuQ2IUxLYlK3FPp+wQj1HKWZAlMfoAGwiQj9HxKFa3OKesecYltBM23ddslXNcLpuTlYmsVz0rzQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z9s0Y1gnCRmXu5wFrmkHcnWhszuAIxbq3gRyjeAYyb6bCBy6SgF
	sXOflpZrQs4hvaEF+aP4XHPHEiOPpu+zdABXI+ug45N+kIH9v9ygC8b9ht5fzxiLgW9FWSwFaFl
	k70luC8Vnv0fgQXDj/haAfQ7Qfk5wIsKsbEld7rRd74xMCNSWuWtfFybS/VQj7u81VG1S
X-Gm-Gg: AZFdTZflaVCouo6na5P5Ov6pPp8U/dIuMWD50B5HhjTE+Pkcd7MuOZUKs/EuZizaztt
	/PBktid1aNz8ogDiCFgjIsbiORyftnk+EkEYT7t/Z/l4Zi66ZErXOtv1k1wOUIgm2YPHYa32xI8
	0g20ekaO/+F7NrTYaqlpk3SnzaitO8SOYx49bd8vXafgLu643QWB2VP/ZiLiEy6AIURaRWzbe7g
	LVWhJzIDQ2ZAUNzyGILxGLFurOtn3qo8YmtDyRfdYvO7n5VAfDoADc8ID+fqzGwCZJpBP/xtGBm
	fugTGSEQ3tf40AuRGsc2LucMA/IcIO+aykQUglbu6+Bgw3Knf4kZLBmGe5yngEg4zWavTRRHt48
	UssHBYmMU2sO6k4IZL5WSrnCSGEQCmSdPeGrMVO7S62/CKbkxpp2glKuKtLzOBMvAFLY0Aw==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205951cf.3.1796662448081;
        Mon, 07 Dec 2026 08:54:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205721cf.3.1796662447680;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm387456466b.57.2026.12.07.08.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <f2da193f-4dbc-4c22-964e-7855349537a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:54:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC DNM 09/15] thunderbolt: nhi: Resume the domain if the
 NHI suspend op fails
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-9-a9b45c69cd38@oss.qualcomm.com>
 <20261201074451.GT953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074451.GT953667@black.igk.intel.com>
X-Proofpoint-ORIG-GUID: uItpPrDOuNvbc54pIKfXM3FlwwCwLVTj
X-Proofpoint-GUID: uItpPrDOuNvbc54pIKfXM3FlwwCwLVTj
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16e4b1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=zsFhGrHt0Tu_1ruGWhUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX6jMvucePd+cI
 5gIiEufTft/rLXoMgT4ySghF/Qz0yd/BEJdyPAeLWeUfu+TsU7b/v0LzFFLR3K4uNHE2VIPL0Id
 /HeImcyA2i2Js/EFM+G/Wx6BXlpzku4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX/qDtJPoWbjDY
 JvqiaGbCWDUVaKkBHedAXph+Kelw8V5WqPKjGRTXej/RPhhRJRY9ceKUQZajoDos9APEN1aKwer
 1jzU/UljhFW99Ae+1e7VYcQ6TSpK8I6EHtbnViQWLAnOGuB/+jb9aIlCzpRelFkqKaY1xIMC59D
 LCW91QGqTxh1UN/gxvmNWp0jGpjDG/uTgOiUpwQROXD1TNh4sZwd9dVJAIIe1Gjp7FVRLlM/oN0
 b/yZxgGFgIffIffa/zm529ws6eAzJE6dPw7BPE9g6MJB3YxvFNw5h9fx51Ml5CJ1LxARKZ971LQ
 yte8IgSvL4aYXFXj/0lYhowOeQ3C9KJrjATUAMlxfXi32gKkiJTmc5H9s4eKuNKc8fidYHIcTus
 AL+arHn/ybXgsaS0iah7i87l0M0AkcjUEyZOjjuVJ++drok1JcKDOI9nG9oU4WRKdGolql4TtOY
 /HEtAq6yFGIQU40RACw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085409_647737_9AFA968C 
X-CRM114-Status: GOOD (  15.66  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 8:44 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:38PM +0100, Konrad Dybcio wrote:
>> nhi_suspend_noirq() and nhi_runtime_suspend() suspend the domain first
>> and then call the NHI specific suspend op. If that op fails, the error
>> is returned with the domain still suspended. The control channel is
>> stopped and the switches are marked as suspended, but the PM core
> 
> routers
> 
> Note once the domain sleep is started, there is no way going back until it
> enters sleep.
> 
>> treats the device as active: it does not call resume_noirq for a device
>> whose suspend_noirq failed, nor runtime_resume after a failed
>> runtime_suspend. Nothing ever resumes the domain. Hotplug and config
>> space accesses stop working, and the next runtime suspend attempt
>> suspends an already suspended domain.
>>
>> This happens on Qualcomm USB4 routers whenever the router firmware does
>> not acknowledge the sleep request in time. The op then returns -EBUSY
>> with the router still up.
> 
> Is there a reason why the firmware does not ack it in time?

Mostly PEBKAC. I think we can drop it.

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
