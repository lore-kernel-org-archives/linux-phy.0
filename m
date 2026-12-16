Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43CD606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zkOpxzXg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JdHcN7AQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cQALhKeJeo+8F4ontIp7DUFX4NJxgyqxmPo3XYnjw1Q=; b=zkOpxzXgDTiVHWemMn98VIH6gm
	G0sgLEukfCytn7RSLYxt0hHxUtnNFjAU4ScuzZ2u+Qe0W1DKb0kA2fOj0Bzu9Ln+qIk1OqS70LDgk
	PLazILl3ycJns7Ci3GdCty+nqvZrV1TJwAo4RgZdl42il6Bx5d+18+aeLIP1wmrUSZsReFN+pPsxG
	KBiz8aKftIt5r2ueNj78GcN6PIj45NuifQXyedj/Xcth5jxwSoF6WKBJCu+VWeULQ402667QoCsRt
	6GDhT+q0l0DyqWGergKZiFNP6yUIJiWKpqgaydIf8A55dwTnQPUjz9wXaQ/k8X/4wZl/ckMlmRRr4
	v1YDS2yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqV-0000000DICN-1tiY;
	Wed, 16 Dec 2026 10:02:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqS-0000000DI9x-3z5t
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:50 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLMD3034870
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 10:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=; b=eV+kCCzeJiY1ASD6
	XnMZ84RBFFgJzALtOWOs45gvpvT2Gbw0GMIVdZV/c29KvoN7HVB39ol+XyAal2S6
	Q+8V0iQ0DKyQy2UwWvLevyeOsV+IU/OPPcTt51u8QQf9ZS/jwm3Otq16BODywK7h
	hnRgcf4Bpoq6NmsETpJsY+CFS9vI9+PDboygCYozO3SYuGaCxWPqwHOnulpQ8xuK
	PjVVZLf0DRowsjNnV+votpc5flGiviXn3T4oa94Zw2UfFw5Iz+DQsIpyGDgqdbS+
	48xi5Yw4j+yFMMp17NuoK9tQcYOnJUSc0HDrlNHuCISIuWTriw9XpWN26XZBVYwS
	hVDDqw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t9nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 10:02:47 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1887059f0so274241.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415367; x=1798020167; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=JdHcN7AQ0lvPnLeqlZ2mV6PoDYHvNi1pPDhrUCBN1UZnONBQz/j+BnrR5Jti4Euf/Z
         NBEx/+QpbYxtuPgd3u2dcfbX6RLsQhRw0p1VryfGh+gOO2+TtKfLf91i1tNJFz6WBv6t
         NmCJOlRdQY2kVxkxHwtku9zzx6vJS7x3W1Q1nTYrgivzRC3MmY1Qahh3SiAPc63ILwYu
         KnM8UZHYPkutdGX3GrlAx6/cOPy5K09pEynfC8k0lW3n9KjBwbKbCiUn3lomeN62+Dvm
         T+GTmpeM//y0ChtO6kWmxzt4BFO+YwyeR4OUDjsGsbow2bTZaxYNqt2KOhAdjj3IddOk
         M/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415367; x=1798020167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=jQcNsupDavQxEXVPemUcQj1XwW7thaqDIOn4rhkgfdsBXLMc4ZdfKs2QAPd1XuKhI8
         5a+/CsSEFh2D1i4uLt6TP+7SJULQvCWfnPwA6WdNd+NTGU5rXwLYJvIHeZCbkQTkQkDi
         vKwKW9O+KNgvzAt96550AyQwFVATBHCnFeCqfn8Mx9k+Ms6bq+oZ1G2+maBwgztlQfcp
         kO71X6OQ/GjMKGdtxZ0Som8t4JVaJjvJcsBsceUbmKqspf8ik4RZdAursWJDWYHafSGE
         iorpEFjcwt0c69g8NDQe3FQF+5RLbEm7qZAgs1shXSl4HOZn0Hpjdv+Uvl5cXtmcy4jz
         bz/A==
