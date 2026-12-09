Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F6B606A32F
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 12:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dtLNtkuW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cC4FAKKH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MD1FgeQ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+MTd/oByDbDPI93fK22dmkqDM1Zr9cNYo+jKCVUSeFs=; b=dtLNtkuW1pHMeF/2X8ZQdq1IOn
	g2ZJojwe1qGKGUXSJ4REpSBrT+FuaU7i7Us77Os5pwPfu4u6i997DUXAm7kwOTrGIWzn2MN5IKB1D
	HIbBpLZW4bwbtO2E5V91fRH3WpYi8TzuPk9l1KXQVOoDCP2nUusHOhIYnaVINiL1cQsGS+JHEw2Ml
	bwuQl0hhLLbpEYgpzcdrQa5JYkNJS1jo/1E3NsL3pQqzBb8UDbHY/ZrlvYVTNNjGOjA3KYBVirUOO
	H1DWrvGTSOCga6nk1vuKeWxym4sG6KWiVjcXdT87syRVeHRiH2eLducK8pUQmHP96jFaaRu6pLv15
	jIl/OZ0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH34-0000000C27L-06hF;
	Wed, 09 Dec 2026 12:45:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH31-0000000C26x-227I
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 12:45:28 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASZp71407364
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 12:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=; b=cC4FAKKH68uogC+f
	pwH3garGWIRWkonJoxWp7ZL/w8wWLMoQZEIEublmujkeJ12xxh1uAXBat3VAolof
	AYJGwvUeb3iX5nJ481K1i+hJaINwl+oqfC/E+XtKgJAkBLt5TiEfBllw9PMkLUQY
	AITQ/mkUJjm7ZhRzPpi7etxkggVhUuR0UguL+78ZkcXFqyJvBi3asEnF8wUQ6NmD
	W61fY+5aKBXV9zd+QPkNlHXuJk3/9wkT1qZROhRUFTKaeQ72JSesYKt6LQqBiE3h
	ej4AxdakWarfN8ZOJ6OFKdxbqtnqOTpRk54soN1ex/JlrMDYFdWc0c4zVOlL0YRw
	8tDjAg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresbers-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 12:45:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so1537211cf.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 04:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820326; x=1797425126; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=;
        b=MD1FgeQ7GZSqmZYslWAQliGQBQi1h4jYjX9U/EcOP2Mt/F3CfJyb9CKaOnNKUQCzmb
         VyZTE0nzAnIvqLs9WxYX4JaLmXyZP2Qb9KJgz7dDYK3I68eCLKGPvKC0HYpHdiqxjklg
         9NSXyb/TCOImtwxXCFVjVtwBEs3OMScrZ1Pp4yUJHTOlQzOTNjQy/dLtHOUi1PtggDMN
         SD6WtU1wbKcLEcaaKWSQjeDYTd2epLAH9ggRtonGDPkVX/w7b8ifrkmrRPaGvM8NrkD6
         Ka9c7/KP+mkcI6QC+/7HqrfemKjtOQW+zWzBYhOXsALeMDZv5gnfA4qun/ubL6Il3zXd
         8K0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820326; x=1797425126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=;
        b=Q3XiXwGmQ+e18qo5+bhjeuJy/Jbj5kiWuDIhCy3R4BV5ehGcUFN5gD1h9pNAz9LR2R
         7mNfWcuS9fkwa0OHdLq2/IpHffMWrwWJCTDrJ+f1Bwx9F39SC7hng/fBtJJ9iN1Gg8Lf
         uLHcpVIvTfh51boMN3C8fwTjCdQxYsn2T3ur1OQ05cwA3gg/uqAH5ES5gvdbQRbzuZ2J
         Ilsau6Bx+gKlCmvMioF8zP907yJKdppg0yXQkt44e6Iz595uPegrXVSi1fh1ku2t08NI
         r1xnh6USXCqJKvu41F8lz+PqEEg2VNonPZqR55infbzDpsj1m/mt0EmVaP9R3g+Uf9fb
         mamw==
