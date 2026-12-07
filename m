Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6868606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JDFgO6Mb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuhMM1Mx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bx/ng4Se
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1VG8/ahKk/9Tmh9PmceVimhpSx9PXvW/8UNMJDW5uww=; b=JDFgO6MbE/SupINFZ4xsIfq+wf
	6vICb/mcYS1m5doAEUsxW+O+bp5lYvWAkFQFEg7gzQHv5yqq7caIbGTR5AxBqZGpaMaE6dmfWw/Xp
	hxSi5P7WO3dzHiAF2Zy4Kk5ZK3qF64U7Wlcv4OzmHHHsoC3voo2P0WKA2O0bwu2waJVhmCg9LTZHg
	xlK5OcyKPXqgSJHo/cUzPXvTnZmgMQ/74R+akg7fhWfyCf8JWCtojrKpBTt0ZAoFkqPW5Gyp+egaC
	bAbJbRiT/F5O23HDzr/8UjB8VitvnOYkhFf5EQ0wQisYjP3V5TGzWjDq+7vQz/NZXX/j67tgW77nl
	57Wwsraw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRsu-00000004gq9-0uNO;
	Mon, 07 Dec 2026 06:07:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRsr-00000004gpM-1bNG
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 06:07:34 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746OwO2185501
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 06:07:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=; b=fuhMM1MxooJfhthf
	kwxrEpSzLHQ2zHRVpGg/wbuKC0OorlUzEJgzrf/dn16NfLbpq3PPO6tzqGPIwSvb
	HGHZKAEOdtXXpmQkBLpQQ5XecnmiGpvOWohWmTJWAhq64EwnsJolUsyytDVhqwIN
	o2TUC+Hj2HTG4H0RkjaFsd8b8x1OWVQyf6XICQS9GyqTCo67M3phEsyn2yDIcbo1
	LCFYlIupl9KkLeko2kfUKEXhriUsw6su8cJ1lP31jiSu9DwKfnMc77/7XqIMS78E
	gnDkC1mjJVjY8GmK5miaBh07u3Yrxy3M/mqmOwVF17L0QHmM4n+nlAmOCQyyZid5
	1jWIFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtnuwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 06:07:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso1903821a91.0
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 22:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623651; x=1797228451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=;
        b=bx/ng4Se7vK0Nav7VpJgJnIxtuESAx6wtEMnytWBxjMUBMnyeh1fhlWYvIbyHN7UxZ
         zXLx5i1bgJVD8/GyUbHSboqJMPTD38m2fa+xJCMUQBp0u3oMiNC+5YdQs3eMNfJRoTq2
         PKE6LWbkZBk9S4JspYnuQc/pHwm8RSGbJ96PjFNZLuAX1QHYINeQ2Dgq95F10975AbXf
         +CkahZcmQCwwgPTYWBZwvlKZcLe0c1Vn4QevMZ6NGljoEOKaC5DSWTSeYuF6lLf0UewA
         RgJjSxEh6ZJjOeZcZnI20cnIPvpjlWMEFGxKgaMXr5JxT9FxC2dbabQlCf+2OZ8xeIPi
         zxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623651; x=1797228451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=;
        b=d3MpFf3OmH1bFN4XTyXpbayPta5yPrVq3Hrtz11m/VPZmSKR4f1IzUB99FQ8r2Mt+q
         c2yHbK25cNMXKFTiljdZnrOMVLRu1julfgziYfA5jgP5d3UqeYAvwc6OKhdJrYteI6Ac
         BSGrEGgwvYFm1enNJahDZHOSrwEiTy6jZ57ZRzSaprPU9Ig8xaCi+CINjhl9kZc3AGq0
         LJVc7ShDXKRMovi036Q4AZscHhH1EW4FY0FeXeBkAp85UUU1mn5hUcfQ8IbbkFZLrDiy
         GUfTyRQL0fdNBiMwYZNovnUsulnKJz/8C6US6q8H7ScBLrbHkkkJ4r+1/+ZS4104uaSV
         Jvvg==
X-Forwarded-Encrypted: i=1; AL+hErFk/6V/WrXz/SDZdSpQvrma6fpe4KCCzv6g2MZvGXQdv7ipWjQzyWpv/VC1PNsjL/WSQVAlXCddoD0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHMBIH8fGv4Z0+hoPmt3G6S5lT366aA3YP5mPExWjkk9Oa4LFLk
	RmKUOqHVs48HdrocRXOvoJNsZqzJ+rWiXz1AnXISAN5l8dr7d9mH0tXXjO0ihj75Fd4kiBdg4nA
	/1s83SNyt8KPQ3YeRI60Cou3AeJ3ArmYzWhTkAc7Rc1CuSTRL+Zm3OXATQiSg9gpPITh28t+sUh
	+K
