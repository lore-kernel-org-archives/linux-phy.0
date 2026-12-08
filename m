Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ADB606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 10:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCgof42c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AE6ktQ6v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pm5F+v+1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ltoZ7aKUmIE+HiKJUcrNz+szSI8tz24KuxqCBdonzsE=; b=hCgof42cQU1tQ6Id/e4aQ2ptwE
	X56u/mgxGZwyUZXfHUNCH0VlPX5gnKnxTlNOUHHEC3fj645rTfc3lkBCctVaNyvqgEI+qeQzSuLJI
	Fj1L1KBIjdb3r4TyWrhz+u4sX6kI+UxCokoP7JsceMQTFikoyV5+bLEu1BWi8BBZuICMr1NUxeDuW
	plMxSKb9Xt4RCPMcrnfOgbnZPIAw2t7ZwzByTOTao+HwssHhl4au4eDidT5QCOzNXEx5XNngPkrba
	jVCrIukPUSP1OcizZmVy4jKTjUfbOFe3xJaWLVEuxDX99CzC6Pe6ZVjxVw2vmgCRDiYaG1BmCRk+0
	16AzVDPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFw-00000008k94-2nSr;
	Tue, 08 Dec 2026 10:17:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFk-00000008k6l-12QA
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 10:17:08 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886riM1745623
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 10:16:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SuFuSl0G9jBAgtUow6evrGZK
	6pS62cSQWUBQq+99YPI=; b=AE6ktQ6vFx6Q6fNOlzeoEO2ERw4763QzAYC1js58
	HOUEomBvgdNin5eliw2+MKTNPp9QYgPSNrdB5YAMi2bbOYh7EThaxVmC/nXdAJVr
	ydhp2j5K1Sjn+rR8DcDS4cit+bvmCBNtAd4zWXlmH15wjZG4P43tc+u+dWQuOHej
	YCC9X6ZV/xsgBXw3HrdYFs20DVil9TU4jqKT8NrdATzKYHCYc+4163XzaBMImJCL
	zpl83YsO3Uvh+aeSMzYqbViCXKjtvz21Ih4v0pRNkB9ok7cmEK8xFPqaWWEaAKdi
	n0y6STN3r69tHBBONVkzE9bARs9WJKg1x8dsvs8UAOpGoA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erfcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 10:16:55 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso501500241.0
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725014; x=1797329814; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SuFuSl0G9jBAgtUow6evrGZK6pS62cSQWUBQq+99YPI=;
        b=Pm5F+v+1JnRWNmZypqqZp0qKpXPzN5xjxaXeXKdTBMFlmsudWmPSDjHk1a1/++HLsu
         EQIaDBRxsV7+nE3yISaN5w4wbyWuKtxghlsWpJQdttd+EgAbN1O1ir+rAf+xuVfNov14
         WOKt80y5bbWvbTMA8g8OwzCL9YfRhY7sKU68mU30C5zpoGEkgvoJhjYH7h4/N4eZhzVX
         jFQD6ts/nmROfm1f5bgPJMZi3BCecdYY8S7Z083WKOiG3b1p298myUWAQvupualkwfPR
         biyRzM/OM37WmnfsGAqu8Y6iyAzpuTNZC/5Dj8Gtz3n6fMWtS5d5QNI081Pi2LW3tCjt
         bRPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725014; x=1797329814;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SuFuSl0G9jBAgtUow6evrGZK6pS62cSQWUBQq+99YPI=;
        b=IMn1f74YO7EutCl0ayR/DSEytCSo93eHbakv4whlqXZ6t5Z/OXdrZgwCUXcLljbN4S
         Mch8HgeoCrfcpeZMVOA//MGMV/IShAd0mJSFc6XqDpPu8YSFnYb80DizaNsbgV2xFFpy
         q0w/tVcLc29V8BcL33gP5XYPWmAbdUljCGZ6i/vXi93fIHTyYrEzdFY0+PyOvlD0VXez
         7K5LPLMbvidsR/i8voWXGCxd7ZGhY95JItX8oNV1sEbMF8nvv8wSPmS5FKV7+LoKqZSB
         ljVU7DQ05xj4PeRobmXXVagiE+6Fs8cJb375WfVk9XLib7ngrYdjJ8Q2WnbCK6dgbAuC
         QCjw==
X-Forwarded-Encrypted: i=1; AL+hErG1PdR3aHpaih3YksQMCnf/rmtwwEAPwqif2e/ea+dKdVK5Xk+ohsXRrq8Fo3ged0vyMOpDZz2Eb5E=@lists.infradead.org
X-Gm-Message-State: AB4q+uFXcaGrNZsREYLvK0b6SlFwRYf2NzprdGkKPLCu3GtSDQcx8L+7
	1yKsgf/vHc7k8Pe5Hy/NEUkVKwYg/gra/2g8+8B+jr7uFn/Pa1A3bkr93Azt97vMA+7RV0T5557
	MiPtxgL3GQkx+XZ56/v5HchvEqfQaT7jUwqqu6KNpTr181h2Riw+l9QL9ECnTDMAKF55q
