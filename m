Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363C5606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 04:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u1P+hu/n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N482ACTZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct5iQN6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QgnOCsZ5VKXe4Q//xqkoL9jb4u1OrKgASPkol1tWoRo=; b=u1P+hu/nNR8hTZ9g1Psjn2sxEM
	OYiecryXwQjc69stWFa+m6vInhXSYkHo4mcwiv7fwrnql2VtVeQNfJreD24nfdoh0zTwz76FQeIkG
	q6ac4ObyQqhYeu0dbi16j/fEav//JbuFTGyxjmXUyKwZ2isOJbDBrC8eMIa1BxDSnAJwL0Wik65dp
	EUWJlwNCvFp3DidWfZqzhz77swknG2kPGTYq2sMYv5RC8H+sozDb9B10WeAcMuE1i7ghqR8aYZXvX
	g4zeSJJ015T5rV16SBvQu2lmHtYoaTW+PCsmoBwcxZwP3Xz3weIgZFYi4qribJ7eJQoGBX9POfrH2
	Bew5f2nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUYj-000000078pY-0Kzy;
	Mon, 21 Dec 2026 03:59:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUVy-000000078mA-17V8
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 03:57:25 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v3Mr3127801
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 03:56:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OQKrIL84X8gOWL6M7HwYauNW
	o0SvAhWdkuzyerdrqf0=; b=N482ACTZyVXWM/NSKJp5OTr9YxUeDJtK4Z41NZYA
	COypQFhb9F+h0Q3/b5RZs1nMO0yAd4BgvJypKUvVlWDinpAAkl/cJynHrUgmj+6x
	p0F+J51ITIsnkwVutMhtjtxc7qHnVSMRITKiB5VcjWKTCBDkkJa9uX+5age5WB73
	ALMBe0cN15kvyLAHO2My5hLelLh0QxHU0CEf2gHBu/bXhdRsch9s8mvVdhgbXq2A
	O+dg+kKJ7i6bO1KX8/EXDtR0UT3ghsFz+7qgTzx9RYMN0UHSP5Holnrh0n4+kQct
	PMHJvcdEhLOEX4+7Fhlu3JOWrPAgK7uIJsgiaObvZ2P0bw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4dby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 03:56:23 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67bda487981so4210331d50.2
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 19:56:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825382; cv=none;
        d=google.com; s=arc-20260327;
        b=TdW/S4xReKrF11BId/dYsSQdqLDAt1sh+0vnf28FcZVOsEhm0fDOoWn5Udmiyfbzly
         HtYAIluQn8SkmeMpx9BzN0CMSssOWWcKHS+dyRo7580ofkfOAEatAyfVJbHEgIj/7sKN
         MLtIWcEA9RXgyq/HgB+Vkzt9jLNikKvd2vkKtQknqQbytGRAFN4cyCyXBKw/h+w8fD7a
         VRGjvKp6IsyjQgdqw1fV3fdtpgqjGdHchrZk+vPCe5TPTrJFhMAE+t46KLCu6TpxJyHX
         hImp6d0XgGBCzTpS+z5W4L6SRi3UZthc1+wexrhz5MeFY7kfe8/msbv8rRmici++a12Q
         m3XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=C+nLhb9fx81SsTtnatZfCC0Kwgx4g05dI6WFUUtSAX2ANl6BUFgKN2Mm5Q/9aw72GN
         AQTXgOLp7SEKxuBzPMS3rKTRPiNk7uvVgUDMLwYweU2qrF0p480+9EF2SUHFJcTCMgK/
         f7Mm/u0BR3c744pZJQRxrpoU1x89D5VKz9US7idIKIfhoIS+pAw3v52rmK1wlqfcEr6i
         MleLfYZIoXVa2H0fh6wKSBKMPro9at2F68HIy0gVG06KyUATC9EEoM2ZjMtXUCjMTZTg
         AtFLgawkdy68FLoOMksY9+KKJNaAoefcGbqOkWv7d+DNBooSRMq4ZnJ24Rnyknktwbtm
         DfNw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825382; x=1798430182; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        b=Ct5iQN6sNnY5tQYfgArN2/24hGiUAEsC4CGl+2zLf7qIjQnKY2HJ2+Imbsq/Kj8Trc
         IBCfrIxw2NmtcWXaqRPHn3wySmHZ0tcDFWSERnl8iMkTa0fLdyMqfado/XmiS0vU4BY9
         VZtjIY+/hNMY37wblo56PhGfoF5z3HJ0f4q0WUOK+yI8Zg1/vUzc1slVyu2jPD7756rw
         hV4+tzV0p+uZpfVX4lOK1nRB4cHCnRACkcJczWEioVHvXKLyST2klI6X0OekKa2Vhz0G
         0YrSluTDSrBPMbS6SNjNOyu0qiuprIT0szsVSIUw7tAZ4BwSYf1IclOtc/71hnVm7QXZ
         Ujgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825382; x=1798430182;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OQKrIL84X8gOWL6M7HwYauNWo0SvAhWdkuzyerdrqf0=;
        b=BcTp2Y0H0PJxY/yZziPUjMmcQv4/qr0x289ekAm5AqdnFroa05s5qjzjH3rJkdODVS
         5uox32qYs8Ws8Pse6kapBQjo4XrS+g8RPSdeMzNlIPVuGFSGadq8vXA/CVNsY5gM1qw1
         TIfBY2bHwyY83G4QJ9IhsUrnFaY4u1QmSXRrd7dVXZE3KB636jewLEnLzbUyp7bHHDQd
         cIUNMoiv59gL8i0Piop+eHFeo5B5JpYRYmeeMxtuZ31hOIfBzrO9Z2zXHFdfgMfIhzI0
         sqKsy1DZegpHcU3prysyOabGH5I/Msx+ZIaArzTeekd+OScltlSvgjQgJ5LF2zYHYi7W
         Kr+Q==
