Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2032606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 08:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sUMxFRiA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZZIx0S/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6TdPxX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j3HuHEoS7hHM9KpVVGVdZ+70fifqczY+ANtxMpj+xDE=; b=sUMxFRiAFVb2KvsNI7TouamxXN
	qg/Q65T1cHfxgi/yfnSEPLjR30L14ES+JbZg4t8Tj482ahNBzObFcoW8rN6P/OjxxUDZD4BvL+88T
	sae/KfVtjefdl7RTcebCwD8hI/7KXJn/FDQIpl81GXwNbBBH+DR4MvynIraGLAIMzjnI6Lr25c6FU
	Sf1OyzZvFSE0PSjmLOSybFcjjyBRSquJIrwP2CUujgpqHugg6K5g4LKUSA50TGCA19tLQ8+RkI6tH
	N7kg4nFF6x41wXvfKGGiWMaeQjIX69EFbJySRprQ2VmjNTtVbQ8bfQjrms+dnFgiV8TdIMB9bTaIh
	aNM6F59g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfW4-0000000AdPb-269h;
	Wed, 02 Dec 2026 08:16:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfW1-0000000AdOv-36zK
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 08:16:39 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7GV2382969
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 08:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=; b=oZZIx0S//4pkvtSd
	ioPWw5zZrDtgAoWtpAtLsLfb5VgTHxvR67RQEtV93IZmsg7AYznm9zjHY6xVOmx/
	/MhdzVe4eN+Sfs7RbNtPm/WusLyyvO4ab379voqKl2SKtv8n9MuG+T9bAn77spPl
	lNF5n7lBhoeumB23HLD8fBzMvpEUe1n2YfYgsmeP4KFvJnorSiz89NejoZB/Nbfg
	mrvsERszbfefCBbPzBGxZirykNFCnk1D08n/ykG7WU107jRJOGemL/RbfPmrD0Yj
	c2bocLZQgUKkIYgaJFjbm0W/ExCvmPV5cyia+XNXjefQ/ThwZuYI/aGzQU7PpxUd
	MLISNw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j9b9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 08:16:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso4774681a91.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 00:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199396; x=1796804196; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=;
        b=b6TdPxX7z9o61lFgJA2n6is+exviV2/P8l/ZlS4zIC01ugO26fmsYDzmnnQ6oTneuw
         QHRa8JeTJroroDajMXhXgFIftrqlXpSVAxSyfw22I9Vb6qa4xZkJme2XjninWlNiiVvP
         zwIK9hvhtQ1yeIeYLdkhcQg8bYmdEju7RV11AUR+4dBTE6UIHKTbiClZ4sAlh3uOYIG8
         UWG4V3XKAPV2ewyhq6VQ25CPlK1UWigcnBXTpkSxGVqcgVdu5UXTeM5enkZ6HxrfzPiv
         b19wW824z/dwGvDqK/pjyl8jPj+SGQI+oFQzUQUFqdyDbkaEYpDXF7dPpV4mlyYT1lkf
         Hn1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199396; x=1796804196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=;
        b=ALJ3SK4nkTtehfosrI0UC1ScGE/kSuZnqx069R0Pdzj0hryvAvYke7eoAc3nwScZms
         bklqwOBKAx/riFCQ8VdJxKMigufS1ZDeUn2CCv+HFQ6fbmLNTkZC5FoMszJCucz2jK5z
         EWq+1pdeU4DZJP+gNN9w7HHw4fqxdFvxTBiYLBEdaLObgRztiduT3IGVXwgW8GjhdnLb
         1TbOOiUJRHq1bpjYgn2YU5EwEkRUbGcmqnZcEEs2lpksrREiPnGqfxveneMCOTZuhmHN
         wPP+bxleb2hm2PsFq692/gxhwm7pFc6cwNjbfcyB1KjoKhXwMUDt2wKYShjA4FdMIINf
         kq+A==
X-Forwarded-Encrypted: i=1; AL+hErFc+IEMJ5kfcq/shCE95z0t9ALR5LOcJ+afPdOlYcxp2Y7O1T555UPLmuWXz1its7nuy7XXcOPbuOY=@lists.infradead.org
X-Gm-Message-State: APuU4Z/CLnanoe+dR/DqluiA7zUNG91tWhMeuFskie4U/s0u3rIokopb
	1zBGXHuQYMa2gA9P0AT4asjFsH72Q1xPvwXqj24BboAQ+1BSE1wUvfbmX2ykgKtY/Jv5QuZZ6ZX
	OG34FCxtoXh35ganAoZ2woVO14bwwYBsWGDq6liEZrWW8778H+aSs7XY95yxmN87VGwsz
X-Gm-Gg: AZFdTZdvsWLJklFmQbANHdWVT/FU8qAdrcQ46fnCVKtirR9xEEXbyLdxOmTIh/fcmYI
	sk7D5zgxuhbBDg1MKmAQxY9aXiHlG26kxHL8l7WoD+WxCdL0mPZ2GpasREDj7sYbPy3hkWdtyPt
	pDGT6tyNh8WAnZWuirQ4hJavpUT8xxOVLX+Lkim/Z8nT4SM1L2W2lDLCtg2253cRrQm+SYm0czy
	Hs+zeFWDVyURkUguc81kAxm8tFDmJ1+V10MOL0lcM/rrd+zFf33TjcE2BkAme49sXlr4neMfEik
	IY8rzaXy9PcWcvLQXzvshfS8zOwhH4N/QHudYqDabhcDvvNPU7kcRkSx3efZtPlslxxmQ5WYbRX
	HCJxNVdrUOPdlUzg5PTbjc+PapG8eI1dA8R4ThuxxbvxrsOZ3cb2zrsdM9O56fNCmncRG30at7A
	1y
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39909845a91.24.1796199396043;
        Wed, 02 Dec 2026 00:16:36 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39909815a91.24.1796199395474;
        Wed, 02 Dec 2026 00:16:35 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm28243911a91.0.2026.12.02.00.16.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:16:34 -0800 (PST)
