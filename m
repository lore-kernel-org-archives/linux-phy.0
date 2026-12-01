Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6132606A320
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 09:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gVdowvQb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HSJ2qHPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=boOWrvQkUP+6nxhV6L46elNw7PWoRAzhpdJXzZRql3Q=; b=gVdowvQb70fpyPsLk87KDAPgac
	yP29l0TzZidzlfqAXZDwIcHAAQcy2y0r0nVBSjSZgEpG3CjwyqB8MOfcDD6U/ZXSYLi8KwF3XW2y8
	70UVbawBqYZFpXdcDlf/VNO/ovuHpXyXmmmhjjrL+2RykrfLktNiUcWNo1GniQOCin1NKPhVI+M2S
	qpDKRm2WFT2zQFbxBidb5ZqedTc4kVnDdQ/VpuloopU2TK/Fn0gZBVAyJOSYS//YbBAUkC2qCbZ/2
	1CkUdLSk5jcvOGjFI02MLUU8UCEblhXpLk9iAYqFCQj5dEryP2g358GAwqOmuMaI/EY+FDGiDBd2E
	Qf4igQmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKKG-00000007EFU-23fM;
	Tue, 01 Dec 2026 09:39:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKKD-00000007EED-0EO9
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 09:39:02 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17uvpD2693582
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=; b=IFCNNNtG3jbm462Y
	94lLX9ttJ6T2Qh6hP1ZZAEomJKDq02DNUdks1a02YFZ1YfDINnyC91343zdro3I/
	ZHJAnskkT2WaSQS0fLEmcDC2d+CfhC0D4gEawNSgnu8IzEXQG6zSpmiwad9cT4vl
	9lVkxAOsIwRLAuw/PN3mL1Q9BZ4SG32bK8/6IvKAH2AW9L3x2JWy+DpMncBbD0C6
	4SQ2IW+U6g5nh5XjXEhFHtbynlNJVSbmIqkLafp+TdC+mK19A2fjzpzCC2brRQH1
	5DBs6mQF0awqoYcdAFLIxE2fdKb8TXQ/QPn/P4ghT1Gp9ubkfTd83qoJiyvZ5JMq
	Io1GjA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1ge7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso32242091cf.1
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117938; x=1796722738; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=HSJ2qHPZlFhq1L69vmtSswHwR45NrAgYLhFPD/dvorfzgCeHQBOBz2sPW/YHnjBZfs
         Cp/3r8C5fz+wplFB8gH2uytLW8kv7mqHgutgHoZFZ17SARV373YfS491CuNMZwqnH28W
         cZL9I+9Med4fyyzUnS+imRk/uQdITvpBJUEsrVdlDbSgbg0l4kwBzxoadcVpHFEnRapQ
         LODYGb8rC6XqATfAiAHoYDnAi2knvl/klrJ6J/QeGqTMdRktMpkQYPWoS7JZxoLLyH6D
         pprY+oXdlh3Vcq59JTHHIJsXxp2/GdYL4Ccki7S66KDgj4Eb33WaUEjJnm4uiLzwBId3
         HKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117938; x=1796722738;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=fOCQNPJ7zwBhL+FW34vbIxEjjBm+GWv1a7VHYqUn4hxLtGR6dHEJO9nCDojy1ZoK6m
         ohG2B1nDKsojwMg2/fqWIfILCLPDAzUlLFC1ywyuKlpDRar1SYgnRD+hhraKum8TkP6P
         cXXIHdM5u53zV0yrzfXSzF8ZHKv2OmfJuSuSgAgZEJALN/YV8BLk2b/ezPnAMlv/QE2h
         jiF7j8vbu4G/HPsDVkfc0bZ2H9b31nWimH2GjBUbtgo2q3oGRL7sEUor4Z8Xc1hAi17x
         3oH3ys+G2q7rP8DOc8VZXxfk5u5NA8a36/48R/7W6PauISucqvcZmFv3bJES0NUSVKlH
         ZffQ==
