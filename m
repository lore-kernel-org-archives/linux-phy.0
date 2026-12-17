Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFBE606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J1eByV/V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKzbyOpu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/CfU7KB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0iV7h0+OfaSsUrBTysJF/qDyzaiF29/vJTOYQOprtu0=; b=J1eByV/V6Z1W4QR+L0uJsluIwh
	wcw19StW82d0Hk9sHsuntIDO9Jtu8vla8V5W+miTb3mFeYN+AC5xlmvdt3mCihubEjWOb6sGiTzIC
	Bcy3pl9+07rpSGoDYyK5BwUZy4YKlI8zyrkAiR81GCTt4pRCN2brFMXsu+gYRaKiR6BHhLO2sErq9
	QFKF74fMTlhB54J3LpMNqZXneI/kGpHtJVSowBb7IqRw+rSY1RYqazlG7jikq7z4MhVd3zn/sov0x
	cGwW5sEpJ9f+nm1QzwIvU+YMPkE3LR6SAVAL5BK8wMrmoEVakg/awqsZyVg8cY0GeUUiMmtK5iaXM
	gmTlEIQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBY1-0000000GslH-2qq3;
	Thu, 17 Dec 2026 13:29:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXz-0000000Gsjz-2UIy
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:29:28 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqI51023184
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=; b=UKzbyOpu4MymusAV
	rhB6GwUJ+mWCjpfzxuy1rRaTIINxE0i/kqo3Y8eWzqJxCtJ6JyZq+3JoVLt1ytQj
	zEDmNu+UYaFpbmqaTuKhCwOfAt3axsEjbXPKEtUc5ZTE5wMIFHe9waYxfFGprp1A
	zgoxDsmJJqSD4hh8NwBtY0exWfg5EjSLakFdb2RDqdXTcx24MLqbaF7dNyzF4B/T
	mIGF1qbKVEwwTqnVOp3+cTn7LhS4aH7iizRnimm255r4sWe8/H+SpgYbEirCG6On
	34q0VntAzVNLQgFYYwdyDHaFaHP/X/F9MGqWNJEhNGF68CmhLF5SY4WsxcSzy1oW
	OJjyZQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3rjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:29:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so594900b3a.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514166; x=1798118966; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=;
        b=b/CfU7KBFwzQlftLfQ17olwbbAgem9N+gGTojtc04jwDpoOquuqGYxOwWHIdmrULQK
         6SG79Y86fi9U1Hpk11PQt5xToThJEF4iHOdN0yUo9TPg+fIP00p65uw7UAgQ0T8BCXtC
         K6yhLK17CIKrLL1WhKxiEwKFqM5ZGXFrZPPpOFRoK4IcjthTuoNyQGqqOS8kt4nXUar+
         /LSsTlJZ+GSZOR9dqLOMZ67lSxbZKXBDSBplp4CD/tmHsyi4EZrLtljcxoEgnGQ29on/
         NdYJxTA+18KExqfyvBwFq172pIhZqGyWZyQiYjtFY5ScwEgZiV3sxCONetuvFHX6y0ba
         hZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514166; x=1798118966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9/sRgieaeJLf2Cf8hTWCPwEhIfhcgJ7svRkwwJKEVo=;
        b=mHm8fHa3o68JLIL7PPAH+R/Jd0NeTy5af5I/YstZKH1LAWLYq5ReEiFmgEN7m5VWzS
         TmULv721cNqJ46ocId67WkAMzlxwS73CxZPCX0b8JxxE9NwnR+TfpIDkduzmxMAmoOzo
         XlTZObNXZ1oogj6qiSRqDCt8H7GlfS6SI0RnWJ+8iZu1Pyp8yOm8/42rT9D7mCdvET9s
         900sa86Pp5v1lr54RdGq+VQaICf7DnXmTOvExaKwBn1a5OrXkT8gF17TRQs16kbElqhC
         aGuDQyYQNhaJvla4YznHYiPYTq0HUY6Lqb2vRiCCHtHhD2Hs+U+TG/33zRAidIVe+O8B
         /jkA==
X-Gm-Message-State: AB4q+uEfkdozoIDfReFs4MZ7pEwNfZh9t7Mxa6EFGUpHHqLyUl/nH7Gm
	uXSYFfNLkbzxdlbG5CtICzfWkxAGvWSCl4LqYtjkb1ks4rRrlvSdhV3vJW3Ai078eOjxg8dSMRl
	EHZiVgPIEG8HSHqQze2AotOiUsQSU5uVYxWioP1cFzzAi5ag+/HlRsBAIjFH+ogrXfDYR
