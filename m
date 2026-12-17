Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFD7606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 08:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E6Lp9U2w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye4UrA3S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nk3WFpTw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3nA38KlNFh1qY4QROJmRsuWu8RZY1Py9w9pm4poKShQ=; b=E6Lp9U2wFKXmwScudPicqqhCnZ
	bqzVxfXQJ75T7qJO3+rHtQ29ceNX9R0mx9ZopC5IZkc/PygSCoSWstyE8AVubuuUd7qhoYl0f62V6
	1OJ4MQTtis0c+ovB2CvT55lLs1DehsXjiNWzN0v6yQtJWxuWxaGpErPRqZpDF019bWRR7UB3b5P1F
	UZxzO4yv1b/5Dj1x3eI0YY3L0/20gmxvPw2pieMz/nMxxMbObsoDZV//925u5RMu25mVK/yTKwl1B
	Q7OAfCmdaBM+Vb5eTjmNEcy0oaucwJtZRZ3Jkd2ZFy5/bilmwzEn7mBXKXlS2uJ80kSJtoa+EonAN
	mur74xEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6p3-0000000G3JR-24Ma;
	Thu, 17 Dec 2026 08:26:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6p0-0000000G3J2-2L3w
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 08:26:43 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bmJv1859717
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 08:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=; b=Ye4UrA3SxiGiAlfT
	vECJbij6JeMTtqTv7WO8TNfWducmR/jnQ5fCFbs0itANRQ80DK9N1rxiqCfVHIoU
	8YvLA0L0ApRxTroebRYz+tUfGRKXQ8iNiOs1YZY4U0G3IR1jLujp5s93ZV3SD5rt
	Y9yeRYbgZP8e7R2QR9aOhPMDrs9S04o4Cc4fHuH+AZIJmEghHIAczVlkEtJcF2h4
	Aee37hSAMaWuM5xg+fv8vd+DOKObvFxKbK3rmgwvW9fhsysPgs9XmbN9QGC7ATKX
	K2iMxFjRNOZAhatAuf5fo5v9kRzDs71dy3E04rhxUFPiKV2Sbwx2MQ1h8gN2Cg8s
	2y8zBA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chpxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 08:26:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso5564445ad.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496001; x=1798100801; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
        b=Nk3WFpTwZfdUI1RSOVOhfo3yFoTZLfRNaKSLdPSUGOpS7l5MTy2TEmkbypniDl5tr0
         e97AI8XDd2xj/d4PliX20dSbxTvHLB62iQmQ5aJPbdWs8BAH/jYG2vhKmKqZH8jUPmf9
         SO63eATSM4yFkgduRizbgI1i23ZRpeIe0qze7pHDyLYwFO79pF/uDSkC6tjBjbi84N6q
         CmAcwinlBsv05RBPEqpQ5cUx3kIRtCffEKcogBFm4n3J+Dyow1nfoCScVAGiaZzgCbIA
         4AQ/wVSlC6TJaz2J7vYoaDISKvOLbdJdeucG0hkViFL7LJAMq1gwJsH9APDbeCTlU3Rx
         MeTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496001; x=1798100801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
        b=GU/FUmKDF4KpakvZB8xhXkrjlaB468RrjRGyNVEGW1OSsxJ8t5NcjINsq+v4opetT3
         eSfKRjvEmsjmBdF7DADcU96Q35s2lJoh24EPoyHyEZvcaS77SggtfOoEjZy29iqJRlP/
         kSt+jXLY4YuSW8OH3w2H1ZkZs9U/tk6urmnnkXOvwvlsA1v/ugjt4nPlmnqBfSQp9r85
         f3hpUn3pvHnBOul0rliWBafV27YNOrrFL9KMtqUGPwcvKPXYpP4lmlPFXLCW7qeNSGMH
         ozS1MsfuCvM5KCnnClq7kQrgb5B36wtHlKVVqCpc5MCoePHFY8trcAbXYpa+wKrLmZ0G
         +4nQ==
X-Forwarded-Encrypted: i=1; AL+hErGwS3shxEOyNOhFVjDSQrbTfbfJumBiR+x0bhpC6A/ZmrQkaIks45ids+CV3lHudTq2I0Yf6GjxhBI=@lists.infradead.org
X-Gm-Message-State: AB4q+uF0FHkomNJD2JfRqroMtNy/AXK21cV7cDBEm9ERCP8scXAT6+v2
	N8ol0cViw6OYUPeOq5b3Kw7uJmzTvqAEGKi3VQbRmyf2PYIS5J9yENz3FxnFTw9lTrbRBJhYH70
	xakhDSVcEYQ7d25pwTIKkcKM4C0BwB76XKkv5MmdqyC89SqSbaPjWSbEqmBn1NWtYWa0w
