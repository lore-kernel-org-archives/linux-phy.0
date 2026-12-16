Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495A2606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 11:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=paeYoumR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0HvGQoo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fku0v2Xa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=272RQ1f3zt+WVEUYxn7VUuwBhphBqj7WwAPgVWy7X1U=; b=paeYoumRjFQbdMvxOgSQb+XVr4
	KqdRnmK6p5LP4Xq53gLvNkjBK4gjAVi2JEK/GGyAKwlmYc88OAqWpj9dIQ1USqbbmY0k2OdNyKTng
	3sGA/mgktGqCxK28s9fRrA3+aJrIrryyNlEZV2F0N1oSj5LqvEoBeUfLK9WCSqwvcbb6xdNmxIogZ
	UaVrtEdZv85SaLvZsiKVogInDfcaXMVusNjSK9db5nTuvxjz7IELfYgOrC7Jy9vPZIORQF+67JdR1
	Ma3jlJ77tyEmD9+Dq3JPapgkI2b7oQqgMQn8vho3+Ju026crV5zMZIQ/xMgzW8XzYco2oVv6CiAC4
	mcquLPCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn4Y-0000000DYBb-022h;
	Wed, 16 Dec 2026 11:21:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn4V-0000000DYB9-0KUN
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 11:21:24 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BRP5425735
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 11:21:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=; b=P0HvGQooOl0M1OIA
	AetBL2jTiLko513Tu/hC002lDgNZRa2t7xHItI2bCQ2F13Mu/oX0b1s5joSQdftr
	6rtUmW4NfCZOjeAiRaGjBIfkhu18cfEmXZZRr1mjUA6rGZym/hCfGNFIBpkCnxxr
	bPergfr2m/hMGX1uOykX4eva/oYyQFs3WegBa3YkfHWpd4ugZtRjpg3l0Hp5huTt
	lu7Nq6SNOFhT4CciIOz37+uixrX8IIazRSdJqQDxDZaLPKpArwgTf3/F3DSZABy7
	fft52gtfG/TE3VcyT1k3GgGQDC9Hr9cXK5DUftACpgVhGljEBoWHrZcxiD/hAazW
	d4iVNw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1shpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 11:21:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso4308491cf.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 03:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420081; x=1798024881; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=;
        b=fku0v2XaxRtbsy9sbkywuqiEuotLYDh5E7WHMrcokGQW+9tiipxuoVfxbVBU/775ce
         lbiXcj9CXSI75QKkTLhvaoRMGtxTbc4IobC5fCapCaSntIQMqXQ/mFXCQnSqX5ZRQFvO
         xKSFkF5vxhJAdNZSMXkPD093kprjg6QS8QLanVPG3EhMROJA7p7jFfH+wK+xrrKlacbx
         mFPIKUTuT9QYC5a4hsc+oVj7NGRNTmdy/h0NRi2429COB99EYeh+6G5dMa/CwvCEIsbN
         /AkVlRKW0jtOpEwvtx3io6N6d1qf/g7bRVBFqgx0Dn0EDP3hDixhs/hsyb5Z2eJ2lj5b
         Sxog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420081; x=1798024881;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwwI/bQ1d02MVTJqaM8IqP9xPqngOBHoifd8PJWuUpI=;
        b=rwpAz3i6XzAOGKKysALCrrpkAcMSSzAqOa+RplSrjmQiK+feB83QYMIFU5U6Xe/Fv/
         U7W7ACoGbB7FxoLIRTMUyrQ52dzANXAgiyyNL+BarSDNuP4lNIfep6QFOi8Qiv1q6IOQ
         kb4PG6u7DvPFPGh4XOUApvqWvV2Zj+E8ipF0y/IAIGbYw63wa5NEG7nrcrVz4+rQnhoP
         Ag93EVu+y2oDPsCRtvgSqmBoiqnP0Xs6dpURGQywBEk+61+DLsLVdJ7NEcR3oCFlU1o/
         +G0a99yENbg6UgOsqCDC6MSi5glFVlZRGVUVoFD/ZqBtj35ReQeaS9INUQQGXKdXNHlY
         qXzA==
X-Forwarded-Encrypted: i=1; AL+hErEUpXi7IMn7Gny7zy0/wTNLfh2+S8ZDsZqtJKrWEyVXeegkJgiGah9dv7OhDR+369+jCEtT1G9qcY8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGTxARkp8VgXPUqQDKNylu0K79OiTjtW3IsP5ONt4MbwU77sRwW
	yh4I9HWKACuImRVJ+ksdTFw0YL2Z0Jr9K71GMk3UGKvwCMM8+7CdoBP3teJCqLMbmV8aPujqXlx
	GMD9RXkmrjlBRgFiHLpngerXr7EFcIXp9FhMW44LQKU4CX4IJfp73hjAOqGsXAjKc9Y5i
