Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF51F606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=klDYn5oL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YblHhrjX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJOGvHVs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tu/KIQBxnv6+5Wu++p6lcfoLfMDvKQ2/Wdg1hacnc1I=; b=klDYn5oLMRu7YXx9JzSYpJ+HTg
	vKPFliSwaFreAbcjWNVqAR1DWemluoZ/Bt4GKpDZhq+ySxCYrmGfrnHQcyVnaCOn3LjaSukhTX2Wn
	cLfAW+l4wRaYb9ydxA3LrW7+/noLwApma5CGxUdCaN/YDL+QcxAspmPZkJKPyBBhZPg6H385a4lkQ
	JpVxkuAw+IRdafGyq+/Cq6Xla+t9HT2GQ8S4ANvxNaOVvqXYHihe4ng26JtDbxkFYE5MxgQElgEO3
	dFTIivBp5RPxk3m2NSk80P8yswhPisJQf/8PTexqV7L1paWIgy8t3xuNB1PFlCGyuFqy8GUWHq7tK
	OtNtYFjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5zw-0000000FyNN-2Kpc;
	Thu, 17 Dec 2026 07:33:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5zu-0000000FyMr-1H3j
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:33:55 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b3x8264459
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=; b=YblHhrjXGyNRQveS
	eSTPbDCQPEPg5rDy+CLm2p17PASxZiVo6T9wLBlfyxSTeb7EmVx8Q0IkgqCY+UL7
	IrQANma7iXNtBGKkQrV1VSDxDzw9oGdze5fQk8+e8+JKxLXD++ej/tCfHNOb+0xw
	i1dvQsp/0oMI2VsEIMROXg2s4ZTIsN7BEUoLirnpSQc03p2Qel9CKsmVoFsCY2O1
	d5+30MFD1Iw1X8e8D2VuWC6qAlsi69LPIhuIyoo0X4xjHBcjtYT4XMXS3Z/M3I/B
	OrGtPT1B+ZrThWwDFDzJOfYPV0hLNqLWtqL5Jf3aoaF9rTWLG2zJcEXL6m1Yfnt1
	SDOEqQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuvsg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:33:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so453142a91.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 23:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492833; x=1798097633; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=;
        b=iJOGvHVsBlbitCTVPhgA2YzqdIdJyoIB+pq2b0uYo2Un6NKqebUbg5w7xG2lr2oHwU
         uucZztviJjPb+/MA5247S2MGwIiOEjRt2gxW+oDHXs0u+IzkNguIoTwn24sb0qihhIy2
         L6B165fAqVvEjFvDDgMWhegu93zKoWCKkRbRM6x515D6Wy1mZqhRDF9uX9Y8wpvHTKSj
         82dw3SDpBwn8I4/5rcigVfeD8IGZTRbsMHC9ncEnh2hY9DIwnP4tgIlQdrpMNvVZVoYu
         wxV+kU1+56j5fbqz72AmClLhnBU+6yKbpCUV9GvZiewUfX+KCQgrigabcbkUkyP1qLDj
         +n8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492833; x=1798097633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGBXSyMAeSl5J9x4I1LN5K1/vLMCy5nRI/HAzcgfFv4=;
        b=gUfWzU/8EiS56U55TgBykgLcs2rLr5MvABj1tDgFtsL8I5bF8J13JmP5/cE7KReNzj
         TErjmhaPEbcv5MJ5v/M+6A7nKhq1xQ9mmLMljvATtMktdOHMgESt+5BTYne6mEjtl9x6
         iSFSn9nTSgfvZisTztb8kukNnMJcVtGWpN5ECtz7azMXyMMP0uMk52TT+QbUb48dV73S
         /FFpwrev+eTxZtiJY5o+jpoNhubhW8FxiSbMLhHPmRJNpjuY3gWOFUXHOmvc1GlPxewM
         aOBNwOxI+8NV4hK7OBXCX6r3LQQOHFcNWNfXdYI1XmXxDHKK4PKdoVJJUBIOtJ0WYNEV
         LPjQ==
X-Gm-Message-State: AB4q+uGWaYh0ut2O9/2q3qnDJVAuxtT9OyGbzjseWEoZah7zbf5/9zlB
	lYni8Dfc2I62S9yR0BagmDjlH/BHyrRKqbDKGr1AkhXQnE5/qAc1/k6oD7bLpsD+i2rqmqRPBaw
	AK+NAltSBl4j1PW6zx61v1LHeoTX8R2Jhgbu0NPEIedu8ffH5YIia74DbcE4wjqND60jK
