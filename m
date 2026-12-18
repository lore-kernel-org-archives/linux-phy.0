Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A492606A6A1
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pm4cduDu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAidjUmY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KW0QPPAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HHuhCkSnP837ZRUd2shjSWRCbnDyBk6pkKu9QmIsGAI=; b=pm4cduDuLltok2ggVJ1/N2Y81/
	ddnszgCG3brnAMuQT/RhP4C4IkFPRFPLuasrXHNhtceUpc3aRTJTg+krRZtGDVyw1GMD/F2EZdx9x
	erYvN/F5nQPz+G9+nndjgaVPkvBTZkhOdVm0rczLkFHjFm+fhhlO3lcjeufclqB3yh/PYfTszLRbO
	a1IEkgQEbLnU4OtyLPW7pwk049yuOhQrzRnHCWefYegUJWkWtwVt1ZtpAI41G5WkiFGmY6ARw1U8j
	3l8dmCHEAyu9bz2l3u15cyGj9q6vtdX5YH81MMIQh6BAWympzJPuDsD7QlMgYeEAhE8QoUkH1A2aB
	UrokvMMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXRp-00000002Sfe-1XAn;
	Fri, 18 Dec 2026 12:52:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXRc-00000002Sd6-183L
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:52:32 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2a63795610
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=; b=oAidjUmYGyEOp+eA
	gDHxNNDHExBcRo6VX3K8M7BBSZkPHZZxVNhSWP5NTlXZ/FohfCe3rT3QgXbu6JGw
	ewD0kUaxtRrpGetRDdjdfs/mjFW/QY373cKTRVZY4sZBcV4ZK6XNxqnWlM7TorUc
	WqNaf8+wSrWROErDH7IGUZ91tBlXBz9/02Z8TTeGEobwEvzANs9CNltahtaqFKrK
	h3yEZr77oi+fJ8U1Ye/VUHRo6Mja3/LJo/cRdSsG0fYL5DCIoECyufPxH6wvMsZr
	mleaBaolHIzRk1e7I9Nbevm8lGjyC+ROZoVb2BCJH+w/D011CZNxgyo2Uzf4YsBE
	XC9cKQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm314app-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:52:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so15530355ad.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598338; x=1798203138; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
        b=KW0QPPAJM8gzjSOqCUC1pXyXCJDBrPuF6+eNQYFukqjjJ5tZlgDr2O95IMGmrTc2hG
         Tfx/nnD+VOPVt94fHe0/vOR9WsuA15A+q6WfW7VE7j0OUE5p130EbMHcihky8mHAYrEF
         5d0PZUD88rUp/P1a0DYq6z6jShyRSQP6xqoPF+AAo6ivZDvSh8OxIcjoBSBAYt4l2t1x
         WcSNBkU63qppiWIeezFPD2IHBuZUah30sVHMCouqWwB5JVaHqjPRx/SvQFH8/O8O60rM
         UUVRELCP4JgXJsoazYAndGLsc/+nFCNxe016OKaCZQGHURj2a7oUXpXCi/+SU8Ic6+5S
         jiKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598338; x=1798203138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
        b=XCE1Spuj3q6rv7uu+R36TdbyEGcBCwaB+o82ZNI5r8pbbipFNLxE66y6OwVv5Kz+fH
         q6CR17+VWOXgUiR3K454ukZ5qIQHJv5VtgDWXFCx0TQPbHlsEMCw53osf7eqTDfDzJB7
         I19V7wyj5jLJfgA/pWl9VL8O34Qus3Nl6D8hgD6s3SQ8RsLFPk9ADrS9Edl/6XdckI33
         K3DszlPa2DwpP2TYfzMD1IcsQseKkMF/H2AoNsede+/oITYptVNRJsnHdroRcfc9fReq
         IVEIFrvsgdZKjX7fbxu18uCoQtKYdJgOKLN/EVJmb7oozcp/rjXua0FUhmBx/r6hOSQx
         Nnfw==
X-Gm-Message-State: AB4q+uHqHFw2rPO/myWnNVs9TbIQ4OHhePzlGEguci4cjla2cXgWXqJI
	4gJG+yFz1qlo0pn1GZe+a+fgrmsJF09JYDtymb5PBDlhtx1ukUzpNbRHVWhceZL1N+Oc05AYgmL
	SfpI4wo8B6T3KWf9le2RY3qb8cDMtOlIGja3d4orv/K6mynI0i6hnXb7hCtOPROBNEPFG
