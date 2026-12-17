Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35B8606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4man+r/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGZg4BPg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbt4KwC4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EfT33Unw9/5aF0Gq8gkRJaIoMEjdXXeuEJghYU3fOpE=; b=m4man+r/yEsCzPziAnAxKN6hIi
	M7eQCTJm60oGuWC+CayCIsOrADGeCF+9V4Ce0lKfgsArKnlEBiZhFohs8qthjoPHMV6MWeF2Vjn0r
	VrWzp8cNLg0xyVK7xTRQd4ptb+u8wfOc2LZr51DVO1KlBPauWGA76X9bZAMi3haN/zrMtMKQ7otcp
	jx+IhGJvPa5XG2qYHMXSsI2w/LeKxffPlG0AMq6ADkbb03pyzhWSX4Qcgbj76BQszK6pgFYp+1DGh
	RbP35ouJM1gCgqB2mRp0pMFAeqFlM6vE3ujTfGFjI9BpTU0gqSQsYice5eDF2JwLLc1qvX6tGL+ZV
	wI1y3KlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5tn-0000000Fxk8-2Bpy;
	Thu, 17 Dec 2026 07:27:35 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5tl-0000000Fxhz-0FVO
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:27:34 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bYru3029149
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=; b=CGZg4BPgAn/5U83A
	DYihjIH3hFWhH8K6BKV69IscJEosNb7jidlm8jQIccivZ9RR/J6ixDMIGTPB3vzk
	ly1daxRGPRnXGphGdrV3mjOatvZ5liN9OG/7ZbdyYOk4p3Fq4Kq3K8ybiaDEsBG9
	rDH2IH/M/aDPBZIv8imE58aR4hiOzLnUNWwB4tH6i6A4/Nxinh4InmjuQ8jJ+oDt
	MvaTZhWpq6cVRhcotGVXcBCM4HyQdNp2I3PcBXx8WcMIJ9HFo+w11lxCEeLQhfMI
	m6tE4CWHjIlF3vKAtUAkRJtb2yN1sHRiQ9+fr/EOR2Gk7eK8QUBFa0h6NuOo5u9u
	zDGcNA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01caqd0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:27:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so447803a91.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492451; x=1798097251; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=;
        b=cbt4KwC46ffW6iu97Unf70HfPz6ah1lH3uI9XNBpsSaEAVWZzmVgp+Pcy8sbrX6U8R
         6hhw9WVeFVqmN82bXH/9trYFejA9CTKl7ayIL9+mK9hdlOMO4NnDPwS8XMI3/ojdtzhy
         +kKMNURq4Are/RpGHHr4yWHM8okGgBSsGUZi/abn5Z5isNNOTRcFJIcZ9eflSd2wta8/
         kBopy230V/rghFqgTbbnDC17DjWmdqjBeiLnghQOAuye1VFb+y4+o5eqePrObasyoCwN
         EaiqFpTGmuX8q4DYjJevvXPRxp1/y9clIuZAMrdcgqfxj7fu8BKQXK5pd1Hh2ODM8G1V
         L2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492451; x=1798097251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6zqkqp4ngosun0RpCPm+82yONBJH6lYUGDXM0Ej5o0=;
        b=hp/uKSWf9jJJw2F7bVUAosF1k6TG5rs4Ec8owB4ZA88wxZtXaviFEHqPAXbpBTdAJU
         tT8ewgaJXiDqQvUxBSr6xBjmviPPnO2VkaKjXzREuk3dKn5gMWCSSj9NPgrW3f+S3Rhr
         9ZPIhxpHfCA6A7+ObUGxdnz5CWfkUXCcGQapGhegHlQ+ynBGLBDDRCkPWQVEr2Q/xUOV
         kxMKI29Sq+O3MHYjwaw06n7r22u83Xb8tXd3KZSJTo3hIfwWwd13bdbo8dHDHC1K+4a1
         yYyr56xRB1SQhm4rO9aTkx03bE968qaqmNscYffloQoFBjuMoqg39kkc7Ve2Ns6k+DH5
         JgvA==
X-Gm-Message-State: AB4q+uElgO6TrARLaRZQqsAeWRZwcKxvA4o1CeA+1OtkarZUbnpXfTy+
	HiLSo16854amRhuAZM/3CmZL0A3VgC2hywKvgktlUbnLGpQ85qrJWIOtFzYuJRinqoNMosFtbEa
	Zl9uOQ2NHAdMSNicO7payZx7x0TGWvs6Wm2PW7iaa6SpukgbN8aVEBIBG4d9pZ4Ytb/lB8NG8Jh
	6m
