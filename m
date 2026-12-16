Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2988A606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 11:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P4LiDKze;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8o88Nw6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OW8M0ZShbUNp8ta6ZWGWPFXK4KewzO2EZLDk0bJ3W9o=; b=P4LiDKzevhkVZ9M2scbMoh3ea4
	ONx4pwHmvD96ZLRz2fHrB5giKL8lgiaPxd0RYazfiDEb4PdwfPESwRhcOhsreNp1HV82JjjCYB+ts
	EwNu/2E8yukXJdkge4/bMJBBwAZbWlJ9Uqmzame4xLQZ5K/WGTMfatB0XFsr/2cpPbsxi4i/hP66P
	cE93a9AXRZCDU/7P5QIIkJ4YDdv8mBB1tg0A7I+yER5XPxXu7TRZtGSqJahW58Lt2Z5XRx5TCAadI
	8FZQwkUT65tCspatbbEDebGOlvCQQaj5cUu2TsRkP8LPZZyzdVQES/BdQbO9Qsh7XBwByHbg/N2P/
	SwlcXEQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnIp-0000000Daid-3ogI;
	Wed, 16 Dec 2026 11:36:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnIm-0000000Dah8-3Kqx
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 11:36:10 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBP5423391
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 11:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rCHI1iQnAnft+j3WCql4QxZC
	6f8WLapSskjeW29MzAA=; b=FyLYWfS6gdEzTnhdLQF79vtN6qQO6UoFzn/Ut+2c
	TIKdFaEUdvia+FJ2jzq1eN5o5lkWcVRDkJN20Z324oWQu8aVjkbbcfDgNziwqIrb
	Lvq1OjPG/wXoICwRmR8l3FLne9QB4OjQLQbwspO4uCzP8YVOKKBlSnI+YHhBpDeL
	K+Evo9lbqKDC6WcTNqLymvW9LrSY2QoGwAdnwpjKK6QBfIjWO2Yti4neKeZMxoZ/
	yKvr7oeFOea23gj8kBpohNDweEtsdjrUfiJtsX+gtbfu+i+/QqyiEcQalTPWT7h2
	x5R1H7NzGfnTYX0/4FAE0bKAqjjW/hXOVsyyGBzUrWj/Qg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1skmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 11:36:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639f5so322821885a.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 03:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420967; x=1798025767; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=E8o88Nw6Udn2CymbK10WDri2kP/QmqxyI99hMXcaY3C5hyhD2ZDFlWBIJIzhnxh16B
         qqjR8mO8e9PnVv8NCtL6oENgFTRi3/NtL2K3DYx06/fZePQF6nWa83xIq1Yuq/6utZRP
         UCc5aqMW18QUz67tdtPm2cPLEWCnCZovhmq+oSvt1rbgTZkzuGmmgQwqosv//GMpboAi
         b1mKX7SpnQ0dDc2BOGVoTGNexESXsJ7zmtrQ8C/EVDyNeodGUvfV2eclZs6q7wgx15Hz
         nl2mH2ZNBwV6/pBYXXzrSoylQx+gKR7qcYqzrE2RRiL7EG3d19f65wpmtFcuaX17FGAI
         KWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420967; x=1798025767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=SOs7ndX3OvtEhpAem4tFGCIRh82ZoXI28LkTWfsKiY1wSLnHttvQuauuQ2aJkwwXeR
         AT7Q6C6f6ty9uXR/x4hkaCXTYsb/9iytDOU7gIOyW6J9etuPUlC+pHT98sNCI932X0us
         wpbOuNmsdmseoSjC7UgozJUhwAFUvkW3OfEoBSmi8TVWCpnbDcvgEHaT/blEB2zGLCyd
         +XCUsGbaTEfWUF7XCdEbe0hPrM8HUq6Zj6LajtThFZsWlnmyckbPd5FGKrcEE+Lqs5Sq
         m2EM5yOH2ZwBU1st6R1S/5Pi7NPaQt8hNBA1oA43zDH91rbyRqFOSP/UnG0LZB609Iub
         H4Mw==
