Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB2B606A338
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 16:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EExSNj5f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TpUwGRHe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SEBupMXd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vIJbnm6nnMdVELPknionc4CbSPcsoY4GL2RO91zuFww=; b=EExSNj5fL8U1vtoXbge1uaZQ6n
	M3h4jNh0sQlbAPNWq/XezOiwJa2IscYBAsHAgJm494XHjehTMho9UjUh+Nic64UvqJnUdlbF58RFm
	d72t1RNJwCU9PZlfz5k6D/UqOp3HZw1vpTuLDIQNXpA8F+qDdXCGIfEXyKOHBGyaLKbIS6qQWqBP3
	MXfML5IS/pG9m1AgDgDt6KznSOVzuTBUM0Ps3wCs3ecboT0FoUazIRnynOkYbvgHnJyqLSilVzdCC
	Qs5nSCQJyf0+PgZsDxuqzq6ONfX4njd0EAXCyrTCrrLPfoP7Mmaf1n/5LHRLt4sWnOk9Kv8+0zC8d
	08m0bGHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKN5-0000000Cbe4-3PU6;
	Wed, 09 Dec 2026 16:18:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKN2-0000000CbdU-3RYK
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 16:18:22 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BF78h1064104
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 16:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=; b=TpUwGRHe0sErOCC5
	s661KjaQH3O8k4rJNajAXGAysEAomrdaWaT4XUl2yHA5wUdKjLROh4VXeBQGOf/+
	Axw4Id009z0Dilf27guR71D1p5GY7308dnypEw5XEjVF6Kjwbeael5j8kL5Zv3Fk
	dnJS5WN9T3ShErUJVqKDB9oa+iffgct6jU0qtDjSJg2I+IFzLVN31EQPLWTfeQ7O
	xyOtTdeR7EnWQcUq2Ou3sKcgYE2uoNCGdYH7f1LIriMPyNwYHB7GG43InR5UAVEx
	Ma/licEb0I2/aZDaluDPLv62LFJXt/SgUKfc54AXs9/qe5JmaePPYIWnulP1JAU6
	5RssxA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqsfbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 16:18:19 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso58396137.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833099; x=1797437899; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=;
        b=SEBupMXdySqwX4FX0R8Ye4yEol+uc3uOVHIsMx2VMHHq5Lj9fC2fNBMyxJUiC3ZPCP
         TZcU5YD3QOgdfy2rnlDGEleVItsYiJ5ItQxdZPaBmp5bimbCbDSGk1g850EMItf7ei1/
         /3b+4OL0IMKRjOCrSDW5KGjddyA8rWMmTaqtn3irFzhoKxGEU+zPZPZGO8U53gJoUter
         k0+gm2Oh86U7mG42IkX+awnv7T8oQmOuTUz9bm7rLKegjsCx7LccjBXKpYHfO+ZQ9iEy
         qRiLgel9GigEPmrSdiG5EpA9GTzblUmRx1LNMjONaviiPvNSh5kLjme64x4bpKHCVeW1
         W0GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833099; x=1797437899;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=;
        b=LtL+VNdpPdy/NdqTvrNqip+bgx5LM55D9+2Wo9gMaelJXzuc6ypw0y/f7N+XZFUlDQ
         NVziG6yO0fpHHXWeBzup8NWhV9GYSfG0PVLbMLFmdZ84JqJmYwvpC8WvD5PKitT2P+Wa
         f39PIidT16Trs+KKOCiBe6mEbW6jiEogHkMzPGkLb0tYQCe1xyeszym5AqPMv2iU5UxF
         qMnwLU/sYGNydFcKx0sxO+ncZaSzsZ7/Enl8N6di5Y8kjKmmgy2K3FTOEZfuQunVmLpH
         N8hUVPK3Sx8dYcXAUwjTa+rQuu4We1AqvJHURZdRJ22YarFuD3cQrPFtA++egR6zLT8X
         7/pA==
X-Forwarded-Encrypted: i=1; AL+hErGxdnOFXEJf5SIXZpcB+Er55+WNGYrcCjcl6mCJdufGJmnECeTe0zkzZZVjElNuCCtkUZhpkqqWsoo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFv30sRBPfsndgg1KhfPgXcH6SLLCCOxozOQtHrqIuVLsrtVOed
	ATXNWwPBbO4UtvPQ/9+G2si/RmFr5BAcTMzUPGCnQN9v0O5mLPJgnLNCaIUwkrAxSRzZrTiMeYr
	gBznMeTBTEfLC0Odo8Z5w37oG1ChRnwhXiVJJwvrAuoUDgyIKAmSDopMe79C8ZCMymUBk