X-Gm-Gg: AZFdTZfu11HyhOTvle3QqE8Q9QzraV/xl7ru9qD6c60OdbQMOXpjud0b8HilLb6nxHI
	N1TENowzfhnjhlEwYeLrT4rHRC86YUJ3lqYIkzCjhMZOb6aFcXvUWTe1qLkHrpsj9hh5Z5fOQhG
	gP67sCiw8EaF7El93pyeLbHy5nej4wwmIvN8dT8v5GV35nL5UbqqeoRFLmO3k/99OI+CYai2oPK
	tJlNX9p40wa/9RbbwwyXgCBdPKmSXWTbp8K6662Ep5R1uL4Tfp35hIabIcLb2q4g0TlQhd/iVeT
	uXpXbmtADo65q9SMVA/unk4wHODBGB+E8KnMffAWKCDEH1IEQkmVbRQlH9w7+QfFK1t21Q0b3OC
	RxHzoGjjYofqxAkUlcQLAYRzgPY7lMxli+hxYVFHDie9w4AlutAEhYITfj7zt9FxsKAWuBzlbzj
	ZKlQFB6RIiwHZknOU/Cly7/wjilh7uJmufDiKeP89h
X-Received: by 2002:a17:90b:274d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b5e06629c2mr8253296a91.27.1796623650745;
        Sun, 06 Dec 2026 22:07:30 -0800 (PST)
X-Received: by 2002:a17:90b:274d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b5e06629c2mr8253270a91.27.1796623650203;
        Sun, 06 Dec 2026 22:07:30 -0800 (PST)
Received: from [10.217.219.121] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm21177179a91.15.2026.12.06.22.07.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:07:29 -0800 (PST)
Message-ID: <0f8a3856-154a-41a8-9e1e-f078dc65bd25@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:37:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence
 check
To: Elson Serrao <elson.serrao@oss.qualcomm.com>, vkoul@kernel.org,
        neil.armstrong@linaro.org, mani@kernel.org, abelvesa@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfXy6dS620cx1YL
 sjuHROXQk9dRJW4OUDDDMOt3rSkFWNWXRvCNjnpQDU8MB6ietvPgSb8wMkDA248xzgILXfRzUJP
 DZuAY7Fk8rC+Juy2McX8NcRFPnVXnh8Ms1v23yP+dar5bQEht0GJLfjiJ6q7elx+jm1SSsTByLh
 ENi0mmts6qgMQHyZ9KyZPDY0w98dMO3cjUSViyqOQuCmq+w6CIE7bxtwh/TNoUT3G7XRgyGGw+m
 FMQsgUe6SUdqpYAcst5U1IwY09hO7icGHvp13l9XRfCGKknlI75Aqy44zngPMXcvIJ4+MgP0tMZ
 LUUd4lU3Atf0CUlv8k7v5Z0vgyEv5bghDAgj8LSg5S/XF4sh3OcG+uesoTe6ibzZHr3cGNAbPhE
 Q5zbvBG8Rud3Z58Zdwx4dDiysJ1m8SmJaL819y6Md/1ZI06VfB6vViTITEtIjof86KMw6Fw3zJM
 +fzORTlO2JyL5Y9kp/Q==
X-Proofpoint-GUID: f04PxyGGL_s9NR86z4cog9FKnPRezpnz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX189fIa9EIyhr
 LiIQR5vjGPLBzDOD30On2PkLHe57y6nQtIDrhNYuX6EeHnvJHv4UWLWW8PKp0YORQcfjN6X0JE7
 afg2DPy49u1sJLiPwawutS2/WHks4Hs=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b164d23 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NblbIUCVYsNM4IhJhYEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: f04PxyGGL_s9NR86z4cog9FKnPRezpnz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_220733_552953_9ADB9689 
