Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDE0606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 11:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AjvRuTAS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmk1a2wI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSsNRJI/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wmmFOzyQMP8ebgtVVg9eyD5TNF/ShKJagkbUF+AFAMc=; b=AjvRuTASJR1EVdtXPY05Yeohg1
	m1ldfm0aH4mVHncCV4j3ZqGJNKkDNWutqXlo9/xoOZe/qcK8WRzr4M3ppc+CDezv+42TRiUMzkYeq
	C332k/Td3Kjwt+ebijbMWB4iXs4TSvuqKFhTDn+Pd6UXJSVEZDFJLC3yls90JZTxk9X2NE4LvfXbE
	3TBXz5qPT+j8AU3GjRQADuGMJplJY+wZus7A3A0XlUn5rAoAVttDfMzHzZWsw+XN8TlF/RQsE/OrI
	E0Kxu88fLjver/PPi2riCDdJJuEHKcvLZDO41VZAMMZW7xIi2bVPNvQrlYCTHjgV+0h2h003OBoCs
	Qz0ZEm2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQKO-0000000AHxQ-04wK;
	Tue, 15 Dec 2026 11:04:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQKL-0000000AHwz-14Fn
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 11:04:14 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cmcM3917501
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 11:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=; b=lmk1a2wIpgUzBO8T
	PD9N8uJbo7T0JYU4ZhwwGP3JpGQ9/hVfpPCKBnWgjjMWblbPOMBAh7L7mM8900Qd
	VL4sJmjt0CYRKznwrqxdWfPtyT3YNNYWdp63PrteysN5g5quccxwI254YvvPaD+h
	aZ5lPc5XwqeeoQt7D+eCHxQTuUtK5RloRR8w5rGwKUkBy5E0NbYzGNoYWDokSWop
	n2tH9SJ9sfhigg4Fc3MxIZmdwpz3BccmA6apmYz30LTU3lhyFFmClFeOszvCW+Rc
	ebWDu22BycFPiR7KgLgtP6KgQSo8fVYc1WFUqCX+FoGPFLccb4C8s98X5/qXxRi5
	RQkLrA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrye5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 11:04:12 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9906ce36960so10425241.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 03:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332651; x=1797937451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
        b=TSsNRJI/VEbISa0YKsp6pnsY5jpcJmaK5ibC4iDXEQaIu6r4kxg8lwmTDZc5RdJ6TV
         AbLPPeie5/B+JB8os999JfQafMtGPp+W0UqU4NsnRi4Tc8FJ6uQh0sFz3W80iqUtYCAW
         47Pna/WmDOj8AL5X2YP81ZhkTvlPtH019hp4/P77iyYpPrUuyQOo+JATdNZ5i2ER/YyT
         Ajyukafg+359hadNfD51wwXR0IYG7AN5A704X4T6idLvD2/PPPmAoahrjEGB0lwcch7e
         wYewIe64TYMoyQEaNB0Rz/YDFbHLqjTfr/o7p6dQqPTzRBcDtgKV/QUN1hI1eqOLpY85
         FgoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332651; x=1797937451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
        b=pUDq37vVIr0jMfj4dXlgpDcUq1K74W/IXAboyFil19XTajQVJIO94YrRR3Eb4lL87P
         QthT3Cge902p3jqH72uFB5qZlXzRGSYCGB0LA8+TJxgmqGhSeUHXMfidMQGy2VEJoC+F
         wAAWHvbySBuJeOfc5LVWNJI9vHd2ijKiVwzNJf4zysnRR8oE146u0mGo1eUlnOWYcFBT
         tDkBVH/b2G/dJp7c05/e+r4mVWFhR2ndoPJHYm6yKdr+xQNKnINPdLEZsLmWhKNg0yq4
         TOsKhHHnJStFUwSw45R5DNT/I3D2nAv80zK/d4CzNZhfZBN5z0I3rtdpVuP9Ao09vG7M
         iwVQ==
X-Forwarded-Encrypted: i=1; AL+hErGb43unqAQtmuzdhgiRJLGjKOlwgvTwDSkpJA9maOu1EwvMKctF5w7BTlKQYNXkJL+ulGZeOe5/nsk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEUUc5uUNPnecovuhhgA9oinANaWE95cPLKiNzrxPMzLPnc12ul
	gHh1K1/lbXisnkKwoCJEKUJ56PUaeBO/x7WZhYr7DI0QPQW+/wc/4yZaBZObOitO01SNV7t944l
	q/I2b/bjPr4X/52EvTA3D9+cHrOIDSTaQ0LUmBSBD+gTlgbK39v2jNlgOlGcmP5wgk22e
