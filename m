Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB9A606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R85YyBct;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R7/FLzLQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RX9TFpQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aKXjx11f2DK61+r5E4y+gW5uBBO30q0RUBTe5NiDgmk=; b=R85YyBctRs7AfcG0oUfk9/qOms
	+bd1IIxrC/Esi/pI7AzFF83zenxVlKhSLdCf3ax6qXvcj6VLJjt/L7YRAAsbvWO9kSt6CJFuFHgEC
	8pSJQOt+cryCSGQTdWAnY0s2BukuBhqxXB4TIxdHQFpaCLKAbgDcyWZnJI5zS8k2Ie6RgLnAKWcg4
	BUzRwkwXSjAvndQLr5vA2A3CVeCG3FwlejXwGZQknwtsL8tqmXmNIwWekL6H+z5i/W5v+L0K4pk9v
	p0FPnTmeA5jxGoJ8NsOvVtE7sUYH7K5dD0AZ4AmPVkJd/bnFhm8xd4YWKplB94wFxK0zH06cV05yn
	oi8IrRBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHe-0000000D8om-1bCI;
	Wed, 16 Dec 2026 09:26:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlHb-0000000D8nw-3Bwy
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:26:48 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BIqw3828045
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=; b=R7/FLzLQaUtmoIKT
	KZ4pExX5j89hoyVo9tjoDvrWWVug/gWDvqnbW8AY3PH2kx75NZwMQbaqOnexnVdS
	rdRdMy1FIxSsJq+RN0AfudWzBO9e7SDkgWG8e99/dr5XiHS9fRNyXF/XSMw0z01Y
	rrh9SkKx2fQEJh8xJ3DjqZt+VA+RRiR7r5DecxGksbzFE/Bi0wfG+4v0n4K+f+/K
	gHgZoWspzWAk3dpdG8O1vSO/xZEk+PciK05EcbIbGiR7RRCk8wA2Fcn4tl0upNHk
	jWL4txLAyvERS3KkbjEIHtFFZfgwDSEtgiWEb1XbgWj1/iN2PhCDrOKHwRGreyxW
	I9r7MQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f34qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:26:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso33084685a.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413206; x=1798018006; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
        b=RX9TFpQ154bczG410TCYPocKjlQ8HnQ00JtNp0gOg0cAeItojRv0SlH90kpVaTutts
         s6GmS/U5R6rowdIE2KM3xFRzA5nTT4/U0dOc68UFj3jPqLM86PhHsUHIFzI68XMO3g+a
         4P0r6lmHUfh47sGotu1k1B79AnyLmerYMiqYJ7PQnuxoKn0b95T2vpEHRBm6bM5xFGg3
         JijqkonGgCmHonC0RqMd3T7BWrTAlcdaWbKHboFbJ4bIaaf3hO1hEQBsIO9WLGCbEnWl
         W7MkFiI2DEFSksSmL8vaJF2YXkhL6/7PHmMFvo1cIAoSzRBSTEnZejiJXUN2Xn9sa9+0
         fsQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413206; x=1798018006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
        b=dijpBK3ksWDZvofLgW8bTDTeUlEfFfl3bmM1BPdhOu29/UA63z1ifqmgst/4X5yCUP
         FMNLkw2jBJ2i9ghTDcN4NR1NnwSWU5hh/CV2b0xOuZrlbkuRWpQqF4VFpiLyL1AoxIdx
         5lt/aqQO19qKIn+o6OAyRHlrHE9d74Y5iP9LRa5Ipv7u8kenNS2Uyn7NDAiJdCP+WoFj
         MSnqMXq7dgbtSPmKUJyY+AaLXz9K0twP4/Chlo6SwhlXBgoI4ynhD4jaUKGRfgJ3FVng
         DjVU9Lesbc4NiLW3edYwM629MCNLma3BxhShoy6HtuFo6zouqs/INSX402T+TUWHEYdn
         eRhg==
