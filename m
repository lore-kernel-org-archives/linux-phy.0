Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC98D606A33C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 10:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QH7Epfwm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZyh9DyS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H8PkJG4P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EZ/hdXbXVAcHcGCzXLXN5Xu/kJm+rq+XM7bYiGbvvBM=; b=QH7Epfwm6v9BRe2bo0yApIhHqc
	P44FUdPGRnqiwgm6eFyFn9VXp6aBKZGocOSx7a7vdxEbM9zsKHycMSlXVckMxd9+Xylgfu5ZSTiwl
	5yVU/RoPpzRlnvddf2AWa89eWlyAC0rMlLcE+iVf9a0edyCmODQDrc3Ya2rY8Egc9nKvskRLX+sbw
	1HueWaoGnA+3SpN1m8ni9a+G/jijgFZa/a8h3OpDZWNNhIaSwM30sX/3OuO2pDX8Fyzj9Oen+KB1x
	L7sbl3iknMvqQ0dnPZwaO1jh5A4PmKVtCLXtbHhOjSFUtq66r1aHc56xEPOuzPzkwuCShMtYaRjwL
	r6DsXYJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyRA-000000046dm-1M2R;
	Mon, 30 Nov 2026 10:16:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyR7-000000046d1-2lbY
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 10:16:42 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrUV576004
	for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 10:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=; b=pZyh9DyS5LWz/7zV
	cDCNa4SkbFxT09h+qmXsOJRSbQHdZBDcGEz8M5CsUqAwujri6vLoAu0aINZjycAJ
	3GZgbLD7vBpCQwlHBO1T5IdD0/j6gNf90OIsaObE5eOTjptlhX+VatKQdLRMTqpa
	InXLoTvj868E4kEGcwP0LmfwDuvgyCmeQZoyyU5XC8tFByExHmZSg4p2Ogy+xNdr
	8brZlkIsFkB+i+IXjjIP6fE9af06OrGGLAwJuTp5CjwGckbk8rFSJfZBjEvFwtdQ
	04noSwfllpCo36I9DXp6wKFX5xJSkolPSbP1BluMPi6HRofl/avbXh9GiY2v2nDD
	cLZB7g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgr24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 10:16:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3960dca5so83536085a.0
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 02:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033800; x=1796638600; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
        b=H8PkJG4Pn2rA7BZ0UvSyI0g8HdbBRwJ/xQOJ5sgIrSJyd5nqM7Mqh+a/vgxbAoDdm0
         EBtJbzpvIhNmEeCLNmNtTeOmqGr4oO+wWb8OZE5Y6i1NEpE7HDJG4PVhrPZjJOVt1DvT
         EvICjvYnpdwABjuMDjk2By56xrUyN0ZWE72y7DUA09Gb0Atm/JOJ0N/cJnYdsmv9qAhP
         2DQvL0Nmqup1D8BLZkzuGX/kxWzY4PDB+TFBeif2jCNxd3gaLBmwrehnTzlvLRIM+k2e
         BqjMZlGxf1EwA7LOv0yvs5TP9dqbwanK1mKuTDg9QlB+fNaKTe0cVEEPqEqUTkcaRPJj
         sSaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033800; x=1796638600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
        b=pQl7b/D79OlBr6v+JKh4xkhhsI+TOZy8EeqXnXgRzDs2OVgb53wmvPZ3PVOu/Z8IG9
         6wrakVjW93pQKi3hglGO4IX5ET4YFfH/4TDdndWBizdk34DDRN5dRu8iPIAwXq7/6EzE
         3FY0V2jTMJg1y2XiiSgIusMFQgyv1mMf2eEtjWM3viab4358ECkqg2McAwzJ4VbVBsaz
         0Ij1udD8iaKVP0JNQjGL5Ns3pdXHLnDHdRHa9J8mwI8P79emiAhUiNk0OOs7nqmUOdzx
         gkDxW50jtWJH/GNHYW5Xz4x3tCQgbMKnULcPyom3nPU4AL7U6IsZaw7Rr4Tbp4OGPQiU
         aocA==
X-Forwarded-Encrypted: i=1; AL+hErGuf+OK+oajVRsnwySaAISQTKLworb45fN7od+wELzyHXpLSrXhUgdIV9KhhvjzOvB9hI4dccNSgLQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z860LgA7h4BOIIsK7vNFMjMgQOlr9q0SPywRnjE6NmEMH4RreaK
	Mz7n17igGYfdDRJvfVqTEqSogQlPrKyyNu7GwtcaJ7aiIaFOLwKd65e7+eIJaOIy+yJSwAkzf1k
	OuH/aBKioh6TpeDRI4b057RRVYNNaD7qNZ/UHBeaBjciY1/cQeYSR4oywHIy1+rxZbm9m
X-Gm-Gg: AZFdTZetFFwhsrJVx9smsXYt3gY2VTRK5gRwTqnbw00uaXHzxaJCyk/AhPM7bCmrl5j
	p017Cjufn6fSpEsw9zw/rb07C7FpzGgeVGn7I+/U8uBfFDR/pEwnLxpH1sCuRpFlg6XEhRQZ4QD
	lipR1HHR55K49p+qDIjR+GC8tJf0xXbZvEX4CbGnhX0pnIzfX4Bjoak50nl3k0Psbr9CjOg8Oc+
	s8Jh/V8pEpV8jOCoYgCyZEToYY9PUVm2qgOgc2mIJldY0Zsza0UYdEFtijh0YAJwTYQjW85FIEC
	t9WdprFtC1ClSnOqSjbf0IbRH3Zm2DRKT3Yg1Xf4jpoEhcfCbinU4v5ULx0g72jy6uzVmhG+JyJ
	SF2Yr0qCwmYmPNDb4030pZq+iVATqnb31mWtbxAAxOWH2UCXS8Xvfkpoh7Lr4qQWBqNz2s0g=
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5963029585a.4.1796033800016;
        Mon, 30 Nov 2026 02:16:40 -0800 (PST)
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5963024485a.4.1796033799543;
        Mon, 30 Nov 2026 02:16:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1196679766b.9.2026.11.30.02.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:16:38 -0800 (PST)