X-Gm-Gg: AZFdTZc9+5nOKOXL9p0x147Z9zmiLONKX6GkVIogI+nYhOR82DpccV6rF7T9x/Ff8QP
	KtVZ6/r2DyQvmVrb7U/psRBoHBEQjj/2TN8uOAQ+F24az4je3vfcfrbq8SLfpfqq7jk+nNf8Sx3
	MfjqABC67SGBTT+KftAII/7ENS4JptPDMNVg9mpB9NX9gW4npRrI/kbsVGpe3455jKrhByVnISY
	yvWWGp6Z5i6O9ajCeP7fo9+bXs6TrtfGOjuJMr2lJ3jJ0mKn4khGOoyz7Hvj8f0Dqek8nwymJIe
	cyHKYW5XpvtE2IO/eLYtVmbpq6R+edqFM5opsnq1B+hdQMwDlANpvVJ6WByiVNtEl/4AKBsql+O
	Q8qoJCAWS1A6jtfHcUwskM9QX9wcd4U8DZrfrP1JDRjjjPxfu4FSvGp0W2dGUemlon+MraDiIiz
	TVoYMMaPsuZXvXJPlJ82eOVRVWtFd7YkGk1pqwcrnlMTsvgsI/gmZw9g==
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f548ca462fmr10483595ad.59.1797496001178;
        Thu, 17 Dec 2026 00:26:41 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f548ca462fmr10483445ad.59.1797496000697;
        Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm70267365ad.6.2026.12.17.00.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Message-ID: <6935beb0-6004-4e41-9946-8896a21db61b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253366@kernel.org>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-253366@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5p+S75o8JhgK
 Kh4QPp2p1QFE8x9sncsOhO0Pe8IPsl59pbSr8Q34wPeDxMoqnNTiu4mlBU5atZSpnGvMoB3me5+
 6V01oVpWE+X4B1hOUCTGUldaJU9EQAw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXwEuGwXGWLOU8
 eKFUszgMZ7eSF0jbmaPEjrVALs5GaCYg6UezejQIIhOxu20h5lClea2u1U+OZLzXyLD5+ZxSfQP
 naGcp3ISFgzihQ5KSDo1Reo5m4O9NIVNlV9sv79sJEAeBhQRIwi/5ty3RrReKR4z96x8BvP0wbo
 YsXxH0DDOnmejtThENXDmbYGr/qRDGPpAiCO7I4YMx1S4TGklO7A+PR832zYHY7cIa02kPzD4AC
 9eMWa+TKzY4hpEDGRcPz8x72nqXxXv395A+6FbNu/WfXZ2tf/Z1n10JQjDRrtWz9hZKldt7SZoE
 w0AxpVg3CVPUZGfY/rZAArQ1ea5N8l4I5SkVD7d/W3Jbw9M22inq6vnAF5hJo92ipKn4yZSpmzT
 g35WvziEwtoJo4x8jKkzSjYk8NnEVyFE/un39MCJudHqJ3QJEeMauCMoy9jIhLgDcnFooXmutj6
 rfdiZjqEpEh4kZo7I8A==
X-Proofpoint-ORIG-GUID: lEAz9pk6Jfd_SmWUeAhafqEniu7iRwlJ
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b239cc1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=wUVXLBlNjAIUu31doAsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: lEAz9pk6Jfd_SmWUeAhafqEniu7iRwlJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_002642_658365_A3F7E457 
X-CRM114-Status: GOOD (  20.49  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: eliza: mdss_hdmi_opp_table caps HDMI modes
>   at 300 MHz
> - [Low] arm64: dts: qcom: eliza: misnamed dpu_intf4_out label for
>   INTF_11 HDMI
> --
> 
> commit 2018c36248afd5c5402a7884f9c72af46e52ccb1
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
> 
> This commit adds the HDMI controller and HDMI PHY device nodes to
> eliza.dtsi, connects the DPU output endpoint to the HDMI input, and
> wires the HDMI PHY clock to dispcc.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c02..289212c01c017 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
>>  							remote-endpoint = <&mdss_dp0_in>;
>>  						};
>>  					};
>> -					/* TODO: HDMI */
>> +
>> +					port@3 {
>> +						reg = <3>;
>> +
>> +						dpu_intf4_out: endpoint {
>> +							remote-endpoint = <&mdss_hdmi_in>;
>> +						};
>> +					};
> 
> [Severity: Low]
> Should this label be dpu_intf11_out instead of dpu_intf4_out?
> 
> In drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h, eliza_intf[]

ack

> has no INTF_4 and maps INTF_HDMI to INTF_11, while the sibling mdss_mdp
> output endpoints (dpu_intf1_out, dpu_intf2_out, dpu_intf0_out) follow
> the hardware INTF_<N> numbering.
> 
> This does not affect runtime binding, since the driver matches by
> phandle and INTF_HDMI, but it misidentifies the hardware interface
> block.
> 
> [ ... ]
> 
>> +				mdss_hdmi_opp_table: opp-table {
>> +					compatible = "operating-points-v2";
>> +
>> +					opp-150000000 {
>> +						opp-hz = /bits/ 64 <150000000>;
>> +						required-opps = <&rpmhpd_opp_low_svs_d1>;
>> +					};
>> +
>> +					opp-300000000 {
>> +						opp-hz = /bits/ 64 <300000000>;
>> +						required-opps = <&rpmhpd_opp_svs>;
>> +					};
>> +				};
> 
> [Severity: Medium]
> Does capping mdss_hdmi_opp_table at 300 MHz block all HDMI modes above
> 300 MHz, including 4K@60Hz at 594 MHz?

No, OPP does not block higher frequencies, but indeed we need NOM OPP
level for 600 MHz.

> 
> msm_hdmi_dev_probe() binds this OPP table to the extp clock
> (DISP_CC_MDSS_HDMI_PCLK_CLK).  msm_hdmi_bridge_tmds_char_rate_valid()
> validates the full TMDS rate up to 600 MHz with
> dev_pm_opp_find_freq_ceil() and returns MODE_CLOCK_RANGE on -ERANGE.
> 
> msm_hdmi_clk_prepare() also passes the full pixclock to
> dev_pm_opp_set_rate() while dividing phy_iface by 2.  In
> drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c, HDMI_PLL_MAX_FREQ is 600 MHz
> and mpll_lut[] goes up to 594 MHz, making those modes unreachable.
> 
> Since 150 MHz and 300 MHz match the divided phy_iface rates
> (pixclock / 2), should this table list the full extp rates up to
> 600 MHz instead?
> 


Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
