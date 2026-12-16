Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F61606A680
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cIc9qXbM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC3l1SEK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBJZQo8N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aPI6P5jmQCgE+d4TdecyNNEFy9P+TBxpv2pDONnZjr4=; b=cIc9qXbMzgYh92YPg6cfHkLrh7
	Tg10+ZRAkKB4zpxpMZigJdc7QMjbKIxhM++J25kiCA5h0pu5hI9kxjhMB19eQMHEcjFZia8ue3O+P
	kDx2dKcJ0ZgQ1boMaU6GyLfwz5ocAi1v9iu4uomNu1wjkRpABaiRvPHGzhUI9lCLcMH0Vo2nwX+Nn
	+usbvvVZ411qnEXVipF5OGMxg7oH3J/5vqNxrQVZtZNdOjG+Pwno3DzuYAncgrule2TRNJLJuUq2O
	2tHEBgCs4K0hHByUWapv3GIvYgHs9SPCciWr/OsnWiak4HKOlxrzL63GmundU6gFyf2wbqx9bl7ns
	2w5WBCvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlOt-0000000DACr-1r1J;
	Wed, 16 Dec 2026 09:34:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlOr-0000000DACP-1Scn
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:34:18 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJ1D3828071
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:34:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=; b=WC3l1SEK1LanTKRK
	iHkqVk+f29EGEhIPgm2bl9HYU7XOvcNiSFswfAyoxB3BQz8ZHB7cTmyCXdCNYcZ9
	c+ujOH0djViWUs3UOndyzp30Su5XWOYxlSgXDY1baBNI6VlAT+3atcdvIk9W6Y9m
	qnPlmAJfMbUd5pocDwJWBSnpKo9jI+lRMgc5GOIqsZMx/Z2GlUFqGMFb9GmL1Ddb
	d1fKtootj28gUN9pPKt0bzJXP5aAztFeXdO2PTzgBNaMpCO2l6UDWB6NdTySK1+o
	YHxU9nk5gmYTEouD9GQwV4Q8YJUrImg6MmwCSNZ4HDR3QqJ28UuDOMai2kiD+cmG
	tL7Azg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f35ug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:34:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so2994541cf.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413656; x=1798018456; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
        b=kBJZQo8NxPOz5Wt121FBKlkZ1oV9acEe4D2Og43TwocPet4N1qrUdf1Ero4Y5M882k
         DcYLX6BD0NWQVrgMxNkEhYOX2+opgnBumiDjys+vJGIG0tjSoe08bWSRlAWJBEAb2PJm
         Sz8dwrUybeuAgfLIR51lpO1BrSbs7C8OW5p/kIEKwooPrFoSCw9EspqSFZ0rG4Z/WVAZ
         L4J1gIO3Yoc4CiTfagBlj+VaiWcWXNRVvbPMFHTNZQmpk36nyYR/pQ8m1SEe2Dy+QKBJ
         eitjPJgbBBOaufIZJfTFs9qH1hlEQq8ttZm5r4TJu2TMER7BREHVwXi20DRWS/LYemGp
         hesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413656; x=1798018456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
        b=xIP+TXgMxRx2+VlnJ6UXRzpROoQ5NqGbuFqW1HjuODheTqnLCJCvqq6M3oMI1lc45H
         x8uRmrvbWuv1eiNeyo+LwoQnK4b5oGXo4zuG+cfTG/So4/bYK7CXB3b8/xbm4QpvJwVn
         0J4+gY0jeWTYLvNwT/aiAsRJd8bawDRxouqYbtmnYmDYjL8aLCbpc4A45ThBK25KZitm
         fmMzse6smAy9D/RQFC/yK6Loqo8BPeUd04a99EV9+I9XRj50wH+lasOzrbBZBwaz0MLe
         5hPBSLzdIQ4V6TrJwgQCby8UOx3rGVPTV15AMatHv6ccc7i7/IcVCqFl4crCkth36mwi
         adWw==
X-Forwarded-Encrypted: i=1; AL+hErGbstIro5Qe1cYSESs93B3wuD021pkwm4CvKH93+EJdINYSMvNbqOPC6YSosBncVSH/ktjpYr5KGtA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFdm6Nuw8IUkaLo7UGTzmCStkz+gc72i6o1r0V3IOxRRw8l53k9
	Es9lloP7Ps60Solh2x/TCcac1rfADOdwHu8+4g1dejGXX/KJQpeXPtK0NizfHqCo0bjI2JpRvji
	bhAj+rIRLcDhpSUd2a/Z4U9mL57rYSLmPD6gU/7lC/pi1gk6ezkCWuUH0xchZyOnWRCH4
