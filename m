Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C28606A325
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 05:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Veri+1sL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJmmBhsV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DGW//YyEiHhVFZ7zixlgOwXnZXURfluGca0b3koVqk0=; b=Veri+1sLx4t4uBiwQQhHsj75MJ
	nqr/eoyRq652RzrffEgRSOfyig7qUuF/jzPZP5I8HO6Em8sGKBiDnA9zeYK/xvphFMEP7cLDE/tg/
	Xy0iRWefGClk5fOWehOtG16aey9LSDdU30/WasZw9o8PPsMWvq7KFggwcHCJCTqTL3ytovtgN/KTw
	HCNapTci/lGeVJruUQnGYFkatV0PiQ4UqvwhXPnLA4SH8nQpMbVMDuMGYdtP3ise73CvMB7i+R/xW
	vwlFe/0JQuDJMlGvP/hxoacq1Uy0u6d7R31FJzrCyKzPY5a0o5DceP9NgnaWeOPhhOlHT5nnchYdJ
	Scll2aOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt82-0000000HKAr-1kOV;
	Fri, 11 Dec 2026 05:25:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt7z-0000000HKAQ-3bWH
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 05:25:09 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u7mb3343082
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=; b=D2eUbNnZPxyETeAD
	lhNOamL3quPCCs4oMlI5WxtPwO6S+nJOA24eknpbFqH7KjaKTVT+bN8Cc/WdE2+0
	KH+octedwbuvDdOcaAwyVjk/6r4M+FaNuq4mTXIvM0RfcqAKcto24dKAArYjHcBs
	7PZkMS0k3NyqVDgOB+awBg49AqbOJBm+CEFlb8SlcXKE9exjJKprD0+XKnVKbFHi
	NNk4siS3CxMLUKnvUMNq12a5OOL8rzXcGz4LTQz/RzjtQHx/GQCqLoRrfQyRkwJQ
	cPkmB2eaDEI9BgOn/j56/QBmJFlnnY/yi020PWx8KYcJGAanbhs6+DBbeeDx+AM+
	A8EPmw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16bsu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:25:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so742747a91.2
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 21:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966706; x=1797571506; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=UJmmBhsVDe5FN5tb1FauJnqbMVY90oJq+mEO17Q8O7gwlT4Jcyo9J1i70Q/xR0849W
         2J+pcQwys9HWkcZlnqL/PImgETNE0+uKCVyGMHEqMO2P4B8dfIrrjzuAw1PDTCwNAEfT
         JqFBIj0EslSdpqwtXuWpHrE93W0Oa6369TzNiQocYFk9ngun6kKNjBzeJPh1nbDvkAVT
         LedHrWM+9awuUO1J5fpvMxqBViY11wwqtTmWsQb2pfBKNSgYge+Jc4N+j6YEHqZfJqkr
         q40I4+YmQrDxzAmR7zVvYQJqNi9Ztcntyo6JqPWVmJyfBRnBDyFYFLeiO9Sm2F1cqW+K
         9amw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966706; x=1797571506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=LBOxO71ffVU9F3f2YiOooYkPJGDlRPnEEIvur2vFkJSORM/TEJ86kfj4HJQuzJgxlG
         udZejXH33JMsDq9CeHJNFONScS+B7nS7GBit28oOgnUcPxNqaEuVMUq1BHZCoaqW20tC
         1dPlPPVTyX4ztnIuYFjOBXSu6kAZGQJDTL9IewAkz2X3ZikrEBCSRM3m91k6sK7R2AEU
         9kQwu619wKU/Pd3Onh7ZSNBkZzkkV3y/NWXDuLw4RdjjD5ZqLcp5B5nvItY6WLKNJMCa
         7xiZ3PftWYvDxSqo6wGcfPpkw2UESwUGVYc2BzHY9RIIfkvhiqZfgr5JuQ/wsp2eBxrp
         B+YQ==