X-CRM114-Status: GOOD (  22.28  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 10:18 AM, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.
> 
> Add a dedicated flag to indicate the presence of AON toggle registers and
> use it to guard the corresponding register accesses. Also rename the
> aon_toggle mapping and offsets to com_aon, as they represent the COM AON
> register space rather than a single toggle register.
> 
> Fixes: eca0e717aab1 ("phy: qualcomm: qmp-combo: Add support for Hawi SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>

With this change, I see super-speed plus working on top of linux next.

Tested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Regards,
Krishna,

> ---
>   drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 27 +++++++++++++----------
>   1 file changed, 15 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index 3acf28c7d7b2..35fcf8681c62 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -2513,7 +2513,7 @@ struct qmp_combo_offsets {
>   	u16 dp_txa;
>   	u16 dp_txb;
>   	u16 dp_dp_phy;
> -	u16 aon_toggle;
> +	u16 com_aon;
>   	u16 usb4_serdes;
>   	u16 usb4_pcs;
>   };
> @@ -2592,6 +2592,7 @@ struct qmp_phy_cfg {
>   	unsigned int pcs_usb_offset;
>   
>   	bool invert_cc_polarity;
> +	bool has_aon_toggle;
>   };
>   
>   struct qmp_combo {
> @@ -2600,7 +2601,7 @@ struct qmp_combo {
>   	const struct qmp_phy_cfg *cfg;
>   
>   	void __iomem *com;
> -	void __iomem *aon_toggle;
> +	void __iomem *com_aon;
>   
>   	void __iomem *serdes;
>   	void __iomem *tx;
> @@ -2749,7 +2750,7 @@ static const struct qmp_combo_offsets qmp_combo_offsets_v8 = {
>   
>   static const struct qmp_combo_offsets qmp_combo_offsets_v10 = {
>   	.com		= 0x0000,
> -	.aon_toggle	= 0x0400,
> +	.com_aon	= 0x0400,
>   	.txa		= 0x1400,
>   	.rxa		= 0x1600,
>   	.txb		= 0x1800,
> @@ -3065,6 +3066,7 @@ static const struct qmp_phy_cfg hawi_usb3dpphy_cfg = {
>   	.pcs_usb_tbl_num	= ARRAY_SIZE(hawi_usb3_pcs_usb_tbl),
>   
>   	.regs			= qmp_v10_usb3phy_regs_layout,
> +	.has_aon_toggle		= true,
>   	.reset_list		= msm8996_usb3phy_reset_l,
>   	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>   	.vreg_list		= qmp_phy_vreg_l,
> @@ -3428,6 +3430,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>   	.configure_dp_phy	= qmp_v8_configure_dp_phy,
>   
>   	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
> +	.has_aon_toggle		= true,
>   	.reset_list		= msm8996_usb3phy_reset_l,
>   	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>   	.vreg_list		= qmp_phy_vreg_refgen,
> @@ -4095,17 +4098,17 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
>   	void __iomem *pcs_aon = qmp->pcs_aon;
>   	void __iomem *pcs = qmp->pcs;
>   	void __iomem *com = qmp->com;
> -	void __iomem *aon_toggle;
> +	void __iomem *aon_base;
>   	int ret;
>   	u32 val;
>   
>   	if (!force && qmp->init_count++)
>   		return 0;
>   
> -	if (qmp->aon_toggle)
> -		aon_toggle = qmp->aon_toggle;
> +	if (qmp->com_aon)
> +		aon_base = qmp->com_aon;
>   	else
> -		aon_toggle = qmp->pcs_aon;
> +		aon_base = qmp->pcs_aon;
>   
>   	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
>   		pcs = qmp->usb4_pcs;
> @@ -4155,9 +4158,9 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
>   			SW_USB4PHY_RESET_MUX | SW_USB4PHY_RESET);
>   
>   	/* override hardware control for reset of qmp phy */
> -	if (aon_toggle && cfg->regs[QPHY_AON_TOGGLE_ENABLE]) {
> -		qphy_clrbits(aon_toggle, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
> -		qphy_clrbits(aon_toggle, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
> +	if (aon_base && cfg->has_aon_toggle) {
> +		qphy_clrbits(aon_base, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
> +		qphy_clrbits(aon_base, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
>   	}
>   
>   	/* Use software based port select and switch on typec orientation */
> @@ -5386,8 +5389,8 @@ static int qmp_combo_parse_dt(struct qmp_combo *qmp)
>   	}
>   	qmp->dp_dp_phy = base + offs->dp_dp_phy;
>   
> -	if (offs->aon_toggle)
> -		qmp->aon_toggle = base + offs->aon_toggle;
> +	if (offs->com_aon)
> +		qmp->com_aon = base + offs->com_aon;
>   
>   	qmp->usb4_serdes = base + offs->usb4_serdes;
>   	qmp->usb4_pcs = base + offs->usb4_pcs;


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