X-Gm-Gg: AZFdTZd+Q7vi07jcawm4nF2ncZqpBi4QlzPYfVlul9vsUmlC9tZmmbEMkhyaepHKKqe
	kCsqVp+SwnEZhcQYOm0FYJJ4dVeK2RkAv4Jt0oePXJ4uU3cyyUP94IoWAXe1PWr3I67vSXtqmCO
	uY0WEWOiXUinNqqSINQkac6NQyA4gvYxQgXCw83TX9AmoEmDoWh/JBWKTSiPcLfbT8AP3xEDIVB
	YpA1uskmrvGgSoI3qkqpcFw4d/+y1hweT3DwBJejapKMgVW62QVQqpiVjIYESHB1n3VtOXmuZLU
	e9YTaOo7GQKtYd49Bs9jn+RfWJ7ZNzzoLN/0hg+NRQQob02E4jGohCc/at7ndslCkjcgRMTK7PS
	B1NzzMnSFWrXuKQbJCAw9uzw2XqHBGcRnUaAiJ+N9T+HRJaoyB1YQ8OEORaW6OIrjSC4kat0=
X-Received: by 2002:a05:6123:420c:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f1a16ca120mr407821e0c.1.1797332651449;
        Tue, 15 Dec 2026 03:04:11 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f1a16ca120mr407775e0c.1.1797332650837;
        Tue, 15 Dec 2026 03:04:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f908bsm46036766b.27.2026.12.15.03.04.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:04:09 -0800 (PST)
Message-ID: <70014353-5030-42a1-8bbf-413f6223d46a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:04:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] phy: qcom: qmp-combo: Add Milos support
To: Xilin Wu <sophon@radxa.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>,
        dragon@radxa.com
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
X-Proofpoint-GUID: QBgWU2i-pg4ZEBu7YES7U-ciiLlqth82
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX0TDyCsnGYD20
 zLvDbPGIbwJx4V9n120wWqBzBoYHwab/3NairRjuP99TA/VmWC58HZJBApcl0PWOGij+dZlyH7e
 bQ5eKTv+PCaesBAq+ure+9eDOwtVxQc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211eac cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=IXU4I9wpi6FiVqUT07UA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX8Nf30BaimZCu
 K1gTTBqM4wHGhG2B9kYRf3JRgpywbBnNFsH3segNI0TmjdgPjf0FfxeGvl8KhALUOA8de4zwznn
 9xOB2uSUYybDoQZRCXISLzsj+mxZYJxRE+mAF74aWTkuycNZYPygBs2blYyGHPI34eJtvkRCp/g
 upMRS2PV5yAgGn8aqZfXtg1o0n6x/sspARqdwmluXb7ynk0SpxLmngcjKAJ0pCJFmLV95KbjWBe
 sywWfqypk3HNu1hE9LzrXbHFbTqoEEQw3vEZpvUO6n0nSNDK+Mz/cfJRyTkIFjcOWRRSB/5wl4P
 LBtEe+AcIRQwuek6pAudmJR4W9OPA6agE5dkaQNAu8aCj6qOyWZmlJqq36mvhmBQKO8U8Vfiqmw
 PZ9C+zylCZniYojJijYPV0x6FB4ufK0KEhfUlQ5utvpF1yUeoyCYi1kZA6ywy2SV2+rYDxLVwyq
 aG3WSaxEq/8obSznmDQ==
X-Proofpoint-ORIG-GUID: QBgWU2i-pg4ZEBu7YES7U-ciiLlqth82
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_030413_804715_BE5D4DAA 
X-CRM114-Status: GOOD (  12.70  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:59 AM, Xilin Wu wrote:
> Qualcomm Milos has a 4nm QMP USB3/DP combo PHY with a 19.2 MHz reference
> clock, using the V6 register layout and resource offsets.
> 
> Its USB3 initialization sequence is a combination of existing tables:
> the SAR2130P SerDes, the SM8475 RX and the SM8550 TX, PCS and PCS_USB
> tables. This only differs from SM8475 in also programming
> POWER_STATE_CONFIG1 from the SM8550 PCS_USB table, so add a separate
> configuration for it.
> 
> The DisplayPort side uses the v6 v1 PLL tables together with the same
> voltage swing and pre-emphasis settings as SM8550.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