X-Gm-Gg: AZFdTZfvZlnKVmtwKmwS+7dnm/JvDX/btTJjyvcaSFfL1/Gb9aGjrUaZ2eLZ7jFdgrs
	LFjhvIKx8QzDjekUuyVLqCJHXOjZh5NmjaxWJPi/TWQ+OAEPhIAYpO3RcsRX6TBiJuaJqJ/x/ly
	mDuv4wIvZ00Sib7LqBGccHO/xRmj+VKdq+amrRzeQJMylkWvrxwy1nurk8Ge7cf0tPTqu+1MuBR
	8hMXXFkdqgDyOK2eJxayYNtHhI5O61L9gvne5U00DAjDhimENz1iO2HeDVvQz7aPD+a42s4Y3KO
	RKxUq2T7wKEdT+p5ljs6cgXh54js7DhK1N8CCx3hoLDYmYQoXuvURY6sWhkno1+UOjV2NhjGyha
	JZ1qxEZ1ZF6ECUimABB8vwAiXhByrSBYJF+RQpD1CT0cxJRq6ZLUFQ32WGB0kB1GGsF3qjbVih4
	2Xk0S5AQ==
X-Received: by 2002:a05:622a:1f86:b0:55d:36b1:9291 with SMTP id d75a77b69052e-5603dabc126mr48045571cf.0.1797413655845;
        Wed, 16 Dec 2026 01:34:15 -0800 (PST)
X-Received: by 2002:a05:622a:1f86:b0:55d:36b1:9291 with SMTP id d75a77b69052e-5603dabc126mr48045121cf.0.1797413655346;
        Wed, 16 Dec 2026 01:34:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm62511166b.6.2026.12.16.01.34.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:34:14 -0800 (PST)
Message-ID: <15609a59-984a-4557-b512-97bd5463808c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:34:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 09/18] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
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
 <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 8Awl1yhevGQSysB7S17Wl8h0j4WXfE6C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX5UZ+L5lTk5Xr
 DKsO4spLwcdn8fSPC59Xy3MYesR1gqNj40+tx+Ejq2TYMqlGK8UJ2x9Cq3clFKis8XnjJ02+x+2
 F8e4/KcWM98JaE8Me53w2LzYhtStekBiQiYOPJIsYc2yEMBc9rGosY0ih4q6ri6C+TWiQXeoB/A
 OVx8QtdIbCTLh8flI7NCxSJAxlXMZY8VhHtYjCa6czoRifFO1ebWl9/kIMixaxcDFVIHW/78iGb
 rQWBYnHscnwY9tqnzB15aQPCREJiYDk0dLs2kdEtP3ewsgVGdN8yeu00OkcGVh0pXZYiDl0jov0
 3Eq6Efr5yhhDjjn/KHEevJVZZBbqArZcnbm8kKGrK9hkjElUnlSqiWmxEvy05KRYSMjyB+yiKiS
 6w19NlZfK5nl1exF5tvBVhgiW68ImiF1IcQdB2oRKIRprQ4PDl/oh4nPgAeDnawKyyrs3a5JD4A
 D2/5c/QPCzb5AT5n9Sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX7RfEuSxszZu5
 UcZ1XvMmdoWY4G2NdsXWSNDYWPSsPNgi9NwmCII5orQ8mAS+VLQ28IF8ci+rncJjZszTgTczmzX
 Bq18CcjLLKGsFAoY+nc9uWmyuP1xEKQ=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b225b18 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=vKZWMlTZ1RLB5D25sX4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 8Awl1yhevGQSysB7S17Wl8h0j4WXfE6C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013417_394581_5A869662 
X-CRM114-Status: GOOD (  12.58  )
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
> When accessing the SS PHY control registers times out, the SS PHY init
> returns the error with the PHY enabled and the reference and XO clocks
> still running. The PHY core does not call phy_exit() after a failed
> phy_init(), so the PHY is never put back into the low power state and
> the clocks are never disabled again.
> 
> Run the exit sequence on the error path, powering the PHY down before
> disabling the clocks. Move the exit function before the init one to
> avoid a forward declaration.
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