X-Forwarded-Encrypted: i=1; AL+hErGnQNwiByDlYpu+mT2gVPR/cc6/bU7Qpiwbl3gDiAl3WQDOuyX3ikuPl8MxEJO5kAq6EZyLxzvSfbo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFLOEo4v5Yt0HGW1Toi93WIeUNVbvIOYxTmFRtYt8VwMV7CTl88
	/EUBXn6RIxMxjOZWR0LbnHgoPP7AeVLZBc7L9oXgTJNPXO6NU8An+3EKtoZcuhJqEiFvdBgkgOm
	16A0P0x0UrmqYIx+DQUJZx8fFhI0lnr1v+uHnmfauCw2tp2XD6M+HSK/7KYvbu6zfVmzP
X-Gm-Gg: AZFdTZfLuoFpeT7ATluwKZqtylbTBVqqQ7eoXtElTX01gNcJ5vIOOMwZXVEOIxB5n8V
	2W4ZShiKkahJEjsU1FO7Ozb246qek6TCaf8/qDuT9wMQUkuuN4DHJrZ1d6gGDvX8CUrKjNqVcQD
	TAoChYkhyOnkHjLAdrggrepEsn4A9HGM9X03fjf04GS4e8G40xcpVas/NtDqAR+HrvjdgIZK2EN
	ezHaUHJ/Noa4s+lxmDh+Pebf2YADnM5LlfxzwNxkp94rTeB07vzPEJJjzgU+XW580sSlJht4tk9
	NAGS8PCgLWEXhbCc9hfxp2vfGqa9u3GjqHaYqpUHqaBxaIXQnTr/dhbZJ70PO6umnYrz9vfbAUa
	NOc0zAI7nHIlT9Zuo6okMZwl+n3RT8RAuLr/z2kngg+VmhjQyS8BaM8my6d/hW1wdv96D/q0eYq
	wR
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174161a91.8.1796966706142;
        Thu, 10 Dec 2026 21:25:06 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174133a91.8.1796966705626;
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1513082a91.9.2026.12.10.21.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Message-ID: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX86ggj1j+RRZR
 Hzj4YWfzRHdMpa2W2PpOiajthApfUgNCRRixtWn56X7osDQaYZpH8/7PoMR6W3dGa2u5FN41bFm
 mI7qJC0dMyNpIvqwkxdLZgCnlEe0B0U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXxL/XY+f2/Ap3
 g34l3wyf1y8bYJT7FLUk+I/btK2yixM/taqxbdODktgh1XmonBCdi05qw3bq3+vBEdY2RxNl22J
 K3ICoMTFbvHbGmWUh3gFEg7YP7of/6PnlPctRmPV5HsBCqHZ2SDB5P2vjPYQwMZA7NkpqYMBFPs
 X1wOMOGtxyxVPPXw+w2XhhOJSbG52DPfST8Ym2etiJeo3SH+2GFQh2DE+RbVWCz0FFmjdpQ8JCC
 2RJYYHD6zHaKgWxC4SulIkI6SeJjQIBZn6k4UmT9mEORlFH/FFsHhj4xORdHpva0TdIPl4ibtqz
 GQIjbbfONy4Ihr1lmgJ5ZEMiw3b7bAdZvA4H+4UfvNOidK0Ra+fNqABJB7ACW2evWr2n5ncMRPw
 zAIuFZJXfB7weXtbOyY29sP8aBxwHoQ7zKCuACaD5z9TBwDld1pnwZ7tmzC0/eqzNwiQKvy8i2p
 POCJU0l9FvBgToMdTBg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b8933 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=a84Z0TuvFgdpjECkbFUA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: dzD1zLOcl3kEj9AT3HH3jEAxRJc1xWA3
X-Proofpoint-ORIG-GUID: dzD1zLOcl3kEj9AT3HH3jEAxRJc1xWA3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_212507_934810_573DD154 
X-CRM114-Status: GOOD (  11.27  )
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

Hi Andi,

On 11-12-2026 03:23, Andi Shyti wrote:
> Hi Nihal,
> 
>> Hangxiang Ma (2):
>>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>>       phy: qcom-mipi-csi2: Add Hawi support
>>
>> Nihal Kumar Gupta (1):
>>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> I'm sorry for the very late reply. May I please ask you to rebase
> this series on top of the latest i2c/i2c.

Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.

The other two PHY patches conflict because they were rebased on linux-next,
which includes the KNP PHY patches.

Would it be easier for you to pick patch 1 from the existing series, or
should I resend only patch 1 rebased on i2c/i2c?
-- 
Regards,
Nihal Kumar Gupta


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
