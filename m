Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC9E606A32F
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKLY/xR5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXckhV2h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UmJAxh7u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fZtTYqncaKVFmdtYG9fcZy8ZgzZq1lbDac+C6e2FJSE=; b=ZKLY/xR5eYYa5CpLjVeJuZZelX
	R3PJ+uRocmHUCEQQD5x+bIuEZyd36EkndYSKbD2rGEz6qPC4sYYXrRJ2btnVQqmkmUyE4B9EhApf6
	2cR+YjBEdbyJWaE0ukDZZO5L+i6/SCA8Hn2idDsOsqo2XEolEvQQa+rvjmXZwlyLhO5qQGzM4fa+g
	h7OmW9H6Yb9Lms936LH5UT5VV59DtLpyqQPigo1DHTNskxf4i4KlxJ/jpK7cuyLu4Mt3YY8/+0j4p
	dMwHb7jNlDl2KGO2BpteuoGQ5EmqjLTAOHCqOq0HJ+tMsqCD+gBCnkyJMQ0OngojgyAEx8ExfgH0o
	++wGlsiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe87a-0000000GHxZ-1LiX;
	Thu, 17 Dec 2026 09:49:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe87X-0000000GHvt-1H43
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 09:49:57 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3Y22772844
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 09:49:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=; b=OXckhV2hvQhdFi4J
	sqf/vKpNDupjf+y03pGNDDGyXu23K/a4IfZLNr1OXgAaAmDWwAfsJVM1aAnaz/SH
	V7m9B75SSKUHv13p558DP0U+lMJS2ebK9o6zVFSzDSO8q24zoUkhHbLsQ7tEn2VW
	hvDptozqxeUlmm6/RO8/RRVCPTzwZNEjd5YZAeXnvwhriJDFbyxUaj5r8QHrOEA5
	x0xY35M5Mt922uGk8haYF7W/ro0LuPp4tcuq8T30YBlZXQ56JpSaLesqPEib3wcP
	Ni4UK1gmeZfvtfUDpD+EUpfaLaOP7/F14dgoG/Q4Yx/iZMApUTfE1JprkoCnDCSL
	j0Zd3g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e39mn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 09:49:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f51aeea895so8280995ad.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 01:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500993; x=1798105793; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=;
        b=UmJAxh7uBhW1RDJ5SpyjnEm3+p3N+7yDbMxFrTdHnTcJcJbu/xg0soFFwDkkqTss77
         0TXlnTIGuUkod5aW/cbYFCkhkuKULJH9fXINCWr6NfrK8Q9wqh6Ts673Cg1KAfC1RbQe
         jEpkGPt39l4105bGIcSXZzkeBq4ygnDUL04nz6mPZZonXh97TMAKZDGhjLYyzWntUi9v
         NInn5UhwGU7ajZhF6GvMD8JE8Rc9bOiBwyaSK2JuzItvb21r4TrQdWZXq5XLlr3IyXRi
         3xDXs+Q5JwSgGcoLlqNDfbxGDW3IjE0wcDrTBYJ4V+W7VOX4RLH+QyJG1Bak8w/KHv9p
         qtiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500993; x=1798105793;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ed4BI4W6GMtTubq48YrEiRcgMRh0KXaTRyOsLDrCgDw=;
        b=Ald4R+FLqqKpU3sR00zOwa1eqVPZo41EW3HiK4zWPaF8/kN4MktTUQBSBw9HqlD31G
         mh8ywlYFSxz9Sm/OVuyTgiduyfRQdB2oAmTAkl2di9iK8h3oI+WeF5uvtGLe6qZTw7La
         K8k6+YSMHr3MQunC6FpzIwkoJLsdRJnThPgsc5xx4dS7JgknFh1orT43HeUdurOl+DJo
         XELA9SesmsfmANASYJQ9U0avI5EAjTpEQuDIso/FSUz4N7FsBTOi5ZC6d1hNmnM0de6N
         pi2hAhPTwBdIs5z0fEc93ekLFnRl99sMbC+u0lCkwO1mUWMowdVU/KDe2IMnNEOe5UKg
         CEYw==