X-Forwarded-Encrypted: i=1; AL+hErG5pzVAOnpTyQK3+ZhgSbzJE9nJxXFPz/PEmm6FcpOTxwYqoS1O6s1K+2nI/bCSyF42lOgW0m/rMck=@lists.infradead.org
X-Gm-Message-State: AB4q+uFsGuwUraUdJvJ7dJI7zXbimrQkGUtTSZGNoNzIBbTaMTLAJLYy
	ppvnaix9BUDWpLLiNjwEQ47m2hpQ9Rz8eXxxDvJy2dH69ZxmIGYRM+n4zX47zA5kg5gWloE6h3W
	ldzHDhqNwx4KFEsYuZ8ewC5Rop6ia+HilOnjgT93juTdNP+/bVRC8hwKe0jsZ0f/kaMgp
X-Gm-Gg: AZFdTZfM/AFBD3EJb1bWPZI6qa2lk0EJs6Cpiguq1IHVJxAYoO/+ly63g54hgwIapnt
	dUfjtTPgMLZlWDFRAphisavF7p8N6+5ORlWlIIwonAc6cnrP4xZisR2zTxzbG5PgUwAS5KIqXyj
	XgSAM1/CsfVYxXpBcPMSZwcT3ZojdZuH2sfHDw6im9CabCa9oEeWgl98CkowQgV3lvVzoHd0vIM
	baCvsB5J8TGaqOnSA7ySdlS1R/HnWdac1StKnMdFVUtv3sRa8plqbKpG2MAP0Au9+eQv8r4aQ2i
	II5WHRv9vlo6djN8yRQqmxRemuWbxbC/081fJgnyUGi+U7rwCdlJ+/AR5+IKbdARLsIUDoJxUaK
	VrXfImblWYHN8r/AsYxOC8kT0Mz5XXT3EsA6ZsGC/WNEzHNp7YNeTQsEinZtsyE6b9P9vux4RYg
	CqnV1Mnw==
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928787137.0.1797415366921;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928764137.0.1797415366340;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1698465a12.32.2026.12.16.02.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:45 -0800 (PST)
Message-ID: <1c9b6855-f054-4c6a-bada-4fe44920701d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX+l+H2Xv3msei
 H6yBYJfRf/82+Xl8VcskppCIChd2gm48IdCq7McnnNy3IyKGhAjgqBwQSMXiHDeNGtwiP+h9GWg
 MkaS4B47CBi/yHa2UlYkiIw81jrNFocDNkPOPaQcJFQyDJP7hSVtyCJ+DSreT2++hKOHpVnUc4b
 lzD3GA3vD9EJ7Y7WVYub5xPzRRgEthpSWzAKI4LQiI/aw7120j7rbkg/H3csnx3O87Q96YIZoBG
 NqrqlUXGzK60vZ7iXd5VJscTY0JAZuywaNnWYKGivo11nqL2y0RwWA0p/d5ziv4ZzoJUEU/Tr8Q
 tMGQ3bFIZk6C93J6wbBidt7Y3pYQoIjbAlq5lIKO0L3Ytuqt+DNAYG1BN0pDKz+dxjziefBhiqV
 fgBOMCaMXo3k5dN/oGogrgckgYRJq7JJUytP3ijB0F4v3bGEOCnQjxQRPzHC+W3ERCTEwdg7K+Q
 xErFsmA1IysjtoaUrNQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2261c7 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-fDpiLDfHT6FIZDXnaYA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX2GZxZ/+rdJpS
 dUdII16kZnsxGa1S8QZZLqhGTLoaepmxuuPRgf9l+6u4FsbDd4hfAENea2M+kTVjUy5wWXcwUVe
 DlO4pFRByeZaFy9EQnsYEabJmYaTCj8=
X-Proofpoint-ORIG-GUID: -eFVez_Q8qbFOYUPI-3i-3by-63Tnylw
X-Proofpoint-GUID: -eFVez_Q8qbFOYUPI-3i-3by-63Tnylw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020249_114536_23E7C12E 
X-CRM114-Status: GOOD (  17.13  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
> the GCC node carries no power-domain link, so consumer votes on the
> GDSCs cannot be translated into VDDCX corner requests towards the RPM.
> 
> Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
> propagates the required performance state of any GDSC consumer up to
> the rail.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index f427c92eebb0..4c7a46e92d13 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells = <1>;
>  			#power-domain-cells = <1>;
>  			reg = <0xfc400000 0x4000>;
> +			power-domains = <&rpmpd MSM8974_VDDCX>;

made sure to put it in the weirdest spot in the node not to
match any other file ;)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
