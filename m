Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79D8606A32F
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QnSfjVrF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdReLjyC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RvZc3TTycLN5iYc6+bJ6RYT+T/FrS1yqIe6Vfo1TZgA=; b=QnSfjVrFVrS3HdsJtwaj/LDsfM
	kW1M1d5OgRvXNiiz3RKL/R5HTK7A/hJKXasJ7r3+14nn6XXAqJ/BVyEHx+qF4xoZR+nUz21fWU1Dr
	FWXcHgHcQQgwmpnUuu6Z/JKgwgP2FLf/JYrJnkMCZcFDP0p0E58Qsxc9qD0aIGH+fD6yYaZbjGwD2
	gnmggiRoNgVnrYoEeyuLDudUC8DIVm9oEol5Qc6m0ePzH/DzVQWRETZ5N2zBq40c70CJMDXevLRkV
	Ne4EwIm8aqr9YmEjI41OqFVRMsOLuFqug+7uSlWMtC7WcCrpxRcR4PyQf2CN6LGxrnU8sJRE1CP/c
	IvbwuNjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXtQ-00000002Ydd-0sCM;
	Fri, 18 Dec 2026 13:21:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXtN-00000002Ych-3oVA
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:21:03 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfn7u3727571
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9mmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:21:01 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so101631e0c.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=MdReLjyCY4DftsR82H3059KCbb1ve/RgLiDIHazBbXBEK+6zG0tNlsRXq19H7TsCt0
         riXBRx23bWy8l3QQ4XPfxicUKNS5rUB89FLWfK+4q+rtCZ+rcRe1dhNG8qCaD4LTbEqW
         zkyw2gxPqS0BvURNQOZT/NsoeyLBANPXdCTrCsEU/TyFE1OVcj47WuikmfhlJl2Q7vZL
         8Mq85EfS6/mnbApJD6f3s9AiBhz+gZKA4k526yKgW9KZmAtHUuNmisl+GSA9/OUzQntg
         Vg7U3NZcvZE0mj67ielREmOmLFuEhTZabCzG/KDPLZkoLm/iZb3j2YOGcUYrK1gIHbbS
         qLwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=f/MwiapjkPQaYAYvf/ZY2nBPr62oRxe9T0QOrD6JLPEsfVdMWEWGbY+3WzLOsNEUf8
         riWhXgHH206ADDKctoj/kADxtoTuRDIjxOJtHecOKBD4RSR3IoAwfoyG6jtd8htivlb2
         maM3gyDuMKI8dxKzGzk0RylMXVS6U8t1p8gtra6Kiq8ocsBMGQRQMS1HUAjpjBDrNPUx
         0CSa7vbJUQ34SAA87jPIHpRuk3D1FI6uF+lLB/vNkvosakCQ2beeZvtxWZb0q+Tai461
         yEhKmzuHZDQOAKAn6r0ksi2Q81pFsu0Sxn0M0oSRI/tgX8udWj0nnEsLQYrDxHY7gTcE
         z/9g==
X-Forwarded-Encrypted: i=1; AL+hErGwWQu1rqr9J7u4u6kfopxNkQNUNVTLNFuuXlyD4rXOB+optJztW/Gcmvazt+MLlEVNxTifbB2cx9A=@lists.infradead.org
X-Gm-Message-State: AB4q+uFxSpa0m/Mb/tgAkZZA4mo6wcCdRIcQhTjjuPPJbs//gRNqRcgX
	+Iv96EmSW/sLfcFvblxtIe2CiJApCojD7BsAp4DwA5z6wmkR/EttN2s5aHv3M/haGkTYOuH9QuT
	l56YL5L1K3F1+eNy64TWXs+PiIQSxa7Huudu1DfQaJzw2jxoM78h/w9PUd2X6GasZ0bglOmsEAQ
	K4
X-Gm-Gg: AZFdTZf8I6sz6bhDXdPeehLFShQvcznd5TvHOInPA5fsbUjBe7M2v4J9yCFBALmRLz1
	qtAuzYHQ8xS7cWjf0eZSc5OoCe2Fo6moZLX1w9MyQlFClnkbNH/ttLN2i7J9MwAL1N4hzTSQxuN
	wRhFrvyngKnpiMZkEhK63QPRdv7Y38ke3lD+ts6FGTLaeGVsWgaBw782karASLwW+YdMP3eVeg+
	nZpl6PLIXSquTK3JwphbAlL6nwOyWSeMiZRPolovWz21LyEG0RvzB5DSB+TZaZeKIVCbym4oCCf
	xYLUNT3QzpL3W9QZoRD/6YagriBpRAzXumHcmaJonNFel68A2gFy/cuXb4sNSqgmCJ1QK45BES0
	QloXNbCrsSoQUyqR6mlIGaP8/GTu3zjM+CMUdfMdRuBXlM69QkhhdQ9EWv3lH+aPAdgRRCUOthn
	CwWiaQ5Q==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786901e0c.5.1797600060237;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX/NjyNDFD6TvJ
 JbaEJowJ8gIz7CN6HftXLf++wBw/zBa2c5zOZ9jf0hRuzmxHaWN2JQvAL96d8gag9dJyiAVG0VK
 apHUXUjmec3WoMz20o4/nUh0DNiHDgGOKXx1/d7kFmwU/WRbyPStsBOH37o3A1KzpIbXzXc002a
 fstt6dpkFo2Dpl4bSDSzrSXavv31tLx2AL0xGNrE/8x/4KdMnUeUTi1nPOGk509dMvmoEV2D/N2
 IweKEiknedClMwDubxj0VvOkr+fWxhB72nQzerz6Lla0ebLpY07kidsWla58D3QzkJoWK0tKSrz
 X2mKRBBXVmP6FkCx9fwAt0PAXiHxgfymWdO51aJYCtinOc4kJ+P48YP935irqT+0/EAYATAUMxs
 aZBYL2ar6luOjncMFMhV4mg8nXl/qXZ7ILWPx1tiNfjecISso8zfw5okcr9vZG/wJYd4fopO9iV
 mWbLavGwa2pr6hTE21A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25333d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: oqK5CeTHmEufgLTOXm6FT2OMZXvbYg5X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX2jgwEe7Oj4m3
 QV9fyY9vZcSzQock3koL3ZYF20gLk/03cMVO53eW7+8ZsBLomMKHWgPSeBZ4KDm/EMKXf0ugvqc
 uhDMjoVWLQ30v7wh9dYU2gbG6JsG/nw=
X-Proofpoint-GUID: oqK5CeTHmEufgLTOXm6FT2OMZXvbYg5X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052101_962376_53464182 
X-CRM114-Status: UNSURE (   8.79  )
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
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