X-Gm-Gg: AZFdTZdh2tEIxghD+P+22UMVC3v4pAERmnBxrpdb7xjQmVq4r6f6G1nARxmffqKhH34
	ao/axRmHh+vH15cmN8GTNvg00ifAchwNMxa7PE2Tw0dzwtBSnjWU4IbWJBUEUwKiz7R0T4SUyf7
	ZhiS9t+Uz9Yzau0LKX6MZQQZN/sIfwSj45NxGddL0vcgtL3CkHAZYTcJ8hQsKMK7mhz1PUfubFi
	wRWwFrc/Hwn/OmI9bTGzI9GEshnVpL4vZ/niuMDY7EYd+sVXoHYFxdnrYM3yO8we9s85PffAYt7
	5hi7JcXmQeQ4H+x8gAztSCUHWyhCLzDpv/ZKXjItrwJzZ9cRKwzHdcm9wVp5hqc58uDbYh4uQWF
	a9nWa4TN6kBIapxyrHsWxUXT50hDv9R0XD0JQYOo5cKhjL/SUbpeRRgCefd2c89UFvGrH3fy2M1
	DN6hA/WxTACzeX
X-Received: by 2002:a05:6a00:1794:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f2106263damr1452400b3a.38.1797514166204;
        Thu, 17 Dec 2026 05:29:26 -0800 (PST)
X-Received: by 2002:a05:6a00:1794:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f2106263damr1452381b3a.38.1797514165670;
        Thu, 17 Dec 2026 05:29:25 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8357050b3a.53.2026.12.17.05.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:29:25 -0800 (PST)
Message-ID: <e21df51b-2d36-466e-8cba-cf9c5d8986f5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:59:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275292@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275292@kernel.org>
X-Proofpoint-ORIG-GUID: lLbFHcQaybJpF1aZa75WqO56PieP5vvn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfXy2imqGW577yK
 v/cHADSR2Oqb03DR2BvRB2eIXU/YdyPbhkM+NAhwXEnaIkCuDcZUKGpJqxIAq8gGpmc6Opl4t7k
 hE56KbkMOSe4RXQUkvQKeRF+3/HhTEF4uGz5hhZ3r05u+zhsjtq9ruGuc0TBYsM+6PNKbTSmWw7
 hPxFdgFQ4d46UydrhBo/5fYkKXE8cYXw7LGvG9bFvfNXWPGEBhq57Zi02mNgEpGlwmJhZVPsLkG
 M20aErZaQY8iD0iWlFrSHVFxR5RGpXt+Srkb8txOJ3uBfFLo7DIzQjXwCZnJHqcCkGBKIsv4PWX
 u7Ck6eZ0y8/ufhyVqkIQ2tj9J9qPQZIBWFZppJMGLNYGfN+E5+nQ0+WnGZP9juSvd+Auye0ohy2
 VVmkf/88VLU9Zcmx5lQbwJuz1KAO/lOkYV6fZoT9rBZb9ZH5zCeet3Tl0vxz5Yk+nAyjHr5CNvB
 vdC5fD6r6YRQurB/YQQ==
X-Proofpoint-GUID: lLbFHcQaybJpF1aZa75WqO56PieP5vvn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX7vIoV/8AaJmt
 b7FwdP/R7kwKmUvTqoOZJANa249GLerQvCzspRIytTKctMP9QSdA2C5AxI/gIgmWjK49tAjw/bs
 KaLfqPV//9f57MO3fEUL25YEiN+mkoU=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23e3b7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gzLnNH_8mKbfO9uZ4OYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_052927_650135_07214567 
X-CRM114-Status: GOOD (  16.08  )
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


On 12/17/2026 6:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qcom: qmp-combo: wrong caller updated in
>    qmp_v4_configure_dp_phy()
> --
>
> commit 774dce9c998e70c2e2a218fac3732c51764ece20
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>
> This commit extracts the shared DisplayPort PHY initialization sequence into
> qmp_combo_configure_dp_phy_common() and updates qmp_v456_configure_dp_phy()
> and qmp_v4_configure_dp_phy() to call it.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index 954272a598084..5604aba711446 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -3998,7 +4016,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
>>   	u32 status;
>>   	int ret;
>>   
>> -	ret = qmp_v456_configure_dp_phy(qmp);
>> +	ret = qmp_combo_configure_dp_phy_common(qmp);
>>   	if (ret < 0)
>>   		return ret;
> [Severity: High]
> Was this change meant for qmp_v8_configure_dp_phy() instead of
> qmp_v4_configure_dp_phy()?
>
> The commit message says qmp_v8_configure_dp_phy() is updated to call
> qmp_combo_configure_dp_phy_common() directly, but qmp_v8_configure_dp_phy()
> still calls qmp_v456_configure_dp_phy().
>
> Bypassing qmp_v456_configure_dp_phy() here skips writing 0x19 to
> QSERDES_DP_PHY_CFG and polling QPHY_DP_PHY_STATUS for BIT(0) and BIT(1) on
> all v4/v5/v6 platforms, leaving TX driver and bias programming before link
> clock enable.
>
> At the same time, qmp_v8_configure_dp_phy() continues running that
> v4/v5/v6-specific tail instead of calling qmp_combo_configure_dp_phy_common().

I have addressed this in V8. The change is correct only. polling 
behaviour is preserved.

Thanks,

Nabige Aala

>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
