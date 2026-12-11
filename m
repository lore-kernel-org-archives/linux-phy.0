Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E58606A693
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 09:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J3+/eH4M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsMZtQ70;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMZeYHMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MypKSOue3RZF5NHYyy54ZDa+NSWvn4b/5LzlVpqRWvE=; b=J3+/eH4MZGg911otMWhM2ViW9l
	IV0RnGPaoh/QNqKRcwhAILfcinVXv2V20zcMPgiD8NzpVf2UVZYybvJcdbyuZRybak+C/zLpa+rNe
	H5ZjbKEewtVm3+gihv0TVZVlC7x3P/v5e3BWapR6utFlhQSLKJl+0KyqdtMhBVURVYFNtu37J7LDl
	O0Z3Q8S9xwDT8W3NAIsmy634lphU7VAlvfs2YZkgxvv1jc9CsZ7bCH3PgydSeVxGzq9YrwYEX2P9w
	Lh6wfbYNdwrHV+f3DxbdStmoLwZRRw67Zmv/n88ixe2sPJSvDqgW6Ntz8g6A0cw+OcfbySsUyqa27
	7wFPZQ9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxGF-00000000Jdu-0DcH;
	Fri, 11 Dec 2026 09:49:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxGC-00000000JdL-2Dkl
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 09:49:53 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poPX904627
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 09:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=; b=nsMZtQ70E5tJhSAi
	DfvMoM74W+jn47HeW96YVbpkvhZwZFgQW2NlWi2B7G0KQnXvo7+d1n7WR/Q+oyr4
	xQdnuMwAr49ptIlp13z1T4satMdiZ9VP1lMcTE8SEhsOXVgvSQJq/18J1rB+5lcZ
	o309ApVDtMfOBHU2zsaAgpKYSV12l1+CiUaYRyAPTqTksOAezFZWAFPJLXKW2kXu
	phgyHq4ciOsl/RigJoJ1kh1bjPOCGkjw8aaFUBB3e8zKHwbPIczxIcQYQVUTZEEN
	k/G0j0nlWqoipnKSmyDDGtSQ412k2TURttQrTtD8bj2RZUENEH3Dqj2NacED0O10
	+o4M9Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9vkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 09:49:51 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so605853b3a.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 01:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982590; x=1797587390; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
        b=VMZeYHMyVv8EWNpFIN3uWMFzPiN3Gwzw1UwVB9rDpbkH0+u6+3NRadQZpyDkSxuPvZ
         gGVuYsmRhPf809chbmprAu3pEQakr5Bz+mKILaBwyvPyRL7NqRfaXND6G4BVWsFyXNcK
         JZLRktS0hSnrr/X6LSzPR4dabISNFlmp+7/WplGJ7Tl8GoBCpM05asT3nSsKzl3HJyt6
         LifBOrDXmqAyUa35QiF8YnYhcJPAPRECDmuHGeiuR0NOjWMSSspsuVHtbDPVFtFS+gUx
         d6KAp3uMaPa90pxCTaKi25uIL48m7/agSp9gh37vDpvITmJjPeEPM9QvtbfPK81hBSpf
         w2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982590; x=1797587390;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
        b=jV4hu+in7xKLu1c7hK8AHLGAgKxCj7SkipLL1D3DbgWO28EN0TIXAbIq+xr0IrydL3
         uHVf4zOs/h6KHnQutHf435ebYq42gNj6JWnI6QD5PP5NGHYyt0aC7BDbz9cHmFzmYzim
         0rxeHqrPV9X/uiTHJmpKYCvxmjfj+nE2MExG8a0y4aramMVsX5iYBI7aw0eki9lw55/L
         jmLifYFyr8lWcaMclawIfcE4EaVAdSAgChtK9o7vdhXcl+nH838POAv81PiwmqICMILI
         4WnwVW0j0SjmnhLzA+S+kQHIq8tqQBFT1an9LFZrWTZMtK4jN6IztI72nwjuAo6EahZ2
         T+4g==
X-Gm-Message-State: AB4q+uEx8rpZmSu4JaUIanb/ClLBivjc3lQlRondf+VIxiWKkuac+NOq
	TstbVD8CocsZuzkhg66bkEs410F/35JTQqfyTIwnCDMSRmkQqNRokv8U+dBAhtbSf5eEgPU6mK+
	SGyq/9v9u5TitQ+O+JEc8zpxsXur8pBcZLmVVKLuirQ2Q3fjV2tpji/igaxnI03+Y+epE
X-Gm-Gg: AZFdTZcS91x6tTa822tlrurO3Cg94TWkHQr84xZ/ZQCRTcw1A01GNxydnbGVubkatTg
	a11OLlXcsU6bPbHHCaojVSmlhzqJeJDHMQABeT3l7Zt10aBo02QYZb8RkSMpscyby7oLmJ8qECO
	KEWhEl6fa+VaIHxQM95HjuQD8K4jPDMn+28pR3B7RZKF29390OxsEIOPl95lv5tgUQoaR08F62C
	wuLsybciIm3d87RXMrv/gOtue4vnDhX+Vp4vDUqMordpN+W736leM0bUhFLzxok2KWMnjtLnpL9
	Xa3hM8pIJY26N7WW2DG/sCqhtqO4sAHMBARPhIKVfa49DqXvQT6Dtu0iHePksvuxh0A2FI464ys
	/8wCATiYDnnmQ7MWAfbxNM8/xcmTSUKjHdPdB6+yp4UcXWqCtYSbIhRLZeEcRN4vOF4cTvucU6d
	RO3w==
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8e7c69fd337mr2443177b3a.11.1796982589972;
        Fri, 11 Dec 2026 01:49:49 -0800 (PST)
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id d2e1a72fcca58-8e7c69fd337mr2443135b3a.11.1796982589253;
        Fri, 11 Dec 2026 01:49:49 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7eb6adec6sm1407513b3a.0.2026.12.11.01.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:49:48 -0800 (PST)