X-Gm-Gg: AZFdTZeeu3Qort5iNdUR63xZx5Y17qTUuB64plWlZja8XTuz1VqzULihzRMU0LjSYpl
	2qyY3lsGuYaUMdiBljVNmm0pdnuOjdAbg1LECxwTzwZLSJJ2pppi3jPxnXjMHzlR3fox/kFAMVi
	wx0BeODjDLT1CrnHZiAS/R3bDEQhBv0Cak1rjtlx8+xySghM2VfdDQRKnykwfi2mf+e+5ucZiYM
	sWE7Rs1FchEQNXt1kwYCNN72kgmIofLd8tz4VT6VR67P4KcBaZmEBqLKcTYrbIi1g6mc0dTcGgS
	7vBmhVLsajf8ZGLt00m/04d3hLc/1Cau1xstosraEiGNRJ/O7MLIJkGPYM6L9Maw7r78mLPI+Pl
	SjoY/+/g2nygFr+7/V2UHFGbnkDs8SXiH/Z3OE9BTSh43B4GvrOLcCHuGY4r9Dw==
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id ada2fe7eead31-7db21f17201mr4335091137.36.1796725013674;
        Tue, 08 Dec 2026 02:16:53 -0800 (PST)
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id ada2fe7eead31-7db21f17201mr4335081137.36.1796725013167;
        Tue, 08 Dec 2026 02:16:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm5257638f8f.32.2026.12.08.02.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:16:52 -0800 (PST)
Date: Tue, 8 Dec 2026 12:16:51 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 1/2] phy: qcom: edp: split power-on sequencing by PHY
 version
Message-ID: <mpytbv376ichulqx7u2ujqy7nd36yfg4yub2hikwfduaw6c52h@7xzgt7st4gcm>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
 <20261207-glymur-edp-phy-v2-1-8248f71f56d2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207-glymur-edp-phy-v2-1-8248f71f56d2@oss.qualcomm.com>
X-Proofpoint-GUID: Xb6GYOCBOevRW3Xb2DW4uTi5LWHeZUDZ
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17d917 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=9J-gdWK_GAKDd1IsY10A:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfXwAZANhoVfVzs
 9bapsT8LEuHVUcexLjQ2ezHvS40sTqdAz0iUZUop7ZKEZHzsoa0QXyCbnC1ShK5/aftIeeoDXpY
 rxAtNH/JXzCbGEHdKztVQeFdlGK0hYY=
X-Proofpoint-ORIG-GUID: Xb6GYOCBOevRW3Xb2DW4uTi5LWHeZUDZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX0SQdJZlG6Vww
 AHBaN4bQMQ9Q3zvch1dy7NoTqTkr3HzoI78uNRJSWHqQ4btnw2ovlVsL4LRtHrI6wk2UTu3WAVG
 fFScG5k+9vpCMgAVufX6tXLJQPlpkxZhGSemOcB7GzfDeoZdYnae3XRlG2ZDLZmdCONOT/PJZiY
 4Wx/ygMwfDQVSQShodwM7yGDE0JLIeSDnviWGIbuQvBmzf0wFXNcla1qWlXxWeTpuz9Vay0+sN/
 FqK7UUh+xrscNxD2by+imOpE8HZS7+OhlVfM5G64jCZ1931a1t7o9xniHO0vQqyrqh+OMEgk1PM
 qmt7B4kybNDQdKh5MnZ/o/vL7egReuVzBEypmtMLnY1KRoxNKcY5Z/p+aY/8e1q/zaM05ekamv2
 9i44NwvHredqq+5GV1dm1N4kEDd43uOcJ/xpzdEwexS36L1oAyagnVursB7gg+QaxXSuf0r5pPJ
 qgfaVSvh8RSpvFZnfkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021658_802392_CB0ED8C9 
X-CRM114-Status: GOOD (  11.52  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-07 13:57:26, Bjorn Andersson wrote:
> The eDP PHY power-on sequence has grown version-specific differences,
> but qcom_edp_phy_power_on() still contains the sequence as one shared
> flow. This makes it difficult to add newer PHY programming without
> interleaving it with the v4/v6 sequence.
> 
> Split the power-on sequence into version callbacks for the parts that
> differ between PHY revisions:
> 
>   - pre-power-on preparation
>   - TX programming before PLL enable
>   - rate/PCS programming
>   - lane programming after PLL enable
>   - final status polling
> 
> Keep the existing v4/v6 sequence as the v46 implementation, and wire v8
> to the same callbacks for now. This keeps the programming unchanged
> while making the next patch a v8-only programming update.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>


Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # Lenovo ThinkPad T14s Gen 7 (Mahua)
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