X-Forwarded-Encrypted: i=1; AL+hErEVrBr9Rxd2JHkXgVwOafpbJW55UoJxTxdhJhw9BX0xqqMG1YChcIIWEea0a+76Z1tjgVm+pPRjHUk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHsI4CBkbY7cHfaWjRMJEjIeS/XK3avfyLh4cWcVeI9IOcFqccz
	Swvfzr3NeedlzP7b328kTzBwJirNvbmQLrJ8tbHyKeCQQrlA9zx1zr1I9pomQu35ZGlWnCviBHs
	EtaclzxsgXfN5/8HunuSGz9GHEPWF8ZLj/oXi3B3lHSJHdpBcZesEjLcC9x3aIXo2NwAM
X-Gm-Gg: AZFdTZf+7pnpaV7nZjzFBHkrLRV6jluL6ERXDMDYPXabJV5Xgd4hHc4qEcQDXyvhI5g
	mT+DKn79QsFtKXvlbOc08kMpPtPb93OIRqzjm0NSuboaUHtGs7FDxkedLKcsS1TF6KFreVUfMAy
	Gq7lyNDSfeC0MTAWKjMdd50R6x6hc56gAsjEexm+DM42Io9Sc9kOer1ULDoWD/VJdkaNaNTusYh
	AMiNq+2dz9sYTbGk+QMziaWYac4tcR+gbAb6TwPeVdHv7RkkpRvOBKvjUmWrKEEFjRqrd3PJLHv
	lf0hbeEehGNg9og7xXphLI8oIOpmzA7gXsJvxORHGQ6jCT3V8COajzvrFJZ5wnfCokhSyYvh3T/
	eQbOhi5b+65Ai+YFu4JzCWs1Uo0LJXuU+3DDcIsIx7FlKmAvHFY0w0YCzWSzUE24W+QCm/AN3zx
	nTEwLQucfp+53xD+WWhkc7Ff8T/nSlUmlv9iJEkoOkG0hu4IilIQYi0A==
X-Received: by 2002:a17:902:e890:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f559dc29f9mr3351155ad.33.1797500992920;
        Thu, 17 Dec 2026 01:49:52 -0800 (PST)
X-Received: by 2002:a17:902:e890:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f559dc29f9mr3350915ad.33.1797500992356;
        Thu, 17 Dec 2026 01:49:52 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm68753075ad.62.2026.12.17.01.49.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:49:51 -0800 (PST)
Message-ID: <ea90e59d-ee5b-47a6-bb24-31b71e681520@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:49:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 6/8] drm/msm/hdmi_phy_eliza: Add support for
 Synopsys-based HDMI phy on Eliza
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-6-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253364@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253364@kernel.org>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b042 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=bkFztZMlw4BL1RjDk-sA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 5xN902uzKTpqXcvpdjQAgLissD8VHyz4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX6zljGTyhs7to
 4cACJh6hdwfPi6TEADnU3/e3UqPIQ8crlF2ezXwZTOSxq4Eq5MaNSBgf/1r2Zr9MFKUxaekixlA
 jO1isxxR64P7NG15j1mgyjQ0ExkjlTc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXzBKN244dpDE6
 N6aaW+/g6PiIoiO0CKfdwowGB7BqVZ218mNAJpvb4J1o5YxUteaMj8VCXes4TiHowHWIaGoWTeA
 vqiMl2TG3j7VnNSnpRVqATFZlf1d90+ECplyoPxL3TRnzTs0ZOJmTbj/5cX1Qqh69xBwptdfanh
 vICQZzq4ZG/yEf3Sm0edyRpcUvEz7aI5EESt+bT53pEyjr+nM/x+KWyq0tzGrhiUXumcuBEz+aN
 GLAueV/Za/pxzUndfLwuNAxZwZ+mBqkvG/Dq23ZIANL/XZjvCLn/00SQlCYfWylQC9ihNbV2GgK
 cPjL8QC5ODQIeYK4iWgyc6hBfsG8ar1Aw0qDxnYc2HVqb7mQmfzgPq/98f6BXJGiEK8CHWKKb+P
 h2fNGdurR5zjgeQ45ZD1u4WqVxxIQzEOAaGZmhFEXwz/h1KIGiszpNxIbQo9B37BRivR0FFAjxl
 hn6thuBLmLafktQXIbA==
