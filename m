Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D641606A338
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MsHUMnbx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pn/PSErv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0sYuyxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xDZ9291xrUvj1+49oclvilcxm4Jp24UimouaDlR8EuM=; b=MsHUMnbxZTbX0r4wMw9JwnBfot
	C5gyyhWn8o6h6zQ9fnqi4J/40XC0asiXpD7S422QMwhtdC1JeefG+6epS0fGFNUu9YLNoGwMWRN1L
	8apZecw3xghTWww0ks4LKPk/xN4hEwuIJ+JeNtrBMXsSWLk11+5OxGxiH664QJUreo9bwGN0K5Qoe
	/gbyDeo2PLRvN+zSzySGWqbnoj9CwQy/dDFnw+0ny1VD7f1Q188oFvAuD6/GJJBey25CcRHVVSEBS
	6iKtJMlasN64TTSYS/n+Si+PY1ZjL9sty6sj1T6WiZ8VcwZ4qBO1HK1Wjg7vDkAUaGSihJ7FXCm89
	TowonqDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5jt-00000007am5-2ihQ;
	Mon, 14 Dec 2026 13:05:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5js-00000007alX-0W1X
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 13:05:13 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHC5t038997
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=; b=pn/PSErvMIQbcRxh
	QyF/7HyiVQqHTjhBpK1YWj+BIt5OMhMfONqnddPOKRHrSJEmJGHB3AIK5LqH5h17
	hIjiKa6JXZ3hxlZrDPARDJ/zhX39IhEKaT6eSX+bSSuVsiGsYX8R+PM9E4X3mIFq
	bWDLkwb2qIrx0bPzHnzHDAKDnqtCRUztXNhHKNpKFI8531Q/XH5De2SsJPRiY3lG
	gwIFmOjuyB+hgYzWSDZm231kF0Z85N2L8SFBZOdtn93/Dtg9TkpCbOORI+vvmLw6
	gaRu2P4mXNaiaI3dBW3qYS2Bogv+y660RLesGJ5vg2+NqHNV6TGitCLg0emqlD8n
	n12E1A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gwqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:05:11 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so40815241.1
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253510; x=1797858310; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=Y0sYuyxX3csRmkGEPYBCeqxfcCZqZiLj/Krza28lpx4CJta4UIlwxa9IbJ82e6eUbd
         XPxoWXdGAyusH5WvVdXM85CY3zG65KQZpcHEZ5vzxQx4AVmQy1j7uVWIJc0+2K4dQOmy
         B0nlXmLeWaF5XIdIvUlyCj8AQ1YideQkfSPcrOfEWb4lE3ETRlwLSyz8OlOiLO84jIC2
         WoMvbVGPGnB6fvzxzA+zXD0V8etESQpqCejZ7IQhUfIdNBc2DIwy0SFZDVxuGw7GeP58
         plfLBE6LeDizYwD3aLnAXfuRHxCFcqWEnkjP2CUvXzDtDZ0eUoqH9fwjtg6lfCr0enUm
         9VnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253510; x=1797858310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=OR68WvR7QNDO8o201g4tljCqmGaG7k065ZMmdin3ExAxXZ9Le6GfnUIkPKEBDuDqoW
         /j2tX02xAoAT5bVmNyfJap7whtbASMt4c2NTt9rYOCpFuI/xndBA19uinr9zJnn+gJZQ
         7QcnEhnXdA9sv6I3uubOqDjX4tKlPxTLKPhYZic9EfBVCvzXJ0cfGgd1FBzVjmkNIC0V
         tXbUF53AhRhmwMC0ZCxYjeivW/HzPu/5zj/KXRztSX2+oB4sV08wvz7NN9hqZt1/k5ld
         Jo8b8nczxmmuMAS9jeEWS5nWuELZJES9tmG1qZqwfG/U+BKKXwXu+fAM+vznPSajhAL/
         5sEQ==
X-Forwarded-Encrypted: i=1; AL+hErHImy1RJ49C7IOU3j/HS73t7Nie3E2J19/KVc4CZGU+V3e6rHV2n3vloJRluoP33lh7tGOcr1H8hfY=@lists.infradead.org
X-Gm-Message-State: AB4q+uH+aADEZJEQAtK6r5QG6TGycw0tpWU92Rm+6TcNqhGf5dGGpeTs
	EChMz4cawy/rnI+dJwLy8b4AcwFJXcHtEa8ebxVmmp//aS3SfwccYvobY7d/nLgVfdqa8sxRTla
	LqawPDpo31mXgh20of38A4ZUDXkE63Wl0xQtrb+ega+ysF2afl2z1QI/+yVSsm7G+PXCa
