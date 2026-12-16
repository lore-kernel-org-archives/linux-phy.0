Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E237F606A321
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUv6JgAH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fGLG0N/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Inl6wMWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t3Snv/+rVCJH94cOrUC7FgVHN/Exw5ZBD0GN90yLilY=; b=oUv6JgAHz4cK/E1y/vUcF0LDcN
	8E05MH3ygATUzkBfzL0hl0Pbajy5e+wnhgEfiOLuN6luw2Lw+nazjQW7pmBKBsTow8ZaotY4t9ngC
	A9tILzQY8g0hIpkiNCT4XafXNuGW8GRs2wAreiTf15WQblVwqiDtqiqocuCWcVXyobCxRG/Aq7PQo
	7SuVjhWuCbUX826+2PKhsSP2FPGGL+ogjyCNvYnXXV6QQLQbB5iAVqp9sTjsNhPHiKuGS6EpuSj/b
	Uj96S9tTph0GL0VTLnefFCLeG8N36ec4DofQtjOueyvu6gF/V5IaY4zDOjrBuiSWXIJab8KwNvodM
	DqV+cFVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlcv-0000000DC2T-21sJ;
	Wed, 16 Dec 2026 09:48:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlct-0000000DC1u-2OrW
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:48:48 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLlS3034853
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=; b=fGLG0N/71hA+zVcH
	I8mzo0T0DAiOV6LFLE0Q64LDlH/wuBeqgYxBu5LPtXkbD2BtDdh7j0EYQFb5Z2Yq
	ywCeP1vRa/GcsGgrYgmCvOq2pzNzvHxUDHDLb/RWd/ra7Oin3vO6k8UNuDpOjaL/
	plBFjR1tUu1gxAWXQSTkr4PX92QsZJ3c42k4/FsngnaU6YZRMjW6x3tn4PbIugcT
	wv20EBEFKbJ0oSSNX7yDidoKAQmsKk74fWbD7s3R8z+C/5gQ1+G/syXTwvQno/3k
	QXQsgVvfeVukIOYzsicSTJ2jlnTroFRlaEwIM5BgljmhRsypgm40x6DsrKu2Q0tT
	ePNMQg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t78u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:48:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7401e7a7so35559585a.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414525; x=1798019325; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
        b=Inl6wMWyanIupDVCr1T6TW1011b8C/ZqcYD2KeMizUtMsswi3LOPS+1Ykg0AhtA6AC
         kWgZtgi6h7LNYJphUbP7yU6avDe+/HGBWzqiBN806O2u+NEnyha3r6vJwvOdHadUKAyF
         wrX9pQCRRm0drZkA0S3nmrG1PNbmYVVo+Ku7UiFSgBntWVja9Y8kx3XvBGSRwv18RW+W
         /9w99AhjBd2PKuzZ6RgS5+9dQVZPDPjalizO34/NZuedgIhoGcQt0FtOiP2ksqwTu9mD
         5klY1MLySWNtHYHe8fJ7zGnIiW5ZMSi/gpWW4SdFubitHiPkOSxluJroYKuQs/iSrv0E
         KliQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414525; x=1798019325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xihxG4TGkF2aGLZiyHboWHVqqwHQqq5DkQU5IBghvmY=;
        b=yVwn2jMEIulJOLyRATVQpwXfuQf4J9tEewwobewjX63mB2QRcdKDf7PSNVfMQwVeKk
         BMxhcmqc1ZO8Z5GQ+eFtE0g4zfqyRBmnpPkpHZ23H6oD0sDu4EUD773yyHbWxdjSlWwu
         i04mXGFEE0PvCjivuCwDyMVZzj5f30X6lN+DHR0GsLMe3izhHaad0cbmfR+qjNrsjDBl
         2hbBpMiAnLl+AG/Ozl3WU7RcAhM0EPz24TpwX+vA+BFJ5NkHbX/mbfq/on4YeDpeQuGZ
         2L2jMJ3xKtZDSZoGwo7Hlm+xpBjlRsRgpAb+SNN279zkL2JsK9oGdnHJN9hP75jAJ2ue
         BMTA==
X-Forwarded-Encrypted: i=1; AL+hErGWeL4Dd/yjcN9doZ5ekhUVIexOM/fXAZtykiVByUnRCYTe8AD+HKSnikah4NszpJKs7Qpz5wP7IwM=@lists.infradead.org
X-Gm-Message-State: AB4q+uHE+4TyjXRHT3QS1CB/Nwwrb/59y1yy9HlxqauiXj0pJrQN0Kc9
	NV44r9vVZ+a7pJGfPZYYBufP0EvxHUbn3o1PfKHhseSmPqa4sYWIbRnT3W/SguW0V77FSqhwymS
	a8LtmD5omDmiXyyjtcLt9tlv3GuD7TMqiOvtoVOpRDD7vQCqQIibKut2d0PRl53DL6W/M