Message-ID: <4ef3edbb-8838-4c56-ab99-f2b283e5a949@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:19:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
 <sashiko-outbox-247631@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-247631@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX1cG0tyDfWOTG
 5Bn/4y9Q1uenZE2HaPaUz1+gN6/18BOcSmae4YmVB4XiOuG8pleu5akMJP/hs2uzDyt7l7ZT4fm
 a6AFnGCvIaaDXM5gXhBxqRnPQOlj0M8=
X-Proofpoint-GUID: 32LCFBXNQP_3lFSYG9Q7ar2X6a80We4Y
X-Proofpoint-ORIG-GUID: 32LCFBXNQP_3lFSYG9Q7ar2X6a80We4Y
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bc73f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Syj-0YD8d6oUiSw4gtQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX3LafJtdYOXa8
 2plsTbzaoutTwXsdp7X+kfQS5qXQfZ73o0sy5FmArqlyQDOTfjRqEmQd/WjqEOSjg3HLa/Tze90
 uwYUTSJDJQ4u7ERXQN/R9AIPYJGjqxfYQy4w/WxCwrTps7DL+6y7pgNqMoptIizIGjCe3oNJxJP
 wtkomxSJrqutfMLFIfjyyTnHIJbErJt+Ri1ko2w5T+2+pFwM8aQ9/tq/RPmUda1Juay8UXWaBuB
 zQ/jKMMu6sPl8LdKIKlyG3YOci8fzcr8LAbgZCEu4nYov6oqJ0oQkQ/u39E+sgqV0fR0E02Wwhw
 AdQSAuNdOzQzGMjSslaA4GVVJ7fFUmB/m/z3AkjdN1YFoSbTUTtrFgCmKVbUojzYEJV/wOy8WUE
 C/MvdSau9GD8rUTu17WCKWVF/iinmNwrX6A1VpkK47TMZPOidgKbdGuhlQ9yeAIKfTL5t3QhWjL
 KYEo4o7sICeXn6v1bLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_014952_702410_879FB8FF 
X-CRM114-Status: GOOD (  22.72  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 4:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/msm/dpu: conflicting TOP0 IRQ bits for intf_6..intf_10 in
>    nord_intf
> - [Medium] drm/msm/dpu: conflicting intr_wb_done IRQ bit for WB_1 in
>    nord_wb
> --
>
> commit 709b4002519e598fd50a422d47d34116fa23e078
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm
> Nord SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..333eccb5c603a
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +static const struct dpu_wb_cfg nord_wb[] = {
>> +	{
>> +		.name = "wb_1", .id = WB_1,
>> +		.base = 0x64800, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 7,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	}, {
>> +		.name = "wb_2", .id = WB_2,
>> +		.base = 0x65000, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 6,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 4),
>> +	},
>> +};
> [Severity: Medium]
> Should wb_1 use MDP_SSPP_TOP0_INTR bit 1 instead of bit 3 for
> intr_wb_done?
Ack, It will be bit 1 instead of bit 3 as per IPCAT. I will update in 
the next revision.
> In drivers/gpu/drm/msm/registers/display/mdp5.xml (MDP5_IRQ), WB_1_DONE
> is bit 1 and WB_2_DONE is bit 4, while bit 3 is WD_TIMER_1_DONE.
>
> With bit 3 configured here, writeback completion on WB_1 will wait on
> the wrong IRQ status bit and time out once _dpu_kms_setup_displays()
> initializes writeback blocks other than WB_2.
>
> [ ... ]
>
>> +static const struct dpu_intf_cfg nord_intf[] = {
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_6", .id = INTF_6,
>> +		.base = 0x3a000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 22),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 23),
>> +	}, {
>> +		.name = "intf_7", .id = INTF_7,
>> +		.base = 0x3b000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 0),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 1),
>> +	}, {
>> +		.name = "intf_8", .id = INTF_8,
>> +		.base = 0x3c000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 4),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 7),
>> +	},
>> +};
> [Severity: Medium]
> Are the intr_underrun and intr_vsync IRQ indices for intf_6 through
> intf_10 correct for Nord hardware?
>
> In sibling multi-DP catalogs like dpu_12_2_glymur.h and dpu_8_4_sa8775p.h
> (which also omits INTF_5), MDP_SSPP_TOP0_INTR bits 22/23 belong to
> INTF_5, while INTF_6, INTF_7, and INTF_8 use bits 16/17, 18/19, and
> 12/13.

Ack, Glymur and SA8775P INTF's bits are correct only. We follow the same 
for Nord also.

I will correct it in the next revision,

Thanks,

Nabige

>
> Here intf_6 is placed in INTF_5's slot and intf_7 through intf_10 use
> MDP_SSPP_TOP0_INTR2 bits 0 through 7, which no other DPU catalog uses
> for interface interrupts.
>
> If these bits do not match the Nord interrupt map, VSYNC and underrun
> IRQs on intf_6 through intf_10 will never fire when secondary interfaces
> are used (such as for DP MST), causing vblank waits and
> dpu_encoder_phys_vid_wait_for_tx_complete() to fail with -ETIMEDOUT.
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
