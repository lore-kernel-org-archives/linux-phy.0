Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2917D606A324
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p8XxC9si;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV8YrMxq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIx9sVvW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lPa1JfBNszmDIsXRJn3CeMVIBj4PHKlNcwJa/rxLr7U=; b=p8XxC9siWA05SACD8BzIGMlGm+
	vxYpNqU57/4oN2QC8nrs19EnodLe23PuyN8zdjN9m56yEUYAYD2P/ZWuYk3h2zsLEWqprtgCHkJE9
	nKFL6qMaYh2iHuM8giaDkp8GYZmXTSvFYFRevWrNl1vg9Fuk0YbheZ0McVSWbK089PeUnaCRP5CUP
	/5LJAc+ItJ0QAduWXEtyFgP8LLDwdIFk+QsnZ4874NukQRLMHqDALWHw7JrcLsUtlpQSr4Xa8fs1K
	GvMeuaj2Ky+oExNVN/yQgs6qkqPCvAgNePHXiH/taap8fEjF1VPq7Fi5W89JAdl+S4Z21/uKY4Zgb
	dKUImpZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlYp-0000000DBUW-3mSG;
	Wed, 16 Dec 2026 09:44:35 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlYo-0000000DBTU-0apc
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:44:35 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6vZ3805091
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=; b=kV8YrMxqrNEW9j/w
	7Tmyuuy0dguXBigatNBmaz3KGptrx87cOwU8nVHJ2C8YTpgV5S+rMgs1Og515O7N
	8/4H5Nrcf6NWz2S9z2NT7DdOBeWAnINZih0zQjFjJBZ/qVohidOMsofYW2LZvchA
	tjjMlXe7NVOsK2YGBwN1fB5Z1KYF8V++a/y241a9Umqac+F6A9B9Rif1xiWV7opg
	bqh0/YMJU37hU9fY+tqyodyTwf6YRTUil53TMXHMHs4nHLc2MzbWj/xxq03Eyg67
	ejHYlojyTqPPUd7NSYn2UNh9Ex/lt5epbu0CiaYTZwL1rA0pyzGvAY4J9KaTVbsf
	A9FS4g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1vs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:44:33 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso3848431cf.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414272; x=1798019072; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
        b=RIx9sVvW+75xIV9460y0cYrhv+NE2j4BJyGX2L6ntONfiI13vJ70BNsU+ChPU73Iz7
         Tzc2Jzc+cFvxGkh+By9rTWbNMCW03U4xf9fPrOTjYeTCLlgk37miP1CnMoFzdT/PArL/
         fjZnv1Ir081e0VTs560aD5UCUjnLjy+GFlJJhEh7SYNKsy/wiKXSjTMAcTiVli3Cqk4B
         3fTdlI0acbyz4uTigkRWDvsNc/x9/XkO5DLqFaV6lWvsNLcGP7QVKctDJqyT7jDieUk6
         JxNM9R7hTZTZPZIT/Rc1r9TT5ZgLWVeqbVS/ON/p3DLE5g5R+nGR7uPenIZ40iABhiin
         25MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414272; x=1798019072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
        b=z3vUPo3Bs9+C1RzfsWkHnuc5eIkZq9o+KeeSqlsI3yd7Dir8UCsftyyGV+0RIYLPCq
         6dFlMsmyc7UiEaO8WIwOL/CDmgGcgIo9BFG+gTC/BPQuPIcg+MkIe9mLBrSZaRdXkHA9
         RVj9fRcO4xL50THk3yYG7y345apoVoVsX1305fzPRIrQDKdBn3zpUD3mQA/9TcFiI8Eo
         kiPqcziX2OHt5zSi2aAwLz/ceCFirnQuPrbstblFdapj2uJQctQVsF0FmrbN81PHYYpZ
         WgbYpSF/IBUgRxc8swTIte+1gfRQehfEbhv6mtfzlXqZjhoAwqP/207XHTEOInqLZ1Kz
         tMLQ==