X-Proofpoint-ORIG-GUID: 5xN902uzKTpqXcvpdjQAgLissD8VHyz4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014955_480705_D55D2030 
X-CRM114-Status: GOOD (  31.69  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:31, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 15 potential
> issues to consider:
> - [High] drm/msm/hdmi: premature platform_set_drvdata() in
>   msm_hdmi_phy_probe()
> - [High] drm/msm/hdmi: PLL registers not reprogrammed on re-enable at
>   same pixclock
> - [High] drm/msm/hdmi: negative s64 values passed to unsigned
>   DIV_ROUND_DOWN_ULL()
> - [High] drm/msm/hdmi: 64-bit divisors truncated to 32 bits in do_div()
>   and gcd()
> - [High] drm/msm/hdmi: wrong tx_clk_div and rxvcosel rounding in PLL
>   calculator
> - [High] drm/msm/hdmi: off-by-one multiplier overflows 16-bit quotient
>   register
> - [High] drm/msm/hdmi: inverted vco_freq band values in
>   hdmi_eliza_pll_calculator()
> - [Medium] drm/msm/hdmi: premature division truncates REF_CLK_HZ 38.4
>   MHz to 38 MHz
> - [Medium] drm/msm/hdmi: wrong tx_clk_div above 500 MHz in
>   hdmi_eliza_pll_calculator()
> - [Medium] drm/msm/hdmi: wrong mpll_lut entries for 27.027 MHz and 25.2
>   MHz
> - [Medium] drm/msm/hdmi: missing tx_clk_div read in
>   hdmi_eliza_pll_recalc_rate()
> - [Medium] drm/msm/hdmi: hdmi_eliza_phy_init() ignores SRAM and TX poll
>   timeouts
> - [Low] drm/msm/hdmi: commit message mismatches actual core PHY changes
> - [Low] drm/msm/hdmi: 32-bit overflow in pixclock * bpp in TX lane
>   configuration
> - [Low] drm/msm/hdmi: 32-bit overflow in hdmi_eliza_phy_tx_lane_config()


All ack, except few discussed below:

...

> [ ... ]
> 
>> +static const struct hdmi_pll_eliza_mpll mpll_lut[] = {
>> +	{ 25200000, { MPLL(0xb0, 0xe525, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
>> +	{ 27000000, { MPLL(0xc0, 0x8000, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
>> +	{ 27027000, { MPLL(0xc0, 0x9ccc, 4, 1, 5, 2, 0, 3, 0xb, 0x12) }, },
> 
> [Severity: Medium]
> Are the mpll_lut[] entries for 27.027 MHz and 25.2 MHz programmed with the
> wrong divider parameters?
> 
> The 27027000 Hz entry sets remainder = 4 with denominator = 1 (remainder >=
> denominator); denominator should be 5 for exact 27.027 MHz, otherwise
> hdmi_eliza_pll_recalc_rate() reports 27027011 Hz, outside the +/- 1 Hz
> tolerance in msm_hdmi_bridge_tmds_char_rate_valid().  The 25200000 Hz entry
> encodes 25174822 Hz (25.2 MHz / 1.001) instead of 25200000 Hz (which is
> exact at multiplier = 0xb2, quotient = 0).

These are taken from downstream which took them from PLL calculator.
hdmi_eliza_pll_recalc_rate() might be as well wrong, because I reverse
engineered it a bit trying.


> 
> [ ... ]
> 
>> +	/* expon = floor(log2(4.999999e9/base_rate)) */
>> +	utemp = 4.999999e9;
>> +
>> +	do_div(utemp, base_rate);
>> +	expon = fls64(utemp) - 1;
> 
> [Severity: High]
> Can do_div() and DIV_ROUND_UP_ULL() silently truncate 64-bit divisors to 32
> bits here and later in hdmi_eliza_pll_calculator()?

ack, kbuild robot also found it now.

> 
> Even on 64-bit architectures, do_div() casts its divisor to uint32_t.  For
> any non-LUT pixel clock >= 429.497 MHz, base_rate and bit_rate exceed
> U32_MAX, so do_div(utemp, base_rate) and the later DIV_ROUND_UP_ULL() calls
> dividing by bit_rate and base_rate truncate the divisor and cause the
> calculation to fail with -EINVAL or overflow.
> 
> In addition, aux1 is 38400000000 (> U32_MAX), so gcd(aux1, aux2) exceeds
> U32_MAX for common non-LUT modes such as 25.175 MHz or 40 MHz and is
> truncated by DIV_ROUND_UP_ULL() (and on 32-bit builds, gcd() itself
> truncates 36-bit aux1 and aux2 to unsigned long).  Using div64_u64() /
> DIV64_U64_ROUND_UP() and avoiding the redundant 1000x scaling of aux1 and
> aux2 avoids the truncation.
> 
> [ ... ]
> 
>> +	/* multiplier = 2*(floor(bit_rate) * 2**expon / ref_clk_int) -16) */
>> +	multiplier = DIV_ROUND_UP_ULL(vco_freq, ref_clk_int);
>> +	multiplier = 2 * (multiplier - 16 - 1);
>> +	cfg->multiplier = multiplier;
> 
> [Severity: High]
> Does computing multiplier with ceil - 1 undercount by one integer step when
> vco_freq is an exact multiple of ref_clk_int?
> 
> For a non-LUT rate like 144 MHz (vco_freq = 2.88 GHz = 75 * 38.4 MHz),
> DIV_ROUND_UP_ULL() returns 75 and subtracting 1 yields multiplier = 0x74
> instead of 0x76.  That produces cfg->quotient = 0x10000, which
> hdmi_eliza_pll_configure_pll() silently truncates to 0x0000 across the two
> 8-bit registers, leaving the PLL output off by ~1.3%.  Floor division via
> div_u64(vco_freq, ref_clk_int) without subtracting 1 avoids this.

I think fixed, but honestly its all slop guessing from some random
broken Python code. I don't have even reference manual for this.

> 
>> +	/* f_rx_vco = bit_rate * 2**floor(log2(6e9/bit_rate)); */
>> +	utemp = 6e9;
>> +	f_rx_vco = DIV_ROUND_UP_ULL(utemp, bit_rate);
>> +	f_rx_vco = ilog2(f_rx_vco);
>> +	f_rx_vco = bit_rate * (1UL << f_rx_vco);
> 
> [Severity: High]
> Does ceiling division in the f_rx_vco calculation misprogram cfg->rxvcosel
> for non-LUT rates in [400 MHz, 500 MHz]?
> 
> For rates in (300 MHz, 600 MHz), 6e9 / bit_rate is in (1, 2), so
> DIV_ROUND_UP_ULL() rounds it up to 2 instead of flooring to 1 as the comment
> specifies.  Between 400 MHz and 500 MHz this doubles f_rx_vco above 5 GHz
> and selects rxvcosel = 4 instead of 3 (compare 495 MHz in mpll_lut[], which
> uses rxvcosel = 3).
> 
> [ ... ]
> 
>> +	/* tx_clk_div = log2(round(vco_freq/base_rate) * 2) */
>> +	utemp = DIV_ROUND_UP_ULL(vco_freq, base_rate);
>> +	cfg->tx_clk_div = ilog2(utemp * 2);
> 
> [Severity: Medium]
> Does DIV_ROUND_UP_ULL(vco_freq, base_rate) compute the wrong tx_clk_div for
> non-LUT pixel clocks above 500 MHz?
> 
> When rate > 499.9999 MHz, expon is -1 and vco_freq / base_rate is 0.5, which
> DIV_ROUND_UP_ULL() rounds up to 1, giving tx_clk_div = 1 instead of 0
> (compare 594 MHz in mpll_lut[]) and halving the output pixel clock.  Setting
> cfg->tx_clk_div = expon + 1 directly avoids this.
> 
>> +	/*
>> +	 * FIXME: For rate 198000000, LUT has vco_freq 2 but calculator gives 3
>> +	 * FIXME: For rate 198000000 and many others, LUT has cp_prop_holder 11,
>> +	 * but calculator gives 12
>> +	 */
>> +	utemp = 3.389e9;
>> +	utemp2 = 5e9;
>> +	if (vco_freq <= utemp) {
>> +		cfg->vco_freq = 2;
>> +	} else if (vco_freq < utemp2) {
>> +		cfg->vco_freq = 3;
> 
> [Severity: High]
> Are the cfg->vco_freq band values inverted here?
> 
> Across all 21 entries of mpll_lut[], VCO frequencies <= 3.389 GHz use
> vco_freq = 3 and VCO frequencies between 3.389 GHz and 5 GHz use
> vco_freq = 2, the opposite of what hdmi_eliza_pll_calculator() assigns.
> This also explains the FIXME above for 198 MHz.

Who knows which one is correct. LUT table or code - both generated by
random broken AI slop tool...


....

> 
>> +static unsigned long hdmi_eliza_pll_recalc_rate(struct clk_hw *hw,
>> +					       unsigned long parent_rate)
>> +{
>> +	struct hdmi_pll_eliza *pll = hw_clk_to_pll(hw);
>> +	struct hdmi_phy *phy = pll_get_phy(pll);
>> +	u64 rate;
>> +
>> +	pll->cfg.multiplier = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_3) << 8;
>> +	pll->cfg.multiplier += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_2);
>> +
>> +	pll->cfg.quotient = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_7) << 8;
>> +	pll->cfg.quotient += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_6);
>> +
>> +	pll->cfg.remainder = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_9) << 8;
>> +	pll->cfg.remainder += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_8);
>> +
>> +	pll->cfg.denominator = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_5) << 8;
>> +	pll->cfg.denominator += hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_4);
>> +
>> +	if (!pll->cfg.denominator)
>> +		return 0;
>> +
>> +	rate = hdmi_eliza_pll_vco_freq(REF_CLK_HZ, pll->cfg.multiplier,
>> +				       pll->cfg.quotient, pll->cfg.remainder,
>> +				       pll->cfg.denominator);
>> +
>> +	/* rate = vco_freq * 2 / (10 * 2^tx_clk_div) */
>> +	rate *= 2;
>> +	do_div(rate, 10);
>> +	rate >>= pll->cfg.tx_clk_div;
> 
> [Severity: Medium]
> Should hdmi_eliza_pll_recalc_rate() read REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_1
> instead of shifting by the cached pll->cfg.tx_clk_div?

Denominator guarantees that except when bootloader would set something
which won't happen, but anyway I can fix this.

> 

...

> 
> [Severity: Medium]
> Should hdmi_eliza_phy_init() propagate -ETIMEDOUT from SRAM and TX ready
> polling instead of discarding it?
> 
> Because struct hdmi_phy_cfg::init and msm_hdmi_phy_init() return void,
> msm_hdmi_bridge_atomic_pre_enable() cannot detect a PHY initialization
> timeout and proceeds to prepare clocks, power up TX lanes, and enable HDMI
> mode instead of unwinding.

Bigger rework. TODO.

Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
