Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA7F606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 11:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LQmZRCA+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+/SI9cF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eg+uHSR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iSBBK9Je6pAdPfgTzAsQmHuK8lAhKffyR4y0OEbQVS0=; b=LQmZRCA+EkSr3j3QhzC4lQu2vn
	IncUIqmgicIm2QpMej4J1pOVFmPIyA928rPpQeWDo4k6GxWFe+lDGwTV5NI8AEwXtHyyr3S9n/d6r
	UGWt+Zj5xUvruYzX5obJzmNRJIOWkfQTEA/x664YhO4R/zjTS5AHN3Utjjxg00gpxCng/z32O6za6
	Nubi9MUA2BxrUWGK6OwsHLRQOzpqHfIGV2zP4scRP+3lvEjg9zMd+46NEv8U7aGuYHF53xOfpZiNC
	+E7t+fk2ZsiVzk2CMjHx/vtD/WYsxzowIQguBMN20H89AYLNr6ZL/w3pQDXcRYMAFxXHWam60anKx
	dHEyJdcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyUo-00000000Wog-1XL9;
	Fri, 11 Dec 2026 11:09:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyUl-00000000WoK-2MbI
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 11:09:00 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pIkw3882523
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 11:08:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=; b=L+/SI9cF/o6KdwXp
	NR1npBCr8uMmCPEriBY1UcWDWwXX3RIz4AQhmwDAq28hn7hgpOf1n5vmW3zsNMrV
	yTWZLePaeNIbVkzqwWXrkrDoYAfCak42/l5KS1CdCjsjqPRdI5Klzu0T/1HLqi47
	W2xGwz1KosGnKPCjv1RQAB2pQQmN4w88dKClu4W/a0wLyFUFm6JMRERIApHMrwCm
	oytT1NyfvYtcskVLOhWfDNmpYB1s7/v9KSjQ1ckJ+i9SlXkJ8u6eYJ2wcsgZbp7W
	RwD2/cxoUY4K39c7hcC96af/5Enm3mVH7gPrnN2TxE9HlhatLFxm8aimxFIGweXz
	3eZ/UQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv11uf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 11:08:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso2597631cf.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987338; x=1797592138; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
        b=Eg+uHSR46x1yS6sCYVMm3picQb544DObSWwTLj81DK3XtXbGqnUxr6nNV7LbnBuArZ
         QqdJatUVTt4FqcLJspOhg1dLsWkIzo81WkgSNokFQ49N2FBRuQmaOBpKMEb2ca8uDCOh
         MtfvJW2/lNuFeIDCdN52SS2bUu8jk7HIxx/tEwXeDtr1EEwDGLXLuBwsscAIKDzX1QFO
         +hWHC81VTExQBdNuF4GvGsaGFGhEIy/MfBbi//cfGqybkJB2Tsz6iExEjMjjAQrSF8Ie
         0x4OM4wI9riWAypp8ZL1upj8gdOhuSn77zzcID505bKXmWPeAikSuJZCY7ZiB6otIgx8
         vmzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987338; x=1797592138;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
        b=qtIuESlG0vKWbVqTi6r4zipXMDPntBiSollQxze3iicckpol01I1mTkXF3YNK5SLnI
         JhSqAPRMaFarMPgQx3dsdM8Iu/HWFAFGvZjF94eBI0ZAXfXLOoRmHKqollR4ueCJg0DP
         xvUpWsInKHNby3ouhche1nNUu6vbhydwPVTehiQBWh58AFjYn9/fgVHr7POma0sMFQ1V
         3fpJ1mshaAtXhDN4zljry4zDh5HsnF+JhbaS6J0MOTTmYGKqSpFHGKGomRPKgnocog19
         UOcKnIN8mTk2Z8iikIHW/hX2okRuqmGr6DJ9aLum/BHS9UB2vZL4vAFwCbjisOKZ6Edg
         1GWw==
X-Forwarded-Encrypted: i=1; AL+hErFGX/OBE5MeBGkBTaEK/cGt7wMlZpyAJjzuOzaQHvwcB07939Qll0YEI9kufD/X6GWQHJ/EGmV4WiE=@lists.infradead.org
X-Gm-Message-State: APuU4Z9e+QVX8cgRhc7agosd/WKjxX/Nm0UG73pv+Dhl5Slwbgix0M83
	VG85TtOiv2b6vrV3dFc4hhHleLWlqNAujydDP/OgDvNmMFu26TnoC3qdmOgwicYewTXQ52sHNoe
	wGIS8DM/NQXhqmMugToG3uprv41Bs+3oU2zLHsFA5SUI1UOC72rQQXIZDu4+TUC8KuhW4