X-Forwarded-Encrypted: i=1; AL+hErFmPvJFCi+5cV6shgyWKf2iN8rahU/VwnwNuGEGoC4UanKPSn2kALjYo09y74eBqSGbyoEc9WzBiYI=@lists.infradead.org
X-Gm-Message-State: AB4q+uE/KGUrbg7DZ/xe8QaNN8HuOemmpR6oSIVYLzOQsga8tGv+8Nti
	3tFub6WVo2074CuF9l8uyS4Xnn4eMLnLWzGSuDo55pMN7+g1VaYLoYA5R4IgA1G+OYErDzlZvOb
	8BW65VIWWhaL2MPDxQIQlqLAkPAhUM+XaSyOdLshE3TyKEyUFnkrnvM+R9+C7PBTh5KQY+yBLVl
	5+
X-Gm-Gg: AZFdTZdW21o5Gzb0VPP9W+DycNTHchEUXGtsHYHlAgEFi/QHZZaXVDB/D+QN8LlUdG2
	D0fxQ52MLOGP052V073s14TIlcI8HvmfGf8lTTAObmyMug9cZHvOqhQLpQYQX7HykvczHambPEz
	7OxEutBXZslOsaLN0iRTzigkWGQw7hW6hzhBgid38gdXWQRqlZ4cxr/wz1jNIt5UO6FSwpYCMV/
	pYP+wQL63zpqJe678ysw1dqfNs/i0wr8kFOeotY4oKcFEjS8pCehA7IAXj2mhOsp4+6o1URH/PF
	Yz0Bx1bAHtm/rS3QDb1OZuP0maUc2jsZcLAesQsZaj3DPbXm0LSIMA2o2x8oUn4PPvK/SMNReQ5
	RdzmcrNlsLkwp7KmHJLTraxdKgCVbnfgoPP2MDmj+Al7nKMxj/3r/RknsRoFo72Kx/6mm5QR3iQ
	M=
X-Received: by 2002:a05:620a:7004:b0:94b:8a9:7aba with SMTP id af79cd13be357-94d8042be9amr278355285a.33.1797420966955;
        Wed, 16 Dec 2026 03:36:06 -0800 (PST)
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27299821cf.7.1797420635041;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5286958f8f.56.2026.12.16.03.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:30:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
Message-ID: <grruv3l7hacrkc67eqw5d72g6yveh4vcuxmvxmdrlyhvxmcfmx@rso5tp3sbtdf>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX0k4AUjroQIHE
 V8vdZlBYK/qJqZDxdsfZ8gII3/nJiASqSGXb5oAUPAWfHDDw8hRwUcbi7nc9eBfh3rsQUjPBmW9
 ugwlvW1kEE0OAJ/b1c2ZV3Rbnj10cuKhjonrW0Xx+TBIZEnloTUg0LkJ272v4SVLdOelspaXvim
 KWslKwToaQN2yCoBSPMPbU5MMgqc/gddgzIenbrqPTT/MvCjLkxknSzFiKsEDWytJXdRT4TitiX
 9ULQV21oEzo6U3Plc2KXKYDO+BP0hrz4j2gJMxVp6fgGABGC4mJRjon/gxfztrQwe5ZaQt/z1Og
 i2TSkCnprphCz3gp3X1j9TbQ0RMfGxMcgcAFyLi7ld0uT1VBI50WOr2gQff/7LNRAi8yejK2wXH
 iolcHQzTp6fnaPmlS035gPqp9xU+ZKutc/rDgOqbGxgaXZYeN7InXw78oC2pyg701ph1HhlFdyc
 kVrbUXs6Dg9XfD6HhwA==
X-Proofpoint-ORIG-GUID: 1Yh3kpDsUM6jdCpJTzualz88RLXOnocv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX+2ymV3G/8atH
 6gCRP/H6UvWfMQI68e9OyTPTBxyKf4eL/w+3Dv0b5Tag2K8PF6/Mb97tdew6N3oE41WBvS6wkNM
 UQD906BG9WXyr8wfcvvXLpT49RzUNeU=
X-Proofpoint-GUID: 1Yh3kpDsUM6jdCpJTzualz88RLXOnocv
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2277a7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=xILP1kl06CNe8KIXFOYA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_033609_053424_F1AA56F5 
X-CRM114-Status: GOOD (  11.52  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 20:51:40, Dmitry Baryshkov wrote:
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
