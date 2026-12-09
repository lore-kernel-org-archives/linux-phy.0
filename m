Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BA6606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 07:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+EB/OIM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUI5X0Rp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUtTJmnI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wb+JcLHOGVnygoz2y33wb206GES+KWHXTrTW9cCf67g=; b=J+EB/OIMCe6c2F4kIpLTjAABLA
	r9c4/hQhX3+hq+0ZkuX+U2GOkg5mEuYzpqHwdv1+SLh9Ar/awPGAguiJnXKqPKlc0cwzxEj0RW0KS
	Nk/tnFzmQ5b1blRs6piJ4SZwTOL28AmxV3dMeCvWCMvPwEzj0DGkgJ6wZvXWdLXPVG+NHEPgK8qQk
	54xpOxrQ82rBik4XXCvhBrpplkP57E0g8gqG4zI5yoWl74Isf3eFZ/efv2TGxXb/FPWDkg/QN4CGc
	l2UJBO8rQBxaTRPFK8rW7geWdhLeYxiYgd/0qihVbUAZ0vh27ZScOJqZzDSuOfz+gsj3hrgEod0Dq
	DT0t0UWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBiW-0000000B1cj-1xKv;
	Wed, 09 Dec 2026 07:03:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBiQ-0000000B1bq-29ot
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 07:03:55 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xnSg3945350
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 07:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=; b=KUI5X0RpnL1579TX
	PQ5+Fwogxzk7nS4DkAkGeXnkfaBN4DE1pBpHtsBVeyAGAHmkgZ8C9WiH+6ucPrLA
	QRK4d9e3kJb5lBvgqRWsJx30c6psc+iqOsgT8Md05MlFdYckyPmMzWLQmWa5/Mj7
	y2QAyw40axdS+PgIP4/D+a7eBkCSk6kIZWLAjcKYjFqMr23NqLSUp1dXaFuUhV7N
	r2aotNzlhiuNjt7HfHcTJWnAVHOC4MMMzeTKBoBDSiH0jx7V5FZ/CO5Ydj/WJeLp
	jotya/9Z/Xndfp2fjBugDhX8byijQPBztbkrpHFagXEcggRtCxJ2rDyqBNH902A2
	T1WMPg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmry3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 07:03:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso646017a91.2
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 23:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799826; x=1797404626; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
        b=NUtTJmnI5C1Uw8mcyeY49a+e57JcqT5spE5oXh9FECNicIblKOVQR48dz/ofuEiOaY
         8iD27velVII2UoiikZn/B6eLXF45eeHNEGm7g6ixsUQqNxh9zcRr9Cml2WA/tHMPbgYq
         lzrkgO1igZjsA8XI3mVbt15yFHHTELkb+D5nZoSqCZuB3LTPWBn+Dzhh0mdERH0kp3Dm
         wZLoDn2b6LKzUGElWYyzwQwVxYpgiOPSc3YFOJfb8yQ0B1hlmeElDj0rJA2gFED6p1Jx
         0TolJj77ZWUMiQYzIwNtbv+kYCzVtzZguKBI334qVyXlN3qs2H0HK5+vqyqokXRbnGla
         D8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799826; x=1797404626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
        b=U1MoUz95yhyWutOaif0vKmvvLQkic6I8H1fNC5sTNW4Px6TSH1qrqqLKLuvXFhylMf
         CrbDoK5kKujbRihUfoexZ/vQSKZrNXe3iz3C17wbi/OWTH041Y4tyiLpHYKjSvgO5rVY
         kyvuf2W2cO9CaYg8KEZEE2q7foUqWlMNZKKLr4VhwiFduDFkAXdmP+58hqpmei330lE9
         p7a10gutivMwSj2TSYrTsKA1GMCSDWeun/vHKnkBfC5l9mpqekAgTyLZEi8GEnat72Bq
         aIHHhlu5zC4ybQEUq3qHZWSF+ffAidh5EI0DQN5WV/qNaFo7zFFCYg0AY9Tllkd72e6G
         Fsbg==
X-Forwarded-Encrypted: i=1; AL+hErH+3/Rzy3DVE8Gm234yL8S+BpkKwDLre4Jr6zl/QHrmGVPdcoQHH93v7sRwt0shd3kh1CC8RMnkiNU=@lists.infradead.org
X-Gm-Message-State: AB4q+uELtGSWKqQL5wmeLmd6F2eXKgtpSto08mzglpNfXHeVOHBbngKB
	qH7y8ikt+Wml2gfJuSO1I0mF+0DmInl3dYziE8pvKDJ9bpG3xtNhS7ipHsVOGZruSta/xd7nrGa
	O5sgvcFhHgScNzclmLncy9l6Mno3ejnkTVlsJWdhTvBeTZzjGfUE1fdOw9jOY8Vc1q8jd
