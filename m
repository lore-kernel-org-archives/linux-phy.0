Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B718606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 14:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OxjGIznL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwV8gFYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hZUMfk/7yM2pR1RwIVf9IjMKZ0Ktg7D/lEfz+b/diuk=; b=OxjGIznLnv7AzcoCc0O7oHdce4
	wTMFxmpNSMAGV81OuVATjzYbI1sJk5BKrVnXECJ153t1RIp8lfd47q9cZyyZaABWwOq42NylD+Uru
	SsKfNYBAnYq1ZMlRR+32KxePjaU4HpDwmA0a9AxsUUujAGV/iRvAAkvnIuVKjg7MSsv+vKEStINDh
	Jw3YnKROTXlDvi67bWYzDBOtUmW+Tu3q7EDrWAlVI/MOaCWF4S7MeSwewqiGE2nhhPbUSWY4aojJU
	xEPF47Lp2igNTfFfNqBUvXjbCOo+JeuQ79vk5HiTzdAFRB9wYksaHXVPmujhMLKa1W3Z+NLidk9t+
	kOSBk3Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjT3-0000000FFly-0Vpl;
	Thu, 24 Dec 2026 14:06:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjSz-0000000FFlV-1QuB
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 14:06:50 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3S8Z1811444
	for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 14:06:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gBIcyP72NX0TO9gfeyq4znkw
	2lxdVNf3PvCO7zQ8efM=; b=I4Fx2a5jz7toch5/XWgXRh7Ds+u9V3kUJYXo0l0c
	G473LTgPez1i5mN4AxLcMU0QgL8XbcBpFtUMYFvWCOZeh5eJI3JbrKINDI/A5u3o
	sIwYyTpJrop5KdFqymEAsNPvnLF3Gz3ZQpJkxlIK1nEmXxiWL7gMcAs0f9DD98bs
	LnLQqI50WG4KyIGFqYZH7iDI/aA4riGt1nwIAkDAHtV7KzkFfSbl5Hc7eUoA6qV8
	6mF3sW2tg/l64imzJNNZs4iF3rRh2XNz9wRqF4pDobmDcMlbWg/HroBaYyn5ndly
	HpI3I+Pf4QEm6/hg9ZMRusfXEBiJat+XGY8FUzbRQR7+6g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2788ecb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 14:06:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd84a47263so228059137.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 06:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121207; x=1798726007; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=dwV8gFYUYojD8fMpF3sulYIaN7SvDQNeGDCFYUFs/5zrGCaTJZK+fmxooNAv3QhfaJ
         i6KvrO13rW7nmwU5OngXEQfWay2wI4x5G7kbNRtxHbXh70ELweEnb3T/otY/qZF/+DPx
         pDQCBieD0A7kiSuYNvxGf4goQTPwsHomyOwt9kvVeuukP24dOXHijgTK2yZvqcUIMtmx
         A/YzFEuWvekf41lqAf+ui3MsT4ajerp42HFp/ckinBBV731ezR8fLRhSr3WNAtVqCcTD
         Q6NmlhmeMuyl9ldFXLeWCVFUqnl3O12Q4DJlz8yd9JBKrPhTwnP0nDFDsV1s0hKWZUJI
         y2lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121207; x=1798726007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=tGDK/UGOLZPAaXJ5Av30tKHHhQHhgUhIzwFUOJu9hJaxWgSoieZ1lRv0avnLZOrJWl
         dty6fruISIiTKqETmLTGhnQDE9amh8QnGPbX2YKxrerqBMN0KuFsqPorWM0ya49qtmGu
         +7eSkRJNuHQt8AedRx8JeWTVi0wmTxyJ965xiFGnP2gXw5Xy5/cbHZ91B8YeLNUnLQtk
         IAjiBoOFdELjnQD9z/bzRzT/fJ1Nquiwy3x8IHhJFCc2/vIYcgCzM7K0nZXS7B41d00n
         ovy9/ilchY234cjzw6iFrBq0/MBpF4Iahm5sUE1DFae3HVUIiyE2/2ClDiwulqJgo/Jj
         6Mhg==