X-Gm-Gg: AZFdTZeW4GRT3+NFuH7pSWV5fe/KU/4bK94381yhiBRHrmMsQ35LjHHUc+q3y0DXyGD
	8QVY1tIkXw5pjJll/dc4KL8YqsX8UHrVL1RCDgS0IqIytrIGz2SS/OglUO2L7X9HysU88UWgjs4
	qigWJLtBwMrx/lM3sQfuOWMFMd4++shX+eyTA7mlAPtkuUB7hvmnYKJxSRPKzfBKkVIOu35OnNs
	eGQvWq/xeIduByorh/wxF2Mud+VaBJjKhZNZDUDqlhNKEyKGrwM914o/wa7uuVpfQnk0DK267JQ
	NIqEmUPS1cRCi9yOKSr8jVOJ+PAtJ6q+/ObVnE5X/IW0NBhQK5+bbqE3XCNB918ynALH3O0Nc1M
	erO5cz40KR5Ayn2unObpCqy08i3h0xXHCYRb+MEqPXXK0MMPxWDIJofZYHyWwgG2Cblwaz+LT2a
	mbfpeJqg==
X-Received: by 2002:a05:620a:a913:b0:94b:65:7b8 with SMTP id af79cd13be357-94d461e3db1mr348974485a.3.1797414525369;
        Wed, 16 Dec 2026 01:48:45 -0800 (PST)
X-Received: by 2002:a05:620a:a913:b0:94b:65:7b8 with SMTP id af79cd13be357-94d461e3db1mr348971985a.3.1797414524882;
        Wed, 16 Dec 2026 01:48:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064da863sm1561331a12.35.2026.12.16.01.48.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:48:43 -0800 (PST)
Message-ID: <fe9d8726-d971-4992-a898-fe74ccf6e8b7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:48:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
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
 <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXy0tyIXbIELRy
 PGWbcvvaidmpdrOo/MWGsrt3G2xcCDlptBGRJuVhN64CTeb+hF6nE+Q/0i3Nu5456IZtFI2oLIo
 7+ScqtwABY2zVDZCSleVSUoSLsM6bWxKDQBctkC8NtQ5+1CiE1lkKsCRQ/I2JvfDCyrfx1Pw3J6
 byKDWRQi6KZMb7HjsAarHT4qIXKGgVxmfh3rwYIInsFKjpChYWEBZoYxxt0cOsmEUUThcPoMJII
 cyhc04l4Pu3ArLT6hk0hQwbdvJCA08evcpomLLLbBTXkp71Tfn9Awdxh7ER2gP0lSayW52ud8Ct
 WbxOBflSmRoHKX0Ht8D7QGnlUctTXHEqN6SspUR0F02mXSuo2pJFMmpvdJ5D2QTm8n4uVsZSkMt
 ZR790/CDUWnZFEXq9XrLJI4rUDszZauKZb4ap28riRUj4P+d5ry2AIgVdEy6PLyIpvOAA70+zJ+
 hCIE+rs143L8ACVxCPA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b225e7e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=hbQiCVRgPOKiFwCmmSYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX7vK0h6Nqh8LE
 TqJQNVH9vSiCmquaajKLxI6X6Rz7ObMtXLQPfUXS3vTot69iCUZQtfjsBdAIqAjjZ9NDQIxyHFI
 mmgZ5YBeb0RMYIrlNXT9XX8B55aJxU0=
X-Proofpoint-ORIG-GUID: flonOmmqwwh7B9lCGnUWS_swGerQNLES
X-Proofpoint-GUID: flonOmmqwwh7B9lCGnUWS_swGerQNLES
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014847_731329_66AD7C23 
X-CRM114-Status: GOOD (  14.01  )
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
> The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
> the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
> but the controller is disabled and nothing describes the devices, so
> their reset lines float and their supplies are unmanaged.
> 
> Enable the DWC3 controller in host mode together with both of its
> PHYs, powered from the PM8941 L6 and L24 rails, and describe the
> onboard chain as device nodes under the controller: the TUSB8040A hub
> pair (with the EEPROM-programmed 0451:8041/0451:8043 IDs this board
> reports), the AX88179 on the DN2 port and the PL2775 on the DN0 port,
> each with its PM8941 reset GPIO, all powered from the always-on 3.3V
> carrier board rail, modeled as a fixed regulator. Both devices are
> SuperSpeed ones, so they are placed under the SuperSpeed half of the
> hub, where they enumerate. The remaining DN1 and DN3 ports go to the
> two Type-A receptacles of the USB3.0/RJ45 combo connector, describe
> them, so that the USB core does not treat them as unused.
> 
> The SuperSpeed PHY is required even for the hub's USB 2.0 half to
> respond: with the SS PHY left uninitialized the hub connects but never
> answers enumeration at any speed.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has good suggestions

https://sashiko.dev/#/message/20261216-msm8974-usb3-v3-18-22f424155c58%40oss.qualcomm.com

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
