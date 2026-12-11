Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF965606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r20awZU1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anCXCE/C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOCboD48
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GxHTBoyD8C1+5UmzCu28J0VVt3++mZqVBFhzTtRrtKs=; b=r20awZU1MbUc5k7DFPyZiuGPjg
	NYPLQ4iymULXhnfUrIk4SyNeHvcACx0KB4P4uC9FH5B5JdOtRw3Blu5qf2Y3CIyApwUTqAaHGOI8i
	wACY4pZyPfpWfARACaONDQ7wssjygeO5Crs0km/n3R2Q5Jd6nDolF6NrO+3dcQMWz/MuSXucr400S
	DYGaUp8OWf2GG3lFpNQFWkXRyuSrUDI+3uEduuRUwOsIpCM01RBX63vTr9EGMX996hkAIRTpEsDmR
	Dz4v5rcT+ydCJmdwW20c+PKhTehFFC3weBq+tcy3vD8Z4GhE5938Hr2Lp9j3p6icLZg+MaJKqaXKj
	+kTjWoRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc03r-00000000jCe-1rpK;
	Fri, 11 Dec 2026 12:49:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc03o-00000000jC6-2rAD
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:49:17 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnYD904599
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:49:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=; b=anCXCE/CY4QyeEKB
	gxPybZeLTnZnKv/YYfb3m74LqhF37P8/fWQKfqCsAgYXtNpO92xCvvgfhNhmUSYq
	bZEnRiiV9sZDFH1NL4vDlBDE0W6R7lECN0549HqhMUQeqNLe7XxFngwtRf2A7CFQ
	zdMXK8RX5iHsYL54IHXuUjP2Y597iS11uOLcmjnICk8t6+YdcjN16hxBONGUnNOS
	t8cZdrlaKfg7V+syRIKH3rKT7Elx2NwHHl6JFPUvkDb2csbEUb1KuRgrxeAofhgq
	sjUc1rik84JlxejKLqcVUvSurkC5WFr5X2j91R1Vp34KwIA6QVCTOuJFvTTlBCcQ
	0d+B3Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaedk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:49:15 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e009724a28so1039680b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993353; x=1797598153; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=;
        b=DOCboD48rRKhQce+qgUaQcPv4lu6LHgoGe/Z4XEhclCM/gQYSvy/BN9RRCDCDwp7VS
         zjtGvmDLKEMzzwjuKv3LzVQq6MA5oBzhZJUTbXLSLR4ykR1FPJ/eBQsHuSiA5KCK/TNr
         HNhporJbyunBkTgmqY97/DgQDxwYquzCZYSCk2iym91s48i8EDgKCwtIgvva6xb7ZGDv
         mI1C45PSirgMUtGBMP2XUFrmNdWT9FVxmq8TkD6XwgIyJ6fPGGyqA61YE7zTPxGDV5S9
         qB7t4iopX2FO+6xNRODaKAfOrfgOHjXcCg4v/tTe8nuMW/EJ61Tog4t2l2SJJN0kA8bP
         IBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993353; x=1797598153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EW7IwnLA+NeJqKu7ueIi04n0n8kbfUzD6sG51tuzwpo=;
        b=iZVk/xlONuSwas5jUKYnLi13qbCEVRVNH3dVTzMtv9A8DtTMUzHEvOORdvbxU8hPD+
         5nIXbSGTNcZzdqFoAU4blnE8u+8FfHAS5Dll8GyoZT+xdHWzYIPdcnQcdJNkIwnZ9Sla
         j2PClf6ldBLOmpa7Xsivc8XfThh0F488FQdZOp9Oz2B7Eewkij/3ChQxZtIWmOZVJeJc
         5+AU9JACcsrGh1ka75jzkaVLSethK39KIfO3PeY8ulPI7KrI2Wr60FTpfRFoaChqZvjO
         9kqpbvRphYA1KJMmW6tJ2RhBdHdLnAP71jdz+KcBi692YA3oZPmafQZGHMH40yBuJnxb
         cRvA==
X-Gm-Message-State: AB4q+uF3uRhgxHErlrci/FvAKUVzprucgwEyxQJirAzf5mlabQJiI1Dp
	s1SJiLEo0Qnu45tPbGt1Se3b4s01hWISRvPjKwEz3f/HUCk+qM6M/yBLUCvkTHoRdHGt4z0zDeg
	8Ey4pGivwiV5CWZ0vSl+yrE8tn5bh/dhbYCYUfohxJPr1Whyn+cfwbCi1nfhI7SkQsW3i