X-Forwarded-Encrypted: i=1; AL+hErEMpld1srRzUQmLv1y0gNo/vH3omIloA9J0HwQP9gg01mdax4M4XTAfOOCgO+GTlS2+mRxt3Hc2MEk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEIpx7TtmbL8PIyv4U4nJs48Ip6/u7KuYBb8kLX0myTBHgWkDiN
	MN2yblTEACDc6yhLDBpJaLHUoW+CDmF98dK/V5jIGKz6Pnh8AsYC/Cv+7Y+zm9CB5aUHnXF5xDr
	nBjH9fWunYiuUC9/gzyYY1NBzlMQ6WMnJ8kiSzmQTDwf/UfNSoOZ/TrEXNdpBIVtIlwgGLtQFQJ
	TZ
X-Gm-Gg: AZFdTZf9v4XVHwD5bxCG9TFfn70wyBoVBp/+heKbnbwwM47y2QZD/c3c9yOsKR3bFkv
	UuQtdykWe6BRBCIq30ElhWIF8g7zrkBpWdcOA8y93mCy/6/efqQtHVsut2eq9JxwUL5xQQKp5uo
	4mcGgaD1yHHTdWcfh5yLq1iiIH+W3EMbHXvv/GqdXRSlxho9GfVfEkyKxk3ysB+RWCYhRRCQRwY
	aBWS6mH2xbagauJ8eBjIP4WXMvyI6K4ARkCSYoBraWWGjQUdu3bvvTAkHZNPrPgWUBg7tWCTDEq
	gB1QzkyfS3Omt+a0lYYtcu/yEZwRThSI2UIF9DJHB/q9864bneglXsH6duJ2wET964bFj/LF60R
	v5/ioQPJQ+GFaXUmBKn6MZTZ1m3kmXAORLbwimfU3lfJFGpKGOpuRwa8q9Ln3rVYxIe/X+wWeNc
	mu
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045760137.34.1798121206804;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045682137.34.1798121206115;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm357421235e9.12.2026.12.24.06.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:06:45 -0800 (PST)
Date: Thu, 24 Dec 2026 16:06:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
Message-ID: <jkfpgse4vdjt6d7h7fd4r6spfube4o5jctxwcl5ogqovp4njnl@gp6xw7qj53mn>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX1DtiDKDMbT+c
 wJdKV9D7UKd6vtLOqclmSVBLrCf3qFSX1ia7YeA6LpQY5FSPMyEd1UGlrAx22lz4Ys2JwMSI4pf
 0/1MAhZ5fYwhaPtL1vtCli+VzrX0bw64KjL5Z1/xA0YCU/5bAhpzLCCPpiGLaYZ7bBELZzFGiGp
 AKxbvU8bCAPgFaOdfx6crGTsfGRfozw+lULgnNymtybW/0t1Uvyex4Ce5qOKLc/nYY8H6xyt56p
 22KwjjOug38g0NxtSv4U+c7S7ka2lQJn7sgiJR9XW0Co3wgZj9MI6xZFKHMEf5SdIW0bhG1LCE7
 5uZ3rWBTC8FnxLwHd7D0HAMC8ifaiJyFDLPO6SVR6ppv9qMb6DYKpP7Rx4E7HxAoqCELRKHhMep
 fbsQ2OZZQ63L6b9ZGipR1SKc+g7beB+FC2Uja/9lFm1ER9FM6suq6REGK2GHKSoJZHN/QYGoasr
 BSbHPr1JALv4Drpkezg==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2d26f7 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=UqJ42D1saUgdTbx3S3sA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX9zje3S2Aaigt
 k9vhJ6ADwQja+nPAaUtCXnzlRygDqmG4j4NSHak3NNzs8nR42ZGTnEoyQOZakUlIIq04cRNUDk3
 Qe8m7PLACHfsL/XPMmsTNJ13G7LEkAc=
X-Proofpoint-ORIG-GUID: kf_ADLzhSBHQDzcwa_8toh7p6kkOCwGo
X-Proofpoint-GUID: kf_ADLzhSBHQDzcwa_8toh7p6kkOCwGo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_060649_503288_7CB2DD9F 
X-CRM114-Status: GOOD (  15.63  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-21 15:03:33, Krzysztof Kozlowski wrote:
> Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
> PHY (new Synopsys-based block).
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 97 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..7e3687fb6a14 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi

[...]

> @@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
>  				 <0>,
>  				 <0>, /* dp3 */
>  				 <0>,
> -				 <0>; /* HDMI phy */
> +				 <&mdss_hdmi_phy>; /* HDMI phy */

You can drop the comment here. It is rather useless.

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