X-Gm-Gg: AZFdTZeM6SqUetWMTOe3MYah16FVZBuYg0tJseTXZStCxS1C5cOQLjVZtxXbxLyLuwP
	Pcq7avYguZnX6wgdlQZ5MyUX3cQXzGzFuiIS/rwkgjoieTgcLC2XuwGCAXPs67pfbsUFtRffpTk
	QHtzaxhW70AI6ZSMyhzZ6ssqgS/XWrho0uEqhnNxMPGeeLAPUgXVMNSBdVosypUtGDzhWQW4vC1
	m0cLGyXk3hmVY0aVNuIzpqV7V4zvtnqLBIV87dLgbXlWKW28mRvGKV8aOlN3nN1eH9qfKeYfWM5
	PtHJ0wy/4JZj+783Ekj33zZRol+ohzErg/3tHreLy038grCW0DFxwAUTwtBRes+AVZVtoRVx+YE
	XK9/Kinnhdx3reEd0TooCKkpgHwp4EIOlk868Uc/6YdiYoSI8PaGRGKXzbaVzK1tuW2tgeqY=
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e98fbe4b8mr42659761cf.1.1796987337960;
        Fri, 11 Dec 2026 03:08:57 -0800 (PST)
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e98fbe4b8mr42659171cf.1.1796987337267;
        Fri, 11 Dec 2026 03:08:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950644sm67261966b.17.2026.12.11.03.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:56 -0800 (PST)
Message-ID: <112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:08:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
 <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
X-Proofpoint-GUID: vffXCUVc3Rwk6jaYuP-xie6nY4V_ScGJ
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bd9cb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=zjW-h6Ts3950Uqb437kA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX8S7Zihb/73Yo
 LIDFt9NwfTXlBCQOuh0r0nuHkWNR/q1REEMRkwQMXEh6QiQHJTPdNB+2GfYE1Y/ZV7ULct0XWpP
 iLHmdj1XrrNMR1DTwYq6g5vsNtaocl5O4jvMIot/bf7EAHxbXGJQ85v/M82J3xIKmkXFpWakJcK
 xIjep42Adm2JsCfBNlxmEdqpbAJfdZH0hXs9Q+TnKorQsRYeb/UCqsg+BsiKNIIUPe6m8viJkQR
 tpFsjhgbiR8dsXaEtX2G7LHE5yRYm8XNcX0+unxYCcyA0wxTrqF+4an2ppPFcOsXl+Zb3ytnt6S
 Y7tnUZShy4LDYWTrzT0GK9nHWC/oCt9LYF0bD1vMiIfteu8dWw8hHymmDCWYFIKJ6qADB1HXLO3
 hiU/x8+ppiZtj24t1q+9zjOMITywtc2JZ8ueLh5MJAfdonyCx8WsM0igkjTGpwDjgUNADl//BcF
 6tq2nMZ7OT8dOafRPMQ==
X-Proofpoint-ORIG-GUID: vffXCUVc3Rwk6jaYuP-xie6nY4V_ScGJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX13nzr4En6M5X
 z8EFXtDCiJZCPwQTTjT1QyckRLyKHRbURBVL1aMsW87vbI9wd8/0iGH+Usyrehbdh0fcekfrAr+
 7KxCABB6qZOkIq2QskfUpWmliikTTwU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030859_608736_D62EBFA2 
X-CRM114-Status: GOOD (  14.81  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 12:05 PM, Konrad Dybcio wrote:
> On 12/11/26 11:53 AM, Nabige Aala wrote:
>> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
>> MDSS revisions used by Nord.
>>
>> This adds:
>> - INTF_9 and INTF_10 to enum dpu_intf
>> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
>> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
>>
>> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
>> which matches how MDP_INTFn_INTR(intf) derives the index.
>>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
>> ---
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>>  3 files changed, 24 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> index 5b7cd5241f45..c9c297ca080c 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
> 
> But DPU7.0/SM8350 only goes up to INTF5..
> 
> DPU8-12 go up to INTF8
> 
> Only MDSS13 gets INTF9/10

Correction, 12.1 (Nord) does too and so does 12.2 (Glymur)

12.4 (Eliza) gets up to INTF11

But then 13.0 (Kaanapali) gets up to INTF10 only, again.. perhaps
we can't have a if (ver > X) for this

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