X-Gm-Gg: AZFdTZeIAChSpuxPPOPDHM3vtkvQyd99TxW9hyofP76YpVeviwav/LF6mPPfte4G33Z
	6XVQrLkhuAa9m/5tPlM1m4xwcnwLNmRgp10cZRaOD1pAUh4hNCG5Fm83UaL4V8+ZG4tHgI+IcKR
	cip8zai3uiqgPj+zXUXEanL1Ty2q+SczQ3LX0g0aPE9NRPPRmFkT3YhNZ06OoZKoIR3H7DjyO6k
	jCC5QMsdzs1cSPXXG0wRNMmMXOmcP+XZMKTawLgxopOPGSzEbwckkGUesIuH4AUTeUjhEul6avP
	XuaxwmT4tQXeTNPyuc3fToxIEwrzo4Hr1v3pinp6RDHM231Wtr7M8Eoy8rlootHhLgq2lX2K+vf
	2OndyGD7H0LvS5EZCHBntXVSipIHnYD09cPD+a06SHVDdppW0m3EB4rUXbhM2+RtsluaQ+kvwEc
	jooDfKILnHsJD7
X-Received: by 2002:a17:90b:442c:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b9701cf0e3mr721549a91.18.1797492832951;
        Wed, 16 Dec 2026 23:33:52 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b9701cf0e3mr721532a91.18.1797492832404;
        Wed, 16 Dec 2026 23:33:52 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm14927633a91.10.2026.12.16.23.33.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:33:52 -0800 (PST)
Message-ID: <dbd6c402-81d6-44c8-9fab-f8439b3fb2cc@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:03:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274620@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274620@kernel.org>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b239061 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TuBwO0AiZLMkUGfzqYMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX+3T6xlJL/nQ2
 ObRxNPs54jogfqhgpeFcPcyGhdqgrsqBnIObau4S4Ed+8wYlZ1qJmuxXpMrjgact8SdE9jaYRdQ
 dnqjLbZDUB490jfXFFdcuw239HSizSc=
X-Proofpoint-ORIG-GUID: tzBTrsSTB-WcKv9ZScfkOSylUeDapUUa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfXxUNGB5nCBZPM
 EWrnEelIxLPjVkTuEC70zDpYMl/xBaDawgXhE4sc7DvVE6BixhU8LxvL4CtrpV7J5ipIUOuBYxX
 K19cD1Fhj78a+PJJTOM5rA2MSXkmWJCoA4WeJvOkvoWP0clDZx3cKpB3vwfKQ/ac1ZX/Fz+wSxC
 P2Q4/PuukEMx09XVeSWpXHv+jwjZ/3C1DhjfwVOChwJh5BPRW/ESX69QEkWzG4Ic5zvq8csjysO
 +STcf4j34VkXbDrsBj/ctSXonkNZMIOMgqXh6u8rUp0IS4rYPekusGoI/R0x6FMrlUM2HdCGWCq
 ZknZMNx+BLSwYjgDCfUvwt1TjlD/ROkk5IFJJpkO3FOl9XKb4dVeZtkclw31unnhJlotPhd+Y/Q
 4ge9v85IL+2TE0v7nr1ynWVdatU7UKPhWl07q4YojxvdduGsH750ICANqluH4ka/f6LFOEJMu/J
 jpoDxy1/YRvNnBYH/UA==
X-Proofpoint-GUID: tzBTrsSTB-WcKv9ZScfkOSylUeDapUUa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_233354_356314_A840EAAE 
X-CRM114-Status: GOOD (  14.73  )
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


On 12/17/2026 12:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qcom: qmp-combo: wrong caller updated in
>    qmp_v4_configure_dp_phy()
> --
>
> commit a7d96aed1f29b23b7aea5a5faa447831bc203dce
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>
> This commit extracts the shared DisplayPort PHY initialization sequence
> into qmp_combo_configure_dp_phy_common() and refactors
> qmp_v456_configure_dp_phy() to call it.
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
> Was this meant to update qmp_v8_configure_dp_phy() instead of
> qmp_v4_configure_dp_phy()?
>
> Bypassing qmp_v456_configure_dp_phy() skips writing 0x19 to
> QSERDES_DP_PHY_CFG and polling QPHY_DP_PHY_STATUS for BIT(0) and BIT(1).
> On v4/v5/v6 platforms, that programs QPHY_TX_HIGHZ_DRVR_EN and
> QPHY_TX_TRANSCEIVER_BIAS_EN before enabling the link clock.
>
> Meanwhile, qmp_v8_configure_dp_phy() still calls
> qmp_v456_configure_dp_phy() instead of qmp_combo_configure_dp_phy_common()
> as the commit message describes, running the v4/v5/v6 0x19 write and
> status polls before its own 0x08/0x09 sequence.
No, The change is correct only. qmp_v8_configure_dp_phy() =>
qmp_v456_configure_dp_phy() => qmp_combo_configure_dp_phy_common()

That is just a refactor. Polling behaviour is preserved for all the 
v4/v5/v6/
and v8.

Thanks,
Nabige Aala
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