X-Forwarded-Encrypted: i=1; AL+hErHPs7Y8DN9huzsJXOgNjFtdapKJtvcUAACTw98bd9nGqJVe19QLqYxw6mcRawyIx7+ll1NsUcyR5+k=@lists.infradead.org
X-Gm-Message-State: APuU4Z9AK2hFsHBzSty1pauVHqiL/LHtFvB+OtIznePM2Pj4rHV/eP7c
	VB2FTZH9wGyWznqqoouolnlhu+WRYoaPbeqD7I9OzCYUiTVsZTA03aAab9QZ+XZ3MtF4ezuiR3H
	O9VqgLIo+g4NZg0vc83MKyJsc4C1QVC24M/SZFztJGsz+1jVINi3DTJ2jkqtAx4zB71OH
X-Gm-Gg: AZFdTZfJZPJ+RmFZlJ5ItDl10miMzF18eAtTKV4PAAXDg1/YxwW9wJMF0YFNt/1Egai
	upSYKdtR1XPReC4xcevXqKOr5ebV56UXXGcJOnFea2c+ubZTtjIZMxDch1XYqgF12dEllimme1D
	Pe7uv8785/2CcKjj2L9pAWXhzvcZnUbDEK2ybw297QoVvfoxxwStimUdiIOXpFeLz+4y7hqAdpq
	yMwTaPdMS4JWUET9AZ71WhwE2oEMa+U2xTHBgO00Hx6VAiEhysBXgg35vuyUe+7UcNzBDObmtjJ
	KVcGO8VY/8D1ivH1WnVm8WmgDO7ejyVlcwYmcKJcBiG8cXKaA5/d55Lg5SmW3uXfKlZrrM8gmha
	D1kUUKoLK3cYMGQu6rFMqWwdIN9wKswCCwcUGvzv2Wev/9bkv7+w4Z+bp0S5pmXGaKQKZAw==
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530157136d6.1.1796117937812;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530156756d6.1.1796117937340;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1248381966b.21.2026.12.01.01.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:38:56 -0800 (PST)
Message-ID: <f25c1024-8076-4254-ab52-52bc44fc5572@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:38:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/10] phy: qcom: ipq4019-usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
        llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
        Robert Marko <robert.marko@sartura.hr>,
        Luka Perkov
 <luka.perkov@sartura.hr>, John Crispin <john@phrozen.org>,
        linux-arm-msm@vger.kernel.org
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-7-irogers@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130225428.99361-7-irogers@google.com>
X-Proofpoint-ORIG-GUID: _60hHQg0gU2N6M9WrmXP7qBcmDxkhaGz
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e95b2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=DnhyaORGNxVxiDeDvUIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX4qdfQXfR5aVF
 wZrwU/KmLQNma0F3Mhwg9n1a1YfN8APFa2LQNJOw2MXgzm7Khf7rvdiE+QYmbupZYn2hbPxAgAY
 x1M3V0h+ECK98Uzj3uOgfej+guNe/KU=
X-Proofpoint-GUID: _60hHQg0gU2N6M9WrmXP7qBcmDxkhaGz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX+Endqgn2xSwH
 fQLjl4kw0+aGrBe4DSKsVqYuXxBR9F9G03np4yvSRA2EIdwImsH2PBl7k6rNwvWxIzOpCOuFjI0
 r6S68tSsSo+UFjPkq2zhhyNet6kH7kVBwIKAn6TNkYRNyFEEJ0DpQUS0uXUFgzAAWDjYifY9TkK
 +WSLkQ2cC93Gw3ZQlBynJs/1UBS7nU6iuSsB9EW+3Es58yBA6yCVCGyIMw3USFFga86bR4MGaa1
 +L9Wpo5FcmR1RHBy8OZ7mAu9wo1ml6MsjdGE6jghqkoGrb/MXBuiaw7exfKJM8/5D1U8KZVu1ry
 1FGvQsY88RTu/Fo8nPRuJw3CR/DBQTbojFBD2NSrl9wv5eu4klGQgYf0qL+daaxx0bWj8xmE4iu
 +XOqrrmWpT8tNJfRniiM5Ooqf968UiyTZA7XjYPT2PSIIxH8F9zRFJprQUYRR/qRIRGUKHcT7HW
 ey6i/i/tXYnXsFHL4dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013901_243514_61CCF340 
X-CRM114-Status: UNSURE (   9.69  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 11:54 PM, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
> 
> Set .owner = THIS_MODULE in ipq4019_usb_ss_phy_ops and
> ipq4019_usb_hs_phy_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 3c9d8f6c03a2 ("phy: add driver for Qualcomm IPQ40xx USB PHY")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
