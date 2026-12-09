Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F320606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 15:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIHjc6Ym;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XuTOSojc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BamjOri7wv7Xc1w3Rai6f+t/0erlYbkHgoIyIr18FCE=; b=IIHjc6YmxGaRve0R2EAy1Vz5UA
	MzPNRvs/Y9ZV/qilvEn6yy64xhS1hdl2eDc731u1ZgfoBQ9VqKza/W8EhnfuF9DChC1hzZ95RrrpO
	cDBICpfaKNYpfAYqEfLZKJnUXp6m30dRUmUVnq4oBBnHRjF/I1hPuTyUAwv+1pXcjyPmd+XtsN44X
	Os3N7yZoYTUa0w+JVbhlPB/rw5Nw5Iu4wnzqJSvglT7O/NlOExfvpUvPqZbG6sovAD9DS4WAqTKD0
	UPNvX+29cXsn1sUGDPkyY46YEXG0diDkuRnbJP5qYa7VsZWZpLFjExGhq6Clb3g9wyPwX4/y/HsrP
	p6wu5igw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJtV-0000000CUfu-3qyX;
	Wed, 09 Dec 2026 15:47:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJtS-0000000CUT1-3qrr
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 15:47:48 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGMn2019490
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 15:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8f4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 15:45:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so21894381cf.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 07:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=XuTOSojcwoq1tqfg2f2Qkpx21zZqZKRE6XGc3jB5h47Q7YQ9qzA8Q9+abeNxBQpmZJ
         qQQePygJfn6OGc4kDf06CsBpSkgxNkmyslmY46Az8uwJuVcN6YrIau6Lllg+X3X8tRdb
         tq5oIiJkSMqZyUPzUmISTWalhUxYm2q5lpsaZ+IZTfjDz0WCBnCm3kj48WuMIxL/uj3n
         +r+2Ycw2l0qQ6h4VqqanNFg5uz0jknpnoPSI0dgm1bLZBEfGIP/O8T9SYlaBnKIHxlmp
         BRKflrloUnvuWp0H2wihoaq7EFiJRzbX8D7M3dmyz7U3cN4BG+0KU3+DpajDrxpZMKjN
         2FhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=QEL/ws97HHzeH5MpQk8mm3+bt6NsaYPl5plcLCvw3oQenTBM8/GiytRUqedG0bik8C
         HVsohdvG7Eqi0MgsyKtQNKcmhUN2+HyuTT6iMqklZdrQV7MXRt4iT/5jpPfW/wxRG43p
         DaBUBkPe9T/nZxk3O6CU3yEN/DwxJ1M8NCFZsXQvFUooWte4OaOveUvffDJaAalJcoH3
         aQUl93PRCu/niY+YU142/c9D7m1BV0aCSitAciCTk6bZj/95Ls90hL0KzEw1RF+YWt7Z
         s03rl7tlYHnJhwZQvhW5azYYWDSn26/9aSTyIOkoTZskFniEyE/VsrziDrVItYZ54mCS
         uQ+w==
X-Forwarded-Encrypted: i=1; AL+hErE/WlbzfsaJJ2s4ry9Pk8wMRZ+J+vCpKdPiM6X50hBbhxfnR27Parf3RXVjwQhGk21jsj7EPe2u7hk=@lists.infradead.org
X-Gm-Message-State: AB4q+uG+vAks3+P2RqVa1FBDFthfxFb10mdrjA5q0yTbO3ZhdfHUM0lt
	9Nnr3knxKemxvaAy51bF35Y9kDKZuWorxBFVXSPbKQZHf6ffzNt2LX9no6XkZk2ZLPrw6zURYOo
	46vSz4XILeBI41CsbUznQclb1HqhpftLtce4HMaXhCzrsZU60LgDEjYxz8guozzrlen0O
X-Gm-Gg: AZFdTZceLtEG/gWvUyHBHSC71pSY/VTLtimYyA7xsrGA5TAbGV9oXpiv93WkeoHZjjl
	U4aG+yD6vukRxetD2LelFon4BoVmLNagINS5xuQNB8JIrTowX+p/4TimeSU6Za+7n5oz8K7yymy
	V+YTAFq7slgN5JgewRhV1Nr7bRsFm5IRY6Hj3pP5X3z9AtyewL1pobBBd8GDdmBEqAxzKzMsX4z
	Lp+14iiIsWyohP3yF59WMpjJsPvk+ry1E11jp90ZERRcY75vviyVXzNkctpTZaSRzSPyc2GjjIv
	ooidbJn3Y3X+wg//2EitLPEXjM2FeQ8VSpQIxC/vvPpAAT3KDRv+qwgkbm0mLrnuEGvsCigj+q1
	YE6fMJTRW0NiMlFVGWET3e9rvq5tj1h8JaO7ddz1m2vvrZk9kVkf9KQ==
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900201cf.46.1796831142481;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Proofpoint-GUID: T-stlLVyLcVyLanvJq5TLO145TVIZvNg
X-Proofpoint-ORIG-GUID: T-stlLVyLcVyLanvJq5TLO145TVIZvNg
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1977a7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX5rhIq3bRtqUa
 fuFH0j2NgKO8z0Y32DigRWohIfz82X+uzp35KpbdDklr5U/tRoCg0wn6NKSwsOcfPb3rP+NdDyM
 28JAeKWCq00RqJFX0cIQGMMX2oOnJOc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX5gjyFGRda9xK
 2hWcKn2WgrRwDa5vcoSCidP4SSBwEZ8ZJI3MmgP5mIa74F53otOhfIj8IoL4xaqPMqtAPpJ9oe9
 V/wJqj8eGHgb1sp+OeQJNsdj8P+tDLDtIJW3cQRtLxCEG7qnKS0ssB0V04x8NIkMpW7UgKBYLWm
 D6aF1ZS2IbxEh/d1NZGBwqg4izJuUQYM6i61rNp/goTVXm51beTjmy1/GbXt7IGbKRRTHxc4Q8K
 qweb2yQzkhr+jrF3AGLdIppKtlibJvoaE4wMT9vnTrSZZx/C84yqqqBq3WAwSFE73YBfeFhy7Wd
 LAwGl6iH24ZPQoUFLNHhqTdSpj/JARyK+reW5bh0TNcYPFWPoTv3+l6JADxxadPv5bp4aIxQTy0
 zGDlVwvN4O0acVG1Hv0Nm8MQzpzarLZYw1IpalHL1FOg/oJ1n+MQ8gmp6vRxUbMxqqfuYM8JR8e
 qwxKhn+pm0tYSLwOWvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1011 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_074747_072359_1908DB31 
X-CRM114-Status: GOOD (  10.76  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