X-Gm-Gg: AZFdTZfwcuaHTB3USKkBCoDSGon7FP5rUT9mw1mW+iHVla8GXtePyJHu70lVkc18DEo
	LRTFtpUE3SrOXTnEcaxUzUovkekEp9mRriBHLIrHO+fypQSO30d+2C21WD6DLTcR7xZIYuwOdbH
	yBPTJDoqH7p8LZunPUxAdbf+qgKdEK08ystnDA0FOded92swSlR2X2dlNZN2HLc6qx/63/zedqG
	0sqTB+dnK5bYQAUQ/ttinldSl7eGmuuXMtIfpO8Sdo8iAcSXBbYknwz7X+0KqgHm387xc+Gi1xN
	BAq/v37i4iC7ga3KEXt8vPRK3MNCEiChLhUUKpOwDsecjPO71opWHax5CyDxgUf+3cFJOXnHiV7
	6EosBEkSarMiveEGN7PJ+/w+WGnWB+inp6MDdWtigR1DVERgyWGMBlcZIqeFANRspchnttGr1ys
	916ij+DlyeHLWj
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr795531a91.29.1797492450872;
        Wed, 16 Dec 2026 23:27:30 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr795520a91.29.1797492450399;
        Wed, 16 Dec 2026 23:27:30 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm6079432a91.12.2026.12.16.23.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:27:30 -0800 (PST)
Message-ID: <5e588248-0220-42d6-8a59-f370b413e70c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:57:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-5-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274621@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274621@kernel.org>
X-Proofpoint-GUID: MiX1kzkKFJDhPKdsq1HFEDR4DX3qc6wc
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b238ee4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=n0iRbSeGS_r--hCsuG8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX39yvJWorLCEn
 LKkRaLLHeN+mEBQ4m81t4V28bxcX8RW/U7lOjquvybky8erxk8KViMcNY0ebsMXbU1lI9/GI6M6
 I8a8uaSALS3a+UKXuH7Sfcw+XiJnFx0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX4a+avNSL++OQ
 q39Da+14IPB0rfjUhPEmZrl1P4t5VDKqPdzilwmqNiyxeerx/NIlPt778aHt2aWl794YMNz1SQA
 OmgavHkiwZUI+RotKzJnpDCh9hcPCCoAMm6Nj3+PDorccL/2kHbsmL9453Ce9OYLf5XLyHdyoIA
 B2tMjy4/xQxh6VwuWOKfZvCF3sTGeCw/APq/WjmX8iYnwYw+TBW7iyc5YNycXMv6pmzwV/nws/r
 /kbIDVm2/V1/e1V/wWJmOlm617tBCZ2yjWIUwCrwe7UWUwEOCupZlK+kbHyO/7zj1wDlP7dRewa
 /e63nvS+jpd6SzGimnL24sE/+vewVlnt2zZLHaOcj2qZ7S9eSWLGhewPZl1wsfQmjVil5u6DjzD
 2NJ4OBpdqdwM8977tab7S8Ob7F5DhJdrjSHETC4LyORtzrUJ/rxjmziUix/Z7n44O7cttaeECJ8
 W/YiDjwFsvaHOly0TmA==
X-Proofpoint-ORIG-GUID: MiX1kzkKFJDhPKdsq1HFEDR4DX3qc6wc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_232733_219261_537491BF 
X-CRM114-Status: GOOD (  13.12  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/17/2026 12:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: commit message claims all DP PHY configs
>    are populated
> --
>
> commit 96fd4ef6c565b0c8691b08774978748ca0d9362c
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>
> This commit adds dp_aux_cfg2 and dp_phy_cfg1 fields to struct qmp_phy_cfg
> along with named register-value constants, and populates them in the
> platform configuration tables.
>
>> Populate the new fields in all existing DP PHY cfg structures:
>> - V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
>>    sm8350, sm8475, sm8550, sm8650, sm8750, nord) use V456 constants
>> - Glymur (V8) uses V8 constants
> [Severity: Low]
> Does this actually populate all existing DP PHY cfg structures?  The three
> V3 DP PHY configs (sc7180_usb3dpphy_cfg, sdm845_usb3dpphy_cfg, and
> sm6350_usb3dpphy_cfg) are left without dp_aux_cfg2 or dp_phy_cfg1.
Nord is populated correct only.

sc7180, sdm845, and sm6350 are okay. All three use
qmp_v3_configure_dp_phy which hardcodes its own register values and
never calls qmp_combo_configure_dp_phy_common(), the only consumer of
dp_aux_cfg2 and dp_phy_cfg1. Setting those fields for V3 platforms would
be dead code with no hardware effect.

Thanks,
Nabige Aala
> This has no runtime impact since V3 platforms use qmp_v3_dp_aux_init() and
> qmp_v3_configure_dp_phy(), which do not read these fields, but the commit
> message could clarify that only V4/V5/V6 and V8 DP PHY configs are updated.
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