X-Gm-Message-State: AB4q+uFtsDnmT0lKJXSAhlK0xgkIrn+gucL0Vf8zKX+FpMf/uRllSYcH
	i84zbHuwaLDwW0LUCHFUL38nxueTFs13Lr04uChP3+yklsMS9eVfIxeNZcXvg64+OWHN/Loo8GP
	duGqWfYWR90rMNN7Zr3estMAhlN0LrHxq4+p41XUu2K8be/pZ/fEo76sIY7A+5LLogbNbzFDzA4
	qXspWK0xFh1ftAcFgzf6pMIaTlnm1HJHM53J84JC5uam8=
X-Gm-Gg: AZFdTZdG3JsnqmZxuB2rLXZoGxOHkKAidtRQ319sHOpnpde+LWXBK+YqUrr6ywhAQny
	X+aOQRpRhgr7nKmgZNZmQk98ZAGNp6+V/b74oYunXxWgQO0/Fed0ZwWmNfyNDhkCLePv/5512b8
	7N2jWBeSeS6KtTmNFegii5k8NGsnjLQhaXVsqrw7wJZ5M61JQ8k7q5MrfkQT5DhNFtzZ1Z
X-Received: by 2002:a05:690e:1447:b0:681:f1f5:8f42 with SMTP id 956f58d0204a3-681f1f5a333mr737388d50.87.1797825381653;
        Sun, 20 Dec 2026 19:56:21 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:681:f1f5:8f42 with SMTP id
 956f58d0204a3-681f1f5a333mr737375d50.87.1797825381162; Sun, 20 Dec 2026
 19:56:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com> <sashiko-outbox-276960@kernel.org>