Message-ID: <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:16:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] phy: qcom: qmp-pcie: Add qref and refgen regulator
 vote for QCS8300 and SA8775p PHY
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        peter.chen@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com>
 <20260916102023.2054761-3-ziyue.zhang@oss.qualcomm.com>
 <ded7f87c-74d5-423f-acd9-efa83a472c2b@oss.qualcomm.com>
 <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX+rs1R9DjCKbw
 PvF1FvfWea4WuB4ctpEe9DGvEC5hhaY+tey1b8QBChjTYiKCkUu7eFYw8AVANk+gZ6FnwfMmveg
 FqvQcFpzfWxAL7F6AgAdEj0mnWa3+ojzCiETpp0vyEIiZgJqP2WHX0lUAmmexXZCKUGAZMbBgfB
 dAh1CkxKNI6HvFzWY5k+K2Wwd+ugtvV9Uojygeq/OOjE3AwbpbNvalTv2KFKbX3R8nXeiiJm/sY
 BqbHdCLfb7muSS3LzKQ0/7FfUJHZiu8u2XlzTSmVDzy8ImQ+qwNRxD/l1ERq296Juda3FdQba4m
 ShV3PP4dopi4VY4RL/VFNSijCUbhIp0pnaZbzm9Nsk1oi1Ns8XmgSwB+BM60d8StgaPq/0ySY0X
 Flp7MvDQB+oY4tlVo6Q8cP6avbqYVrirJC+zoPGYze/UccU7g0Rit3u7/0D3puyHs7iuN9dZy/Z
 Ay0u5va9/xvMTOa8gGw==
X-Proofpoint-ORIG-GUID: AQnXsrYsk3WeoTn1XIjDstQWvcpdzNRJ
X-Proofpoint-GUID: AQnXsrYsk3WeoTn1XIjDstQWvcpdzNRJ
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d4d09 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=80wu_w2HJp7FPJEKWcwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX1Fm2KS3OiCpA
 49rwBpLBNAX+IAlbuZ+/FIcmwaLOiY2xiU8wwTmWxOBI+r81NCa6wu3kycJp/r7xaVDaZUVOH1W
 Bt8RTaQ9e5B0qdBBKvyDN9r5TfQFVz8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021641_707008_11518F0F 
X-CRM114-Status: GOOD (  19.42  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/17/26 8:03 AM, Qiang Yu wrote:
> On Wed, Oct 28, 2026 at 03:37:40PM +0100, Konrad Dybcio wrote:
>> On 9/16/26 12:20 PM, Ziyue Zhang wrote:
>>> Add a new sa8775p_qmp_phy_vreg_l that includes vdda-phy, vdda-pll,
>>> vdda-qref, vdda-refgen and refgen supplies, and use it for QCS8300
>>> and SA8775p PCIe PHY configurations. This avoids modifying
>>> sm8550_qmp_phy_vreg_l and breaking SM8550 and SM8650.
>>>
>>> These supplies were missing from the original driver, which was found
>>> to be the root cause of occasional system crashes observed on QCS8300
>>> and SA8775p platforms. Without voting for these supplies, the PCIe PHY
>>> lacks stable reference clock and voltage, so the PHY never becomes
>>> ready and initialization times out:
>>>
>>>   [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
>>>   [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110
>>>
>>> Note that due to a hardware issue, QREF actually depends on refgen3
>>> rather than refgen2 as documented; refgen3 is therefore voted manually
>>> via the refgen supply as a workaround.
>>>
>>> Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
>>> Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
>>> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
>>> ---
>>>  drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 16 ++++++++++------
>>>  1 file changed, 10 insertions(+), 6 deletions(-)
>>>
>>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> index da83358c97ea..ab81c6e584a8 100644
>>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> @@ -4094,6 +4094,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
>>>  	"vdda-phy", "vdda-pll", "vdda-qref",
>>>  };
>>>  
>>> +static const char * const sa8775p_qmp_phy_vreg_l[] = {
>>> +	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen", "refgen",
>>> +};
>>
>> I think we could grab them unconditionally, as QREF/REFGEN appears
>> on most/all SoCs (perhaps with regulator_optional_get so that we
>> defer the correctness of this to dt-bindings for any specific
>> platform)
>>
> Do you want to add "vdda-refgen0p9", "vdda-refgen1p2", "refgen" in
> sm8550_qmp_phy_vreg_l?
> 
> What about this patch that adds "vdda-refgen0p9", "vdda-refgen1p2" for
> glymur, https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-2-ba508fc6ab40@oss.qualcomm.com/
> Do I need to remove glymur_qmp_phy_vreg_l and add "vdda-refgen0p9",
> "vdda-refgen1p2" in sm8550_qmp_phy_vreg_l?

I think we can ultimately just have a single list. How that is
resolved depends on which patch gets pulled in first.

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
