Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0F1606A32D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 08:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzHmgTxD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9DkmZXU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SB0amyUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bOUhz9KjZcMY9hdV6fmIP4sgrrSQynjFcEvr43spTQI=; b=WzHmgTxDkCo3GCvhHST5kRTVAb
	SayRT1j9ABCd8IzfQlpkd+nF85sBGFZjSUoWKYR9I50+9jjASN8fcBuCM++F3l4oTOnPapMMcHQHj
	Zb/ZA42rfr71sKJo9DosBbViE/tmS3DwhEprWu7D/gHLVFH/VPUMlMsCq9hF72Gip8y1Q3Z8XXshi
	QkcujRHj8Q53WJzRnhcOrrJfsDr75Sto7WxGdjm8We/MvvfU1RfnriiCBxwuh7UI6ENIogCjDtYVp
	JbwQO5gm3DrDQBvobQtv33Ssk4Q5HYNvwsWTWzinz+UVmls1KbG/U/tahMDqPXfEXsE5L4jqTyvON
	9z9hcoKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTm2-00000004sUX-0yHq;
	Mon, 07 Dec 2026 08:08:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTlz-00000004sUF-444R
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 08:08:37 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kRSJ333821
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 08:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=; b=n9DkmZXUihHC4mYV
	w5l+xE86MEuuAK6ps8hGXii7Sa0nWVxK96tyYvTeSrbXUMylceO2j+RlxK43bLmt
	1eYzGKMuhFtaeqHf/C0/sMZW9UEEPckjaowILYqlbih9Rhjgf1LuUFi6qEHhZ/qj
	psQoxui/snhvu+iQGjmt0IeomqbkpgXoYDfA1vbyPMq07Vr4PGP5GoByXSKGisj7
	YE8T3I7nooWC969ZMtqa3t1CNXwt4A/oazaJpEZ84xn37UCgJfRrP9xTMsObgzgT
	Yv6XdwvLv2y1JPMvJYRIeYUpR904a6ZwltS8evqb/wgiGDZLeAr7Yd+ABz2za5QB
	QpuMVw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9ggcp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 08:08:34 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so633672b3a.0
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 00:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630914; x=1797235714; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
        b=SB0amyUK95coOdrVmnkdKKhauoOKUzzew/Rl1DdYI/c2Cz6U81qPGLE8SlVl4ClJyH
         5P8F945TpWPU3joEGmeSv0b8gz0mvVPLy9UMH4wpCIDFqaeA0cnWMDjsKFQYEwvlOh71
         nkNT+H3kk9+7HLF/0mbEaqBvZiOgR+kEmy/rkbqfjw65sFBSvZ/jv9MfffAS2klQRQQ8
         +piBaNmWMgnEblhpxpLEeDNqDm7bqGPzuTIzcosUbMO7kmBNmQRr2NK3hr0dQ+QUtePu
         kiUPQNVPh+QGr1i1X6eO0U5QAGSahyQc6tVw9bUMh537ZjtkTS7gPnZ1IfbWjMsprhV6
         Yr3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630914; x=1797235714;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
        b=J2QQa64Hdi6/cnHTs3ZECWNk5quO66Mn+zqTKG3DxNzkGiDnTdQ4aIAU+XJOspi85t
         9PCfzb73tBerlwq+Pr5WlG+OsF2VgqScM6EZCZn81LcLSuazR58Gs6P/1vQ2IBk38RS5
         fudDd3P95HWScC276x3zZMIh83LE9f37niBerqirNM7qrDBaVN9NvT6IvOloE9JxcSmH
         7+yMjiuaGY4AAcMrkYtTcoY+Oth9S/UM2cdjwBpksntn33QyEz7NXcq/SV+EQh4WieOG
         CAN0q8yj8xX+WS5Z57QSN9X896qB+CqyX6W2azz2ywQVDRacdbz4imMoHD7rB9ZxudzV
         oBuQ==
