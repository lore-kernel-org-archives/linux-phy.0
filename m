Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E80A606A32D
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 13:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LIFE8AWX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+EGLfwk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U/GYy9BH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yn0/aiutowbJI3qt3ugKhhwnzgxW8eAz/aP6HachZYk=; b=LIFE8AWXgYJAu72nDl9NhEhl8R
	sJhYN8LFs3fylWiaNYYy6rwTXNB6aSbSNb0QQJZg4s2udZHJUK+duZ1nwRaPoocs8t+Yr828DEwvQ
	LaNx+kcy1z9icyZFPDZ/nPpT9MN+2fU6xHtUiqD66fc+XlkUibNIyW/IkNu+LfXsYSlPz9jCRJtYA
	W3D9L3pVAJNkfY6e38xQy9qghp/jrdWz25Th+rjSsSCq6NBwk+k3DVV96qdHFqbPgWVpABXexbtzI
	SQ0GrHi7sOoLcx2MSt2m9u9fZc56W//Sv4jeJ0gA10AwT2LIyofH7lNbCSxCVp4vo3P48t9z1DGk4
	/WvRw5zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6IV-00000007hrG-3zhK;
	Mon, 14 Dec 2026 13:40:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6IS-00000007hqp-2wMw
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 13:40:58 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ7H1079065
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=; b=C+EGLfwkaY1eu+CU
	nFn8S0ayNtuAJ26+zWrf/nMZIso01n8yyVi58papGzBgPmTSOl8p9TefdKmg9nmx
	o6913hsYbRTq5b3v64iWuYR7mtCUlys4e5ivhV1B5EwLNQf+tNVzVOXtnhMY7coP
	NBGuBDaUo6PpEUXC0zKp7KCUXDdHJetz3TP9rULtYl67KoCe2An6W3gAY2NeIggc
	4B3FuuOX+DIOTtwVp3sMudPGYv9guWumYKPnzYP3PgcxOyEV8wAPT7/my5jEumTs
	kDDJzDSWvjqLFNWJ6zAIGzOB2ccHaOkQP3qfpZ/0PYYbhFXp3pi2sg6Evn2lNLRo
	zy1pSg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grh1n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:40:56 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990758837bdso43582241.1
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255655; x=1797860455; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
        b=U/GYy9BHEDelJ2ABNIqqGyISbctfmYZc5F1isGxbZPBUcDx7kOsO7DmyIss6/DWOza
         ngYNK7SZLhiOY+SRtjARvCAR13noVaNrRa6t7VLxfh13STFoozmXJiolB6gyzmbLH0zQ
         Qa8glzht7xuJJzK4++eUgWM1YuvZ5b0VNm89RBWenRYl3o6+9Kd6f8rq3OM7fhy/j2DE
         fTLjtjl+ZuQ8NG3mATsX5Y2wCdxV+idRwUE0boGYqWtDoSyCUeYmVzB2zJEldVL/CT34
         rCIzEs6uHVOZRNajvJm9DNeje8a0hpAcOFDcyGGrc78r+99PRxAzRXUU6/6ixuze/M5M
         XVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255655; x=1797860455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
        b=TmYPTB1oyKez6qG8tuFeef+pRbEceBBh3wXZG6MEYrL5+BZG50sT9qY+YTziY8hFey
         9UlrP62Fe+B1Ws4sShvkPSdNDIk+rYvYtpJTlKHyHWhQG090ZHRCBqUtG4CAEa9p5nAp
         ox2a/vi4NmYRsfzwMvanxwF38/za9YxdPkoCUm9Phxm8bHfiY+oppN76t+IJLyeXl7Qm
         UY0A8ThooavwReDfArk+g+WXGb1yZBLjvTI1FtrB95JYmVwyIIrNl6LwrlRI/EV4hShY
         J/NUPdSJLzaAARc8ySx4oHb2VfCT4ssUvWlDYJcIZ1DBEbEiXeYDJokjMFo7MoAYZscA
         q5+g==
X-Forwarded-Encrypted: i=1; AL+hErGbjvKZ4klgKgoGAD4fPgxkwdphS3RYlmGfAP80hG8sqa35E5/by+jSN1mRYlaB6nf8uJ+dawC3KkE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEtiHZulH2aoTQf/h0Olw+Z1ZreRR+ZVt7BH/oQXUAxfIrjHQ+f
	GZGRlQxsa2V1r1Zgp8gLESR5jEQA4Tkw3r4bC1En1aektQcYVoR/JMnZu/4wB9PD0lX9gIzro55
	XZ5ib6UT/K+789BuGazS0RuK/4yYt2l96XuFuLDB+o2cGdGt+XSEzYQ6//FDx9I2DvGpp
