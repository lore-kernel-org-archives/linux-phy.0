Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54E1606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2AUeSNpp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBl/MJBh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CGCGR5dH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q6xid65wzkmNvoPXl7qS6INDhkckcWUGdQ81dBHwgTI=; b=2AUeSNppp7WxTULCcmWcvJiYz1
	IOxSfpqs0HCh5+Zf2Ex2yklY+e1Llv6BooZBfwzgugJwOSFPfFRhaUpvOSTngH+Hfve5KN9gg666E
	v55riolRjvCZ444XaganZyawgzg0WFAMMZZOI6SjUJ+IXzA2jrXdQUuYTLyrKZ1lzyVgL13RUDvDM
	KbbQjrYnx+v3PNw80rE9ZD1mVkYFBW3DQ0mo2eTZiIdaNOz9t+szPAhhAZxsvscaWYW2f/60+2fw7
	LySq5gbHhtvMW52eRT9pPH6KK1s7SusL+dHdvHe7waHttHPgpqK2kgoiOEvRGzggwzLHZR+zEBlSQ
	2fafD6CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5xw-0000000FyGb-16ci;
	Thu, 17 Dec 2026 07:31:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5xu-0000000FyGD-0mHs
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:31:51 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAba3529026
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=; b=DBl/MJBhKiuoicU1
	ryyuqHbj4jMsgspMmicr5Wcc3cQpJPufw7RbTP5ab6XVmBOmpYV8iviCMB7ODKYy
	6zm9aLVm8xNTjsurcmtExIqxf9L0R5w6Ol+JUcTF5FtOwRo0QB0lVpYGAeu3zq6B
	wYaoDvlo3AZsZ2dF7ro5p+9r9JdAiOY8fpE3jzCbHgoMKDS0ypqSjk8AHLItsnGL
	PwZFf9nEK+Z00GCZTzsC5SSKX34zCPWOW9Yj7UfX6fqiYITzOvqMb3cBodx1l949
	WRw899cavTZzRJ25QLcDZuVWK5NGSnSV5gJuckH8zlqoFnCSbDMDJJvrrKspXtGw
	jiyYUg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h3v9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:31:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso5592045ad.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 23:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492709; x=1798097509; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=;
        b=CGCGR5dHbi5Ouofi2ywkKjwf5vD/LO0Rp9/27hYrY1x8h+bVf/4bOwAmtJkvT/KVZZ
         e0l3RKqcKWrNCXLkxBuDZ0+fIhSUA4P+sTcg/F8n+KJub2+Ug9rXIRbvha7VJZk+b9lF
         eeRT/bUXmtcSKj3xvfo9osC+o1Cmz34BDxK7xmtrRsShmsyil/Tz3VxR3PsSPoROr5Xq
         a1HMRKXJMuEuxvLlI1zPiIKO4k9AaRNlRm6uuCl7thTE2mGI6ZD9N+4llC/R2Sxw0F24
         i14pZtyKGZD4G11T1+NY623i4khYMpaz+QH/ne9NCcXcoS7BNvLTbhBj6Tvlcsv8qhIx
         n5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492709; x=1798097509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJrpkvQEGUkf1IwbGprzOVdqVqH8FzpmjZUyWOcavKU=;
        b=OsxbP/5MOEJTbr8GTwEgpVcaI2mCBNMIT0YZQCmiBIBHBQ7DiKL9TbbhhhZaq8TmIX
         GcCNW1UueKM2VgoIhvtxVTfUbVpslL5NdZGGv7kgUxC2bzY7zI+LHLoR6r/2fAJsyJS9
         VXErhyGCTAwBEe5SYo+2SydDMX9vrfEQmC/VZ7zmjPgD05DCOq2Fpr4AoQXpe4BlY0kv
         vpvc88OGW1wWp1ygQBE3Zn1aydqQj4Tr+7oqM3oU+T/OtL6W63XcI4n9c0foeScomRBK
         3SRsfLtUyQqmByTrqmMW0KGMDdod0em+lQFcnIoiNTcdSDmK8daA6dtaM8eH3e60QyIm
         WPVg==
X-Gm-Message-State: AB4q+uFMonZWPDW+C0rG5aNnFekTtwVsnKYUWf0ihfkRL3fThi884eqj
	dbxq1hvp3Wh+jWG9Vnkjyid1UNyx1RH6eJIebgTxgii/7tSA6duM3v9sFmZOIEGle5qqPGWxf1T
	nGiL/5SS7yVF2yU5fIi1p0UiHPhcWr6+317y/Lsc2C/3QPMGHywR7V+LOx5LfatAE+ARU