Message-ID: <33439a55-abad-4a5f-9f7b-2611794cefe4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:46:28 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/5] dt-bindings: phy: qcom: Add common qcom,csi2-phy
To: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>, tjose@qti.qualcomm.com,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <20261201210207.1049452-2-anusha.nandi@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261201210207.1049452-2-anusha.nandi@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fd3e4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jZuBzZoff2WVu5hqOnwA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX0DZRS7h0GWXC
 wjiDMRAuHOIqw/TpISFf79CRDhjkykA4UeGF4kYOegSHQHoXPVzT97vZhusP+Ouzkj4ty4MB6Dl
 o1TQsF0G3PVuQrnAsG3DCNTie/Crv2U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwM3n+1nSs0bB
 ptRG4lntzfDGo5MW/qvNvbN5PocKfr47qWcHu8k6g6tQXlxOQk0fRchaUcomui0xmd7KLzf1W78
 y1XduRR3606hWxwSIxAHVVcpLF2r238tG6D+cMR3CJyPbxqr7YMFB1r4khylUf8AV+BJmTf/j5l
 IupLn1dRpC3H5FIaguhhbVDy3DHv8lIpkHMeUmjQmIH7CDWE7vdO+XwQOq5VcQuVucg7oJUJYSc
 xkxQcqzmk2dv2/nuzPJDS/RDhfEPDM3x5nP7qaCZSsBIJm9erdeEMrLfqhBRcpMmz2ahnJuB7bG
 djiE2+P1iXPCnktkAuNmcdtXbayWPSzroy+iK2Cbp7YT4dNym3/A13ndpX4q+N1GEdKAgaWjcZa
 WC8O+oogjAWdTfRim419KN3PxWTBgr3INUNh7oEgF0EfDLiCWXOUbEgvrr0/p+Q51fwlpN30x0e
 rY4YA1dju16CaVgMTzw==
X-Proofpoint-ORIG-GUID: 3g_KRn8mwDXKrgiqCwkA-nm2IE3ODVNr
X-Proofpoint-GUID: 3g_KRn8mwDXKrgiqCwkA-nm2IE3ODVNr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_001637_816569_6D0F512D 
X-CRM114-Status: GOOD (  21.04  )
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



On 02-12-2026 02:32, Anusha Arun Nandi wrote:
> SA8775P, QCS8300 and SC7280 CSI2 PHYs are bit-for-bit identical in
> devicetree shape (ports, bus-type, data-lanes, operating-points-v2,
> clocks, single "top" power-domain, vdda-hs/vdda-lp supplies).
> 
> Describe all three with a single qcom,csi2-phy.yaml and a compatible
> oneOf, rather than one standalone schema per SoC. QCS8300 is further
> required to be paired with a qcom,sa8775p-csi2-phy fallback
> compatible. This lets the driver bind QCS8300 nodes via its 
> qcom,sa8775p-csi2-phy match entry rather than carrying a duplicate.
> 
> qcom,x1e80100-csi2-phy.yaml is a separate PHY with a different shape
> (3 clocks, 3 power-domains, different supply names, DPHY split-mode
> support) and is left untouched, but port@0's DPHY split-mode
> definition (two endpoints, lane-count constraint) is cloned into this
> schema rather than dropped, since this PHY supports the same split
> mode.
> 
> The supply names are vdda-hs/vdda-lp rather than the hardware's own
> power-rail names, since those names aren't guaranteed to stay
> consistent across future platforms using this binding.
> 
> Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
> Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
> Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,csi2-phy.yaml           | 201 ++++++++++++++++++
>  1 file changed, 201 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
> 
> diff --git a/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
> new file mode 100644
> index 000000000000..44791802a3ed
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
> @@ -0,0 +1,201 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +# Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/qcom,csi2-phy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm CSI2 PHY
> +
> +maintainers:
> +  - Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
> +
> +description:
> +  Qualcomm MIPI CSI2 D-PHY. Connects MIPI CSI2 sensors to Qualcomm's Camera
> +  CSI Decoder.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - enum:
> +          - qcom,sa8775p-csi2-phy
> +          - qcom,sc7280-csi2-phy
> +      - items:
> +          - enum:
> +              - qcom,qcs8300-csi2-phy
> +          - const: qcom,sa8775p-csi2-phy
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 2
> +
> +  clock-names:
> +    items:
> +      - const: core
> +      - const: timer

We already discussed this in the CSI2 PHY v8 thread:

https://lore.kernel.org/all/1433c48a-5df4-40a7-80ab-348caea588cd@oss.qualcomm.com/

Since the PHY is modeled as an independently probed device, it cannot
rely on CAMSS to keep the top/register bus path enabled. The AHB clock is
needed for register access/configuration, while the core/timer clocks are
for PHY operation and timing. So adding the AHB dependency is reasonable.

> +
> +  interrupts:
> +    maxItems: 1
> +
> +  operating-points-v2: true
> +
> +  opp-table:
> +    type: object
> +
> +  power-domains:
> +    items:
> +      - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
> +
> +  power-domain-names:
> +    items:
> +      - const: top
> +

I checked: Lemans has both MXC and MMCX rails.

> +  vdda-hs-supply:
> +    description: Phandle to PHY supply.
> +
> +  vdda-lp-supply:
> +    description: Phandle to PLL supply.

...

-- 
Regards,
Nihal Kumar Gupta


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