X-Gm-Gg: AZFdTZe6nd3ClSHhi8+a+05MuYDToKCuG5DzyGnEcSehDZCD+IptTZ/jI5mR3tRKlkf
	9DoSqnvYV/km096kO04X1SYIz8PtU326eCafzQBiowCgl7yc/Ucnw7LxS9cQFETFBlCSouK7pdp
	GgqtAdd8YyMCRTrzblF5RZR7RNnnRtXB6JlWhWCm0qa1gNaRqt5HkJ/7vmmXP3w1B8mhmZ8w06o
	8qawpxzzLtVvgpzyJETWUVqsi9wo8Rm7pwO1jutpgZ4NN4/YeO9VWxP5Kv86h3WR7a8fuNFMAQs
	n5u2NIIL192yDCUI3odrzPySnCQRXmxcxDDrQwG4g33kjgN+v7NxBtjNruIM1M6w4St65MbWg3h
	cB1eDb1jOXqhEGs7gtHsDqjGpwbd/1j7hVwQfF9zgxj8G9lvNH31ICtoMeuV5ww1x/bkWtO8=
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f17c83eb2emr3181437e0c.1.1797255655081;
        Mon, 14 Dec 2026 05:40:55 -0800 (PST)
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f17c83eb2emr3181387e0c.1.1797255654542;
        Mon, 14 Dec 2026 05:40:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f864asm178409466b.65.2026.12.14.05.40.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:40:53 -0800 (PST)
Message-ID: <9d778a65-4e7f-4a75-877c-05147196a117@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:40:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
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
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfX6dltT53fa0zj
 5dGmbhlBgbLsJ18HHvgzuabgJw0HW8OGNBJB99QW6LBsVjnAAwCFb0M/Yj8aSnBA51CLewuN1Qs
 ubP11jQUfJl2QzQ0KdtMxdeHCGzqoV+SQTurCB+M8lYh//Nu94KZysL+uglAxwJ7kUpimMH6AjQ
 GkqTWX9FMirFeZe8I8dHyrPNBWYP+JObv9SOIpNa0ScGTmP639tM4HuXo7I6Iqu6R9PyhMELwVz
 /JiIMxW/W7n7f6jPVMqtEmSBxL/EnVYgs9xRClV/ZC7MgDBxoZdjuXCfcBmYNP3B/o4rFKNdFOL
 R+oDH8S2zX3x5k7kTE0gzIUX5+wN29wUufKk1WEJN5U2bijk57vy5FJg8O76HuFu/f8woUVPmhZ
 B32tyRY7zwQCqaFqV6CEP/yDHmFuSvY4AeUQeMo8koQ0TjKBN5ZrOgd84kvkemAy4DFEqK4Fe0r
 z7DhkgArcPN9OOLgMHQ==
X-Proofpoint-GUID: mMmYuHOwBhvyNWbw2TJ6RDUTPYypKlGk
X-Proofpoint-ORIG-GUID: mMmYuHOwBhvyNWbw2TJ6RDUTPYypKlGk
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1ff1e8 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lDNFIr9-XEEE9IdrTwoA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfX1C1axdfQ7s19
 nsIUPIYgWlX9WvPYO2wdniHVAvsqKNMIejmDXrKAPI/49asfJGPFi5I5evvjWXnXkDtHi9S0yZY
 gnRdsCmxGN/j9gJ3X302etTLcF5wJQk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_054056_760748_073F9E17 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
> additional INTR registers.  The device clocks look different comparing
> to last variant of HDMI from MSM8998.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

[...]


> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
>  		MDP_INTF_REV_7xxx_INTR_EN(8),
>  		MDP_INTF_REV_7xxx_INTR_STATUS(8)
>  	},
> +	[MDP_INTF9_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
> +		MDP_INTF_REV_7xxx_INTR_EN(9),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(9)
> +	},
> +	[MDP_INTF10_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
> +		MDP_INTF_REV_7xxx_INTR_EN(10),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(10)
> +	},
> +	[MDP_INTF11_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
> +		MDP_INTF_REV_7xxx_INTR_EN(11),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(11)
> +	},

cf. https://lore.kernel.org/linux-arm-msm/112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com/

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
