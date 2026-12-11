Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5112F606A327
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 11:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hyqo7pXQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZPVUaq4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQGi/0RG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jxiRwDtEHtfostNtAjHeLJwo+6m9Al331NNaH6/6mkc=; b=Hyqo7pXQz45l2uIgXmwGRp/9Z7
	CkmZLfCm6gFp87YSfBrZQT/FYgv6AhFaNoNkxyjOnu8RvPawvN4TG1pYKAWuhEguda95Q1zF7Vqtm
	jhLO0NIAiQRLx2+O6jvStCGnv5Wk55ZHO/7FOrunW0ebIg5iFC/nHZ6neP7HqqW/CoowOGeIxt+KQ
	3opoRcNssFmjT2aIeWTXzc1P6ubh6JWbGKP9o6fRjEEUiqm2tsLYaI/4f2pRLp8Sh6QzfUyTHe7lP
	w5KQeANI4wI793aFWf9NFv8NoxooMQqgbFwbEesbIlFB0jG6V5setnu95Rge6uBle6aCmyygSD9mF
	yxkOak3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyS0-00000000WZq-3Y20;
	Fri, 11 Dec 2026 11:06:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyRx-00000000WZK-3XHX
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 11:06:07 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppG7904673
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 11:06:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=; b=CZPVUaq4Z8ll13yW
	A9hSEx3NZ27194AokziP4viNM2ACZGPfBpXXnZ0peY8oRu1PhJmRjdXmWFALCy5s
	w69TEJn2sS4OZkctpEkXLMXv8FN5jEenvaRviiP3iGqhoT7HOFVp07fPx0C8ykZc
	wCw6Yszs+r8Zgkt79i624IfBA6fNHDnRjhyYK+PgHd6KORuUmYndhzS8SoCRX0uW
	WnAWkb9KGgYJejt14HHBv3mp3DKjbLDH509E7T7NzggsB+vQWa9Ne6WTruZhboo9
	Iw4M112Kdp8TzrGkDpNwPpTKxHMGkmtqhHZH4Ui/zstTZdc/RVqw3NB8WyFSNBHd
	rpBRsA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa57y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 11:06:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so11654241.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987164; x=1797591964; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
        b=LQGi/0RGDQQMgAU4yz4Y0jeohgPOs9Bu/uTRTLHBfBQG9il3ybUGWzyYGgKK2jT3s9
         Ik7hdITGnFJgJlMsXq2JlGy02Ztfi0MUdbUD4JxoBGT52ZYQgYtWTxZqnxILqgtUPVlF
         rlIE7kYarU6jrRhj4yp5xTGbtE5a1V/X3gjJZ5BOrimGMw9VblObSa+RGu6yZ1XE9sce
         Fd7nMRQg/0SymPh9nyZ86RfxukRotPGM13lb4einyhfWUa0sDl5dpPtDj3Lvg63R3ihk
         3SEAeg7gBw+tKCud31bsZWNW03P46Khm5mgy+c2Sng1GrhB10pMwUVxN4NpXL5WAZvEY
         8qiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987164; x=1797591964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
        b=L2K8yda0PzAOz7WuBAHvNzHnacnGtk1JKLUTNjKzfleibtWjuZ0lN2RQRTGNFM+n93
         ao8kTc0WRLXDrsm3mTfdb5hFsRG+8j8hXEUmbzp54tWFYmULE7x0ehvxkWF9uHMg0LB/
         vxRFOiliGVe3dgkME1m11IcC9DdABzHEDumN4v1hSiUsAWScmSEBv1PgI4JuFU4qKjcy
         ME0ZyegXf0b6fWBYA1vabOjn3MgJfJsLuaKjzIaA+Tdx/GTwVJ6RIv+fmCTyv1jcvy+g
         OV+D127ZSIbQC3/nb+nav2lHrzDYWTgIJz6CgZGKsv+v97k29v6g9Aw8dOAnJTCYze42
         i05Q==