X-Gm-Gg: AZFdTZf5TpljddbTUyzXaO6DupndN77zT/sKgPiu74LpLpL9x7uVxyR2ZFw7VGDcSq4
	NBdOEcoKqZLTGWPA/ojcOvMt6JqdBlN614vlQmn4YrZjM+po87vMOLJhXl2Li3zLuLrMiVVgJwg
	A0P6OuS5EzG0sIeQpH6jqnyBfvnP9CBvGcWfdm4WebbpQaQKj+M73/wxKmWiWdURO2p6q5PfX9F
	WT+ewaBMIM7ougrVK/aVi9bzEcvsAHpzqRdO2zLAF+y+RheKHm/1drq7Zbt0bgii+yzLplHImqo
	o87dDgBoAd2gJkCY5UGmSAOSHLi3QOwNg4JbQwE0UG+pUV6y6F3BUU+PrE1pdlT3vacYTT7MqY5
	NwYGnVEHUYtSp9me8OYFZzmoV5ars9PrqE8692deiUWiUS2OgOwEcGzdXXAaj1jpOHClDFBU=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770484137.2.1797253510094;
        Mon, 14 Dec 2026 05:05:10 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770412137.2.1797253509535;
        Mon, 14 Dec 2026 05:05:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd13e1sm1316190e87.58.2026.12.14.05.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:05:08 -0800 (PST)
Message-ID: <247dce5d-45f0-4854-98c1-d3feebedc735@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:05:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 09/11] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
To: Victor Mora <vjmoralesmora@protonmail.com>, nabige.aala@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev, airlied@gmail.com, andersson@kernel.org,
        conor+dt@kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        jesszhan0024@gmail.com, krzk+dt@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mahadevan.p@oss.qualcomm.com,
        mani@kernel.org, marijn.suijten@somainline.org, mripard@kernel.org,
        neil.armstrong@linaro.org, quic_khsieh@quicinc.com,
        ritesh.kumar@oss.qualcomm.com, robh@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        shengchao.guo@oss.qualcomm.com, simona@ffwll.ch, tzimmermann@suse.de,
        vkoul@kernel.org
References: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fe987 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=yyOWszR8abhIm5sU2DEA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: xOP_5ijZV1L5AXTB4DhuUK_KiiU6oP3V
X-Proofpoint-GUID: xOP_5ijZV1L5AXTB4DhuUK_KiiU6oP3V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX+ag2oMGDxkH4
 EFjBNLGiESKuDByzTB8Xxl3jvRfnlha3oxG2QFZmqY2lUvpCYl3QbwYm+B1I1aj56wGDLY0UfTd
 w/9pxERyioGYuGNKLzHkKNmE5Jh4tUTal5HAGRQsEqmv1icO41M3UsZx29XK14ZVxylOISgF9u1
 A7pZ8da6vut3jljdjg/00Ox5DNruLJxzx5sQ90QDLNYevdBo9sdnvF0tGjnzTucTUWwNgHe+2Mi
 jgW+FDqgxdm8Pcblgsty8ohxg/aDUkxc32DOvciTI+rqeID+It6Sy5Q/9tjLbQ93j+vCY7B2cMa
 IigQyJVpHlIOLYdKQAQkazG4WGqr/1VmTk1yYoMffTRTsVwTGMj/02c3WUqmTNMuhkebTpoWEss
 FQjTcplMkhjpBXu5gmnxq6aOiZW+MovnY7lTtCEr106o5op6vmXOfGlti2f012wW3HQojkrcGMj
 vNgG2ZoFQyrOhEKl5ZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2fLgy+ypQ65K
 YYG+s+2Ad+ZTjm6noyHMWU0V0u+YKgd2Wyyb/yp0PnrGLEFyQw33NWwKr3XeqW/CQiPDiQGkL0W
 rzhmd4gaFRSf4bljYAddNsnSf16esCY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050512_190367_82C083AB 
X-CRM114-Status: GOOD (  14.06  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 9:26 PM, Victor Mora wrote:
> Hi Nabige, Ritesh,
> 
> On Mon, Nov 16, 2026 at 06:46:48PM +0530, Nabige Aala wrote:
>>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>> @@ -1087,6 +1124,8 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>>       .dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
>>       .edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
>>       .ver_ops = &qcom_edp_phy_ops_v8,
>> +     .phy_status_reg = DP_PHY_STATUS,
> 
> On my Glymur-based laptop (Lenovo IdeaPad Slim 5 13Q8Y11, X2P-42-100),
> the eDP panel only works when the PHY status is read from 0x114
> (QSERDES_V8_DP_PHY_STATUS in phy-qcom-qmp-dp-phy-v8.h) instead of
> 0x0e0. With 0x0e0 the panel stays black.
> 
> Could Glymur use 0x114 here? I'm happy to send a follow-up patch on top
> of this series if you'd prefer.

That's funny because the right offset for Glymur here seems to be
+0x110 (DP_PHY_STATUS)

+0x114 is AUX_BIST_STATUS0 and that register doesn't even have
anything at bit 1, so it should always read zero there..

0xe0 is definitely wrong

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