X-Gm-Gg: AZFdTZcRq3Mm7owdNNymjpR/CtUZTzmomh5ImtMK6BLkSQXzU8cGY/GeBSIQAF0BH+m
	okZQSOsAdg2VRB2b+ZAU/Ucdr4l03IZBm41EmT9pTLYVs/7GcY0t8UL0LrL+d93l5/g6WngUr7D
	ld9F8YDTLmVgAUqt4Zz2YpSurCuQHzQHJk/akzfoFSuTBAPbzLV/+7p6xSTqnDS4DifQKHBva9X
	/mzkVNuntG4htX9SfubuchNNzbV3WVcYUdU1t/yCSz/yvw7BO/E105ax+3Mb78RgrHBlV3PVzmP
	fl4Yp/0/KISe8accuaOdOyIl2MK2aX4DE8IhLKpnTisDWdq5AiXYNSEc24Zvp6BZ4gAFeOFgWUb
	um5/2lQm9bEjmBvarsGn3wVYJszwFdk2ojfqeKN48iY8Z22p/g3PI4DaWyBAsv5DDPJ2Tr0PIHw
	==
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b86f3d13a2mr2267206a91.35.1796799825635;
        Tue, 08 Dec 2026 23:03:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b86f3d13a2mr2267170a91.35.1796799825148;
        Tue, 08 Dec 2026 23:03:45 -0800 (PST)
Received: from [10.204.78.80] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm808416a91.4.2026.12.08.23.03.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:03:44 -0800 (PST)
Message-ID: <1a0b5d95-3d48-43b7-a0be-2f7522ea839f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:33:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
 <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Language: en-US
From: Naidu Nama <naidu.nama@oss.qualcomm.com>
In-Reply-To: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18fd52 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=ZOSiu7E6OmFIafZOK2AA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: b0GUP6U8E-BbtZYx5h-5tv0KFWrEMPXr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX9/fpRhWHxjki
 h8+iScRxcuO6SJ9slRKPRYrGHC2bIu7Vh9+gNeO+oxz0X+J5xAzZatgq8dvxNEqaPordT53t2kN
 ws9l32DyyXU9XqMKw/I1r8SYt4iNaIc=
X-Proofpoint-GUID: b0GUP6U8E-BbtZYx5h-5tv0KFWrEMPXr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX0EgxR4zS6GfJ
 gfJOMcRXw75arwXgtcT32CSwnHBlb3sKhgmg+w94zf8jirhNUNJ8rQc1v1iK4QlZXyb5bVFXWmj
 sHC01musTx6oSfVolSCGubz9CZSRXa+ibRo/sDv8YigGDSAqZd5+hX0VzhUaQRpZh5P4e7UUEWo
 vq2KAPWOggFPcy85aOz4qukL1CqoF7g+q4jbTjjGA4hFDRJ4efQXTP1UBicdkMjJPqMPSWAu8QI
 ZKC2eG2IswKAaOBvLjfJNXwawWUl/7Y9jSwCBY6v1cfLSqjV/8rMxMmEp2G7oq1ovKfkf7BTuZ2
 i/Un8HbrQgrNgPnx6fB/J57NKLNI7ImxBOnh3xNIx5Vb9iNTdk2g9OHfP5WFoQ15FXoKWeULKon
 UNUU9OydWmxtEqEiKc/OEQ8SaZ7sDNtKbExYwSD0om8qqOsXViS3eQZ7i7Ao5MRxwdBZ4UMKupZ
 b8HIYXdVwn2oFu94aGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_230350_666632_B9EB6035 
X-CRM114-Status: GOOD (  11.37  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 07-12-2026 18:26, Konrad Dybcio wrote:
> On 11/27/26 8:20 AM, naidu nama wrote:
>> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
>> state, In this case avoid runtime-resuming the controller and
>> attempting AUX access for an already-plugged, while the
>> PHY is uninitialized state.
> I'm having trouble parsing this. I think I understand what you
> mean, but I think the message can use some more clarity.
>
> Also, sashiko has a number of concerns
>
> https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

I will address the commit message and sashiko concern in next version.

> Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
