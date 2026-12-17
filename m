Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642D0606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 14:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LHxr69CI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vtfk8fLK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFNNn9rp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lK69jfJIIv6hWrIk64xoIDFwbXJOBzcrldjatpQnqXU=; b=LHxr69CIglR4iIjQ6OUotjviFN
	1roYKEtBw+Td/QCLD8xr9no2cjARiuOgRoQ6Sz4xI/tWJJSQw32/b8CBRID0E0bWTSk8LmfutiGFH
	OkCO8+HIz3mXEM34Wgfu55NDmK2u7+NsXIcb6sx4BsEmf9LiHV6xKKV9YaaGYbKgjgjWBKdiHvomb
	v4Z71Hk980VREHaqDH/hTi7B18VPf3RYh5c28w8xOg2owoiPfpjZG53wjdHU2LNoabFB8N00XIleJ
	Q/16IYtb0Aw+Jc/qdbDCixFWaFSGy/6t+SIFystlFHfCIERFfaezQwVFRuVNWMi9xDUKW7ZFtAMNJ
	rXH0xlLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCHn-0000000H0df-0YkV;
	Thu, 17 Dec 2026 14:16:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCHj-0000000H0d0-33tW
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 14:16:45 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQsW3289233
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KOW8qe2K9/zvpwcrKU+YQBwe
	/sOzjOgDVcyvXu1DDF4=; b=Vtfk8fLKKwsFZPYhB40wvecbmybpo2VUJxKoi9PR
	IpaLtqDlZ09skYkH6nJqtRpumGPFXxotIquBslOtl3TyDCgyg/zu+nxPM0gDY4WI
	1NUCzosFwtSdnB1r9ddZU7/p7MuIexdPbli805oqrvj1aw57FBsl7ZifgX6+AfeE
	+eU9NO1IGH2MmwEmFBDAzfJ7qT3gw+TEh26+Whvpx/mlWJ62NYe5ep4M0tVEbf+X
	77eCts5b5nmYLYqZzHMzVPIS+WDo4x77lJFOrD8jCKcsaa6JtQo18uZdgHRsIhkk
	5QVTzBoywje+3dVca2k5t6HA68mpKXY3wD4BTcE0ialtxQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhk64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:16:42 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd7791eb0bso5980137.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517002; x=1798121802; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
        b=aFNNn9rppman/l7P4iYnRwruiBFDYVq72mWKOkHTXXkQG2t8hkjBRIe/CQXgiYHCn+
         ceAyPnqWFYfYAO/B08p8uON62UvEH1NbXyrqkhVGOJuouUJGnnpbPguIQtPcoAFZA9kz
         97E+9/kTZ0vwVQAWlztY6kdZJAFbguqzv4xp7pLO4TVfT2DwgjywoE92EIexhNv8qOwj
         XBpzeplJY17dkBmDrk8GJDQYmwzqVcvmJO7bVAobTlTa7tOhVEi19DWl7bjg/NdaYjE3
         EU7/ZxC/w8XqaaKrQsfW0jLDdcRXe73N5VY0u63bpR8gihdyL98m8KFHPaD5iuz5aLJ3
         iJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517002; x=1798121802;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
        b=pkga5NVK6tUTRyE1omKpr1VUjScvqDUlQExQz0IUFYH54MnnPCVVMq3pgJ58/aT6tp
         SMBhR/Bp+Z92nMahjYrEURo1TmG/ceT6nPxYV6+RMTnTKcyTcc/8R5uljL8djJl39Vhr
         zT1VzprYZrlvWPAMLmCthRAj5KJOjHgJAO5v24nNdYjrSrkSC52fIcHf5M6RdknMQv3R
         ZaL8z0I5Q1vTePlHrN49+Jdl95HznmDU+R3V0GG3PLgSrp90HxiRZ/sQxRrJI+EFo1YT
         McvmqfsEhnJxd95K9jwJd4AAdg5M1tD19SDsp+DcKLStUj2Tciy7qG15UJDmjSqwq1mZ
         JuMw==