X-Gm-Gg: AZFdTZcbJDeBegh7S4H+jfmQI91/NYY7ynI36TI93kh+O7deYaj/27uvxW1IyKXaQVh
	FMWwx3eyX3IHppyaA3ihQ2NQIzxzSXSjWqA8X4LK3zfzSrKPZVySjdTPPMc72gSg9tlISGjK0Tg
	rvJnVQUoDaH2wlniTmmJfT8jDMdrnSLbskNeAkyJd3qKGs4kva9+f/HYZW9H1HQuNX0qh0xDUmW
	D6x63TJ1jyI0LyAdQMi/KaUxI4fxghPoo8vMbkfEKYvD9gLcYu5RTfZV3low37aNFDFDUpvGYEq
	FEkpqggRKuzossM+Ts0+eZaewMbvbB1sStdZGcrCOEzjBSIWgeqCiry+PiP2jTsjlmE7esdEKXr
	Py7jTnqTykcoibnpkK3e3do6byN8kvndToyn1mL9o2Fqa0TUt8oA0OH6BpK+Zyk1ukH/4zqtoFQ
	z0rw2NoP775GcN
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr9840295ad.54.1797492708960;
        Wed, 16 Dec 2026 23:31:48 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr9840125ad.54.1797492708394;
        Wed, 16 Dec 2026 23:31:48 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm796735ad.74.2026.12.16.23.31.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:31:47 -0800 (PST)
Message-ID: <93067e95-c9bc-42b0-ae30-647ddc730ff8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:01:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-6-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274625@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274625@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX4fpN/oezfGp1
 pLcicnY7oNxBr5Hy6AflU9ZZmpNCrJNjsVNdprJextc+oYhkip7gjV0iSZ1+K5ezAn08h8pAeTN
 gz6PvglQ/M+0qOWt5SssaavRDVMoprL5IDWImp6f1oAKv9tud+QaO1wInG+5hAhybjuAncfEz1B
 Go/13e+t2PEic4rPbQ44N8ZF1Z/+SFzMiIF1jJfY87nkpOyvSZw3nJW3RY5IBUFgJBufr066BIa
 GFc3E62movks/oH2QWMlHinveu4wGQ9m2BuTXiFR1mozNwh1ZXfcY6up5JQ6Yv//LAMFN/xZJ8X
 CxUZGQ4OBRHvhafAaoPUAq9J5RhwON/7h3Q/SU273oZ/7gnWEqIgzva7KQxfRG1TWKY8XCjlt7a
 3EmDXky1GqNcmSrwJNe4tuCZAzFzHuPe0qgxWg617wUxQUqMgddZidbIuEJo2ZEj0cG98YUudrP
 askouIjIdqAcZVCm8DA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX12oA9Bq+mWC/
 q4pv0FGsTZIVwM6FF0fijcRbbmxzhfj5s4JHQ/gVosLbgHIniefNCIMJWtZATiOVnVZSiJzfVv4
 i2vqU7N44+JtN0p81Vd1sb2bhzqBTMY=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b238fe5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hJKODZA-MAesm6JfXMMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: w6Rnxs3nzCyK43TtKRIViac3qx-TvcSb
X-Proofpoint-GUID: w6Rnxs3nzCyK43TtKRIViac3qx-TvcSb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_233150_232667_F92F0B52 
X-CRM114-Status: GOOD (  13.04  )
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


On 12/17/2026 12:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qualcomm: commit message contradicts pre_emphasis_hbr_rbr
>    diff
> --
>
> commit 740e04b32c3fdceccbb5e91a1d9ff9e685007b6b
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
>
> This commit adds qmp_dp_v8_pre_emphasis_hbr_rbr and wires it into
> glymur_usb3dpphy_cfg as the pre_emphasis_hbr_rbr table.
>
>> Without the correct v8 pre-emphasis table the following issues can occur:
>> - Link training failures or instability at higher rates (HBR2/HBR3)
>> - Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
>>    mode entry/exit
> [Severity: Low]
> Does this commit message accurately describe the impact of this change?
>
> qmp_combo_configure_dp_swing() only uses cfg->pre_emphasis_hbr_rbr when
> dp_opts->link_rate <= 2700 (RBR/HBR).  HBR2 and HBR3 use
> cfg->pre_emphasis_hbr3_hbr2, which glymur_usb3dpphy_cfg leaves unchanged.
>
> This table is also only written to the DP TX post-emphasis registers
> (QPHY_TX_TX_EMP_POST1_LVL), so it does not affect LFPS signaling timing or
> USB3+DP combo mode entry/exit.

Without the correct v8 pre-emphasis table, link training at RBR and HBR 
rates

may be suboptimal or unstable. HBR2/HBR3 and USB3 combo mode behaviour are

not affected by this change.

Thanks,

Nabige Aala

>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
