Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6C5606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 14:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q06NfCpx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHgRIvt2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VJtoArFI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eCUhpI3sUpvaJxekoCbUe8P+9h+opNmxdixCpDUHN/o=; b=Q06NfCpxuNp1qFE+jYVYykrtqf
	zqFnX3DiWTupxDk1Ao/2TPX6SY9seRRd1iGbjOjKLCfu5O0l5CMdUtMl6/MXRXgIbTdAxqlnog1LV
	OaZehK/ieT9LpqCYBVJZUbBf5vId/AWGNlf8k7U8ACqWJmqshrVEaHm0eiZEa1ais2/vgYOe7rlnh
	zTs8kOiM9rIEzdY4fvV4fqxrxMYm6HzVd2R5dR9AfW8nBg/yEGZoMb4Yv33VR+5J1iZ+1XhVIbEMq
	ZQvbDq99LTzl5ryOFeFK1ev9o2W/5wcnDnIdOofPmIXv4rHBry0DrRN8hQS7iv3K5qAmLYxXZSdO6
	Ayf9uF/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCKU-0000000H0oz-2KGm;
	Thu, 17 Dec 2026 14:19:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCKS-0000000H0oa-0jZe
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 14:19:33 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQeVw453972
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:19:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pYHnj6hGsf9lXZV8V0BNtHzI
	y8aupUIIZ51LLHRrETo=; b=YHgRIvt2jvLjJnrYRdtWmCUeegBBu96tldqYKI8n
	COUyFQ45oeYAJ3xR9bgi7bsSEPXEIXlO7N31r8cCcl8i3NcBuzRvAKVITm0/dTUn
	kMaIqz4yV406JopIIFTF9H1WrSZxL3QfmQXGXwN1fUQVc45MMle8cztkppTz8WIr
	H3vIzZwraGr9S3bZzOzJ8eerJGmyDQMxMhMWJ6oUwwjIJNI8Az9COi+wz/qE6Tsx
	NEqkuOxrodQXcDGdENKZA0tggVgxWu7gPBTU3olXl6QyFmE6kLZXkoULIby9YxD+
	sbBbu8DA7TradFZB8Y0Po+U2e3Sj30UC0+1E/ewqhaQN5A==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sjcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:19:31 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f046bf6c42so661526e0c.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517169; x=1798121969; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
        b=VJtoArFILXDsVzIu1LtNVmBS+6JEkRAKdodPz7KWdr5J3jXXtLbGSI+OKLPSHulhJ0
         2puYKjMrn2YCBfagztRN13Z097tAEWm/YUqR95cfFv6gfG2icoUZdSAYsWKRHpPMgzKm
         MBcDt62rr4nOy7IHzNVk4ejVycxfQnlwdfb8TGRL9dFZTeB5laSV5A2sMOGqrZMCh1mN
         MHUMWmgw5Eu1cicMZD2s/qfuqAeIYRGD0ekvJrkd+dZgqiHVOnZAvwxCtoWfzEOSGv9i
         Wkd3flnrEaH0gncVPFIEXkCHFPVzDi9a8+D527Fymo7x61FFD3lAWXhbRv2rWHklUFsM
         FtZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517169; x=1798121969;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
        b=GI/4B6RCbHibJ4YwSp0aB/zQ+kXqXtrP1P4/vWkjWSBfYn70rR1rAsruaUee7v+sS3
         L3YOkFN2/oOZcZkkAMETAdr538Gf843ACRv5xEGASv5mVR0F4gDWEsoe92Mh+k572GsG
         BKByQE99ZrHZE0CGz5TOjus9ir5g5RsEOvfK3j2+QHNuSIKjBMbVM3qmnC0UwbsJ6R14
         74qUppXAGjqkJwarO8qqKlHgMxVhauacrIBfUyF5pOHwGRPyggv+BjAkV8ILStmC0Yni
         TGkhVsLPXm51fe15B1zmRfdDNLGcxwNorZyykiGM+/Q1BF+U60SV/As2xuVMYPiHuFb8
         qFdQ==
