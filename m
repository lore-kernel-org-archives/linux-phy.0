Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7B4606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rmEQ0PFE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BA7Xs6T3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kt3HSG4w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9O4FYG0BgzjM8gw7WrX01tthPv5fXWldY+wgtWV6zOA=; b=rmEQ0PFEPA5WFkPzQqjVWNdiQA
	73SHt1ZVjqBKvdAY7/JOYuFTIDI4xR2S9G4jSUwxC5s/9Z1SfTI9GX9TwikgO+q7OYxdpEXigXV0f
	Z/0+4g5rpi2xx+KCZrtRklVnJvihQ7BDop9M91iU+y7f7amYe82hABSEQUub1r+Wzzv8+k1yL1V3B
	sZaJcSKybfi6H7Q8j6F5oUiOYAhsJV7+M42qtg6ds7iWM/+4/ihk0RfB6nvUh9+O+S2lYT7+a0Xsr
	7ixOlAYmbw0Md5T0OXKe3hJayHndpKsbMo0Wdrd7ncQIE6XsNakd0g1M1hhjs/PvIKouZBSdH1nd5
	6ePMbiGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlTK-0000000DAuA-3Wwe;
	Wed, 16 Dec 2026 09:38:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlTI-0000000DAtR-0aUG
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:38:53 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7Jv3805194
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=; b=BA7Xs6T3UddVE/uh
	YGcwNt6t1splsfCQi1hwwCRzM2yDArGXbgBrSwpMQ7U7zUattLT2Lr3SGaSvKo0w
	QK8ztm7A70UPQFCqXcmwuemOZocpSxAbD6owL0ak/efdbppX4Y/RmVLZDZkOE4+0
	J8v1rFo3nYaVChUEQzZOId4OqIXZxB9WM8oJFH9EXqaCmQe5JI1/yNtNCfNLPB/H
	Jbx+QFl6FJcZlLpyjIC9uHJBa/7pU8XR54ta7yjo5Y87KTrXGv0KKrPUJy/KrXhM
	SOl/vfO054YgoXPMLCVNkd0888OJ6cpa0hs9SD7lfL+4x4ethO37vu+ceb5J/rzW
	eddh2w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1uty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:38:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2317001cf.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413930; x=1798018730; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
        b=Kt3HSG4w4b07dFiyRSlOAULlL42grLrekt6sXMoihVSa4dCz2LZUYp5uAFS/I7pcJA
         HjuamEx09fO/CHDFzBffm9hDd6xPhq2SB8yM9mQZ1IbFJfO1EtajoVYopPcWsMNc4XfV
         lE+Npwlw9nf/SAei+nd/tdIN7rFFgmTqNWgXZySDeBkxFSXkXJx1MFyPfw5YOJQrxhMD
         zIGafMcaO7sJIw28Hhs5YGBrPR7dKwLJ2sZSI0Jt8eqZf4F7Vw31DjGkEpACoa7IvK3g
         4cVlVlDaoDni4pcUvR7O3hqkHeTAyouZNj+jL9PQDnH6Dmwqf5gpHgfJTs1KCgxZusFp
         DYhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413930; x=1798018730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
        b=RKb5DzBceEJe8dJ25w53t3782K2AwbOWOZxzJNAH5Ifycwa7uU6j4LGepHK6F2YGyF
         V4PyHb4K1RPTgB3uA3vzo81h5Vj6jDDVuQwppv4TVdYb9HXMzsssHkHlJxu4dXIw1xyI
         lfepmvzrAmDuCrwlJ8ON65kXi2lP3lJmk80PrRNQiZe5CX2eo7QX20QHneoA+hLyYoUV
         YtBkX0A95S4n5SWQSGYrbO0AwMY0Vo164JzzvIBNDdvCGrk2KP2651PjpSUVYPDVEKyH
         6I4LbhKnmwCSBLy0eX4cxLAepTj/QUaSaViNRTpYM3BJkKiEP4jejsR5yHaSPnVvnTU6
         D32A==