X-Forwarded-Encrypted: i=1; AL+hErHMkh2zuQLwdQXHqiniKI6WY7hds+B3OC4GCp8Hce/RsIcygGkgXP7oEDHt08vM1rAIO13LofQaNxM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFMKo9trFeyevd1iRCsdTa9sLKI6rMwu8rSR0UzPE+Xm0xx54ad
	Ny/Qel8OZMyWN7tPZlk8E8clCMKuK2xLXNz02VXwc2thfedhpZzbE7+Dde6Sm7Vao3jEWOUZvgn
	EF8PdkaXRRORxDx7NWQsqKwSnC1Xo9nawORaLIV4snnJFvOE8N7vziyibrzik5LJtVtzj
X-Gm-Gg: AZFdTZchEICP8avh0nQALa23CWmBb+oAo7smeBlQ04rF+UOb/JNdtcRcOAD9azBbrtC
	KRb2yDatMNkKt+N2MJLASKic0lJeUkYiSpM7xSpN13JflJinJ0qboJNnmM+siLpQcNs9ucPQ3e0
	x7Gn+/NS0ii0KL0VejHcQd0WZGEB3ha3bRvXlXlqZ7u0ljwFbhRvBCDzAvYZgaiaLA3bG72n3RE
	6Kdk+wFkDbqeRzG90FAGQuQXFExNGVDUa+Y/O4lS+bne7x3t4tgn+ul4ArqGCVCHme0IqgAVVQt
	rpgSLxEHh/XZG4kJrAz3wt/tibCCY5dmNVSqCBBRXp466RShQoQj9uvYfVSWIoMFtC/asHbaW+K
	ffkanro0BB7IvDice3gDdSB9l9YFgqN6je+lOjqSMj3DQb0wXXobaUz+W9PVQmPJWfN58BCNpc6
	1DmPbYHQQDy3K/dXw/OlwNH3PQw8P0fTCwNg==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr102631925ad.56.1796630913876;
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr102631685ad.56.1796630913401;
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79427c8sm45440665ad.56.2026.12.07.00.08.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Message-ID: <ad5c6f48-b1d0-484a-be7d-1414c97ae6f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:08:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add
 Eliza HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253329@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253329@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX5YmhM7t5t4eO
 ZvF2pHcPnSemS+AnmOG9SoVowV8ofu8zDgL4Fp+5u3ylvzfB8dgzoHIHKCvpgR90KiyW8CuecHu
 OyXrbsNaPIIWI/1Ur6qgZ0zyuIQkr0sbG8xX9YPIRG3q4wRYRbZHOIbsZBNH4OrmwYGU8S/KeHp
 Kl4xKgT72heDRpLmDnG5A1RDjyE+M++Gr/0jagBHW5onSi5VpBqQtw52+WCRtHk7bLuHxXIPXyL
 KiEXh1RhjHFa7IAYqyrl/A5bUlNEf44ZqI+l8i8mTuiBiEzA5r2prFQmDjvrt7ErxeMp9bn4nsg
 WoaeYsNDX1l0Xl+833PdoMND2mRkdFBmB7ToPgDA51BA7R08jpByn57TJoF7HCDV5uoGkvAKqav
 LWbeGzQR1mYoGO4cjCxNmXDrfenmjVeyrtFzrjO2PVTc6admKeZBnivuoxKXqXZQS6L+SoutRcR
 b5jvlOy6oVMjxWaq52g==
X-Proofpoint-ORIG-GUID: zZSK2QJBAGxxmTKW_znuyhfHb3IBkXdA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX6gwQ7QJFXMmx
 dqR8pRgmAM5FS1tGE8CqhJACnpdNgGpI5ph8gvSbuzlJj3hLa7NU5Ek7fOTqtYOAH2dm3P+G+ke
 JIjRpiz8D3/jhf3iH0XU7e0bv8b+TNo=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b166982 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=2i8_vcDzwtLybd9NXN0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: zZSK2QJBAGxxmTKW_znuyhfHb3IBkXdA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_000836_149069_1714BCFB 
X-CRM114-Status: UNSURE (   8.25  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: phy: commit subject prefix display/msm mismatches
>   binding path
> - [Low] dt-bindings: phy: inconsistent property ordering across schema
>   sections
> - [Low] dt-bindings: phy: outdated maintainer email address for Rob
>   Clark
> --

ack


Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
