Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6382606A321
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0gEMjmyz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnv05nQM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gAGFnjbi03Gp60bReJiy9fez/X+t8iMxsk07LXSBkfs=; b=0gEMjmyzrTn3uYcCw25d5+RuBG
	WDBxbnDPTZ0O7Sw60zpYZMhF/hsiLrW/aPhc4Wz07pNTrFklJ4Ju+dmkN7Y0H/lzPBFQPBs/oTAAC
	GNn7EvW9zb0O1xD3Xy0P1NSS6B7mMzbhhXcG7TyPPfHUw1RmWOX2bVRnfcfBnKoQa24/nwD2KS3Gg
	MNjfgWFwL9BIYSzOZlsoa+/GyTjK1/BAYxRuD5V3fcTjplUXwwKAGqQyQxgwNXJbHzovegCDdTBYo
	/LA48L/v5kl8CpQ75U5dvE6DObThaSrTCtKHVjlDraUu/I76nhXUNiVwM59D+17idQGxcwCANhetV
	t9EU1DxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXVj-0000000BOgX-0bTC;
	Tue, 15 Dec 2026 18:44:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXVf-0000000BOg0-1qoi
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:44:24 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwgxL2589906
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Y0WyUpYWbydVeS0i9awbA+9+
	bEwxab3qNvuWDU1UtE4=; b=YHS8hXHzgN+DukOLOgM8uytHMN/FKo6bYFHcQPi9
	RJnG4vfud8MLCSr+UoQtt6HARScC+rG3Ia+3RttQ6nuyJM3Nfiiwsgu8PoYv5Zxc
	PALQIUgGPZqO5zAuqrUTU4uCY4L+neGVmmAAJ6nRDxW50WRjDoocdDuk+GtvmVCw
	SThBZr08+WpZedaUfyWIkfRez3v6z9/U/MH+PqaL5F+G6F/bxlp4hhTOIGyNB54b
	WAley9alDMO9ygkqEvBa31eDpzu5RHkYxku7bBUzbdFbHIWNm7yOnPD5tDQ8MQIb
	na+EdcH6LFxayCYjb3I+Cn+xrYdDNpvjO2qbeV97JZ5z2w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy95s6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:44:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99089f9591aso285410241.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360261; x=1797965061; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=dnv05nQM2a70wPuoe0aAsrow9NDjRGciIDYWidx1Wc4kkiZuDouWP5fZESayFMpdLK
         oxvXSv0deXy1maEODwKUNPvOQkBL/2W1WCHFd4tPG+OQJnl2cRqbxiNSolNm9U3Gxhv4
         svtddUcIJVpot6ka9IBDX6iV5CZn5tQGw6ns3ixyO4x33vgqrcOOUUQ9QmQU6Ene1HGh
         Y4Z5E/UWE2Pcgppde5J4AWKgxkKtAy3cve+Rfb0dbapaUrFLbj6vstmvx4zM6GrlbiFv
         vKgPH6B6XHdn5FGDwIiFxEswGbsrBAgjBj1+iubKHxz6tW6bl8A4G2GBEj/RQAKaQSIW
         bhpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360261; x=1797965061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=vyZ8Y58Re3+tlPl5DDTqRuZaHSDxzrtea+Bqv11OxSx8c/PtyDEZlbTUyybYo5PI5t
         nKwSIREzuuF5Vo0mBpLWYZNpIEFHYo1S//ZoWUsI5CZuLCr135WbtPJNCy9VSgPCbpoC
         xu6p1nDEt+n/Kbl3uyZTFncguJfiydpPT9JK0//lfNEPoAj8hPoSQ+ml7x5m94Med+b+
         mwwPdCQSxfPSddVGbwRs7obGDd9A0I7kiaR+uCUxbP7IqwlKBdRsMM0ABoLHkX5yCUFq
         0RxVUk1T9+c61TzEvmJ7N33v4GryIuSqwaA+Xd0MnpP4bd/DnsCpOMvXWC/OIEchNqOG
         m+3g==
X-Forwarded-Encrypted: i=1; AL+hErFwal0PtP7+OneIXCAZNc/b81om4WM4CYiYKBqjW9wJNjKvG+k1pr4YSIvd2qHk17tMPtXG32OT0hE=@lists.infradead.org
X-Gm-Message-State: AB4q+uG1PXg1QSoCJXaxfrFEVF0zOaRoIVcp/RG9Hdoj7fFLRT2AOb7f
	cZ5/lD4u+whG/723GLWfr34fUB66TuqouDRvPSoWCORCCR6nglknl/zzlopTrCMaI5v7KyZzUhg
	+Otu8M3vJJwv3VZuajYcKZl8JBMpRKQlt0mVTF7M9+jp2BRs4UEuvQ77Un3GppnO9Nicp