X-Gm-Gg: AZFdTZciww5Xrj7KNAN53ni8qfMWMPUpRzB98CvOJyxFYRNpjGvMtKrHa5hcikqCo3g
	Juq3D8wAnHYTIM8tqG4d7BWuzvyObjWQFR67KGYqU0yCw1bGQ7jFITuhBuM796tCNDaronuWjz8
	hZgQwsZ/m2bHSbaIeaoAf6kmbExIYpbD/34gwqzsPwMD/O33oDUvuPO0Ic90F71Fs+ZwLRaJAig
	Fhz3Lpn6f4s5SCfTnmyv/qXtxH2GmstJM33nvVO6cvydsO+IQTiJWibtNP4XYF/bX9r/Z9yvqmR
	WXLRXwWUVuv70Ksc2JcLL7jWCx/wIKdJj7KuZpL4KshvIKJkCWpyBYOz4p8czpwsp8IkjVlyby8
	rCR2ogHDQ9QSR5WHmf23TCa0TeLqFVmas3g9KMVqFiVVKg9iPZACjxyNKgkVBWlqoNKK3caQAbK
	bAYFxr3g==
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id d75a77b69052e-5604395db96mr15193371cf.2.1797420081058;
        Wed, 16 Dec 2026 03:21:21 -0800 (PST)
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id d75a77b69052e-5604395db96mr15193101cf.2.1797420080665;
        Wed, 16 Dec 2026 03:21:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm68440166b.17.2026.12.16.03.21.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:21:18 -0800 (PST)
Message-ID: <10dd1696-c0cb-43bf-bd49-896f8e00fa51@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:21:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] phy: qcom-qusb2: describe autoresume bit
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
 <20261215-fix-qusb2-v4-3-0cec74b14d48@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-3-0cec74b14d48@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX78GpPeVrfKV+
 e4gMi8Jc31APvArPJgmzlxablHeZzJeg91u60T7KSEy5v3i6yD9c7I8dNtRmrGYKssptGe6Km53
 JHXNAFKRHDFOKhZ+JNgEQA3mZf7yt6foWghBHOxHSqDBXPVSOSmPtDc2s+z8IpIcBTWp77uqOym
 rn/+aHFl+tN0w3CUmKwwPPlS0LPqp57VNZXlsRM4HL3T6nxR7L3XlA3/9sSnGLw55hB1a0y9IGQ
 cq5r6QMrRVk7rwRwWU5wFDfqG+y5vYpIew1/GOd39dGuL6VHhm/UMGYEqs69OahOlxY0eQr9ssM
 hMuLHLQwSXjW+X++89yX+ubeFIpi+m7dSi8OmEOVjBZUvWsdLzAG27hMbsOix/cLw7D1KAsP9ub
 eczPDzaGWKur022Poq+2uvfjHzvInfVJiH4eufTDH5VCLY0G3nTtOURkmpwtfKynmDKQgvevhEt
 +ZcIzQtKlsPEvUHYfFQ==
X-Proofpoint-ORIG-GUID: Iftu_GMYeMLuJLrmciFQCF6TqMf595S-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXzFXxhBUkZfOj
 mN2hgfGZdKPbK62MagpoJMjZa9A5kUetH/SrtIQonm8LAz7/jII6euUx8ZlWfEtEgXJE2wsS3IY
 KGfHd6X8sbTCFqPzqhSbDc3MIE3JiaI=
X-Proofpoint-GUID: Iftu_GMYeMLuJLrmciFQCF6TqMf595S-
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b227431 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=530MjQG6MRE4E7Yec8QA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_032123_242070_A246678B 
X-CRM114-Status: GOOD (  15.62  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 5:30 PM, Dmitry Baryshkov wrote:
> There is a confusion regarding the autoresume bit. Some versions of the
> QUSB2 PHY have it in the TEST1 register, while on the others it is a
> part of the TEST_CTRL register. When adding support for autoresume bit,
> the code attempted to simplify the handling of those registers, putting
> both registers to the TEST1 layout entry. In the end,
> ipq6018_regs_layout ended up correctly defining TEST1 register at 0x98
> (because platforms using that layout didn't use autoresume), while
> msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1
> layout entry.
> 
> Update the platform data to specify the register to be used for
> autoresume handling, define both TEST1 and TEST_CTRL registers and merge
> ipq6018_regs_layout and msm8996_regs_layout which become identical
> afterwards.
> 
> Shikra uses the MSM8996 layout, but never set autoresume_en, so its
> autoresume writes were no-ops. It now gets autoresume enabled, like the
> other platforms using that layout.
> 
> Fixes: 891a96f65ac3 ("phy: qcom-qusb2: Add support for runtime PM")
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