X-Forwarded-Encrypted: i=1; AL+hErG4YJkx96icZnGHkQihtu3I+TZQrN/u88BfrsvABXCIUXNmmozr/daurAr8q6Su1/cW9slE5j8HefU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHXNKm4UW5GjuZAfde8ffNA+vC5LQaF175BbhmLtMZ8jE0emiC1
	2gHwE3A/h6clu/IYVHQ/eDHS9zC0q2liCX3pvZ0YGMYiHCNUe7/gBoYWe7h/PaFqoUAIE4yhzTf
	ytz6xD4CpY+pSMQdZqbIxQb21x5Bv5hjf48hARi02yghAM4/3HVq1eQUQoyKo3tk2HFmf
X-Gm-Gg: AZFdTZfcI+z5CdB6UJwPBnQKo5fFDz4XApPHvqW70n82szaeN4wraPu3liwoFMc0e0o
	sYDmFYiQzs0wSAAP3/zOMSLr6OYpXGwKLVTEfHS5BcOuJKdthxgMkCDb+LlWJZLaSbAjTvXxelR
	aJjLIwArcqVXVx5OfZMtPQBBeANKGvJeLFNjT7FCM8H5dCj1WqbDFyDLyhyvk6gTh5bnmR8EXE9
	+XcVV9IJZP/GI6WtVLKW3FLtXQYTWphpFOvvmHVDtrAJ1MqbI7W4r9xISC0ii86o5brNlNJ5KF0
	1dktMJdt21ZtIJcEyFTOJJiG2PLU/mQNhYKwRwNaUGslldJH58bXqsAr/IkRKjM1w1JTZt/DEOW
	VmFJuFfBAm57LErDR0AxUGyQPDPhSqoC15Kv75qhlg0G6L8IynAoFlUYR5W/MZRbakQFT37hFq+
	3w6FZq6w==
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr41568931cf.3.1797414272292;
        Wed, 16 Dec 2026 01:44:32 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr41568651cf.3.1797414271854;
        Wed, 16 Dec 2026 01:44:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm62114466b.83.2026.12.16.01.44.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:44:31 -0800 (PST)
Message-ID: <a16f0875-101a-4aed-a2ca-f5f2a946b581@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:44:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 15/18] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225d81 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=EehIigDJrDMNvI0xGrAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: aoaOAbpfCfeNk2N9VeXjO_jKNqnPUffh
X-Proofpoint-GUID: aoaOAbpfCfeNk2N9VeXjO_jKNqnPUffh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXxt7uuSTjagMi
 jNbGZpqQpLMmcZGWXdtLFdx7axiLJMwXkSV4yWzs+OOWgTbJRyPykscs4JLM1V7GXBRvd/CFUjK
 +PNI5hUhviXcyIwTrgfywtqenDa8LrY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX5iUFWtmzOoXY
 oNRomYHQZR1LkDwqxpjoex+w0QLwvO36fnxovYE4Yd67JXOsNCq1O5bpxExyqlQYwd0u4MqgGq6
 On4H1rDAbjDf+5Q7J2hPiQFqaEFGQ8jHY1Hrg5HCFuLwAWSHolU54dxQ2Sxn5zZ133Goi1ZFeqt
 vLnYSpcMjefP8N/0yKKaqBHNHgGT3QVKIA0f6WwHzlvIUC4eiOm/m+KMvmur+QztMbwzz9Zsneh
 pZT8lNbw/g2GuI+yzCJyEVlS8huVK8ZAigItL+oy5xE6zRB7ZUFUgX5wvzkwhfnfBtXD0x4NTLb
 4d48TC1bvlat8yrJxscc78jSbB71hMFoQH4fnVKo97P8f8AwYAE3eWo8cM+zhMibp9WDccHmIW/
 5j8TyjzQde3bS1EI1RM3rdcIKRb2toLd8lfjIJco/E0DQ7GQ0Hh00uGrOCvTUPl8zCFOBE/JsAz
 ycKUUCANyyHZJis1CPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014434_301599_55644E5A 
X-CRM114-Status: GOOD (  10.82  )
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

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
> 1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
> never enables them, so the PHYs only work while some other user keeps
> these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.
> 
> Get the supplies for the MSM8974 PHYs and enable them, with their
> loads, together with the PHY clocks. IPQ806x has no software-controlled
> PHY rails and is not affected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