X-Gm-Gg: AZFdTZd36cCUPRQWYl8RRamsHYGk+UaodC+BSCgSSgqPgRNrH/QFdtCr3bM8k/Iqwqg
	KXKlxT0uhDhTPuw1RbLSyA85ywhX7uzdHar4cXFfp+Wr96aCHbwnT2qDq2SKvneL68xobG8QTRt
	GRAc0X2fqEffY8bi7hBTKSubIRNWMzbrhQ4rbygZ3Du3LUeDAqZReTVGeAdIa8dyYSbwWzgiXz6
	21bycImWaAJJHB5h78Pvk+pEzgmouKHmDKuR7+I8C0jlEIgD9oWiyaMDtedTRqTa24plq9vYZ5+
	XsyKmUW3bGL/ARNiE4v8qIEU8nUw+6X/0m+Tn3HCiaiFHc+qERIAKgNTG67CBD3xB8oO52S/BkY
	EXJ6uDFHZPB5WGbvyCinO5r14zIchM4NULZQrXpe7Mr/3RW3buNnSl28jorQ2moVUt+6Ha+hRLP
	8iGlPthR7wjW1xhctEfUZASlhva4/eV1cvw5QwukmcjaS+shDwygeiFqKDC7ksyNksjQhZKVSF
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241271137.28.1797360261439;
        Tue, 15 Dec 2026 10:44:21 -0800 (PST)
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241267137.28.1797360260958;
        Tue, 15 Dec 2026 10:44:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403ff93asm651013e87.30.2026.12.15.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:44:18 -0800 (PST)
Date: Tue, 15 Dec 2026 20:44:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 09/10] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
Message-ID: <3x3rb2oumtiflf7b7vwasa5tbuft424brltof6athpqnjdvgkh@bavxk5gnxtbo>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-9-e5f93ea76ffa@oss.qualcomm.com>
 <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b218a86 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=FM-B9fZMb5vGLN71cy0A:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: KzKEKIjN7ZDNoDcy1JAl0XkJvfYFvklV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxAYWoj75hGr9
 gQjubFiHQie4ImoBlIkbS3AUHhYVFzxh4YB1anyMpQeO1A0h8LPxlxPUpPtV4k+3hqi7Sw461pG
 kl4qhA2WVVypkdL4OFKI7pemg2uLcNklD5DFL/nR5RAWLoAxAi2A6lcqXgk/D4agezdTsDGl9tS
 g4DiCsmFnuzy2Z1V4UowKFQOyqzn23kYuVlmTQI/ZBFxH4p+M/0DXGr/1FyOwDPtx/l1MKzoE5+
 PuRZOoZG/H0+5IrzKknww2GWNj5L1859Iupq9aP0tsyEDY2Ht+eto7CUD+eVkYJdWqEL6O+I3Uj
 fh3Z01aJEIGi8tc9KAnT4bZcKSgtHXF+Qgm9WnCz9kJObTAOXfegFpeF6f05UY+EFYJjIbajWla
 FjAoTz9NllquZq3lKcYoAISYdF2kiamvkEa4n+08gUQyJxbpjCH2POeMmES9+OCdkfr0L0JzY2M
 RVc6KaCaRPuinjCNDzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX1Qwg4b+2U5J/
 NXbGf060LEzlcypIgjkCwARY6ruxYFEE465MNEKqouu0x0BLFGOPQEE/v9cNrsLADls8GV/w8uV
 /PU9Aj/fcfKw+D6eWtYgqY1qp4QjZ+U=
X-Proofpoint-GUID: KzKEKIjN7ZDNoDcy1JAl0XkJvfYFvklV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104423_610404_E9D5537C 
X-CRM114-Status: GOOD (  24.43  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 12:16:27PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The MSM8974 HSIC USB host - a third Chipidea controller with a
> > dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> > described, leaving boards with HSIC-attached hubs or modems without
> > upstream support.
> > 
> > Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> > inside the ulpi subnode.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +		usb_hsic: usb@f9a00000 {
> > +			compatible = "qcom,ci-hdrc";
> 
> I see the driver determines whether the controller is a HSIC one by
> querying the compatible string of the PHY.. fancy.. would it be
> desirable to have a separate compatible for the controller itself, or
> is it more or less the same vs a non-hsic one?

It's the same core. The only HSIC-specific difference is skipping of the
ULPI_TX_PKT_EN_CLR_FIX. All the other differences are on the PHY side.

> 
> > +			reg = <0xf9a00000 0x200>,
> > +			      <0xf9a00200 0x200>;
> > +			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
> > +			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
> > +					  <&gcc GCC_USB_HSIC_CLK>,
> > +					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
> > +			assigned-clock-rates = <75000000>,
> 
> Do you have any docs that would detail whether we can run with the
> slower, 60 MHz clock here?

No docs, but both msm-3.4 and msm-3.10 list only 75 MHz for
usb_hsic_system_clk_src on 8974 (and 8226). The 60 MHz entry exists only
in the upstream GCC table. It also wouldn't save anything: the vendor
fmax for LOW is 37.5 MHz, so 60 MHz still needs the NOMINAL vote that 75
MHz needs.

> 
> > +					       <480000000>,
> > +					       <9600000>;
> > +			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
> > +				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
> > +			clock-names = "iface", "core";
> > +			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
> > +			reset-names = "core";
> > +			power-domains = <&gcc USB_HS_HSIC_GDSC>;
> > +			phys = <&usb_hsic_phy>;
> > +			phy-names = "usb-phy";
> > +			phy_type = "ulpi";
> > +			dr_mode = "host";
> > +			ahb-burst-config = <0>;
> 
> need required-opps

Added in v2, together with the GCC being powered on by the CX domain.

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
