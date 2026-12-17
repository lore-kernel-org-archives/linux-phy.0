Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB148606A684
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yi1ZL9vv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjg8dwTH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iAifFhsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dSBF6xB6awl5qOMBzo9dQ30mwRHLx2KQE4XRC24WqfM=; b=Yi1ZL9vv67611YZmJ/2ghAuuf+
	cWX8gObCETpmcXAepeZ8OSBug+iU75MGNy1xVjbTD04+XaL1h6mTgUuZSpEDkqlHcYgTZtegIovKq
	Ld5WlgUyTslp+PQfGosEXRCBJeaiiqyz/4ju4utFmOy+M8Ql97PQea/tlAmBysGjKvlVVj+KktKP4
	Pf5XMoGtQgpStEBib9UD+bz3f2a1Pbus9MQWVkg76IW3MouG0vGDYIcyEHcX0JvS3NM4bWucYWTPw
	yM4I0FS6XjTpGuq3RM8jGCBm7DF2QhOpb0punrAAlyCeRscRiD5Z8F7xcwG/1w3/yLBXKEHF5Nkrf
	gxGTn9rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBhL-0000000GuOL-2kU2;
	Thu, 17 Dec 2026 13:39:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBhJ-0000000GuNU-45lw
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:39:07 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdIG392462
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=; b=bjg8dwTHx3JXpB57
	HlhGqVzNp7mVG4oEAD8NZemI0hocpSxUtZ7OfuaN/gieCd0UrZjkjRFCUDoEU0in
	YFIkfBc/eWWDvCaKAkLLT/+UoMzOfM4qCWw8ieKnmSvirtacxSE3hAGOMmuYKz17
	9R3GiIHDqtjUpOk04MPFQYfPPm30sQhP0kZO8p1qJvg3K9JTqPJS6nFTpQ0kG+Z3
	W8GscTLNaPzvhBQL4FhSrelSOxH9yUBESvWdFq1mDjYRd+LAlVLTJZV9LIWJhKQh
	m4qCXhV+PmzUqHdoZxciiqMRtToEwLZbtT5+DC7KLl5BrHBx+s8ADb672Kn7jQ0o
	M8aQuQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrpfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:39:05 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so586597a12.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514745; x=1798119545; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=;
        b=iAifFhsJCeWihbcrjjmAGymkn+FEz6XJSDc5oD6NbEWLRZHeJimqNmujrDTXtPQtsK
         gtAO1hIzkGxSgMYieZpSdFWzxFvbQ77U3YTCqVqBEe/nBwUBtUx+q/lDhCYZwtzKoFrz
         bJ8Q3k7+sk+1RbTxXv5mXyhYDAYYq8GPPXZopp2XTSx1QAgWjuMXO3goj4TJOaVlkjcG
         klZZqOFnlqIX4urpVcqDt4vO95MfoYW92IR+JiJ08eT2oD42DnelFHjOVuMl4mPqybq/
         X5db64+5c4x3y6iyaLLsH+A/gM7Bp2IOCvitPlQfQ0BDSSZxZTJQ9uwyn6Wqs6TQvy3t
         9SBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514745; x=1798119545;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWInA3ZWFCmA1BQdqFZntpVAQH4u41fsFd4b5h240Qo=;
        b=qZ6k/iurPKLYAdJHYzDBFZBWmgtfpxXyLV31Clacu+CE+GCG4Yjp9fDDewql+MSmda
         gGC5xBgXcXjUpuLqV625FrECxu2EivVikAruDTDNSVKddQXZUppD1tSaDAXd8Wrtv1+v
         9SSZgw9t6YvXm+DfgVOf3b1BS68xBID47PlpM3vHliol+cf6SDW9QearP1A7Zxw+t3o0
         PMYNrpkwsy8uUs/1QvKwOqGIt+EP4MVPs6bTAQxYPrXdtNgKtUGusJX9mt245StOe37p
         gsfrHUme4hVIMV9mbAm6Bh3bxqW3IicJ2V2DttvOdlHg3i6NS6TTv7eemG0D0qEDJ2dc
         zabQ==
X-Gm-Message-State: AB4q+uEGc41tt5rbEcR1OLfdE+hveUrr7B2jdlrpWzfiOKElt3c7MmaX
	LMWyHLTbYSwp3SedzS/9rqjEy2wDxCwIrro0u2hlr7CkHzB6ObewV3IubaECLZPhh44bkqRts0e
	eLnz5bkPWoCOQGOLZ8ey1wEWFJ+qv7qUorT7SFkwv8DhkuqtFyNKh84e3ZgVmkZtHfshFBBK55T
	6P
X-Gm-Gg: AZFdTZeDoWqS9ruPvvUmTxJLLiuD8PccdbYiEKpkQf+76gRmRq4mA6F58ln4tL6PxHb
	N2UX6S8CBPKe8kqCa3aBmaVtaMqEL9i6FsgpT4BVmBvkFtThRkuKm/SGV3LXeMEB2Z9d7FY1XBZ
	R/HpWHhen9fERfF0eB9N3gAqjro8LcoO29XYwhoPgDuOAkjDTBQzRFYb5XoQHKowpYdUtkSDxfW
	moOQQ1qfou8fnN7GU72O4KQhPdGbnx7acNO63O2UTV8PBdsh8aYF1496TuNjbEsCqg4uIbWO/dE
	ZW6tHqQo5Jddi1SQytA0i6POxH1Y4XDU4ON62bFvTaVeVbGrgeR6lpE/qwLxVOvSiFbHSBNvBoe
	1HsJQsXNBEORzANj2FLzBXKaZyw/pCZMCtR13LcmzeB1vwAGUc362GzsMa846yD7ni6ucEW4Gmr
	y2j6bos6iAiwax
