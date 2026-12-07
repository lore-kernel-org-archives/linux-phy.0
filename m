Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59479606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 09:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G3Ug7OCY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZNqX9Rq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbCGqb0b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CYwS+t62ihi86oT9Qx/piSHB3qWuTqRBmpb1FRckJhA=; b=G3Ug7OCYWJPVkx/sJGjO+cWrIy
	Rm7LEqJq8nPqwMddgLRpU9p0n8GcOs5RJiaNb1NgrXWZ4halfm6LofiPGWtPsCVFmbEF4Xo2cu9YW
	ZJ0eaDnbscBA1FhKawEFGgRKNVGEI3deOHhx6NyHrp+rcBbl+XlzdP+F/f6b/RqJPF6iFLKq1T1hi
	cewnLhKssI6Fmg3yrbqreV3Clm1s6yeGXTWz0q2VM2+TGAhFMFNYQcbINonQg0ZHnGTo1AmUcHT5w
	DLLZ0z/W7p1NbZyBWs4nCnfX7PNi293BBxV1z+Ddwzvtdr/xJ3bOKHBtifpCdAO1pNkZdEa/kr9pv
	CHfNqLBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUtn-000000054Ir-3n7W;
	Mon, 07 Dec 2026 09:20:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUtk-000000054IX-0kjC
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 09:20:42 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jqro3274687
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 09:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=; b=DZNqX9RqN5mx1iha
	WDuaJN6f5CgQdiZGftms8zOrJr/ekj6jSMYhC6idHpEHntAn3jQW2tASjD+gWR8U
	LjmAH1I1Nob4oifk1t2EAzqgrV13/XvSoIjPmD5J+NcNguW+lEYAAMWC2ifCAYKj
	EPYqTnAqDeilobeMBUZcpSNIWOipUsjPe/L5g1ZwdsTREFatsdHmKfgqPU6Xp5d5
	9W0qle/X1nDliPfQklZU+M4IqP8WxByrC6jqa+KVi2QbYNyhYr/kDNNXo9M+bBWy
	3gFPevfYt909CxLB2sRGTm5W1Z4ehpWf57TB3lU73W0nLlJBmnatRKPfVVa82g8Y
	P1pztg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xug7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 09:20:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso30791195ad.0
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635239; x=1797240039; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
        b=dbCGqb0bYf+d+rFPQ1yDevpaW9c1oaw71GNhUpkFc3d+A1nBGcH01LQTrYiIJB1MzM
         qegZPR/RKMqyRd4bVR9Mg/TwE6rbfqLHUjFemfYUCq3i2TzDvJzdyUA21yLN3wvl6YEp
         XmbzWcVpw6Ko1xvKJ4VKPeaL9iIcwmzXrt1uQwYBoA542JMYYtUJ/y38lSgrFChdhN7H
         ukKzkxra1TkS8FwuZD8ubkmG0dwWCxvphaik5BuMPqtrl+6poGEvBs9S66/yNwt7vHNf
         tQwCkjWFBCPX0dYfLsEyWkCYqltZtoamqXukHzDmcjBz2vqlvYyAQMoL/YqMUSAjQ/5r
         HlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635239; x=1797240039;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
        b=Qm2Bv2QK0zF9XIGoKE1VzLL8JorlzE6FXRBgJu8ywh6glaUrt0nuu1kIwHsbYAblai
         eEF/oBPahH7LPBaSn2omA4Egv3VcWUkjrbsDhOs3nMG9aj/5i9dP90sjgydkZrjOEwSX
         yHKc5UeUa0d/HItGpRA1gD2h7wmKA76R5gW9plqTISN9OzJPj24wJq3uHVB7kWlx6079
         7Zal0LxRoM4R4naPuZsZcTZchQnXMNhZ1ZgtWWuBJz0w/3sIebf+EoRocg5BLBN3jP8g
         YbEzvRxTOzoUOiOQwRZHLMTLXZEejgNPmKaKZs2Wa1bXGEiaz+HeNcTFkU3PPA5IJQT5
         70LQ==
X-Forwarded-Encrypted: i=1; AL+hErFlTBuqwQC6QPwOez3wQVayPtqGpzLwRvtbxGDHDGUmTd151lifr5uepoXojf2k1VL8PEpFSJs4kYU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGL/LTga3NKtoSsKVS+x5RVDbVCPXw69ovg7ktkzk4S6aHTcTVq
	kfsIO82m/yxnEYkMp0xbEXk/nTUq3A9kfIeAx936MxQmV2CWsjZu4ByMAEPaUwnd0zMNZv65xhp
	AyZo5xwhXTMT8oNp1l5ASTZlxVsRyI9suAhueMw/+jn9+XKorgQEp6AgqyV0iOyb7tU9T
