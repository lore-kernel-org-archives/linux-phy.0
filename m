Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A30606A32E
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1QlcgCO8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwS4WdfG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Szztk84u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jfkZ+6R/wxvNPfNTAK0rBUTNJ91NuHCTTogSstcmUd8=; b=1QlcgCO8X9CaM3X+H918HfbM0W
	DX31J0XnzEKrF/j98v91NdpT9s4oJpkt1xV2ufvLe9weday6dIF6pbJqbTMJFq7TPze9xnNRWTbad
	s2PH9wt7uXaZFlsoMi969O8gYB6pJ3xjUa22j/j4yrbInmBBoU9FfSQ6nVxUhdf6H5oFhFeIePCNK
	byyh/f7lztsJdD6scCl+Bmq0SCV3sV3TSRIFNWZAby4eT6VBtosiPaFL9MPgOF+0FZyTCeH2X0x5x
	naAyWCyYz3XiGno0Mcq446D+1wYqFNFTTOjEiiSIwzXQGSEHCjGJSAmZAkZjri+ZUbs8w/f/CpYkY
	IhLYDDmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBVf-0000000Grwm-126S;
	Thu, 17 Dec 2026 13:27:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBVd-0000000GrwR-28Dx
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:27:02 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQkM3289233
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:27:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=; b=MwS4WdfGqD+6873J
	VCr0h6szcyBE6D+SReQUEfwdl/pU6VtJew4QnU2u9zfSuSnIpx2KSwrsKanoA22V
	D+t1Q/6UT6ER3h0o0wIbS5P89KtaPixlpWig2qOMd9LMPsChOENfixwi0oHSlbmj
	szJ/2Oy3D9UWi5MYlcpg230ja2cBU8XK7YIN5S9i7VNz4zDOmCJnYaeqFIoRCgg8
	NuOf5igGQxJ7zDlrdqXUHvw7yVoIkbcIold6jIPV+sNbd+aVHmIWG7ovB2hYucOt
	hW72RB0fTNcDyM2gUKWD6bgWKE2Wx6WPYtvJbCCgvqfqXEXUWeRWyPFN9DQC90dp
	igIvqg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhcg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:27:00 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f55507df43so3156775ad.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514020; x=1798118820; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=;
        b=Szztk84ufYTCiCXjD2cXkIMF29XHq8V+16WmSm1abHEFD916uAD2DiK0i9K1vmqJG2
         X080SLwdjkwBdj253KtXJJQdUPL6lLoBLf8A8UVtGSutzxs0ds7opqg2vAsWlTW4mbrU
         opbP954Y4uSfMF+u2FhJJOOeqSd9D23XYeKVBc2k6RkjqmNycaye+bfmfVcTMqf9kuV7
         jKp0NL/DRjtROh9FAgwqal8CHhnQC2feHuIJbTBy9ltQrsKN+K7meGjTr2XPqmms4AWq
         c077AzPeIqG876USzZd0rP5flw9gzrPLLsjIEqwaZEHt8EmWHGm3EwqJvcs5rwn+zjru
         JYQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514020; x=1798118820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djzUKItxUtTd8hoj+e8yQD0vlxaA8hVu9Hv9JK3JLrM=;
        b=wnc4/Hy6QpqI+PD1umcujZ8tcH5xvpdZw1N0b30ILWi9232QawtzFaoA8D2tAhD9A6
         tJPa33oP5mtpb21jiGtBrm3WH5QlNWRzdSH5VVZxdlHfTR8DqGsjcYCuIh6GOo8XY0Yt
         HitNt4BiIyWbpX6kcmeAHfsUzge+lH1u2Pn2eTGguuWTPTM4KpLHtLhm8RKEIGjY3ta1
         u5JWoseaxwHN6arUf+ZWztCAC1sIa6PLrLn3zG7zv4Gyci7lEhORnI03vpFJjj7VENOI
         9i7Y3SFrg1MTb0SUZZbn59Ujb+aCgpIYQqiiJerD/5EudtChZefE5DbGK+YbmuuX9g+v
         tbVQ==
X-Gm-Message-State: AB4q+uGnDfZAg6Agh4JLiGEbrFUVyjM0h++2GmptfijZ0mZMW3+6VwFc
	kUmBZ5XyBno+bQ0YAvnpxxqXu/c/YYJv9iq0QtM59koqufLTmmvW11E3cRXxKPR4GkmL9zoUFSa
	/Tq/LJ/psBv60qUsKQ5GkGH8sj3WvnrpoGFKqEvsedo4pJb8Jw/l6XpNiYJwVuXg+DM/P
