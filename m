Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC526606A687
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 12:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P3F6MDLx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfAiU7C2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cRzCycWO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y5g8TCq2mD/V3ipffivQ+v/8nAD5TiJcWEbqjCuh3Fs=; b=P3F6MDLxPYezgVWNzvVDwdPNVe
	g4rmBq4Wm7N4XSJWJ+9U6ghiA0NbL6wo6xfb4rXx7T0uK/7VOiKsjpYYs/NIdkWbu0u0rQG46q0J/
	/iFHoRN8U1mB78aGvRy9QivA638Hn4SFN3Vr4M/G9ndV9MUG3ehvpaVhl9L1FBwKsAByiDDQlKGzl
	6Z2cy9/CjVlFPJknm2opySEV2/E+tExaQZCr81rcdU3nBi7SLiJs11gBLz/TXm7BAaNQnHAdOFPGX
	k57LGGj1T06t8ZeOMGutlk6v3aH/DH6m71R08LTqI0ZDgK5fF5VbIs+Ua1x914Z1oJQA7YD1RtmZV
	Pq4stoDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYGb-00000005iXI-2dVU;
	Mon, 07 Dec 2026 12:56:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYGY-00000005iWM-3hcB
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 12:56:28 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ09k1528302
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 12:56:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=; b=YfAiU7C2t7iDeaPq
	dSaZK3up+5VYc8Tr4UbtMiapcMp6bz+vmQOXbPud+VJmwYLxEbC6wrR9uVS8knIS
	HmL3Ctf9AIIvsyXSSD9hJXBH1WBMuflwgNrq6XObdbORSUZ36WNiAI+1Qtyc9rGI
	97Y5AOeit+SFcuSbz3d2jgEzsCCsOJ7ZuZayIzWK6nsM0xB1WHyqLQnntbw54OUl
	5JElm3fw9FwULnPAMBKmZ+/kvFSUBsukNuvbxu/NkSz2a+3nfct8zItVuF8LbmKM
	rz1ZwlqCbghzwDVX8gCtwisUvd9RTURHYbcd8riC5VBFrWCj96JZfPQppDNI5Z8u
	Es6L7A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgk76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 12:56:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6516511cf.3
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 04:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648185; x=1797252985; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
        b=cRzCycWO/7tP+bIwAJDBzbfQDOVw5Nb/RZZR+WXjme72CUzefXEDXyr8WeIjh9VkIP
         W8NdWniz44SEjiaLXs9JmBANPFsR3ncpOzC2FI7p8UoVNJk840Tnz0njRzWdbZq42uTW
         pb3VJMh4IQNqtyUcHqnuezfGPZTbPZLqjt6bz/NRmKKuNW1Jgx3/zWuzWrAZgOr2B6Qs
         WlbVu5nHRGQ8UoY0dqixARH4nHfJi4bbByuL23kcdMK5G1AUfdOYYTk2/7ThKpmheGWD
         WAOaN5cQ9J89qwsLxjoqXJR3G5HlrOeKPcFGVfaFlRi4Z1jurDd3lPnKuTsVaBVKy3i8
         rmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648185; x=1797252985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
        b=qgOu1OXhdMtaCXpJwSMrOS+6u1Ze/IDnwhCSXkOgRoBkmrXEw0/hqyR+AuuKJaD0GL
         Q235P5RNZl4j1X7d43NznFk1jIYFi20QydaaDHMfgvLY0mC5Cb+AGs3Ylr2gW7mr4F64
         c8+BYGr6WfDbCBSbLJsUOWzVhWIs25WZ1qeT3i3NV4Psf/Pp4zbSGbP8bH2RDWoVsmFf
         tQxA2lSNTUIVOeUfqeG9ZSp3th3NrN8+I0CqQKQ9HA8jjg7ff9cBB799Y9HasAvYNEzV
         fpBkReQZWtudlFLaqhUKt0SCrlDM2+mkqTetf9aQ/skc3mslpF7H+7AMGOk0iBsh84tr
         Ammw==