X-Forwarded-Encrypted: i=1; AL+hErFdYmJGa/Z9eMkw/KLh+N4/hIzIoEvh5m2xyNEMIUgUyK9uOBgBfdj7wnyL7gD52SyNs9WbYdQEQmw=@lists.infradead.org
X-Gm-Message-State: AB4q+uGuVCO3UXdyqeGPeY/eYykYaylRmlpRu7f5sG8T755gcNuqp/DA
	o1zEqqyJAs0bl1uBd/bt954Lq6o73+l61oGCCp33bjTVOQrsPK3/NN2QCm8IfNB2mybA+74nlpI
	51gSc3Q7kExV7yIzXjKzsF6an/F9IIRIRhlbhh05RfRpEzuHh9fI6NcYIyoLH0oDIl7c6
X-Gm-Gg: AZFdTZd5EQnvblhT6YGk8RHM1qQc6r8pTwpUbcuQZe/H44VODjDPtEuV/w3SfCtT8rB
	Fyrv/Nggqh2lfGdwvxOKSWIUvOxws1LX6djbYJk8Vv7peChXeL+f7AsQVvL8Cg2v0aO9VBRmSCp
	ZnLhH//s9CG2qQBv1AZuob+Seeo5Ru7ZIdU7LL2m9wsvjfAcCNRHELE6m43d31Oa+FK5wJwvfup
	9VbKyleRor8DwB3HTreWaA/jC+s+2kEX0WDSjXzP/cj+yo5F9C9jBz4K0h2slTpHLU3ELMPJG7b
	SrX2zHm4GTkDXBPlzZcsimBcpvcpt0CEZ9aHdKA5Mmt6F/gUzjIPyNU2OSDJQ3YM0L0bbeA2Nh0
	lHOMIZD74Wb5VeYM29hr4GjiwTHFm8owQvGI7ul0DHxBcSY0AVQnyCE2Rb33CyBdDhIkKzKs=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr1586359e0c.5.1796987163963;
        Fri, 11 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr1586310e0c.5.1796987163429;
        Fri, 11 Dec 2026 03:06:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm68878066b.72.2026.12.11.03.05.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:06:02 -0800 (PST)
Message-ID: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:05:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX3LNlXZM5w2Z7
 dwxYq6P7YoJGpO0WaJLlP8ciOQnm9MO2gQkcZ2Ktd9GEWiSzOgSEYbjusG3LXjJ4m6d98VtyQvB
 nUdVwQ2TgRqzVyzoQ63VfiV5t+yQ3wo=
X-Proofpoint-GUID: k9Kfq6yW-Ge7wOYNo2ZXbkYXq9qiX_gI
X-Proofpoint-ORIG-GUID: k9Kfq6yW-Ge7wOYNo2ZXbkYXq9qiX_gI
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd91c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ReDZFTIDzEE4zWO0opkA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX3j0VjpRFurp0
 m4H3Bpk7KgEyYXgWnNPeBIg4sYK1FHQewxL9FwWZ50Kzh784iSMxfss6gHAI0iBjQg0TjcYgqeS
 OnpVsMkpc8r2m0FOZrHXf3pHgMiTzdNyhoovfvxOC4CYlxsxLcZwBnypu99YFkIgIDrF/Ym8FOg
 T7jX5RMSnjidqHNUNEjybERoRhhJRtSn0/lqhF6o93bQ63vPFCLQqqNEH8euXelB7m77cZFvBmk
 LFsfigTMB+YmMYkKcjtqY2dzRzrMyr5v4gpLs8PdPmi/88mifg8GZZOyi0IpUz3rTFr/E5s+y/N
 vQ2m6YD/Ipkrx9UIzUagI5uKUj8ckhCEak3gs2MEiKtBMm0ISVB1M0TQHZvBBzmQmslJwnQOI8y
 Lo9mELnGX/8NEYy/n2+L4XCpS5rqO10AaLjLoM8Gba6rZNvMYTEAIOZo1TQ7iIhi37blIFapz7S
 TJIfspkVH7X/fql0Yug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030606_441499_9E248B73 
X-CRM114-Status: GOOD (  15.63  )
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

On 12/11/26 11:53 AM, Nabige Aala wrote:
> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
> MDSS revisions used by Nord.
> 
> This adds:
> - INTF_9 and INTF_10 to enum dpu_intf
> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
> 
> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
> which matches how MDP_INTFn_INTR(intf) derives the index.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> index 5b7cd5241f45..c9c297ca080c 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {

But DPU7.0/SM8350 only goes up to INTF5..

DPU8-12 go up to INTF8

Only MDSS13 gets INTF9/10

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
