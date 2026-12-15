Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC2F606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 10:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w/z+Hfmz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hpx2g3BL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVqBVx4K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k8d5SbA54NI3CXhipz679W3Re5cCKmVE5IGWThtR/HU=; b=w/z+Hfmz763pPylbqfngLxC241
	JZpyo79B4fm6ADPi8th7ZyiH81lA3Ao05lF90YYnXCcWR4fAF8ljCG6CfCVGpiFXXNa0bIL3R+/8a
	e2uHT+FLHTXR0j1Mm8EisSG9P3wkQCDm59krnE3lk2dQGEh1bnPiVXbBaEnwPkD9lRnZTl6E2NTIu
	gaECoE6/EmuD5wiqj6iN2dE/EmZJYVYTNnYJVCnFMjYYoqbQzzCZ1VdmRAVEATagDZ6ZbPyPA7ej2
	fT4U6jGxGCNymou/gG7UrfUMXN/M6xEkdSoW2p1iTTUczScFgpWWWj9f7jeYe4HOdUXuOnIfV1A3Z
	kbfcmuSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPUH-0000000A6n7-12SG;
	Tue, 15 Dec 2026 10:10:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPUD-0000000A6mj-1WIW
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 10:10:23 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4twsH1465490
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=; b=hpx2g3BLEC28N2eN
	XQLLHnIfLihYy7iLTxSaHzj0gZAeQ9RXxfZhboMq6rt7ul5Q+SdsAJF6m5Qsrr5Z
	gqxLDqbnZYWk8hB+SS3APN29GB+qOI3f9I8a7yf/7q2wNteRw1qVxtwhTF2j+t0z
	3h8u789I4eJRIAfPEcrLln0RKhrlXdNCE0TM4Jdy6oJuFvPF12FndTzShrhNQYry
	H0+ArqGJdOc1oCSSUBUZaNPEnD+h8L03ng82Svoe5Zn92KkH3eOGtXyDR00dO9Db
	4tWMcvudX4EudWd6M3X0qBMfDobdc7Zs72OyfHGO7VbmJZvx8TwxAqy0EfjcBr5Z
	wqKLYg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy419cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:10:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso1562001cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329420; x=1797934220; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
        b=GVqBVx4KA6B6s2uN6aHKngV1rZT4CsKdf4t2joadZjrxdOG8WY1G97SdkR7PXQfCPQ
         w+ZINMIFhe9v5CxuojebunBPMLl9sIofisNsLU5MYn8ICMTi2scqeFJcXwm4orrw07fH
         8o+uc4UbxHHx4Eu/2Fy7Bm9HxS8bC6Wge4XPg3XFgOeHc1f3B3vKl+Esu6SNS6CQOvN0
         A/7B/IJ0MgT44FDZoYZORfktBp1zMBe1fkvKGLBA+LrNo0pNRbTOBtMjkVb/GWFACghu
         vBHieQwZDeQVV+9g9fs7VUBSxBhvcH89bTsn5P4zTNZAbqQCFn37sJA/fDQEcxiXWdUD
         Gujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329420; x=1797934220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
        b=NOoVQ3qt8AQ4XnOFL2Xo3bVSFcbtcvOPBxx0K8DqafQtPoc/Xo0GxzbUShDNAq1Mwu
         JP99peRrCHmVh6VYBNCUsbJOYXbVj1WnXLRszwpE9zdk+UcNdJVLM17WdJSzvsAdIlUW
         jilxZNtjT4zpqNkIKsRYm5axXE6fKZwQKn4JR9sP17TiyGf+NUKDNuB7YvD+7Wco9wrE
         X5GmMy7ifRCqCzQmoPFIFAz0n5RB12YRKsQyc3gdCZqzNF7VlUpL+l/sZklOhcdselaF
         YIW4x98ASvZP29VUkBXHdNNPAfxbP3p47Qk6O9M3kwzR2Y5qgDKHw4bEPgwLct3q43pN
         CEkw==
X-Forwarded-Encrypted: i=1; AL+hErE/OMkSwDRk2ImMdhLxlQ8YBwtam5ZrMxUKj6D7CwpfrHQnEwV9mu5OR85Psu+vGt2a1UEMR+bVK+Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z/nsMK1a+rfWMY6Gj+Ag05HAwfG45xWV+3oLr9J9/GgsEL4ubfn
	av9sbxYvmsCd0RRUg/WekCcVWlj85EeOd9DQAfzBldl7cfxJYbQa1Z2K0sQKLl9fnJ/4vvg/jqL
	xNQxHiDPJrFq8HQooVtX6YggX3xCTH1KhqUO+syDnyh/8bw9780X9Eq/rh8VC/FJJLjMM