X-Forwarded-Encrypted: i=1; AL+hErHKK9by96HiZhdwVrsLm5affXe6VjSyYfhB0GdzC+tM+UfcxNwVDcZOu5DCcK9ZEiBMSboJ4xwKQjY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9FruUlNncrkpeTpqmmejBjdyOS4RTZE4Rsn528MlRFZBYWt3/8
	tTLIno2OikHFLzX5QvhlgM+iJThiOZfSHjjCgq6yRyQE5MgtUIfCgASSOhL2aFH64mX8VUMKf9r
	JRp2P8J2PhHWaDN1HERdd0qUnrF/73mufN03Hnv4Q1uvp91+/U8TLeN4U8g6Qo8lt3ucx
X-Gm-Gg: AZFdTZc5okN3zLCuPLyMHTdCZ6NvoM9iFdektJ8+zKUIjZfkmppepzQsYJ9mX1rdcJN
	hhLDLHw0xgk6fsIhTKJV3wq56QWhAI4Hz/zBdeS6o8izlbIX/ywhPxq9CusmcJU729yzC8oNt7i
	ECMOQaMeFCtOGgmWhYFSgDiMcuG8WJvbOX06B3btz/ii6AElXQUGWznTu24GRD3BeK8u2gPVzyk
	BMk/gjpJVsT9qo9hUSQ1kslpvYzoCxXdpmgZcXM228/Ui4/dao61b/FlzWel9lv01elT0lcsubt
	9KfMTbZbvwUdfF+9ubdH4RcZa3PYanomkTVQGlgvINox4dkOWAL7wn2BPOUhJmaLl9HaVXEkcNx
	rtE9vOgXGdbJW/svj5C6bs72icPIVZSsBb2QrHV84V44i3StbebyuGWpp3dDq/xlO1DPC5g==
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e464990f6mr121311411cf.4.1796648185148;
        Mon, 07 Dec 2026 04:56:25 -0800 (PST)
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e464990f6mr121310961cf.4.1796648184609;
        Mon, 07 Dec 2026 04:56:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9296sm422927366b.9.2026.12.07.04.56.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:56:23 -0800 (PST)
Message-ID: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:56:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: naidu nama <naidu.nama@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX7xAQJ8l0r1dk
 gMpMDGkvt0JEHJjJuvP2qeoP9/qg55jdaFC4iXPO3CTrgFPCvDxSUS6scNbZWp7IqaAmtYCVYCB
 91KoCawoB0rge5pmBhllYT9Ssykqa2E=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16acfa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=aZkOd-TwYzpFp2WAMfEA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: Wii8rcB5faZMXAACfm7jXoUn_XgUR7F_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX/XDuh3iPE24t
 dxXXTj2g5kc982MTzCmV/xMGigb+huoXrmY6+0yfJdQoCKUyok7Vx8wNGebW/YBNSI+2e1Z38vD
 JhdKEcQkRBqnKgL8HVb7hWaQA8/mrjO7cWz3Zuxl0qdlRxfP04DL3pRzdHkf/y49oRkBdhdqFIW
 cB5cBFl0f4oyULatpXSsu1m8rcow+8dPCsABFM4oY88XaVMCbD1RQpW7h/MpycGzXiZ9Z84u0wx
 fzkJpEOAE2h+jY36QmZlWzv7f38WpqWLVrkqwDteI1FjikFL5WIWzVl0epbXcBeAqGecPmMblO6
 JtxhwrjLpStXbGHaqHoJFNQQGXWsho3uJu8fIZtuwyyZqIiBU1oClUEPMe1mmO5DypU7xYjWbKM
 RBJyXHFAGoZuSWpyPVFp2ba6B80YqsYNX/3Lj4OFqGzOhhgZQSKGMvm/OJY38ovdVvKZxu3Iwyg
 ZHzs+ukIc2VTYnXDxTA==
X-Proofpoint-GUID: Wii8rcB5faZMXAACfm7jXoUn_XgUR7F_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_045626_928242_3198BBBE 
X-CRM114-Status: GOOD (  10.14  )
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

On 11/27/26 8:20 AM, naidu nama wrote:
> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
> state, In this case avoid runtime-resuming the controller and
> attempting AUX access for an already-plugged, while the
> PHY is uninitialized state.

I'm having trouble parsing this. I think I understand what you
mean, but I think the message can use some more clarity.

Also, sashiko has a number of concerns

https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