X-Forwarded-Encrypted: i=1; AL+hErGM9YOThOwnqBaErKLE/eAdWXr04LhMkWTMvG9BuUe0AcuzWUiC11bgJOsk8LOtXAEHodejLZxwBaI=@lists.infradead.org
X-Gm-Message-State: AB4q+uExwDPPv1HETxi1NsdesTIDQDRoMr88qexZq2wAqgSbN5YMINxE
	xGfEspXfAoL4QhCVSTLgGZBQRhDgP3TMQlbzK4U+4Smy6SDhZtrc8j4FTuYJk0SggQ/3kHWd1dL
	2If7iNnZpKmw5OHlu+aHCrJCJsuVzvtLGhiq0yPDD1a5G4iWZz2vbcm02Nw4ffi8VsZZ6
X-Gm-Gg: AZFdTZcB/dnJORIhPN2bqun03aih1GkXtKRqPyrd+oTmF4Ou5UAXVPFTDaIgL1wLcBl
	+k75n79Cay1HEdZZdUSuuTV0DTKYJRtCUux4ZueJ7kNLudEG+ASs9sygb2C61Unzkm3W806SjT+
	4pn/NIGvDH8Gs2Z/Nq4d1Wnvpyb6Ps7jsAavXsmorkQ7kDK23XJlKiKsoa1R/BwhLPDQ/e8AvJx
	aNIKhRl4IxH0n+6v1/cM5Z57R1M7Vt2Oft88b54cd8WrOQ4GWJoi4VUjPmMXo7MW8Pes+NqCH4U
	/Hf8GSKEcMkQsOOR+IXU+rd655Wr0OoFa7Pq076sm5EDYGdVEporAnBn4TzlfOZ5jWUsHkQ3qpI
	h9ShJd5THI/04pQco4BwndEA6JHgvFiqqQELMXnx6CMpYMHsvu9P6hzK+SAsC9nGcBZwJBAQnQ3
	esFwEdpA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr41121391cf.0.1797413930361;
        Wed, 16 Dec 2026 01:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr41121141cf.0.1797413929888;
        Wed, 16 Dec 2026 01:38:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm61356366b.55.2026.12.16.01.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:38:49 -0800 (PST)
Message-ID: <ca701b98-be23-40fe-a9ae-0c99bf927561@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:38:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 13/18] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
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
 <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225c2b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=1gjhk-CyetM8BLKiU90A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: VU8zf6ilCOAKpllx0mE630ATWM3WGl_T
X-Proofpoint-GUID: VU8zf6ilCOAKpllx0mE630ATWM3WGl_T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXySWv3CT1jQEB
 AsnEsditq+cOlc0B1w6t+Sr4Q8VIId8B5VwYuLsq8/zFDAGF7Tz0nYn9i6eNLriknCOmvZxw6MU
 PQ5EVkMUqc1XvORPulGHYUCBoBAJfzY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX30XEV+F5bwMa
 5B77P8EwRqLjaE1HcQsjoAys5oi0Z6OkuaKhMX98lGIh/yxhwvij98/+tb0KEpN5aek40xGQaZr
 T1g7PezQqt13doTIPmHg2AaCRCyoTmzSl4l90Cy0/mJKSx0nDoKEsFI0A9Q38x3STIhBiG+ml1f
 kWlB1dA5MFi9SWwW4w8lWk2SdKa7W+5WvXK1m/W7REKU3bI2jq8/WZqgvwxYUW8hXvYKLbptS7f
 TU3Zl4P81Q1zJd2jlbTbf/mDNvvScMP36aEZBOVCW7L/4eMgtomv21tyrUjTj0rMKe+zOwuAdiu
 imrjqSmXwTRj9wTtqMekh/erKsdF1EGgWGf/HWbIozJ+yBK82A9x70jzySAs8rfJJBk32NBFZQe
 cIOzIHK6/1XIn1LSQm9AvOhaY6hKcpfZTCibH2fzyKR6Poyoys9ny4A/DZPn8PM7fW+Mg++imh3
 d3vWiQKx7Fmqfjq8BQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013852_296848_9973F1EA 
X-CRM114-Status: GOOD (  11.21  )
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
> The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
> controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
> the IPQ806x variants, so on MSM8974 the controller runs on whatever
> PHY state the bootloader left behind.
> 
> Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
> following the vendor kernel. Unlike the IPQ806x one, it must not
> overwrite the whole PHY_CTRL register, as the power-on values of the
> reference frequency selection straps have to be preserved. Only enable
> the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
> valid towards the link and disable retention, then program the
> SoC-specific PHY tuning parameters.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
