Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EC6606A331
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L763NayA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aLTeTLtw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIDR/DAH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fzLLq398/cuvtvEIpe5Xn0eT02cwQP+rRVnqUnGsOjs=; b=L763NayA/EUcia+7hNt0cFXrBb
	k+byQspNfm9bwBx5WL1L3v6HG4xIBEonEqxvtUjU1E+6/4nhMJQZWIwTmDo4gJu1sTQSSCWZoBlIm
	PZKuzym5SdSxFwcHsqfcXHCKoIgJl64jiJmhwcbGbcUezx1kSZmBDGEjm2Z0Ylxq2QPx1RwnEWRmN
	Cc4jpF9vTAavJMcunyhpW7/nsS6pfLeD3gTICGeSOWqX4GYXk790pj/g2eI2IWfy9d8ApHAOCDkKg
	5cmRrMVVMNO0+xEB0Dl6L1eNfqU96fuXWfcYJl7P2GQ1DGDmTskM9qF7maG1Mz0KmVoZQ2Z2kCpi1
	S5L2tZpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVJ9-000000023Gy-0rUD;
	Fri, 18 Dec 2026 10:35:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVJ3-000000023Em-1GsM
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:35:25 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrK03124912
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 10:35:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=; b=aLTeTLtwn6DqArdq
	jrdcUUj9NOIgF83giQbHfJ/FzkL9GbdTvCE6ibPNqchtfEANo9WyuqxrMMeVotes
	z5LY8NsbZWXynhpp0Qr8Zic8iMfVphwjmJfC7vCpp3FmBk83jhU7n7Phm0LajhgT
	Z7wMwrhRpj2XDyEryNECTKRY5I/QS82wtfz3duXU0K0uxftsqvZareqJtQPCe5KE
	M0WZUra9lklhS9uyVP6hTmemNkBL8jDXCGkT+ZRPgJdsy8R/voFoc35uEMulPOSp
	mFDsgBZWNCkNxbsbaSfXe73UIVUyVbcyi3IG/tloZgp9o3A6WllGnIF6yEcW0Wf5
	8RE40w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9029-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 10:35:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso53680585a.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590120; x=1798194920; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
        b=KIDR/DAHk4Da6KrpylJdWDxqKR15HLY2QAx/ZsHsPH/C2gX+5VVNdBqSQo4bs+eNLj
         l7z/xSJxbrWl6+RKdKTzV5rrmVqseiO9JrF8N+7TouRyxVKl14KkJ+xsfQzniFBGBF+H
         O2CqMWlxwjT3je8FXQUc1dVUxLXEhmOf5t85EjgilKYxHGvR26Id8icIhM5XfSol5nZd
         lgOu045yaQ65hHqANg1zQddkttd5QTiSudz6c73LaVKSgfykRGb0NeFoGgd4zWpJv65n
         cN1mMzxaV2+2y58S5k/v/pwynzxOx2ByRaDpxNI25MQO2hogbnUrVHZiD9VMlAz32whW
         h9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590120; x=1798194920;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
        b=mWK1fxuZiRvDHYBkNzFwOGDVLQlVRk0W6qy1bKiAI0r+cGgNSdjgGpCsIPNEJYtXOH
         Mxyb0CPkb/mjYgdHpZeW7leMvmrUodBpGAQZwxyJVV4sO0sGlG0gmozpD3jyTpgjkeBV
         3zWw3DbajpyuqM8sk+cT+ClsgT12bVfsuYfMVnCttOzShKLRU5y8QeUY6Rye328yYeYU
         1g3qN8nzD9C1FbHENJSF0YC55AIVmE4o7A34pCtOadxgRMO07QXF/ta3ug2ES0ypwNEQ
         1/j7nlFXdVlmbzChMXtC95HG+6Vx0AK+aG6piyyCtK+Xov6ak9qXF6VtffpE3PBvTrnt
         zvaw==