X-Received: by 2002:a05:6a20:3d05:b0:41d:f8f2:3b1 with SMTP id adf61e73a8af0-429e80aab9amr1946214637.34.1797514744649;
        Thu, 17 Dec 2026 05:39:04 -0800 (PST)
X-Received: by 2002:a05:6a20:3d05:b0:41d:f8f2:3b1 with SMTP id adf61e73a8af0-429e80aab9amr1946192637.34.1797514744138;
        Thu, 17 Dec 2026 05:39:04 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm909225a12.25.2026.12.17.05.39.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:39:03 -0800 (PST)
Message-ID: <b77552fc-2e84-4ba5-8c61-2f15473ab1c9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:09:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-10-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275328@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275328@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+O8IlJt1SvAo
 9sV4ctQX5tmCLjBi4zoqDE5/HgO2QE93/p1hpfv6G9/4cmRBn9vS5NNx9P5gL4mInYdN5klBx3D
 VyUOmGrjYS/d04pcP+NAnDjtOykxhrg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXyDOtlHZ4QmLZ
 bAb//FiLKBG0CAU6IoL8gP12Wmbbf0lcIg80Mmtn5qKVrOUBt5wIF18g0ygBzF21D7U3anMu1Qx
 hwk+fbfGBHrap3eC8ATtZVrwhZYWQZwJZv+UiyocLPocxKefvCAfwuQ73G9Vp6jTtzx5zP1IzgB
 hWeX2lVApnfh3bX70sqlW2wAhYIZRAhtJK1bm0ocfkFKaRHmlJZBb2OTeIDAknUYTf0Q+Zr4/az
 teKzvwO0072VGyDZxhKe9zvnQbcbcKNlYotIJTRdPbiqGwy3aHbA0I4r9uKjybQ5w6gDB+mQY8M
 r4CfajrMWkhrsnc00A8x/sSfy5HKQrGarXTrPJ+mWRKBMzLwW7lIzM1zVkEu96GLSFCCbk/0xXp
 gvPKy3Z9hTMYE78BFKrl+p5ReYuFJRijicIsdXv+F2AaJHP430afPQF0W0/ZuGtEgDmtzKHZZTG
 kVOyIohySy3KtR+Fk/A==
X-Proofpoint-GUID: KgKcKn9Hx9xzBGM_pldItqv9M9ScqOYn
X-Proofpoint-ORIG-GUID: KgKcKn9Hx9xzBGM_pldItqv9M9ScqOYn
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e5f9 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=56bUSE8IkXhx668snaMA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_053906_028913_7F664826 
X-CRM114-Status: GOOD (  19.12  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/17/2026 6:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qcom-qmp-combo: swapped v456/common calls in
>    configure_dp_phy()
> --
>
> commit d1d8e2d2ff8943a847cb976a1388fb0a9934984b
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences
>
> This commit updates the Glymur v8 DisplayPort PHY AUX initialization and
> configuration sequences, including lane power-down, bias, driver enable,
> TSYNC override, and PHY status polling.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index f00ef2db23703..e609815019dcc 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -4145,39 +4148,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
> [ ... ]
>
>> -	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
>> +	ret = readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
>>   			status,
>> -			((status & BIT(1)) > 0),
>> +			((status & BIT(0)) > 0),
>>   			500,
>> -			10000))
>> -		return -ETIMEDOUT;
>> +			10000);
>> +	if (ret)
>> +		return ret;
> [Severity: High]
> Can qmp_v8_configure_dp_phy() reach this updated sequence while it still
> calls qmp_v456_configure_dp_phy()?
>
> Earlier in this series, commit "phy: qualcomm: qmp-combo: Extract common
> DP PHY init sequence" changed qmp_v4_configure_dp_phy() to call
> qmp_combo_configure_dp_phy_common() instead of updating
> qmp_v8_configure_dp_phy().
>
> On Glymur v8, qmp_v456_configure_dp_phy() writes 0x19 to
> QSERDES_DP_PHY_CFG and polls QPHY_DP_PHY_STATUS for BIT(1), which times
> out with -ETIMEDOUT and aborts qmp_v8_configure_dp_phy() before the new
> v8 programming or this BIT(0) poll can run.
>
> At the same time, platforms using qmp_v4_configure_dp_phy() skip that
> 0x19 write and both initial QPHY_DP_PHY_STATUS polls.
>
> Should qmp_v8_configure_dp_phy() call qmp_combo_configure_dp_phy_common()
> and qmp_v4_configure_dp_phy() call qmp_v456_configure_dp_phy()?

This comment is almost same as in patch7. The code was refactored in the 
patch7 and polling behaviour is preserved for different versions.

Thanks,

Nabige Aala

>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