X-Gm-Gg: AZFdTZdK7WyF1jsWsGFdCtx+QeJ+UzJLSQ3FgwJC24hQ3uNjyq9seIJmjmlUvABsDmS
	M2cFrdBGjLwSHY30gozpWTTKTpviLcT+DW88/OYRYzgFmlZTHQKx/6Q2CbrJbcEKRLIxLuK9i73
	7GUrN1tk6EnlxLsagtSx3CSFcJ5x1RRwJV4+81KbA5DNol20HcC0cuSdVWyz4TlZNXrPC0W5bU4
	98K/RccpHJJ+CjZszJvt/LkfZnaOfJnLvO19Sjxp5A7R6CKHlnyXfmYt1oTdC+mZUCSMj2DKh3P
	rdBJdBKEi5b2UHRnXBx2o8OgAxQdKsBSeqWuXcilN49cxcWxM5UZEB900Z3LDYvqE2OmqtWdng9
	qj4Cbu2w77GfrJ6uOtDnh/FeL+pparqQ16IGR9hap4pl8zdxktYAO9I8oHAacWNfY5/Swwei1BO
	OYXYQy6QVn4i2L7TagAzVZRixnS1FCs/fbew==
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f1ba12d51dmr96575515ad.18.1796635238805;
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f1ba12d51dmr96575345ad.18.1796635238384;
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798d2efsm45468345ad.73.2026.12.07.01.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Message-ID: <a0118a44-b1c3-4539-9107-6cd8247c4c4b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:20:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253356@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253356@kernel.org>
X-Proofpoint-ORIG-GUID: sBMJ4Fs7sSYfAtL7VQEmPgTgQL-oeDR2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX0T1NXI9GmbzF
 WfQYhjPjX14DODZtrPN0JzKJy8lvqH9E+fTfaR6jEdK7s7slg1oX4QhUbgxji2ujQSvUYOuIQxx
 AXgG/mgys6/uRXs+Y1utl9BJZYH3gZM=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167a67 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=bnVPhv4hEBaIJJHQna8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: sBMJ4Fs7sSYfAtL7VQEmPgTgQL-oeDR2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX2ejrCDMbew7i
 1oJtG3JQzRMUFQVuS772ZKBeI04bn/ia5lU57cLnqJBqLpmRDA5KxEDilr7GJAqzO1VAF8nNPSt
 vsQzsaAKXTqYLaiYezm5CUC2AkSc2fhiYBOW1tivsMOck9wEt8phGaGssY+x1PgbqJpYGK4hHkr
 ZLUrvRdJTocaye/resY7mV7WKiXNgxlngsaWSIDrYDkxOkdsONsheLRzcDQtYDI8pf30DFeoysG
 GCNAVkTamlxy6H5y5WajrDHnR4jIajH4bV9LTOUE/rquy9yVJoUk2+p/nXb079tuWi0WtU8zNoK
 ZBjeLunTZ8AyS943RGjRX6Vwii4QKps7GmD1XnVJDXqMlDXa2yik/OP4kyScinKg3wMBlKD5ewm
 cedO4QC4Nf18WTniFpWzSgW2aqnjI7ykqsJoGTuRUhnthO5IbR/ic6jNZd6MTSx2DMS46wtIp7w
 OwHSTP3D7HSYVThMDcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_012040_231934_C008E9A6 
X-CRM114-Status: UNSURE (   8.75  )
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

On 07/12/2026 06:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] drm/msm/hdmi: phy_iface_clk rate conflicts with read-only Eliza
>   divider
> - [Medium] drm/msm/hdmi: mishandled negative dev_pm_opp_get_opp_count()
>   return
> - [Medium] drm/msm/hdmi: unlocked hdmi->power_on read and PHY/clk race
>   in mode check
> - [Medium] drm/msm/hdmi: clk_round_rate() skipped when hdmi->power_on is
>   false
> - [Medium] drm/msm/hdmi: OPP vote leaked on clk_prepare_enable() failure
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> - [Low] drm/msm/hdmi: incomplete commit message and mixed DPU1/HDMI
>   changes
> - [Low] drm/msm/hdmi: unused pll field added to struct hdmi_phy
> --

Ack on all, except pre-existing lack of return value for
msm_hdmi_bridge_atomic_pre_enable().


Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