X-Forwarded-Encrypted: i=1; AL+hErH/4dQuy51tudcxEwsT/A9UTyMCBE6mPlR846hpUI+nuR6ha3Ep4slBbcK+t1EofReq8TaySsRa/IM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEscKfYuHDgMuKvT6JGMaT+ywFe86aXCowJfKiNg6OUUw22AZHg
	R8oM/FsbGsJKUANt3XGs9Tk5y1R4PhP5mob770QOHJgbdZQyyELXgoZFb89V00jnc9ZtoHR2ABM
	5l+4JC5DIEAjMTw+YtZwpnqyKVuiclosXnUkJQgdgVK29NkuT/+JRLBwDJQbXVZFT8bNn
X-Gm-Gg: AZFdTZe0olsWRdCecG0c1KzFLSJ4mzjKUD2hnkFiUj3WILhUDJMXO+FaYYJplkDgU1K
	cqflHMElQdhJEUvPlJxf/zsA6fIvfoALw+yHPhtQYJy7AXgHM+NkHD8c+Ad6Uig0miTH3CWQFQ9
	PYFhogI+fdyOvsE30ioNNva7HLbwQF/E9m3h2XRjWyqyQ5P/O9Piee9fM72AwfBuGq3900ZT8Ip
	p4K2uMpAcfY9FlV4JU/7WJgviRCR5dKV4pwn8o80TYWPIznDC6kYOu/SHHS40ZR/8u6OiXPFpLx
	FcpFPH+NYU9ck2uITlq8EU3metAy7GXzX75IIvJiTwSS6UAf9phNTmSbpicvhHtCeHx+a5OJ7y6
	9FCojzh/EJbGBUp+JICTPVNdneOmk8nQsbDn60LAgCETytgBia14a9QewLPeMDXo0wAQ+5heOsf
	lMzKmI+Q==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr811304985a.6.1797590119701;
        Fri, 18 Dec 2026 02:35:19 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr811300285a.6.1797590119179;
        Fri, 18 Dec 2026 02:35:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2572090a12.23.2026.12.18.02.35.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <63f87068-40e2-4890-8b8b-c42b49955c04@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:35:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXzLPv18gwLV8N
 IFXf5HeKcuaF5NxY5QawNyhU3jrUH28mqc962BL2ntVDJefDkG7FdoIQYLLKRFrtZed3CTUkVvB
 SYPH5I7Evlt42h45QCLctqEdonV/9DV3AN4WlbHGI1QH8yUfUVhB/OiRvTpxkb2uLVSZTgpcCDh
 oWoMBXc8AnUusrnxUF0hn7Ucnfoo3MmObbONaLx1g6AXwiNyPnaiV0jtgiYnswrndmDKvoTBC3k
 eEqohqkvhoTibiyL4EPiLFae9WnAKaiXM4Ab0TXeZz2WRu85xRZQtkRayofZd6IkgyqGAZux5iv
 8xo7D25gRkfGdGLSh8dGqiI8fGvUNbvsehJUrZdwYHyNfDfVx3PhKBLolO799es8QMjqqU0E0ib
 In+Qk323ePVlwG6vEyWTmMXqdnZDVD9Ll5s6+btszvS8udPMrZOfb1eyOM1dr59drOYwjkSEX5U
 ZFJYMVU+00UHSQxmk3Q==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250c68 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=I4JqT_JKeNvEc4xLBk8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: X61TmGd7AgRGhW1Oicz0hy75GvsNYruQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX3f5h0+5RUJzC
 V+3X9dMF0AmvxSEM+GccjjtANyuupxAdNGfptiQFSXQ7GsNgOs6vYAEmFZpDHBmgx4YGp7w+Rp4
 ZK3klGJvwT4JBsp7y+9nV1CiBw9uwlM=
X-Proofpoint-GUID: X61TmGd7AgRGhW1Oicz0hy75GvsNYruQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_023521_363682_4846808A 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:09 AM, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
> controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
> the IPQ806x variants, so on MSM8974 the controller runs on whatever
> PHY state the bootloader left behind.
> 
> Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
> following the vendor kernel. Unlike the IPQ806x one, it must not
> overwrite the whole PHY_CTRL register, as the power-on values of the
> reference frequency selection straps have to be preserved. Only enable
> the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
> valid towards the link and disable retention, then program the
> SoC-specific PHY tuning parameters.
> 
> The reference of the MSM8974 HS PHY is the CXO, which runs at a fixed
> rate, so set the reference rate only when the platform data specifies
> one.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
