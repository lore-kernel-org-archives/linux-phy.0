Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B059606D950
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2N2yrYg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zp/5fvzE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qPT0wbuAW1dpyfhA7ALj5zbxtr5vaxwSreSkRMMNC2Y=; b=l2N2yrYgybDxv9q1yGFPA17D5a
	EyP48LDttnHwLQn09XX7LI9ZiOIBXG1gKTAWt7EUOHcGoFKkW1jKlYU/B2PkyK1TAwlCPyhyK/T6W
	MXlx9QcCprGluipTfVS0Fv4cfVVPsJJ6JxV3+X0lI1R0xSkBfDgg5J6joGLPgDpYzswrqVHFtJs9n
	sB33pWkdtciLh4hRwXyiMDWlqsooan7t1dUCXYjWSC9tP4NyHQfC/U9AX756Pcwj+fRc4Kdc2zuJ3
	HOZtfYndId/LnVzgDRIhCRanHNXDfcRlrjOXONfHPerDqnIot/WwHGgVAt+UDpNuQSkTjVZyIoOgW
	1d/4U/Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzqx-00000000hb3-3vT5;
	Fri, 11 Dec 2026 12:35:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzqu-00000000haH-3IPg
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:35:57 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYBk2019707
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=; b=h9q7F3m4+pfc6kxw
	I6tRjxias5DBy6Dunb4Rf1br8Wsyt+Yb0g630J1wqQPDxupF6Kk7gbrx3OKm8xKP
	RiQVXbZ93HzMkY1NWEYsDnisvp8t6pWa+10MQzaACASkD7NPT778hD9Wk2I4GpBb
	blQfS/fJA41CONtAuErhp0Q3pnlrI2iKI28/MnYa/5PjyX6fyt9RGI/OG0sEw/IC
	4PBGbKkpFUk60tCoCy7doswOhWadECya+wA0WFCo+LEFZZsGT/vbFgqF1Vd+Hmtj
	9k4en++R0PUDQ12+9PWcw975rf9fpU0TpnMpsQCjijWIoEn9msN5tsqcniRVihLj
	e0W/2w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ua8v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so13691241.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992555; x=1797597355; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=Zp/5fvzEk6kr5I4eyYidNFCemthE5d+0V2StydQH5DeDyD+jK/jHHG9QTwlXGKcIKH
         6HxS32GmkWGv6m8CTq5Gl0SwSgz6gIUQLt8fmmmFoyHgnAVX4S2G03pqCQF73DU0mHdF
         jD8QcI27UhE9KntOqePr4nw+CUkSEx60zjLvPgXEKmOJV3sPnR2GBs2U1mdDK+aU4Nie
         MEfC/9/qJWEEalZYRMxfzSyvpUCdlGFdMf6CBLygckRgXS2TT+doKANws/0R/OB5rZlG
         MKZCrbjGnzVGmgeVC2U4LWoNVHJU3yFBtS4FO/681fYjdNRHXPWRxBzfqILxttU7xQ1W
         F9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992555; x=1797597355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=HROlsu3gCDecqDbbH5itKRVirhRmuVgBWLhfMbsq3w+6JPokeoyONutyTWtN6h8Kcz
         pkVpr908lsQ/Fe/njCESkv3Pbv25HfCqVHVgPTKwRLtJfc08ln7q5Ex/TWZpJINxYWgZ
         yZ5v/j8TCpisMDzImNgnmbfPNUZf799dZw/R0Us9uIo6rfYYiRId5qBc788+c/IRIkT5
         ZF9yZ69uVFsu0CCTlUOzn0GdNzt2WWm/4KM/t4MrtJp8RRGYjGg7hRjoxOogO4nC9ZGY
         D9vGCI1tN0JZ1ee8DVsyBZS+35RvoePYTAK47tgWVQnPQp/TJ9YYrcXkPy80hSpd8rJo
         6yhA==