X-Forwarded-Encrypted: i=1; AL+hErG0w/hPkIaczglJxXQ/cMhpXFeLc0xmy/DoQ/XZJXepVi9U+xvCcLzrB2UYIlWi80037X3+WFLOBBw=@lists.infradead.org
X-Gm-Message-State: AB4q+uEFl5iVMs+Y861kCdljo8s91gev4co5S1Nm19b+PifNgK8uH2yP
	dOctdnueet8ykeev+hSr5JAXuxg2mMDTEuJ7yfjB9uQndxSdCMs/+uqE39fTqz8ljbTMDQA3H9P
	csZqfPYvEX4wOcz/+d6U+p+OQeYVRuHVhrCHJ6zs9BnSjz/vMlIgTFeQCbEtL6dFFNBWn6ph4qy
	fW
X-Gm-Gg: AZFdTZe4E5kuFvs5gn0VL31qfq7gADwdloUdDfZhMBxj3f3XFoT+CT2FP9Q18A7deFS
	val/dIOXNKjDf1bh+NeMPUV21hW2E4e6pcOfnyo1dicIJ4vdJShvmTKDsGvhAvbWK6sQ1lA3U7Y
	UZNrOI/k3o6Y1FcE/C5jNQQDWKd3T0FPRfMinlbvYKznLBDcIN2fmXXozAQ02OUkIoA1RUu+b11
	8a5R99glsAe0l8FbaW5DJUzNm8K3Y3NYvkCRxsmYWXGxNnwObmJwwliR874fxRjdrGTZySOmv4K
	xaxzCT5H61zFAiHVh3nIxNeWvT4Qq6BkgY5Q1frTwyEwaPNBWgUihCHpMg/rD4kAZJgDjhn2UfX
	GnmoidG6R4AN4AfTt7Su22cNi2557kLK9XbXzwXMRiaGoGtn9yTopOJ6Mm6wXYOsd4+PenLVa9c
	2/
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1bfb7ff9cmr700470e0c.8.1797517168657;
        Thu, 17 Dec 2026 06:19:28 -0800 (PST)
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1bfb7ff9cmr700368e0c.8.1797517167959;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm5106540f8f.5.2026.12.17.06.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Date: Thu, 17 Dec 2026 16:19:26 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 09/14] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
Message-ID: <ducick5xnecf3mqe26pb4po7smvqzli6br6dp725etviktdwwq@7tty3b4425k2>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: D18xCxwE7yMY8w_47Fpr8rGBLccodf__
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXyBwfsWr+YQ7x
 pD9aGoiT63T0qbVFtvc6jmt2fvX0+ewFygerugCs4QW0j6GpaYOS8sMzKGOZAWRa/dAeE23hsRf
 UK0CHR937nz3OxOb8QmBlwFdIZXopDw=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23ef73 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=NmraHmMJ8yLpe5Xe7oQA:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX83+c8nsj9FHo
 NC6q7A+a6eGrAl/NvNTwlWuTG6r9ED1/jIyyIdLnsVLNOfJdw5Gj2TL8VPo5mbvNBAW8jnB9sgV
 7/E3twwQj/CbBceLZMUU1KUyI4ME6YkiA0KFLJe09mmnjdQ6yQ+h+W2CYIeVrZlk0qYXaJf3ARJ
 t7bIR+P3ufe7GJdt3lxmk8oTtMYIY8oJ1CHrYiKljKMGhuiA+9KYtGfivhFBMmt9IixfnYh5JGC
 UVvHBhCRwLyK1LYrHsJVNDwH8vchswS6A64tR3y+35O1JmI0PBQlKaBadjThjc9NOJRmv5xoNxz
 s0j0dTup418E3fVzq73YI77Tha73v1adWX28QeoThLXolKZiAkTHbwQnQOfp1iFboAxHZS8w0+p
 CKQm54KCztoewRyrauY6ok3tA7fOOIPz67q97Hv/pkqyHAjoKjS/p1OiyQ7kRbSJlWsziVo+T2+
 YQk0la7CMk6TSllLefQ==
X-Proofpoint-GUID: D18xCxwE7yMY8w_47Fpr8rGBLccodf__
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_061932_327951_DE6D8E75 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 19:14:47, Dmitry Baryshkov wrote:
> The driver reads the transmit de-emphasis override from
> qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
> so a device tree following the binding is silently ignored and the
> default is used instead.
> 
> Parse the property under its documented name, falling back to the
> undocumented spelling, which existing IPQ8064 device trees use.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

It was hard to spot the "_" vs "-" even in the commit message.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