In-Reply-To: <sashiko-outbox-276960@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:56:10 +0800
X-Gm-Features: Aa3M54plkZVyVup88WRBlAGn9jVbiriGA-bMNo5tYySN5c4KwAsqrHG86DhQfFs
Message-ID: <CALEwO=mQiYGvRL3eLB2qauuOywDBMNUG=WwqcO-XSHqbNnGAdw@mail.gmail.com>
Subject: Re: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX5LscWeYA8HCl
 HW2gexsfvp/IUdQ8tkNhNYjXny3zCwtftxXkG6C9fAvRaNzjE4bSHap2suJZwUG8XT+klwPohXQ
 6mp2f13UaPt2IH2c0uLRSxzqMnOLYuU=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28a367 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=-4ndunh-A4MTkG9X7SMA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: wNVdYgXksc8NJ3uYf4xUYiYOVQhsSFh5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX+QNQI/95oEjq
 ZzlPWjfyRchXi81qtJVyUFdNzVGSbdX+HttsLbZx5KSaduDPnEXVOLWTiy2MlX3Z4ksYeXKneYt
 tDOhWPAzjpqm/mc5OxBkeVCX1MAOk0zbrRpgxGfzKYTOdfAVST4B2j6qoBo3k4UrHrERW1sfiEo
 PGD+aM2cX/i4UaE1TB6727FSIHMeKENvpWBp0kdAKAhEeLNbk3XbKyWKw3r7Zi7l5/uko8GsGow
 tyqIfeqr0v1Ys+ADd+mMeLdjZLYWittPQSMqxBmRgxR/+uzZvh0kZiv9fDjsdUvUSsYTBocK7Im
 GLt65MztLECQhYNJn1X0//lLfLf0Q2Z24T699ZuhsQFo3mucdcoiJlNKTb4XP06iOBSvKC/iVyl
 6fAUYY9Z6WuvihdYuFZTkgFUbd6zsN7NEuDPMliFtmBU5s3n7ZWfLWe8MxPCCFmzMrEWDG67/en
 Feegkcx4OthsYTi6sgA==
X-Proofpoint-GUID: wNVdYgXksc8NJ3uYf4xUYiYOVQhsSFh5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_195715_950120_BE9C77E0 
X-CRM114-Status: GOOD (  24.92  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/2026 15:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: qcom: sgmii-eth-scmi: stale genpd vote left on
>   power_off()
> --
>
> commit fe4ef1a38786a8109af213f43c4805bc6c5cbdde
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: add SA8797P support
>
> This commit adds SA8797P support to the Qualcomm SCMI SGMII PHY driver
> with two performance domains ("serdes" and "serdes-5g") and a set_speed()
> op for scaling USXGMII bandwidth votes.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>> index 8d9218d9568de..e4e16f740c767 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
>> @@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
>>      if (!m)
>>              return -EINVAL;
>>
>> +    /*
>> +     * The SerDes is connected to a fixed-link switch port or to a PHY
>> +     * using a single host interface, so the mode never has to move to
>> +     * the other domain while powered on. Changing the mode within the
>> +     * same domain is still allowed.
>> +     */
>> +    if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
>> +            dev_err(dev, "cannot change performance domain while powered on\n");
>> +            return -EBUSY;
>> +    }
>> +
>>      priv->active_pd_idx = m->pd_idx;
>
> [Severity: Medium]
> Can switching priv->active_pd_idx while powered off leave a stale genpd
> performance vote on the previously active domain?
>
> qcom_dwmac_sgmii_phy_scmi_power_off() sets the active domain to
> QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL (SPEED_10) and calls
> pm_runtime_put_sync(dev) without clearing the genpd vote to 0, so
> genpd_runtime_suspend() saves that non-zero state in gpd_data->rpm_pstate.
>
> Because SA8797P attaches both "serdes" and "serdes-5g" with
> DL_FLAG_PM_RUNTIME links, the next power_on() resumes both domains and
> genpd_runtime_resume() restores gpd_data->rpm_pstate via SCMI level_set.
>
> After a cross-domain switch, this re-votes SPEED_10 (or the prior level if
> lowering failed) on the inactive domain on every future power_on(), since
> later power_off() calls only touch the new priv->active_pd_idx.  Even
> without switching domains, every power_on() sends a redundant SPEED_10 IPC.
>
> Dropping the genpd vote to 0 with dev_pm_genpd_set_performance_state()
> before pm_runtime_put_sync(dev) in power_off() would leave
> gpd_data->rpm_pstate at 0 and avoid both issues.
>

Yes. power_off() leaves SPEED_10 as the genpd vote, and since both
domains are resumed with the PHY device, the next power_on() restores
it on the old domain too. Level 0 is never sent to the firmware, so
that domain normally just stays at the minimum level and the only
effect is a redundant level_set(). If lowering the level had failed,
though, it would get back its old level.

I'll fix this in v2 by clearing the genpd vote to 0 in power_off()
after lowering the level. power_off() comes from patch 2, so the
change goes there. That also takes care of the domain switch case
here.

Best Regards,
Jichao Zhu

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