X-Gm-Gg: AZFdTZcC9tsoC1M8XEVrgbKNUWVP0YTmkVJYHxwOzlSthn9u4/Q3Tm+191nW/cnEB6Z
	+UBIZ8o8ZsTM8nyrprwrx0C+xwRv5pYhr5NrH/DSe13piI3Vwoo7XMvgdjblThq2fvifzbJATO2
	re7A/G+kAI2ssaY0rsJvmXbCRa+RYdrdDAXbEYaB5UC8leaTr6MwO9B6xvbZyv3G1AXV7WIDpKI
	Zoi/9XloRw0Nu16U2ocUGc6ceOWpWP4wxP1+TrDnnILXz+tMUroRUa60Xvd0ZTesy05hrEbZhM7
	e7nPVll0dMyEJPc9N5P1/dj2eeqeIm0zMPnXryUQgO+R2rRjQiohuBBXIEnusV0Q3UhpE785cdk
	ufqDRhN+f/MaSh8Yv9cjWUqXWtOF7GLwYjwuB8O5ii6tgRD2X8xICS1HUAD0y43D7FdqAYbhRfd
	fHakwk3qcaE+m4
X-Received: by 2002:a17:90b:33d2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b970171497mr1556164a91.34.1797514020242;
        Thu, 17 Dec 2026 05:27:00 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b970171497mr1556146a91.34.1797514019783;
        Thu, 17 Dec 2026 05:26:59 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm6996963a91.6.2026.12.17.05.26.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:26:59 -0800 (PST)
Message-ID: <c917b696-7f73-4a4e-882f-78c9fd836c19@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:56:56 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-5-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275294@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275294@kernel.org>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e324 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h53SZE0iG2GQ-XNIPOEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX7rYPMkxthHL2
 USd6vCH92+Kv9tM7WwZwMJvRf3+Ha87hy7+1u4DLUMWzLB004lGT93adi4aRAVGDAMhlBH2xe8V
 /CWqMHLyrr27OgIYeP4sLRPXQKBoqmQ=
X-Proofpoint-ORIG-GUID: c90g17ykoDDR6JApKLYyMW0jwQG8dXW5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX5PswifknkAjq
 xNM1yF7vgNAwNvxgrJbppJt8uXE8vOR+d7zSdVy5aDPpqxR7OgYq75yEt2hYWfxwEz2jIMLHJrx
 YvF20U+LibtG8/GMz7rOT+kL1OdEHA9a9A1qWYhvLBhQOzeFEMsTFT9f9H6e6mBLZtQsvHwb+ij
 NHKDDXBOoCzKNqjdgAQSRrEEN8a/Z7KCAPaqNhHEQyIeHersd6wrtqpjsSfcWaZ4PCItVeokxQB
 qiodko0YBoWMFMdPeGFWFfd5TTAXq3UBDGfZ4eXaQNOmrt42dx/XIHIGYcv2Ut/LRdKq6VLKpbX
 Vt54OYh1jg2TRgRMEqKCCrECQ7sBkmtKniXiVczKo1ywZ6yIrEDAs05OVo2kwbovcDSVqdWjUeG
 9C3bxRuLs0vDYwLGTC42tYGVNJoeg/43gMuRgUy7MNDDPANpC+sqbD5mcEhaFak6hrTv1r/dP8G
 ASbWI2FPhxcMnAHVwUw==
X-Proofpoint-GUID: c90g17ykoDDR6JApKLYyMW0jwQG8dXW5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_052701_581514_315043E8 
X-CRM114-Status: GOOD (  11.55  )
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


On 12/17/2026 6:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: commit message falsely claims all DP PHY
>    cfgs populated
> --
>
> commit 3cf78a12b9980e575af5ebfb1dc7fffb6239beb5
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
>
> This commit adds dp_aux_cfg2 and dp_phy_cfg1 fields to struct qmp_phy_cfg
> along with V456 and V8 register constants, and initializes them in the V456
> and Glymur DP PHY configurations.
>
>> Populate the new fields in all existing DP PHY cfg structures:
> [Severity: Low]
> Should this say V456 and V8 DP PHY cfg structures rather than all existing
> ones?  sc7180_usb3dpphy_cfg, sdm845_usb3dpphy_cfg, and sm6350_usb3dpphy_cfg
> are also DP PHY configs and are left unset since the V3 DP callbacks do not
> use dp_aux_cfg2 or dp_phy_cfg1.
As I have already addressed in the v8.
sc7180, sdm845, and sm6350 are okay. All three use
qmp_v3_configure_dp_phy which hardcodes its own register values and
never calls qmp_combo_configure_dp_phy_common(), the only consumer of
dp_aux_cfg2 and dp_phy_cfg1. Setting those fields for V3 platforms would
be dead code with no hardware effect.
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