X-Forwarded-Encrypted: i=1; AL+hErE9c0i7LZiw0/h42k0YYa5OUAaBVP1bp9DVfSTv5mlqfAtI1V/80cv4s10d/Pt3I4Pl1sYhpMDQUGo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEnio5O2LJdbIt9ZaimSTIZRiVSW9mYqVvT6dFOzlde4u3LDvrA
	KE2Jr710YmyTHrKTUmCny4unsKr/0Y2I4S4sFt8kmekHRA9RGnyMyaLWJ0c4u3xaueUKjecoh8N
	wZQOZnVN/Cz+s2UfeAnkscKnBhuA1UiE9uCWmp8siQWCk0zuEXEuOg/Nb+jUtVd/ak9UG
X-Gm-Gg: AZFdTZdT/qceec8/i+mHVoG2fMHI+u/llJ6J75nuOJSQRxzdsZcKv2UzJRO5Zopw3+9
	Qlq2wiLhc8am659xvz1BsPR+ICedRyPZMGI+07fjY0O4eFQJlV5YlrUGdjXZomwtazuI5cFTSaz
	1J/vd9dpotIFKMfazRnP86eSnIrVDBlKpVyWjBfIJsEzhz0JSK5bzEwaeNwUEZZSyPJtVOWYNSq
	gN0LJLED3jY2OoQEOOmlNvnXasO59Kn+6lOXn1o6yYe4FkPNpTMCDcAykHZA2FjQVjwnvncVfNe
	DlovIwv5OPy+b83fLFJsfqHzoAMuwvzUphWc+QXyfS0tCwOJX3gtvOQFx6spJ/tSCypmeJqIYUP
	CZPoenMGmNzexQ8i+yDN8q0ZwXzDLgenkARaH8nxbVql6SaZBc+Hm7wy48nvFpOnlQ4BbhKsXU5
	4Oj/KCEw==
X-Received: by 2002:a05:622a:e45c:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603daa0536mr38275681cf.1.1797413206126;
        Wed, 16 Dec 2026 01:26:46 -0800 (PST)
X-Received: by 2002:a05:622a:e45c:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603daa0536mr38275281cf.1.1797413205562;
        Wed, 16 Dec 2026 01:26:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9986661cbsm422905a12.5.2026.12.16.01.26.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:26:44 -0800 (PST)
Message-ID: <ebccbeef-078f-4d38-a6d9-f960879dc63f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:26:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/18] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
 <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: mei06RmNfVUGpHW70_aQ4vqlOCtaTF2q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX71JEQDy8isiV
 ILyUWUYq3vQTBhdPskBsgf4zr4WZNQ6PjL08ucDvUJH66IbaM8HFvShkg1mKA9TfGNGfemW82sO
 RtLfwN005QEKCIf9B2uo0I79Zk1SfoapJix3q/P6Oknzus61gEycTVg8UH9Fx8jHdgn5N0ZsZsB
 IXiYyY6qxIX+B40J9eFzsoiAITeHtSj7i6W2SG7aQ6UkZXC7pg7bAyGUKdOTPQEhKop0TXgsZKp
 8VXjd6D08hZguaaTE0e+tRR+TCdJQVEX/m9EW+MuyHMf6UHv/SfywHliNbBN029+NjmUjhj2s1E
 TiOOBDN/np3x7wtZbauAtq9b/YbyHDvCVfNX2YRk1yvnRFI7+5ix+hx2SMFgk+/cKuUryannCTJ
 +K5R4dIaZT5vAmreHa/HHkaozV3tqPueHwz/A1YRGsuSm8iSgajWgWwKniRfjt8wl9LrOxKLsKg
 oWcoLDxYJc1kaL3x2Rw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX4u2DxVW6j9iM
 VG4pKrxN4JmxGurkg+47GRSneZE8pPiZN19wIekz+vmJuYlLAKNvbpSHKuSdPgFRCDaois+U9VC
 GNLMTA1CZPgHuQOvkhOdcBVdbJsjGnU=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b225957 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=vH2SS62IRSTP94nrzucA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: mei06RmNfVUGpHW70_aQ4vqlOCtaTF2q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012647_824618_9F8EF190 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The SS PHY nodes set the transmit de-emphasis override using the
> undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
> allow. The driver now parses the documented qcom,tx-deamp-3_5db name.
> 
> Switch to the documented property name.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