X-Forwarded-Encrypted: i=1; AL+hErHkyfB+XqV3MAPXaTMKl54ERijlLVn3thrDPmFzAyRs7EjyB/L/FaCwyFy8sNzZ8pc/9Tf+3fZZk9k=@lists.infradead.org
X-Gm-Message-State: AB4q+uEDPKHGnQf0QXMz9UvJHPg9HYSAsMyGp++GN0TQMh9GJmpLWJpr
	3d1bqwzUAQ+nvLcmfKX7y/IW8hDDq1RiIXSUSkcdTz4FAKkzb9axlhYCbWsmy+rghpaaQjdheSP
	JivsbodlXzr5z1yLkXedJtAR49JQNHbdIW7bCReQ8y/meSzQZbHOV+C0hB3OhyIEzcnl5
X-Gm-Gg: AZFdTZf8t0D08BYdPP0xx47QpIJTo2r2h4xBeLmM2xBTm4C8V0cuMr39zcXWlG9L9AZ
	iYKimCIVDC0v09rca3c3xfcwSDEQcfq9LhTB92qI/g6Vg6ZbXrpADlZlGQ8gUfFpv0XpVuViGT8
	iiLhUtW2Wb0BRKHjg9PfiZwBaGDl93E/FgNMhs5XwMzMbpipETblK3gcnjsbfJmGlAj0RgQqjWx
	ZACj58QoTq0SElOkJHYEyiqF8z9w5E2i5CE2qDEMn/bGO9/rwrmMRaYqEHOeB6tcfEbyT4QKP15
	JnGT9mWw7RmdSzTyAd41sbzD9qn4NkCKn44EILjRldSy6iQmVBrCyRnqi1FucE3s21SCiqxSEk5
	9iicE0VpLw7euhCbAgWtTsn4HTCXLKLURQHfUvI2dN7/Vo12o9EJDu9LQoTuZxhT6LDqo3MGMf/
	os
X-Received: by 2002:a67:e709:0:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd6c1b03f0mr468038137.7.1797517001014;
        Thu, 17 Dec 2026 06:16:41 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd6c1b03f0mr467917137.7.1797517000178;
        Thu, 17 Dec 2026 06:16:40 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm258154755e9.10.2026.12.17.06.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:39 -0800 (PST)
Date: Thu, 17 Dec 2026 16:16:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 06/14] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
Message-ID: <uznku6uff2c7amu2bmy4ig6xb52ugbjh7hz2wuks3ycjjs6dnw@glplo4rlgqc4>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23eeca cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_BKhPYrBdyKleTogyrAA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX44x7uySaFRve
 tYzJmE4w56IBK5Wd0KK6zCjZUzzpXFfc6AwVYCqJu8eSgc29rKqUMnnxQoZP21q1s7FsIGRkpdG
 n6nqooMSqUCLOty7n6REBwso2cu0t3E=
X-Proofpoint-ORIG-GUID: XNvoCNqb9ITHKRs4Tlw0mCoeb7uBOG0j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX/CxbibJ9pG9Z
 8vdDwdMYF2AF0iFKOIIeJn8N0l797ekyXsnCaiPRn+tOK2wZAoEtn/m9xEEP+gupQzvaHLrmJSl
 z9iUw02z+J68FHA+6ZllU8T8DyQH2D3cFtHH7+cbtUKTzyzLHbGCNhGSFaJb1JjtzEcmDnq4EhY
 5NzeS45HUUHupRHOMomBd57KjjkJf6bokLDMLzyGSziv1qWI2GAWNilSI46OO3aVZ4fELWJsyBD
 QUre0fnkWxSNZm+KrTA/ejIrW4ZRmOUu/osZqJxtUks9wDJk/4bxjc9qa554BoZvLd/Yz4zXxoN
 5XaC5dJw9K5q9oTcbikuI0eRDpb7WHqTpQLI6YxTjNuExMpmm5fFvR/4UotFdvPej3ViSghN8Gw
 JfkeHj8ORx5mxZ1W8LLt+JsjLovrSfT1xDoqjKZ4TWrAQAj2ymGTpa9qvx52GbhjW/OD05rp52v
 oThS8OaER850wql5cvg==
X-Proofpoint-GUID: XNvoCNqb9ITHKRs4Tlw0mCoeb7uBOG0j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_061643_774249_2FD53C6E 
X-CRM114-Status: GOOD (  13.84  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 19:14:44, Dmitry Baryshkov wrote:
> RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
> GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
> drops the override enable that was set just before it, and since the
> switch to FIELD_PREP() the equalization value is also programmed one
> bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
> override disabled.
> 
> TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
> for a field at [13:7]. It is harmless as the amplitude at [6:0] is
> written afterwards, but fix it along with the RX_EQ one and use
> FIELD_PREP() for both.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