X-Forwarded-Encrypted: i=1; AL+hErFlNcOlKL3uBTN3ODxYtnEeOktfJXeYyIMx5hSl1A/RTtRBt3rsBAZYUglc3Yl/azy5L3QjEZmBaY4=@lists.infradead.org
X-Gm-Message-State: APuU4Z/VYrbyeCMouDH64U7Ut0N8yvDFTywCRPDC7e96oE0gwjIKQOPg
	YYC++4vkK+9TfePlYGLU6VEnPdONa6MpFm07knkWv9bthoOaCBIDIP/mI/EhPRUfRmOcNE05Z9h
	ZMaptiEOwH5ZeXbIMDPztqQO5csi3tAq95QQowM/5kt779qd3aQg/JCQQIbEghhKwwolp
X-Gm-Gg: AZFdTZclocjAGFrMlFRtP64m3V1lOHjr8Qx83C+5vnFfM2tSEegxBgJ84ugpdNQyY+I
	54nZTtjG7X8RXTxud7Z2sxx2CFMr+aoH2a8lpOehNMt78OjbisYOwhlhD06EjnfcsCHIoOI+Hro
	BAMkT3QD1C0JZPWFNOZZlFzV8ID8v/F1d7cohDWn/xlRrLUMQvjAD1dKuxRt+SZov7pX5ztdqZt
	Ybkukh5kl969dwnv43Fak6wVmECKB8MlUMN7kU5rtff0nk/g7l81MNjhN/WwF6I87G6Z/8mWwmm
	bvUbrNTrDQIhRKXEnk9sOzVyWaRcUXL7KRBYs2le/SWpLLNXR+u43L5zYPdWFt9JaOoN3yxbEtg
	zjBC8d7G2l3YdDiUzUR64VHhC+uHODmA7qzziswyPqJJ0rib9GXZWesXIwVXSUrqGu9LgYQ==
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr14792931cf.5.1796820325723;
        Wed, 09 Dec 2026 04:45:25 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr14792031cf.5.1796820324972;
        Wed, 09 Dec 2026 04:45:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm76788166b.29.2026.12.09.04.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:45:24 -0800 (PST)
Message-ID: <5e8179fd-1e03-4194-965c-4de60de06cac@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 13:45:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] phy: qcom: edp: update v8 power-on programming
 sequence
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
 <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX3w1IN4KeGTiv
 vrhOxBGwegOdylqNNvj1wmbozBAQEcolZUkdzQgdkyzVJT05TyE4h43ITWlcURc9BS3XOg4rwCK
 rkhQL6vOpRiSwqXOzVJdmmgN5BRbnK8=
X-Proofpoint-ORIG-GUID: cax27U5PuF48xv8yPGSTipAjU2tFMr7H
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b194d66 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ult-92pueTGnnnJdnFcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXzGz9aQJPKVRs
 lOZI4FZIzy7W1E82y4P9iF16sRTJ4HX09qR956mzo4xmlP09ocyMsNA+2mgWLtQV5RZlIgNeya0
 5J81w+gBDcLNiVbs2Vx0gFVL+RSRSlejswocw1XICL0shQQ2xdghGO8v4zXPAMe+688zdmzv90u
 v5WKilcMh+fHKjxGVAusNDEBzvPEquIClBSUFo3QkofxPFJWRUyOcEBwochoNoVsW3GT0NHkcVP
 wwyV4x/UmwrnTq7wXFA3Gb9JhebNOAYOHJap/hVTfEO/5UP+BvfpHmYMlq9gJiuEMtgMfy4fNJe
 IU9X4nJbKFXOB/8d0FMgDMK+57w08B7BhPArdA6KqzO7jCKImMZE9ZKbzBI88vbKcPuKWGCv9B9
 BFeJQlYGU36KUzOTKs87xRsXf1xXjlS4NQ79YEJi2TwyrmI49hPwsaFFRNLgAxvWWUkyHmm5EeT
 CWJYS5u6BGfqF1OK/4A==
X-Proofpoint-GUID: cax27U5PuF48xv8yPGSTipAjU2tFMr7H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_044527_549075_ACFCE28F 
X-CRM114-Status: UNSURE (   8.88  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 8:57 PM, Bjorn Andersson wrote:
> While the introduction of the v8 programming sequence brought functional
> eDP support for the 4-lane 8.1Gbps case, it doesn't entirely match the
> documented sequences from the programming guide. Further 5.4Gbps,
> 2.7Gbps and 1.62Gbps, and 2-lane support are both incorrect and
> non-functional.

This driver could use some further eye-time, but it's also required
to work, so..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Glymur ASUS Zenbook A16

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