X-Gm-Gg: AZFdTZfmlWklbYkLIpiBp3WQWKIyOUSJWr7ROngjsZo/bKlffVm0KFUflXUQe7aWIXT
	xwiOvbLxKNLF9X1TdcdXQN8csxIv4oP0ae6ikGYgdDSHANoVk0+yH9vbilPXaBwVtahF1NBdHNk
	W1tIoJIz+JcmWlSe79EBhQHWHy9xJdXnVQtSMikNeV4pR9+XI/UnPIabn2yRqPXc8SJHd2GGpBg
	ooFEwy/ZBxfEHyuRCY9XaGp82AfcFG3Id5U5dzuanbKR8EtzrKbgd0qC9ghi9K7qNPPXLCybX0k
	Uwc3hOf08CF22xYsXIvSYxU+x3x8sy+OQg5tfAHhbGPj9oUDqfeAwIFkfedingt7/R2jGF4YLJx
	Ef448Og+ojTuuBqHpP6fXbET5acgEAAultYPuE0Onon+oHMZuEd+VEa6fD5Y1BPAdDsxgYpAUlC
	jQV7fuS70uBFEg
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id d9443c01a7336-2f548b6c1ebmr50073025ad.12.1797598338086;
        Fri, 18 Dec 2026 04:52:18 -0800 (PST)
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id d9443c01a7336-2f548b6c1ebmr50072795ad.12.1797598337554;
        Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f552f15d2bsm37985895ad.42.2026.12.18.04.52.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Message-ID: <fee94ef8-99d1-432a-871f-f61c388e412e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:22:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
 <sashiko-outbox-277668@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277668@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX1ZYP3f5bjP/U
 S4CA/7xD0QyF68izf4RFLSaru25z/ssXTuincFaEQr6vvtTyT2a1jZenRbYB7Yklmti7CP1sMSu
 zSHDwPHV79UVQiegLpoS0m/yyR9ue5U=
X-Proofpoint-GUID: D6V1G1UsP83ATY9pXDpgNASfA__Yk-lt
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b252c83 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xelnLfajIjBKtwFMPtAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX+EWXSIDCjDRW
 fpD5kx3iqPQXjApTGOSdyGKdwDI72qi6lRtqES2PYg02ai9FjHEd1d+BW1MVbbNKkYVDuq5D57w
 kWM1uZMUsweO78qPz2HQiAV6OmmF7oW6CuRkmoRf7HGF+ZBJJYbq01TUMf01Dx1AaFSjUnWp9Gm
 VQpohhr8WdLedP0BbBXp+MxeDu1X68GRKdcIEbKBFHDTrDwmJshpbqS6c8Tmg/zmI6n0eZ2FVRa
 5gQnFQMmxjXzIi+JJ5iUlGAFxDc8mnzhurp9szIwfusNRp9TIIvQ88WlTNDMBZ2oxgZvX1pw2a8
 Ige0RbUBUX2wqxu9sMWjc54NUfjsBeigh861XI0H+rbQhMzs0rsF951PhzR4T2mHTXS4OIAQy1G
 b/9JcIacdPliarb7EoAs/fRMT81x5lNoJpShj1yLi/GG4+de9SFSY1nk8tZt1v2QXPUw0eXLd/p
 p1TCa5LJFLJE6QT0jGg==
X-Proofpoint-ORIG-GUID: D6V1G1UsP83ATY9pXDpgNASfA__Yk-lt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_045222_495856_F6CF4D3F 
X-CRM114-Status: GOOD (  16.25  )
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
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 6:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm/dpu: intf_9 and intf_10 intr_underrun use INTR2
>    instead of INTR
> --
>
> commit 8e1c78f79fe8c524e5d42657a960a878bbfb69b6
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm Nord
> SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..17dc873e959d9
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 6),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	},
>> +};
> [Severity: Medium]
> As reported by Konrad Dybcio on v5 [1], should intr_underrun for intf_9 and
> intf_10 use MDP_SSPP_TOP0_INTR instead of MDP_SSPP_TOP0_INTR2?
>
> All other interfaces in nord_intf[] pair intr_underrun and intr_vsync on
> adjacent bits of MDP_SSPP_TOP0_INTR.  With MDP_SSPP_TOP0_INTR2, enabling
> intf_9 or intf_10 registers the underrun IRQ on the wrong bank, missing real
> underruns and risking spurious underrun callbacks.

Ack, I will update this in the next patch.

Thanks,

Nabige Aala

>
> [1] https://lore.kernel.org/r/dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