X-Gm-Gg: AZFdTZeluzpaoLqyei3XilrCEV8G2O2jjc93aXvJc+wwP4eC2FvfBy0f1NcP6UJ4VxS
	NrZKnu1obnxZrh80zXv1l+SntVccXYtzWWq8LY5NxkngbRfGxhqHiuo0CdGsaLlsx/gYGLTm8/n
	KDCEFb6lCZY8/TXdClRWkLDTNNN1T99XGGG6a0tyVnjGcawdDybRchIfz26eUWuPAB8QoDJEC35
	aOVGkSjd7o8RqZ8kZMES5VXl/+tPqZJDOU3QWfHw48fU2o2P4mWeYorVo7r0jDEQFNAAzVfIM6r
	VVactb0FHUZx93yVVov8K2JF6hwHIXlLNMyP4tmUKXU1sQVClCifLnD58YV+dTuB+XGhqDn3Rvv
	iMhRlovtIJtB6U1cB45CzYgQW8F966E+7DU8mijteNy1v0dX1gcp1gLaYGOOZZYuglaZ4vDk=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr40098081cf.3.1797329419958;
        Tue, 15 Dec 2026 02:10:19 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr40097561cf.3.1797329419314;
        Tue, 15 Dec 2026 02:10:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm40330866b.33.2026.12.15.02.10.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:10:18 -0800 (PST)
Message-ID: <0e63b370-6304-4230-8350-d03ef52ba092@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:10:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm64: dts: qcom: milos: Add the USB3/DP combo PHY
To: Xilin Wu <sophon@radxa.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>,
        dragon@radxa.com
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7jLuF0YJM0GT
 Bx3ZqYRlUmbJlNR6qv/lYIzJWxuwXyDQjx2/WTZFUsYd3W8uN/J3srGBtA55rY0+PYm/47qhaCh
 SzGv2nw+EFNq+WHeD8aChsu34lcjayU=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21120c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7cvvzXCx3_DyWFRn0rYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: tupZbLwgjzdsWYrQeQRoLlrWF0f6vC3N
X-Proofpoint-GUID: tupZbLwgjzdsWYrQeQRoLlrWF0f6vC3N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6bz7As3cz83D
 ffxK2uxcf+M7DQkhe3bGKmWoNDjcvhTix5bJVsThe4b18DkjF+I0RAmb5RGr5QQiORH8Z0yAOiC
 AYE6BoAgK2tWU10mu37iHma8RcQ09X8yNVA/7pVMZlKRfy/R213ukLEXbvPlaQhr5b7Fchavqln
 MMjb8e4KNY027e961Vdm8kECd0pk+qWvcTxRProXKylKgIQ++ohYq3jLRgKZ0Ym61PRRi54WqSe
 FYU3XfG7XoaV9+JorZkSQrkKfLAENh/ME1KVlLyzJtkuzPUN87dTC3ZgD0JsQv8nUar6NdDUFpn
 CKgAit2ELvLEhs+JNxqaSHyu0gW+TSk2C/gaHHn6wLz4BnENFeHHMz4HxxtwsnamLV/tcCNv0/P
 862WHwyqazzni/Jftvwq/qnb9x/GYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021021_412931_D967209F 
X-CRM114-Status: UNSURE (   9.33  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:59 AM, Xilin Wu wrote:
> Describe the QMP USB3/DP combo PHY on Milos, including its clocks, resets
> and power domain. Connect its PIPE clock output to GCC and provide graph
> endpoints for the connector, USB and DisplayPort controllers.

[...]


> +			clocks = <&gcc GCC_USB3_PRIM_PHY_AUX_CLK>,
> +				 <&rpmhcc RPMH_CXO_CLK>,
> +				 <&gcc GCC_USB3_PRIM_PHY_COM_AUX_CLK>,
> +				 <&gcc GCC_USB3_PRIM_PHY_PIPE_CLK>;
> +			clock-names = "aux", "ref", "com_aux", "usb3_pipe";

Please keep all list entries one-a-line

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