X-Gm-Gg: AZFdTZeAbTTowZehtFjVMw672vr+t2u7jy+UNeyvnb5XBlWQdEwr5ekhdNU89MzDRBX
	YL68buW4034xeGzQUl8+/urPYYQOt/ovK3+gFuwKbdoq+l4w0iqvLtj537Ump8DNRBV1pzxSCzi
	4+K+pT3vj201sztbLwoXhk1ZbNzejH4VzFFRDm8VJ4Yn3UMqCo93XAyy+m4x/o+VgQkZpjz77+V
	UQhB+0jPyUtSrdAx0Y4fxSVAhnTh3n8o01ecqHjCiWavFDj/u453LUBOMqvl5zq9QNDI1kFxqSU
	jvoLiI28BXWGuI2ty4mXL+a8OyRYBwNOJ+eIOjOQ8u1PaLKDX6YpVlubXJZSkiz8WXZqP6lXvVS
	Cs8AoDdFJC19AdGaJZMMBIgdghEKqqNxkpibfs+zss+9TMkUjzpBkzL0E3jGsrNXAhUc76A==
X-Received: by 2002:ac5:ca88:0:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f05669f0d9mr837820e0c.4.1796833098821;
        Wed, 09 Dec 2026 08:18:18 -0800 (PST)
X-Received: by 2002:ac5:ca88:0:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f05669f0d9mr837784e0c.4.1796833098335;
        Wed, 09 Dec 2026 08:18:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm93171666b.14.2026.12.09.08.18.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:18:16 -0800 (PST)
Message-ID: <3ec880eb-778c-40d6-ae46-9397203d8197@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:18:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: qcom: qmp-pcie: Fix missing shared
 vdda-phy-a/vdda-pll-a votes on Nord
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197f4b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=hqn5yQeVpC0gjNzXLp8A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX3spGnmBw2FMK
 YD7Z9vuINx0N4X29oPDwxWyHgPcOjBz39cd4ti4QgsOJ0eH681AU33wrkYLEd85pn+LpldQcAAm
 4W/qK5TvuG7FLnBXQ5+CywD02B67sKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX6hYvDRx36TlV
 gERaXIfORuJY4avs3DvbnB4cnryTR1AQMe6OfQndd4zg5OzfH9tahHxFoErBgJ1/lUEOYYHCv30
 EkF95LJHTbx8m9gA8MjqOgryqntSc6+7ocAxs4U3MaMR8AmFzSjGhcKskeC+sb+v7ZmFt41ELKX
 wrMwcLOdysYC2Bsq6DOIQvaNBaHUqEbIMcWwJN/5t2LocQR/DnlMYpTKM4rKMU0uxxKqH8IPbmo
 1EHkqdzYOSSbhYJVRWCINES+8rnSnIlqu/T1Ix1Jjwj31NFmN5PFhT6SJA/g7V9RVWI1Ru23Lcm
 Ji5ZmR0xQXFUXfJ95W0MV4/WCC+cm6R/hBZ47OHUMyZpE8zI5d2qnvHXmDbrdSjMQe3r/OFC62I
 rguGhiehsqq+FHKyyRStIlbNk3EYGxu2jh8FvKFCDzu1tNPYR6OczvMzyMM62PR9JbHATelX50w
 EHI7nq8A+QSUoPhYDBQ==
X-Proofpoint-ORIG-GUID: hnBOo209QIqKeZakDK2oXvqW9_Sgd12A
X-Proofpoint-GUID: hnBOo209QIqKeZakDK2oXvqW9_Sgd12A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081821_073549_D8B91774 
X-CRM114-Status: GOOD (  10.80  )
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

On 11/27/26 10:49 AM, Hariharan Sreedhar wrote:
> The regulator lists for port B, C, D, CD and BCD only contained the
> per-lane vdda-phy-x/vdda-pll-x supplies and never included the shared
> vdda-phy-a/vdda-pll-a rails that back the common PCS/common block.
> 
> When a board enables only ports B, C or D (or a combination that does
> not include port A), the shared vdda-phy-a/vdda-pll-a regulators are
> never voted. The PHY common block, which backs the DBI register
> space, is therefore left improperly powered. Accessing the DBI
> registers from that under-voted rail during suspend/resume crashes.
> 
> Add vdda-phy-a and vdda-pll-a to the port B/C/D/CD/BCD regulator
> lists so the shared supply is always voted whenever any of these
> ports is active.
> 
> Fixes: e397c8507e36 ("phy: qcom: qmp-pcie: Add Nord Gen5x16 PCIe multi-PHY support")
> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