X-Gm-Gg: AZFdTZfEXrM39o7whRiD8ZsIQxnfdg5gQuQ9ZWvzJj3JVvsFIlD5aXh+8eKV4mgyORw
	rQ90otyZNW6nvYjf7VzOmyUR9yD+xQHYdxqqY6W8W3fwyNfwD1bOX2dFcVbndX1Hz5ArzvBDVFL
	fGeuq4AoaKttxXXqgFgT6d/XpNp0H9U24R60BxH73ow1URHvbwlBapSzWYS7mWWRx/ELfgKKj7O
	zVyciW7Ye2O/UlXcb7DtuQksqJ3xbBq2AQJIRa5digAuEBmWvkwrUmzTJs+lug/BM1ddkLNz4r0
	CPBgEhYAxeq6IAnMgAN65QCLlUFJRMDYUhuO2B6S63njVSTZQtVjOTqATFyj8552k1fZZBHn58J
	CgIZ7PrPHJQ2/DQdNLdvGm08JqVOVLXAGWFg4EW8r8NVVbyzINkFKSKnI1nBOyMAaJLgf0v5qEq
	x2/g==
X-Received: by 2002:a17:902:fd88:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f47ba133b8mr25563255ad.53.1796993353455;
        Fri, 11 Dec 2026 04:49:13 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f47ba133b8mr25563055ad.53.1796993352886;
        Fri, 11 Dec 2026 04:49:12 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm17629245ad.20.2026.12.11.04.49.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:49:12 -0800 (PST)
Message-ID: <e0e67a48-e92d-447e-a905-f5083e4c4100@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:19:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 05/11] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-5-f4fbde8755a0@oss.qualcomm.com>
 <sashiko-outbox-258479@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-258479@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX9G5BBRMqxY2B
 feTYp+fAwjLo7wBI5M8Ajd0o4zv1okU3XT6n5/3HhqNlcBEjugfhrkqE62xGx23E/k3V+hJnLe2
 TtG1oJ6Cuuc65c/FShmPYVMwtVDMZto=
X-Proofpoint-GUID: bP7GdPJIV3layhbUBXS88NQcDLg17P0h
X-Proofpoint-ORIG-GUID: bP7GdPJIV3layhbUBXS88NQcDLg17P0h
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf14b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h53SZE0iG2GQ-XNIPOEA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX06eG3NkY1Btk
 swNblWzFzMOFLf87Aqu3lgEB+batcAjsCsIdmdXptSdewI8LLJmDtiG++bWSvWEbBGVzxbuxHki
 /ixKGpsTtIOsXaDoowIOOoFJxaHV4xL/dXXLPU5dUwfeYWIoT/+gBaeJfEeiWvpSk2COyB3d2fv
 wf5GYM4N7R++a6SNmAoQuPSLT+SQC+BwhScd7k74E5Z6S0Hl2C8GAG7XMhzNmJgeEs5UdIxjpSW
 AR/hz9SuE8Pw+o88xwNPbfBsv9pN8mVEv9+Gu7c84a2J3qhRjG25THdUzNqofDuqtHE/u3E4w96
 Jb28or0vbsYPJI+FcIEA/yGHMe6CRWdLgsBZase8IzymYwf5ZdCGDNKEVUUUJlBlHaM7aFG+wvJ
 uEce1BCrSjZe//RQAEir6qoqs05Zdre2U5my6NFmdfRnIcx17XDbW3BFu+2x0K3Su+CduvMg1bQ
 Oz7Mz+Wl5im/8rWwueQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_044916_862160_6EBF6524 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 3:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: commit message omits nord and misstates
>    updated DP cfgs
> --
>
> commit 4fbaaeab5220fa64b6928b3da1da8d3cd08d959a
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>
> This commit adds dp_aux_cfg2 and dp_phy_cfg1 fields to struct qmp_phy_cfg
> along with V456 and V8 register value constants, and populates them in
> platform configuration structures.
>
>> Populate the new fields in all existing DP PHY cfg structures:
>> - V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
>>    sm8350, sm8475, sm8550, sm8650, sm8750) use V456 constants
>> - Glymur (V8) uses V8 constants
> [Severity: Low]
> Does this description match the diff?  nord_usb3dpphy_cfg is also populated
> with the V456 constants, so nord is missing from the list of V456-based
> platforms.
>
> In addition, the three QMP v3 DP PHY cfg structures (sc7180_usb3dpphy_cfg,
> sdm845_usb3dpphy_cfg, and sm6350_usb3dpphy_cfg) are left unpopulated, rather
> than updating all existing DP PHY cfg structures.

Nord is populated correct only.

sc7180, sdm845, and sm6350 are okay. All three use 
qmp_v3_configure_dp_phy which hardcodes its own register values and 
never calls qmp_combo_configure_dp_phy_common(), the only consumer of 
dp_aux_cfg2 and dp_phy_cfg1. Setting those fields for V3 platforms would 
be dead code with no hardware effect.

Thanks,

Nabige Aala

>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