X-Forwarded-Encrypted: i=1; AL+hErGkEdUopX0ZpK0QSCfvF04a7UWfJPC0oPOZx9t8M2nefRA82F+7mL8GueBZiIxjHqvJjn1GjCT/7z0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFdsDyu6XB+WhdcWJnRgAL+CRQVphyli4IFLfDPKVNUU9cVgrMh
	jxFUxIUaNAzsZS0zvXTd+EDWPFciimPzsx9I2eIGb5oyJfszvMOTQI3i3KrtPkWdcIUOlETdUoa
	18KeSx3QyZbp69SxUoF2F+b6fXoY40zZ7b/NLL/TFBhh6mcf1Zq68g+bEEfH7lzG2x3e1
X-Gm-Gg: AZFdTZeBHyrqCfoi+gty0kSp4PlwwtpcO7A5yZvoh+NCyayFRy1oHOOy9YjnTz35OMF
	YCyyasqqb4Mez630UQVOBxp/TQ4qwluIIjyYy97y+uoZ1baPH6afcBJwHLA4S0P9w8m1RSJOqmE
	Gw4Brno7HRKXz3JZ6cJ/0nnX33RvXZ1GI1/So6TrXhA3lLRHcd6EmVO+3j4ImMvWKvCxNpETwu1
	wDc20npd1PF/+9KmY7pDaAdFqoCH2H0H119UTu/mfrz889nP4mm8f9dtmee0Zb8sm6NquQIoGEt
	p9HTR/NMVIT3w8X4w4LmYGIZhTQa7s5hKBteBkZqCSS/kY8EFoMFWk154xT8TH4fRw58leNwfPO
	N2huRsfZCzE8t/RVOGx+SFRXXGc61zg3FWgZAEegGJfuUP5IxpkDbx2ZvpcZPdow7/Cn2rRs=
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869651e0c.1.1796992554881;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869620e0c.1.1796992554324;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099319asm75448466b.36.2026.12.11.04.35.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:35:53 -0800 (PST)
Message-ID: <dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:35:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX3W3gF7oF+quY
 VLix0Z/ROWCHvB7JSCUyeo3XmKLbR3o6pYNj88vF4aNTzr2d+lI/n9CAkc3kIKNQ9zMC5DJY285
 p4yC3lXyLz2EDNz7bFce6BOVX84ajhKdikVNEj7Ryh2kbCa6aYAGEj9wPjq39IzLlY6+pk1VjFP
 FZdQsS+qWlqLcEpWCiCv+i7E1oxeXfZETLlYmJC3Ph76ohB0agn4dp/5LgX4SNN97Eka0ByLgF8
 gWBTiSgTO3eWQ0+/Ic6/1K1mLlmRXfwfCsS8oiAOrdPlefHbu4ewcdmC+20XnYQunWL3rMN+f62
 OO5Ua/MRq0KNiJuVd2BfoKHaMGvEij8+PYEiQPPOLcfz1N4EDv8kIhLsdKGhQbSw5DrbldBAGLv
 5LZ/hqK68c4EykRpODjGo0B5rWTxI/l9+V/Rwl4n5GA47idYrEe3KTwVS6C3gceQhWqlhN16b5o
 XJdir1FaLaSmo9/xFEg==
X-Proofpoint-GUID: oCIAZ42wkG142gWfZHMdk9HHMsniJI-x
X-Proofpoint-ORIG-GUID: oCIAZ42wkG142gWfZHMdk9HHMsniJI-x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXymYqZtfPDNRd
 gxpR+8tWOLgLw1luJJIr5gysF4Uxo1ZbXcmlIA4OaPOSPASiHxjxuQF7JifPQqqy6RBWDqEF4Fw
 XBGSr3k3kSbKPIWVmYBEIwUDunpu0UU=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bee2c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JevJ3npCLOtk--tvg54A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_043556_846634_557626E6 
X-CRM114-Status: GOOD (  11.74  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:53 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---

[...]

LLM found some mismatches:

> +static const struct dpu_wb_cfg nord_wb[] = {
> +	{
> +		.name = "wb_1", .id = WB_1,
> +		.base = 0x64800, .len = 0x2c8,

The base should be 0x64000

[...]


> +		.name = "intf_9", .id = INTF_9,
> +		.base = 0x3d000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
> +	}, {
> +		.name = "intf_10", .id = INTF_10,
> +		.base = 0x3e000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),

The interrupt register for therse 2 should be MDP_SSPP_TOP0_INTR(not 2)
the bit positions match

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
